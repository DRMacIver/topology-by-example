/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatteredDoubleInterval
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.CantorCopies

/-!
# Selections and covers on scattered doubles

The lower copy is dense and isolated. Subsequence convergence of
coordinates gives a limit in the upper copy, but Lindelöf neighbourhoods
at all upper points would force a compact Polish base to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScatteredDouble

variable {Y : Type*} [TopologicalSpace Y]

private theorem lower_open (y : Y) : IsOpen ({⟨y, false⟩} : Set (ScatteredDouble Y)) := by
  intro z hz
  exact (Bool.false_ne_true (congrArg upper (mem_singleton_iff.mp hz)).symm).elim

/-- Every dense set in the scattered double contains the lower copy,
so it is open. -/
theorem submaximal : SubmaximalSpace (ScatteredDouble Y) := by
  intro A ha y _
  refine ⟨univ, isOpen_univ, mem_univ y, fun z _ ↦ ?_⟩
  obtain ⟨p, hp, hm⟩ := ha.inter_open_nonempty _ (lower_open z) (singleton_nonempty _)
  exact (mem_singleton_iff.mp hp) ▸ hm

/-- For a sequentially compact base, selections in the lower copy
have a subsequence converging to an upper point. -/
theorem selective [SeqCompactSpace Y] :
    SelectivelySequentiallyPseudocompactSpace (ScatteredDouble Y) := by
  intro U ho hn
  have h (n : ℕ) : ∃ y : Y, ⟨y, false⟩ ∈ U n := by
    obtain ⟨⟨y, b⟩, hy⟩ := hn n
    cases b
    · exact ⟨y, hy⟩
    · obtain ⟨V, -, hx, hv⟩ := ho n y hy
      exact ⟨y, hv y hx⟩
  choose y hy using h
  obtain ⟨t, φ, hm, ht⟩ := SeqCompactSpace.tendsto_subseq y
  refine ⟨fun n ↦ ⟨y n, false⟩, hy, ⟨t, true⟩, φ, hm, tendsto_nhds.mpr fun V hv hx ↦ ?_⟩
  obtain ⟨W, hw, hx, hk⟩ := hv _ hx
  filter_upwards [ht.eventually (hw.mem_nhds hx)] with n hn
  exact hk _ hn

private theorem lower_covered [CompactSpace Y] (h : LocallyLindelofSpace (ScatteredDouble Y)) :
    ∃ L : Set (ScatteredDouble Y), IsLindelof L ∧ ∀ y, ⟨y, false⟩ ∈ L := by
  choose S hs hl using fun y : Y ↦ h.out ⟨y, true⟩
  choose U hu ho hx using fun y ↦ mem_nhds_iff.mp (hs y)
  choose V hv hy he using fun y ↦ ho y y (hx y)
  obtain ⟨D, hd⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩)
  refine ⟨_, D.finite_toSet.isLindelof_biUnion (fun y _ ↦ hl y), fun y ↦ ?_⟩
  obtain ⟨z, hz, hm⟩ := mem_iUnion₂.mp (hd (mem_univ y))
  exact mem_iUnion₂.mpr ⟨z, hz, hu z (he z y hm)⟩

/-- Local Lindelöfness of a scattered double forces a compact
Polish base to be countable. -/
theorem countable_of_locallyLindelof [CompactSpace Y] [PolishSpace Y]
    (h : LocallyLindelofSpace (ScatteredDouble Y)) : Countable Y := by
  obtain ⟨L, hl, he⟩ := lower_covered h
  let B := {p : ScatteredDouble Y | p.upper = true ∧ p.coord ∈ (univ : Set Y)}
  have hb : IsDiscrete B := by
    refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
      ⟨_, isClosed_upper (coord '' S), ?_⟩
    ext p
    constructor
    · rintro ⟨⟨hp, q, hq, hqp⟩, -⟩
      exact (ScatteredDouble.ext hqp ((hs hq).1.trans hp.symm)) ▸ hq
    · exact fun hp ↦ ⟨⟨(hs hp).1, mem_image_of_mem _ hp⟩, hs hp⟩
  let A := coord '' (L ∩ B)
  have hc : A.Countable :=
    ((hl.inter_right (isClosed_upper univ)).countable_of_isDiscrete
      (hb.mono inter_subset_right)).image coord
  have : PolishSpace (Aᶜ : Set Y) := hc.isGδ_compl.polishSpace
  have hm : CompactSetsCountable (Aᶜ : Set Y) := by
    intro K hk
    let C : Set Y := Subtype.val '' K
    have hclosed : IsClosed C := (hk.image continuous_subtypeVal).isClosed
    let S := L ∩ coord ⁻¹' C
    have hd : IsDiscrete S := by
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦ ?_
      rcases p with ⟨y, b⟩
      cases b
      · exact ⟨_, lower_open y, inter_eq_left.mpr (singleton_subset_iff.mpr hp)⟩
      · obtain ⟨z, -, hz⟩ := hp.2
        exact (z.property (hz.symm ▸ mem_image_of_mem coord
          (show (⟨y, true⟩ : ScatteredDouble Y) ∈ L ∩ B from
            ⟨hp.1, rfl, mem_univ _⟩))).elim
    have hu := (hl.inter_right (hclosed.preimage continuous_coord)).countable_of_isDiscrete hd
    refine ((hu.image coord).preimage Subtype.val_injective).mono fun y hy ↦ ?_
    exact ⟨⟨y.val, false⟩, ⟨he _, mem_image_of_mem _ hy⟩, rfl⟩
  have hw : Countable (Aᶜ : Set Y) :=
    by_contra fun hn ↦ (ContainsCantorSet.of_polish hn).not_compactSetsCountable hm
  exact countable_univ_iff.mp (union_compl_self A ▸ hc.union (countable_coe_iff.mp hw))

end TopologyByExample.ScatteredDouble

namespace TopologyByExample.ScatteredDoubleInterval

/-- The upper layer prevents local Lindelöfness in the scattered double
of the unit interval. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace ScatteredDoubleInterval := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  exact fun h ↦ not_countable (ScatteredDouble.countable_of_locallyLindelof h)

end TopologyByExample.ScatteredDoubleInterval
