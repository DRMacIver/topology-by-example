/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Spaces.SparseTwin001
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.GDeltaProperties

/-!
# A compact interval carrying combs

Each point of the interval is the origin of its own copy of the comb.
Projection to the interval and retraction to a single comb together
distinguish any chosen point from all other points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IntervalWithCombs

open StalkDuplicate

private abbrev D := StalkDuplicate unitInterval univ CombSpace CombSpace.origin

private abbrev Index := (univ : Set unitInterval)

private noncomputable def incl (s : Index) : CombSpace → D := stalkEmb s

private theorem represents (z : D) :
    ∃ s : Index, ∃ y : CombSpace, incl s y = z := by
  rcases z with x | ⟨s, y⟩
  · exact ⟨⟨x, trivial⟩, _, stalkEmb_base _⟩
  · exact ⟨s, y.val, stalkEmb_of_ne s y.property⟩

private noncomputable def retr (s : Index) : D → CombSpace := by
  classical
  exact fun z ↦ if z ∈ range (incl s) then Function.invFun (incl s) z else CombSpace.origin

private theorem retr_incl (s : Index) (y : CombSpace) : retr s (incl s y) = y := by
  classical
  unfold retr
  rw [ite_eq_left (mem_range_self _)]
  exact Function.leftInverse_invFun (stalkEmb_injective s) y

private theorem retr_cont (s : Index) : Continuous (retr s) := by
  classical
  refine continuous_def.mpr fun U hu ↦ ?_
  by_cases h : CombSpace.origin ∈ U
  · have he : retr s ⁻¹' U = (incl s '' Uᶜ)ᶜ := by
      ext z
      by_cases hz : z ∈ range (incl s)
      · obtain ⟨y, rfl⟩ := hz
        rw [mem_preimage, retr_incl, mem_compl_iff,
          (show Function.Injective (incl s) from stalkEmb_injective s).mem_set_image]
        simp
      · exact iff_of_true (by simp [retr, hz, h]) fun hz' ↦ hz (image_subset_range _ _ hz')
    rw [he]
    have : T2Space D := StalkDuplicate.t2Space
    exact (hu.isClosed_compl.isCompact.image (show Continuous (incl s) from
      continuous_stalkEmb s)).isClosed.isOpen_compl
  · have he : retr s ⁻¹' U = incl s '' U := by
      refine Subset.antisymm (fun z hz ↦ ?_) ?_
      · by_cases hz' : z ∈ range (incl s)
        · obtain ⟨y, rfl⟩ := hz'
          rw [mem_preimage, retr_incl] at hz
          exact mem_image_of_mem _ hz
        · simp [retr, hz', h] at hz
      · rintro _ ⟨y, hy, rfl⟩
        rwa [mem_preimage, retr_incl]
    rw [he]
    exact isOpen_stalkEmb_image _ hu h

private theorem first : FirstCountableTopology D := by
  have : CompactSpace D := StalkDuplicate.compactSpace
  have : T2Space D := StalkDuplicate.t2Space
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  intro z
  obtain ⟨s, y, rfl⟩ := represents z
  have he : {incl s y} = (proj : D → unitInterval) ⁻¹' {s.val} ∩ retr s ⁻¹' {y} := by
    refine Subset.antisymm (singleton_subset_iff.mpr ⟨proj_stalkEmb s y, retr_incl s y⟩) ?_
    intro w hw
    obtain ⟨t, a, rfl⟩ := represents w
    have hts : t = s := Subtype.ext ((proj_stalkEmb t a).symm.trans hw.1)
    subst t
    exact congrArg (incl s) ((retr_incl s a).symm.trans hw.2)
  rw [he]
  exact ((gdeltaPoints_of_firstCountable _).preimage continuous_proj).inter
    ((gdeltaPoints_of_firstCountable _).preimage (retr_cont s))

private def base (x : unitInterval) : D := Sum.inl x

private theorem base_cont : Continuous base := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, ho, hu, hs⟩ := (StalkDuplicate.isOpen_iff _ |>.mp hW).2 x hx
  refine ⟨U, fun z hz ↦ ?_, ho, hu⟩
  by_cases he : z = x
  · exact he.symm ▸ hx
  · exact hs _ hz he (show base z ∈ proj ⁻¹' {z} from rfl)

private theorem path : PathPreconnectedSpace D := by
  have join (z : D) : Joined z (base 0) := by
    obtain ⟨s, y, rfl⟩ := represents z
    have h : Joined (incl s y) (incl s CombSpace.origin) :=
      (CombSpace.joined _ _).map (continuous_stalkEmb s)
    rw [show incl s CombSpace.origin = base s.val from stalkEmb_base s] at h
    exact h.trans ((UnitInterval.joined _ _).map base_cont)
  exact ⟨fun z w ↦ (join z).trans (join w).symm⟩

/-- TBE-OP-11681. The existential assertion holds in ZFC. -/
public theorem op11681 : FrontierMined.GeneralObstructionRowMUA11681 := by
  have : CompactSpace D := StalkDuplicate.compactSpace
  have : T2Space D := StalkDuplicate.t2Space
  refine ⟨D, inferInstance, inferInstance, StalkDuplicate.completelyNormalSpace, ?_, path,
    ?_, first, inferInstance⟩
  · intro h
    have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace (X := D)
    exact StalkDuplicate.not_ccc (not_countable_univ (α := unitInterval))
      CombSpace.origin_ne_top.symm (countableChainCondition_of_hereditarilyLindelofSpace (X := D))
  · intro h
    let s : Index := ⟨0, trivial⟩
    exact CombSpace.not_locallyConnectedSpace
      (IsQuotientMap.of_surjective_continuous
        (fun y ↦ ⟨incl s y, retr_incl s y⟩) (retr_cont s)).isCoinducing.locallyConnectedSpace

end TopologyByExample.OpenProblems.Resolved.IntervalWithCombs
