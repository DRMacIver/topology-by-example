/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitSizes
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Fans of increasing cardinality

Each root has a sequence of levels of isolated points, each of size
the corresponding aleph. Basic neighbourhoods contain all sufficiently
high levels. At distinct roots all neighbourhood sizes differ at their
respective minima.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.AlephFans

/-- Labels for any one level at the nth root. -/
abbrev Index (n : ℕ) := (aleph.{0} n).ord.ToType

/-- One root for each natural number, with countably many levels of leaves. -/
inductive Space
  /-- Root of the nth fan. -/
  | root (n : ℕ)
  /-- An isolated point at level k in the nth fan. -/
  | leaf (n k : ℕ) (a : Index n)

open Space

instance : Nonempty Space := ⟨root 0⟩

instance : Nontrivial Space := ⟨root 0, root 1, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ n, root n ∈ U → ∃ m, ∀ k ≥ m, ∀ a, leaf n k a ∈ U
  isOpen_univ _ _ := ⟨0, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv n hn := by
    obtain ⟨i, hi⟩ := hu n hn.1
    obtain ⟨j, hj⟩ := hv n hn.2
    exact ⟨max i j, fun k hk a ↦ ⟨hi k ((le_max_left _ _).trans hk) a,
      hj k ((le_max_right _ _).trans hk) a⟩⟩
  isOpen_sUnion _ h n hn := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hn
    obtain ⟨m, hm⟩ := h _ hu n hx
    exact ⟨m, fun k hk a ↦ mem_sUnion.mpr ⟨_, hu, hm k hk a⟩⟩

theorem open_leaf (n k : ℕ) (a : Index n) : IsOpen ({leaf n k a} : Set Space) :=
  fun _ h ↦ by simp at h

theorem submaximal : SubmaximalSpace Space := by
  intro D hd n _
  refine ⟨0, fun k _ a ↦ ?_⟩
  obtain ⟨_, he, hx⟩ := hd.inter_open_nonempty _ (open_leaf n k a) (singleton_nonempty _)
  exact (mem_singleton_iff.mp he) ▸ hx

private def entry (n : ℕ) : Option (ℕ × Index n) → Space
  | none => root n
  | some (k, a) => leaf n k a

private theorem open_fan (n : ℕ) : IsOpen (range (entry n)) := by
  rintro i ⟨_ | ⟨k, a⟩, hi⟩
  · obtain rfl := Space.root.inj hi
    exact ⟨0, fun k _ a ↦ ⟨some (k, a), rfl⟩⟩
  contradiction

theorem size (n : ℕ) : NeighbourhoodSize (root n) (aleph n) := by
  have he : #(Index n) = aleph n := mk_ord_toType _
  refine ⟨⟨_, open_fan n, ⟨none, rfl⟩, mk_range_le.trans ?_⟩, ?_⟩
  · rw [mk_option, mk_prod, lift_id, lift_id, mk_nat, he,
      Cardinal.mul_eq_max le_rfl (aleph0_le_aleph _),
      max_eq_right (aleph0_le_aleph _),
      add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
  intro U ho hx
  obtain ⟨k, hk⟩ := ho n hx
  rw [← he]
  refine mk_le_of_injective (f := fun a : Index n ↦ (⟨leaf n k a, hk k le_rfl a⟩ : U)) ?_
  intro a b h
  simpa using congrArg Subtype.val h

theorem aleph_injective : Function.Injective (fun n : ℕ ↦ aleph.{0} n) := by
  apply StrictMono.injective
  exact fun i j h ↦ aleph_lt_aleph.mpr (Nat.cast_lt.mpr h)

theorem not_finite_orbits : ¬ FinitelyManyOrbitsSpace Space :=
  NeighbourhoodSize.infinite_orbits aleph_injective size

private def reduce (m : ℕ) : Space → Space
  | root n => root n
  | leaf n k a => if m ≤ k then root n else leaf n k a

private def tag (m : ℕ) (x : Space) : WithTopology Space ⊥ :=
  WithTopology.toTopology ⊥ (reduce m x)

private theorem continuous_tag (m : ℕ) : Continuous (tag m) := by
  apply continuous_def.mpr
  intro _ _ n hn
  refine ⟨m, fun k hk a ↦ ?_⟩
  simpa only [mem_preimage, tag, reduce, ite_eq_left hk] using hn

private theorem separates (x : Space) : ∃ n, ∀ k ≥ n, reduce k x = x := by
  cases x with
  | root => exact ⟨0, fun _ _ ↦ rfl⟩
  | leaf n j a => exact ⟨j+1, fun _ h ↦ ite_eq_right (not_le.mpr h)⟩

theorem regularDiagonal : RegularGDeltaDiagonal Space := by
  let V (n : ℕ) := Prod.map (tag n) (tag n) ⁻¹' diagonal (WithTopology Space ⊥)
  have hop (n) : IsOpen (V n) :=
    (isOpen_discrete _).preimage ((continuous_tag n).prodMap (continuous_tag n))
  have hclosed (n) : IsClosed (V n) :=
    isClosed_diagonal.preimage ((continuous_tag n).prodMap (continuous_tag n))
  have hs (n) : diagonal Space ⊆ V n :=
    fun _ h ↦ congrArg (tag n) (show _ = _ from h)
  refine ⟨range V, countable_range _, forall_mem_range.mpr (fun n ↦ ⟨hop n, hs n⟩),
    Subset.antisymm ?_ ?_⟩
  · rintro ⟨x, y⟩ h
    obtain ⟨a, ha⟩ := separates x
    obtain ⟨b, hb⟩ := separates y
    have he := mem_iInter₂.mp h _ (mem_range_self (f := V) (max a b))
    rw [(hclosed _).closure_eq] at he
    have hr : reduce (max a b) x = reduce (max a b) y :=
      congrArg WithTopology.ofTopology (show tag (max a b) x = tag (max a b) y from he)
    exact (ha _ (le_max_left _ _)).symm.trans (hr.trans (hb _ (le_max_right _ _)))
  intro p hp
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨n, rfl⟩
  exact subset_closure (hs n hp)

end TopologyByExample.AlephFans
