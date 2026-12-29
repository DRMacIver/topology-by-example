/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LimitSlices
public import TopologyByExample.OpenProblems.Resolved.RankSpaces

/-!
# Closed pseudocharacter and linear Lindelöf degree

An open cover without a countable subcover forces the apex of the extension to
have uncountable closed pseudocharacter. We apply this to a linearly Lindelöf
space of countable pseudocharacter when the continuum is at least ℵ_ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LimitSlices

open QagtPartQ2 Space

variable {Y : Type} [TopologicalSpace Y] (C : Set (Set Y))

private theorem cover [T2Space (Space C)] (h : topClosedPseudocharacter (Space C) ≤ ℵ₀) :
    ∃ D ⊆ C, D.Countable ∧ ⋃₀ D = univ := by
  let S := {κ : Cardinal.{0} | ∃ V : Set (Set (Space C)),
    (∀ U ∈ V, IsOpen U ∧ apex ∈ U) ∧ (⋂ U ∈ V, closure U) = {apex} ∧ #V = κ}
  have hs : S.Nonempty := by
    let V : Set (Set (Space C)) := {U | IsOpen U ∧ apex ∈ U}
    refine ⟨#V, V, fun _ hu ↦ hu, ?_, rfl⟩
    ext x
    constructor
    · intro hx
      by_contra hn
      obtain ⟨U, W, hu, hw, ha, hx', hd⟩ := t2_separation (Ne.symm hn)
      obtain ⟨_, hy, hz⟩ := mem_closure_iff.mp (mem_iInter₂.mp hx U ⟨hu, ha⟩) W hw hx'
      exact disjoint_left.mp hd hz hy
    · rintro rfl
      exact mem_iInter₂.mpr fun _ hu ↦ subset_closure hu.2
  have le : sInf S ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small (apex : Space C)).trans h
  obtain ⟨V, hv, he, hc⟩ := csInf_mem hs
  let : Countable V := (le_aleph0_iff_set_countable.mp (hc.trans_le le)).to_subtype
  have aux (u : V) : ∃ D ⊆ C, D.Countable ∧
      ∀ y ∉ ⋃₀ D, ∀ᶠ n in atTop, row (some n) y ∈ u.val :=
    (hv u.val u.prop).1.2.2 (hv u.val u.prop).2
  choose D hd cd td using aux
  refine ⟨⋃ u, D u, iUnion_subset hd, countable_iUnion cd, eq_univ_of_forall fun y ↦ ?_⟩
  by_contra hy
  have ht : row none y ∈ ⋂ U ∈ V, closure U := by
    refine mem_iInter₂.mpr fun U hu ↦ mem_closure_iff.mpr fun W hw hw' ↦ ?_
    let u : V := ⟨U, hu⟩
    have nyt : y ∉ ⋃₀ D u := fun t ↦ hy (sUnion_mono (subset_iUnion D u) t)
    obtain ⟨n, hn, hn'⟩ := ((hw.2.1 y hw').and (td u y nyt)).exists
    exact ⟨row (some n) y, hn, hn'⟩
  rw [he] at ht
  cases ht

/-- Apply the extension to a linearly Lindelöf non-Lindelöf space. -/
theorem obstruction [T3Space Y] (hp : topPseudocharacter Y ≤ ℵ₀)
    (hl : LinearlyLindelofSpace Y) (hn : ¬LindelofSpace Y) :
    ¬ BellaHausdorffClosedPseudocharLeLinearLindelofPseudochar := by
  intro claim
  apply hn
  rw [← isLindelof_univ_iff, isLindelof_iff_countable_subcover]
  intro ι U ho hu
  let C := range U
  have hc : ⋃₀ C = univ := by
    rw [sUnion_range]
    exact univ_subset_iff.mp hu
  let : T2Space (Space C) := hausdorff C (forall_mem_range.mpr ho) hc
  obtain ⟨D, hd, cd, cov⟩ := cover C ((claim _ inferInstance).trans
    (max_le le_rfl ((mul_le_mul' (linear C hl) (pseudo C hp)).trans aleph0_mul_aleph0.le)))
  have ex (d : D) : ∃ i, U i = d.val := hd d.prop
  choose f hf using ex
  let : Countable D := cd.to_subtype
  refine ⟨range f, countable_range _, fun y _ ↦ ?_⟩
  obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (show y ∈ ⋃₀ D from cov.symm ▸ mem_univ y)
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨V, hv⟩ : D), by rw [hf]; exact hy⟩

/-- A negative answer to TBE-OP-2105 when the continuum is at least ℵ_ω. -/
theorem op2105 (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) :
    ¬ BellaHausdorffClosedPseudocharLeLinearLindelofPseudochar := by
  obtain ⟨Y, _, _, hp, hl, hn⟩ := GenericRank.op3410 h
  exact obstruction hp hl hn

end TopologyByExample.OpenProblems.Resolved.LimitSlices
