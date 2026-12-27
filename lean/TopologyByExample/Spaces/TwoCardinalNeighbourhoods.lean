/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofRemainders
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf neighbourhoods in the two-cardinal P-space

One can delete a whole row from a neighbourhood at the special point,
losing uncountably many points. This excludes all Lindelöf neighbourhoods
there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.OmegaOneOmegaTwoPSpace


private theorem other_isolated (x : OmegaOneOmegaTwoPSpace) (h : x ≠ pt) :
    IsOpen ({x} : Set OmegaOneOmegaTwoPSpace) :=
  isOpen_of_notMem_pt (fun he ↦ h (Eq.symm he))

private theorem rows {S : Set OmegaOneOmegaTwoPSpace} (hs : S ∈ 𝓝 pt) :
    ∃ U, IsOpen U ∧ pt ∈ U ∧ aleph 2 ≤ #↥(S \ U) := by
  obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hs
  obtain ⟨A, B, ha, hb, he⟩ := ho hp
  have h1 : #A < #AlephOneCarrier :=
    (le_aleph0_iff_set_countable.mpr ha).trans_lt (by rw [AlephOneCarrier, mk_out]; simp)
  have h2 : #B < #AlephTwoCarrier := hb.trans_lt (by
    rw [AlephTwoCarrier, mk_out]
    exact aleph_lt_aleph.mpr (by norm_num))
  obtain ⟨a, h⟩ : ∃ a : AlephOneCarrier, a ∉ A := by
    by_contra! h
    rw [eq_univ_of_forall h, mk_univ] at h1
    exact lt_irrefl _ h1
  let U : Set OmegaOneOmegaTwoPSpace := (range (pair a))ᶜ
  have hu : IsOpen U := by
    intro _
    refine ⟨{a}, ∅, countable_singleton a, by simp, fun x y hx _ hz ↦ ?_⟩
    obtain ⟨z, hxy⟩ := hz
    exact hx ((pair.inj hxy).1.symm)
  refine ⟨U, hu, ?_, ?_⟩
  · rintro ⟨_, h'⟩
    cases h'
  have : Infinite AlephTwoCarrier :=
    aleph0_le_mk_iff.mp (by rw [AlephTwoCarrier, mk_out]; exact aleph0_le_aleph _)
  let f : ↥(Bᶜ : Set AlephTwoCarrier) → ↥(S \ U) := fun b ↦
    ⟨pair a b, hv (he a b h b.property), fun hn ↦
    hn (mem_range_self _)⟩
  have hi : Function.Injective f := fun _ _ e ↦ Subtype.ext (pair.inj (congrArg Subtype.val e)).2
  simpa only [mk_compl_of_infinite B h2, AlephTwoCarrier, mk_out] using mk_le_of_injective hi

/-- The exceptional point is not isolated and every other point is isolated. -/
theorem almostDiscrete : AlmostDiscreteSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨pt, fun h ↦ ?_, other_isolated⟩
  obtain ⟨U, -, -, hk⟩ := rows (h.mem_nhds rfl)
  have hs : ({pt} \ U : Set OmegaOneOmegaTwoPSpace).Countable :=
    (countable_singleton pt).mono sdiff_subset
  exact (aleph0_lt_aleph.mpr (show 0 < (2 : Ordinal) by norm_num)).not_ge
    (hk.trans (le_aleph0_iff_set_countable.mpr hs))

/-- No neighbourhood of the special point has the Lindelöf property. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace OmegaOneOmegaTwoPSpace := by
  intro hl
  obtain ⟨S, hs, h⟩ := (locallyLindelof_iff_of_isolated_compl other_isolated).mp hl
  obtain ⟨U, ho, hp, hk⟩ := rows hs
  exact (aleph0_lt_aleph.mpr (show 0 < (2 : Ordinal) by norm_num)).not_ge
    (hk.trans (le_aleph0_iff_set_countable.mpr (h U ho hp)))

end TopologyByExample.OmegaOneOmegaTwoPSpace
