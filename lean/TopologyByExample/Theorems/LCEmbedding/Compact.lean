/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Topology
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Logic.Equiv.Sum
import Mathlib.Basic.Finite.Prod
import Mathlib.Data.Fintype.Pi

/-!
# Compact open stages

Each stage is a continuous image of the product of the finite symmetric groups on its
blocks. This supplies both local compactness and a countable compact exhaustion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Filter Topology

private abbrev Fiber (n i : ℕ) := {x : X // level n x = i}

private theorem finite_fiber (n i : ℕ) : Finite (Fiber n i) := by
  have h (x : Fiber n i) : x.val.1 ≤ i :=
    (le_max_right n x.val.1).trans_eq x.property
  let f (x : Fiber n i) : Fin (i+1) × Fin (i+1) :=
    (⟨x.val.1, Nat.lt_succ_of_le (h x)⟩, ⟨x.val.2.val,
      (x.val.2.isLt.trans_le (h x)).trans (Nat.lt_succ_self _)⟩)
  apply Finite.of_injective f
  rintro ⟨⟨a, x⟩, hx⟩ ⟨⟨b, y⟩, hy⟩ he
  have he₁ : a = b := congrArg (fun t ↦ t.1.val) he
  subst b
  have he₂ : x = y := Fin.ext (congrArg (fun t ↦ t.2.val) he)
  subst y
  rfl

/-- The initial segment cut off at any fixed height is finite. -/
theorem finite_initial (n : ℕ) : Set.Finite {x : X | x.1 ≤ n} := by
  have he : {x : X | x.1 ≤ n} = {x | level n x = n} := by
    ext x
    simp [level]
  rw [he]
  exact finite_fiber n n

private abbrev Blocks (n : ℕ) := ∀ i, Perm (Fiber n i)

private def assemble {n : ℕ} (p : Blocks n) : S :=
  ⟨(sigmaFiberEquiv (level n)).permCongr (sigmaCongrRight p), n,
    fun x ↦ (p (level n x) ⟨x, rfl⟩).property⟩

private theorem assemble_stable {n : ℕ} (p : Blocks n) : Stable n (assemble p).val :=
  fun x ↦ (p (level n x) ⟨x, rfl⟩).property

private theorem range_assemble (n : ℕ) : range (@assemble n) = stage n := by
  apply Subset.antisymm
  · rintro _ ⟨p, rfl⟩
    exact assemble_stable p
  intro p hp
  let q : Blocks n := fun i ↦ p.val.subtypePerm (fun x ↦ by
    rw [hp x])
  exact ⟨q, Subtype.ext <| Equiv.ext fun _ ↦ rfl⟩

private theorem agree {n m : ℕ} {p q : Blocks n}
    (he : ∀ i ≤ max n m, q i = p i) :
    (assemble p)⁻¹ * assemble q ∈ tail m := by
  intro x
  let t := (assemble p).val⁻¹ ((assemble q).val x)
  change t.1 = x.1 ∧ (x.1 ≤ m → t = x)
  by_cases hx : level n x ≤ max n m
  · have htx : t = x := by
      apply Perm.inv_eq_iff_eq.mpr
      change (q (level n x) ⟨x, rfl⟩).val = (p (level n x) ⟨x, rfl⟩).val
      rw [he _ hx]
    rw [htx]
    exact ⟨rfl, fun _ ↦ rfl⟩
  have h : level n t = level n x := by
    refine (assemble_stable p t).symm.trans ?_
    simpa [t] using assemble_stable q x
  unfold level at *
  exact ⟨by omega, fun h ↦ by omega⟩

theorem isCompact_stage (n : ℕ) : IsCompact (stage n) := by
  let _ : ∀ i, TopologicalSpace (Perm (Fiber n i)) := fun _ ↦ ⊥
  have hd : ∀ i, DiscreteTopology (Perm (Fiber n i)) := fun _ ↦ discreteTopology_bot _
  have hf (i : ℕ) : Finite (Perm (Fiber n i)) := by
    have := finite_fiber n i
    exact Finite.of_injective (fun e : Perm (Fiber n i) ↦ (e : _ → _))
      (fun _ _ h ↦ Equiv.ext (congrFun h))
  rw [← range_assemble]
  apply isCompact_range
  refine continuous_iff_continuousAt.mpr fun p V hV ↦ ?_
  obtain ⟨m, hm⟩ := tail_at hV
  have he : ∀ᶠ q in 𝓝 p, ∀ i ∈ Finset.range (max n m + 1), q i = p i :=
    (eventually_all_finset _).mpr fun i _ ↦
      (continuous_apply i).continuousAt.preimage_mem_nhds
        ((isOpen_discrete ({p i} : Set (Perm (Fiber n i)))).mem_nhds rfl)
  exact he.mono fun _ h ↦ hm _ (agree fun i hi ↦ h i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)))

instance : LocallyCompactSpace S :=
  (isCompact_stage 0).locallyCompactSpace_of_mem_nhds_of_group
    (mem_of_superset (tail_mem 0) (tail_le_stage 0))

instance : SigmaCompactSpace S := by
  refine ⟨stage, isCompact_stage, eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨n, hn⟩ := p.property
  exact mem_iUnion.mpr ⟨n, hn⟩

end TopologyByExample.LCEmbedding
