/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Analysis.Real.Cardinality

/-!
# Particular point spaces converging to a point

In each layer the centre is isolated and dense. The other points form a closed
discrete copy of the underlying set of the reals. Every neighbourhood of the
limit contains a whole layer, so none is Lindelöf.

For the k-network, group the singletons in each layer with the corresponding
tail. A later tail misses the layer, and every point of a layer has a finite
open neighbourhood. This gives local finiteness for each group. Each basic
open set is a finite union of network members, so a finite subcover by basic
open sets suffices for the k-network property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParticularPointLayers

/-- A limit point and countably many layers, with one centre in each layer. -/
inductive Space
  | tip
  | layer (n : ℕ) (r : Option ℝ)

open Space

instance : Nontrivial Space := ⟨tip, layer 0 none, by simp⟩

/-- The limit together with all layers of index at least n. -/
def tail (n : ℕ) : Set Space :=
  {x | match x with
  | tip => True
  | layer m _ => n ≤ m}

private theorem tail_anti : Antitone tail := by
  rintro m n h (_ | ⟨k, r⟩) hx
  · trivial
  exact h.trans hx

instance : TopologicalSpace Space where
  IsOpen U := (∀ n r, layer n r ∈ U → layer n none ∈ U) ∧
    (tip ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n r h ↦ ⟨hu.1 n r h.1, hv.1 n r h.2⟩, fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 h.1
    obtain ⟨n, hn⟩ := hv.2 h.2
    exact ⟨max m n, subset_inter ((tail_anti (le_max_left m n)).trans hm)
      ((tail_anti (le_max_right m n)).trans hn)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro n r h
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).1 n r hx⟩
    intro h
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    obtain ⟨n, hn⟩ := (hs U hu).2 hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem tail_open (n) : IsOpen (tail n) :=
  ⟨fun _ _ h ↦ h, fun _ ↦ ⟨n, Subset.rfl⟩⟩

private theorem contains_tail {U : Set Space} (hu : U ∈ 𝓝 tip) : ∃ n, tail n ⊆ U := by
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho.2 ht
  exact ⟨n, hn.trans hv⟩

private theorem pair_open (n r) : IsOpen ({layer n r, layer n none} : Set Space) := by
  constructor
  · intro m s h
    rcases h with h | h
    · rw [(layer.inj h).1]
      exact Or.inr rfl
    rw [(layer.inj h).1]
    exact Or.inr rfl
  simp

private theorem centre_open (n) : IsOpen ({layer n none} : Set Space) := by
  simpa only [insert_eq_of_mem (mem_singleton _)] using pair_open n none

/-- The tails form a countable basis at the limit, and each remaining point
has a least open neighbourhood. -/
theorem firstCountable : FirstCountableTopology Space := by
  constructor
  rintro (_ | ⟨n, r⟩)
  · have hb : (𝓝 tip).HasBasis (fun _ : ℕ ↦ True) tail := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨n, hn⟩ := contains_tail hu
        exact ⟨n, trivial, hn⟩
      rintro ⟨n, -, hn⟩
      exact mem_of_superset ((tail_open n).mem_nhds trivial) hn
    exact hb.isCountablyGenerated
  have hb : (𝓝 (layer n r)).HasBasis (fun _ : Unit ↦ True)
      (fun _ ↦ {layer n r, layer n none}) := by
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      exact ⟨(), trivial, insert_subset (hv hx) (singleton_subset_iff.mpr (hv (ho.1 n r hx)))⟩
    rintro ⟨_, -, hn⟩
    exact mem_of_superset ((pair_open n r).mem_nhds (Or.inl rfl)) hn
  exact hb.isCountablyGenerated

private theorem dense_centres : Dense (range fun n ↦ layer n none) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨(_ | ⟨n, r⟩), hx⟩
  · obtain ⟨n, hn⟩ := ho.2 hx
    exact ⟨layer n none, hn (Nat.le_refl n), mem_range_self n⟩
  exact ⟨layer n none, ho.1 n r hx, mem_range_self n⟩

/-- The countable set of centres is dense. -/
theorem separable : SeparableSpace Space := ⟨⟨_, countable_range _, dense_centres⟩⟩

/-- Every centre is isolated. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  refine dense_centres.mono ?_
  rintro _ ⟨n, rfl⟩
  exact centre_open n

private def row (n : ℕ) := range fun r : ℝ ↦ layer n (some r)

private theorem closed_subset_row (n : ℕ) {A : Set Space} (h : A ⊆ row n) : IsClosed A := by
  apply isOpen_compl_iff.mp
  constructor
  · intro m s _ ha
    obtain ⟨r, hr⟩ := h ha
    cases hr
  intro _
  refine ⟨n + 1, fun x hx ha ↦ ?_⟩
  obtain ⟨r, rfl⟩ := h ha
  exact n.not_succ_le_self hx

/-- The centres are open singletons, and all other singletons are closed. -/
theorem tHalf : THalfSpace Space := by
  rintro (_ | ⟨n, _ | r⟩)
  · exact Or.inr (isOpen_compl_iff.mp ⟨by simp, by simp⟩)
  · exact Or.inl (centre_open n)
  exact Or.inr (closed_subset_row n (singleton_subset_iff.mpr (mem_range_self r)))

