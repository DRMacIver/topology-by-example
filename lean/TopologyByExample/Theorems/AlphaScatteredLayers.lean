/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankTrace

/-!
# Counting sets along a weakly σ-discrete decomposition

For induction the nonisolated points in each closed initial segment
lie in the previous one. The sets to be counted can be traces on an
arbitrary family of subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [WeaklySigmaDiscreteSpace X]

/-- Count each member of a family by counting its traces on successive
closed initial segments. -/
theorem countable_traces (P : Set X → Prop)
    (step : ∀ S, IsClosed S → (∀ V, P V → (cbDerivedSet S ∩ V).Countable) →
      ∀ V, P V → (S ∩ V).Countable) : ∀ V, P V → V.Countable := by
  obtain ⟨D, hd, hf, he⟩ := out (X := X)
  let F (n : ℕ) := ⋃ i < n, D i
  have lower (n : ℕ) : cbDerivedSet (F (n + 1)) ⊆ F n := by
    intro x hx
    by_contra hn
    have eq : F (n + 1) = F n ∪ D n := biUnion_lt_succ _ _
    have hxd : x ∈ D n := (eq.subset hx.1).resolve_left hn
    obtain ⟨U, hu, hxU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) x hxd
    obtain ⟨y, ⟨hyU, hyF⟩, hy, hne⟩ := mem_closure_iff.mp hx.2 _
      (hu.inter (hf n).isOpen_compl) ⟨(hxU.symm.subset (mem_singleton x)).1, hn⟩
    exact hne (hxU.subset ⟨hyU, (eq.subset hy).resolve_left hyF⟩)
  have hc (n : ℕ) : ∀ V, P V → (F n ∩ V).Countable := by
    induction n with
    | zero => simp [F]
    | succ n ih => exact step _ (hf _) fun V hv ↦
        (ih V hv).mono (inter_subset_inter (lower n) Subset.rfl)
  intro V hv
  refine (countable_iUnion fun n ↦ hc n V hv).mono fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨i + 1, mem_iUnion₂.mpr ⟨i, Nat.lt_succ_self i, hi⟩, hx⟩

/-- The version counting the whole space. -/
theorem countable_of_derivative
    (step : ∀ S : Set X, IsClosed S → (cbDerivedSet S).Countable → S.Countable) :
    Countable X := by
  apply countable_univ_iff.mp
  refine countable_traces (· = univ) ?_ univ rfl
  rintro S hs hd _ rfl
  rw [inter_univ]
  apply step _ hs
  simpa only [inter_univ] using hd _ rfl

omit [WeaklySigmaDiscreteSpace X] in
/-- Nonisolated points of a subspace with countable derivative. -/
theorem countable_nonisolated {S : Set X} (hs : (cbDerivedSet S).Countable) :
    {y : S | ¬IsOpen ({y} : Set S)}.Countable := by
  have hp : ((Subtype.val : S → X) ⁻¹' cbDerivedSet S).Countable :=
    hs.preimage Subtype.val_injective
  refine hp.mono fun y hy ↦ ?_
  change y.val ∈ cbDerivedSet S
  refine ⟨y.property, ?_⟩
  by_contra hn
  have he : ({y} : Set S) = Subtype.val ⁻¹' (closure (S \ {y.val}))ᶜ := by
    ext z
    constructor
    · rintro rfl
      exact hn
    intro hz
    exact Subtype.ext (by_contra fun h ↦ hz (subset_closure ⟨z.property, h⟩))
  apply hy
  rw [he]
  exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal

end TopologyByExample.WeaklySigmaDiscreteSpace