/-- The half separation axiom implies the Kolmogorov axiom. -/
theorem t0 : T0Space Space := by
  have := tHalf.td
  exact t0Space_of_tdSpace

/-- Every neighbourhood of the limit contains an uncountable closed discrete set. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨S, hs, hl⟩ := h.out tip
  obtain ⟨n, hn⟩ := contains_tail hs
  have hr : row n ⊆ S := by
    rintro _ ⟨r, rfl⟩
    exact hn (Nat.le_refl n)
  have hd : IsDiscrete (row n) :=
    isDiscrete_iff_forall_mem_exists_isClosed.mpr fun B hb ↦
      ⟨B, closed_subset_row n hb, inter_eq_self_of_subset_left hb⟩
  have hc := (hl.of_isClosed_subset (closed_subset_row n Subset.rfl) hr).countable_of_isDiscrete hd
  have hi : Function.Injective (fun r : ℝ ↦ layer n (some r)) :=
    fun _ _ he ↦ Option.some.inj (layer.inj he).2
  exact not_countable_univ (α := ℝ)
    (Set.countable_of_injective_of_countable_image hi.injOn (hc.mono (image_subset_range _ _)))

private def piece (n : ℕ) : Option (Option ℝ) → Set Space
  | none => tail n
  | some r => {layer n r}

private theorem pieces_locallyFinite (n) : LocallyFinite (piece n) := by
  rintro (_ | ⟨m, r⟩)
  · refine ⟨tail (n + 1), (tail_open _).mem_nhds trivial, (finite_singleton none).subset ?_⟩
    rintro (_ | s) ⟨z, hz, ht⟩
    · exact rfl
    rw [show z = layer n s from hz] at ht
    exact (n.not_succ_le_self ht).elim
  refine ⟨{layer m r, layer m none}, (pair_open _ _).mem_nhds (Or.inl rfl),
    (((finite_singleton (some none)).insert (some r)).insert none).subset ?_⟩
  rintro (_ | s) ⟨z, hz, ht⟩
  · exact Or.inl rfl
  rw [show z = layer n s from hz] at ht
  rcases ht with h | h
  · exact Or.inr (Or.inl (congrArg some (layer.inj h).2))
  exact Or.inr (Or.inr (congrArg some (layer.inj h).2))

private theorem finite_union_nhds {U : Set Space} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ F ⊆ ⋃ n, range (piece n), F.Finite ∧ IsOpen (⋃₀ F) ∧ x ∈ ⋃₀ F ∧ ⋃₀ F ⊆ U := by
  cases x with
  | tip =>
    obtain ⟨n, hn⟩ := ho.2 hx
    refine ⟨{tail n}, singleton_subset_iff.mpr (mem_iUnion.mpr ⟨n, mem_range_self none⟩),
      finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨tail_open n, trivial, hn⟩
  | layer n r =>
    have hs (s) : ({layer n s} : Set Space) ∈ ⋃ k, range (piece k) :=
      mem_iUnion.mpr ⟨n, mem_range_self (some s)⟩
    refine ⟨{{layer n r}, {layer n none}},
      insert_subset (hs r) (singleton_subset_iff.mpr (hs none)),
      (finite_singleton _).insert _, ?_⟩
    rw [sUnion_insert, sUnion_singleton, singleton_union]
    exact ⟨pair_open n r, Or.inl rfl, insert_subset hx (singleton_subset_iff.mpr (ho.1 n r hx))⟩

private theorem pieces_kNetwork : IsKNetwork (⋃ n, range (piece n)) := by
  intro K hK U ho hKU
  choose F hf hfin hopen hx hsub using fun x : K ↦ finite_union_nhds ho (hKU x.property)
  have hc : K ⊆ ⋃ x : K, ⋃₀ F x := fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩
  obtain ⟨I, hi⟩ := hK.elim_finite_subcover _ hopen hc
  refine ⟨⋃ x ∈ (I : Set K), F x, iUnion₂_subset fun x _ ↦ hf x,
    I.finite_toSet.biUnion fun x _ ↦ hfin x, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, hix, hy'⟩ := mem_iUnion₂.mp (hi hy)
    obtain ⟨A, ha, hya⟩ := mem_sUnion.mp hy'
    exact mem_sUnion.mpr ⟨A, mem_iUnion₂.mpr ⟨x, hix, ha⟩, hya⟩
  exact sUnion_subset fun A ha ↦ by
    obtain ⟨x, _, hax⟩ := mem_iUnion₂.mp ha
    exact (subset_sUnion_of_mem hax).trans (hsub x)

/-- The tails and the singletons in the layers form a σ-locally finite k-network. -/
theorem sigmaLocallyFiniteKNetwork : SigmaLocallyFiniteKNetwork Space :=
  ⟨⟨fun n ↦ range (piece n), pieces_kNetwork, fun n ↦ (pieces_locallyFinite n).on_range⟩⟩

end TopologyByExample.ParticularPointLayers
