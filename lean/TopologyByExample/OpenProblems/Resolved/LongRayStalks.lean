/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Spaces.LongRay

/-!
# Long rays on an interval

Attach a long ray at every point of the unit interval. Every neighbourhood on the interval
contains all the rays based at sufficiently close distinct points. Thus no such neighbourhood
can be compact. Countable compactness follows by covering each ray by finitely many members
of a given countable cover and using compactness of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRayStalks

open FrontierMined StalkDuplicate

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {p : Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem fibre (x : X) :
    proj (p₀ := p) (S := univ) ⁻¹' {x} ⊆ range (stalkEmb (p₀ := p) ⟨x, mem_univ x⟩) := by
  rintro (z | ⟨s, y⟩) h
  · change z = x at h
    subst z
    exact ⟨p, stalkEmb_base _⟩
  · have e : s = ⟨x, mem_univ x⟩ := Subtype.ext h
    subst s
    exact ⟨y.val, stalkEmb_of_ne _ y.property⟩

private theorem countable_cover [CompactSpace X] [CountablyCompactSpace Y] :
    CountablyCompactSpace (StalkDuplicate X univ Y p) := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun W ho hcov ↦ ?_⟩
  have near (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∃ F : Finset ℕ, proj ⁻¹' U ⊆ ⋃ i ∈ F, W i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (Sum.inl x)))
    obtain ⟨U, hU, hx, hsub⟩ := (StalkDuplicate.isOpen_iff _ |>.mp (ho i)).2 x hi
    let s : (univ : Set X) := ⟨x, trivial⟩
    have hr : IsCountablyCompact (range (stalkEmb (p₀ := p) s)) := by
      rw [← image_univ]
      exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_stalkEmb s)
    obtain ⟨F, hF⟩ := hr.elim_finite_subcover ho (subset_univ _ |>.trans hcov)
    refine ⟨U, hU, hx, insert i F, fun z hz ↦ ?_⟩
    by_cases he : proj z = x
    · obtain ⟨j, hj, hjz⟩ := mem_iUnion₂.mp (hF (fibre x he))
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjz⟩
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hsub _ hz he rfl⟩
  choose U hu hx F hF using near
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨T.biUnion F, fun z _ ↦ ?_⟩
  obtain ⟨x, hxT, hxz⟩ := mem_iUnion₂.mp (hT (mem_univ (proj z)))
  obtain ⟨i, hi, hiz⟩ := mem_iUnion₂.mp (hF x hxz)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨x, hxT, hi⟩, hiz⟩

private def base (p : Y) (x : X) : StalkDuplicate X univ Y p := Sum.inl x

private theorem continuous_base :
    Continuous (base (X := X) p) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hxu, hsub⟩ := (StalkDuplicate.isOpen_iff _ |>.mp hW).2 x hx
  refine ⟨U, fun z hz ↦ ?_, hU, hxu⟩
  by_cases he : z = x
  · exact he.symm ▸ hx
  · exact hsub _ hz he (show Sum.inl z ∈ proj ⁻¹' {z} from rfl)

private theorem local_connected [T1Space X] [T1Space Y] [LocallyConnectedSpace X]
    [LocallyConnectedSpace Y] [PreconnectedSpace Y] :
    LocallyConnectedSpace (StalkDuplicate X univ Y p) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z W hw ↦ ?_
  obtain ⟨G, hGW, hG, hz⟩ := mem_nhds_iff.mp hw
  have ho := (StalkDuplicate.isOpen_iff _).mp hG
  rcases z with x | ⟨s, y⟩
  · obtain ⟨U, hU, hx, hsub⟩ := ho.2 x hz
    obtain ⟨A, hA, hao, hxa, hac⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      ‹LocallyConnectedSpace X› x U (hU.mem_nhds hx)
    let s : (univ : Set X) := ⟨x, trivial⟩
    have hp : p ∈ stalkEmb (p₀ := p) s ⁻¹' G := by rwa [mem_preimage, stalkEmb_base]
    obtain ⟨B, hB, hbo, hpb, hbc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      ‹LocallyConnectedSpace Y› p _ ((ho.1 s).mem_nhds hp)
    let N := baseNhd (p₀ := p) A s B
    have hxn : Sum.inl x ∈ N := Or.inr ⟨p, hpb, (stalkEmb_base s).symm⟩
    refine ⟨N, ?_, isOpen_baseNhd hao s hxa hbo, hxn, ⟨⟨_, hxn⟩, ?_⟩⟩
    · rintro w (⟨hw, he⟩ | ⟨b, hb, rfl⟩)
      · exact hGW (hsub _ (hA hw) he rfl)
      · exact hGW (hB hb)
    refine isPreconnected_of_forall (Sum.inl x) ?_
    rintro w (⟨hw, he⟩ | ⟨b, hb, rfl⟩)
    · let t : (univ : Set X) := ⟨proj w, trivial⟩
      have hc := hac.isPreconnected.image _ (continuous_base (p := p)).continuousOn
      have hd := isPreconnected_range (continuous_stalkEmb (p₀ := p) t)
      refine ⟨base p '' A ∪ range (stalkEmb (p₀ := p) t), union_subset ?_ ?_,
        Or.inl (mem_image_of_mem _ hxa), Or.inr (fibre _ rfl),
        hc.union (base p (proj w)) (mem_image_of_mem _ hw) ⟨p, stalkEmb_base t⟩ hd⟩
      · rintro a ha
        obtain ⟨v, hv, rfl⟩ := ha
        by_cases e : v = x
        · exact e.symm ▸ hxn
        · exact Or.inl ⟨hv, e⟩
      · rintro _ ⟨v, rfl⟩
        exact Or.inl (by rw [proj_stalkEmb]; exact ⟨hw, he⟩)
    · refine ⟨stalkEmb (p₀ := p) s '' B, ?_, ⟨p, hpb, stalkEmb_base s⟩,
        mem_image_of_mem _ hb, hbc.isPreconnected.image _ (continuous_stalkEmb s).continuousOn⟩
      rintro _ ⟨v, hv, rfl⟩
      exact Or.inr ⟨v, hv, rfl⟩
  · have hy : y.val ∈ stalkEmb (p₀ := p) s ⁻¹' G := by
      rwa [mem_preimage, stalkEmb_of_ne s y.property]
    obtain ⟨V, hv, hvo, hyv, hvc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      ‹LocallyConnectedSpace Y› y.val _
      (((ho.1 s).sdiff isClosed_singleton).mem_nhds ⟨hy, y.property⟩)
    refine ⟨stalkEmb (p₀ := p) s '' V, ?_, isOpen_stalkEmb_image s hvo
      (fun h ↦ (hv h).2 rfl), ⟨y.val, hyv, stalkEmb_of_ne s y.property⟩,
      hvc.image _ (continuous_stalkEmb s).continuousOn⟩
    rintro _ ⟨v, hv', rfl⟩
    exact hGW (hv hv').1

private theorem no_local [T1Space X] [Nontrivial X] [PreconnectedSpace X]
    (h : ¬ CompactSpace Y) :
    ¬ WeaklyLocallyCompactSpace (StalkDuplicate X univ Y p) := by
  intro hl
  let x := Classical.arbitrary X
  obtain ⟨K, hk, hn⟩ := hl.exists_compact_mem_nhds (base p x)
  obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨U, hu, hxu, hsub⟩ := (StalkDuplicate.isOpen_iff _ |>.mp hvo).2 x hx
  obtain ⟨z, hz, hne⟩ : ∃ z ∈ U, z ≠ x := by
    by_contra! he
    have heq : U = {x} := Subset.antisymm (fun z hz ↦ he z hz) (singleton_subset_iff.mpr hxu)
    have hall := IsClopen.eq_univ ⟨heq.symm ▸ isClosed_singleton, hu⟩ ⟨x, hxu⟩
    obtain ⟨z, hz⟩ := exists_ne x
    exact hz (he z (hall.symm ▸ mem_univ z))
  let s : (univ : Set X) := ⟨z, trivial⟩
  have hc := (isClosedEmbedding_stalkEmb (p₀ := p) s).isCompact_preimage hk
  apply h
  apply isCompact_univ_iff.mp
  refine hc.of_isClosed_subset isClosed_univ fun y _ ↦ hv (hsub _ hz hne ?_)
  exact proj_stalkEmb s y

private abbrev Rays := StalkDuplicate unitInterval univ LongRay ⊥

/-- TBE-OP-11660. The interval with long rays is locally connected. -/
public theorem op11660 : GeneralObstructionRowMUA11660 := by
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
  exact ⟨Rays, inferInstance, StalkDuplicate.completelyNormalSpace, local_connected,
    countable_cover, no_local LongRay.not_compactSpace⟩

/-- TBE-OP-11669. Each closed ray obstructs perfect normality. -/
public theorem op11669 : GeneralObstructionRowMUA11669 := by
  refine ⟨Rays, inferInstance, StalkDuplicate.completelyNormalSpace, fun h ↦ ?_,
    StalkDuplicate.preconnectedSpace, countable_cover, no_local LongRay.not_compactSpace⟩
  exact LongRay.not_perfectlyNormalSpace
    (isClosedEmbedding_stalkEmb (p₀ := (⊥ : LongRay)) (S := univ)
      ⟨(0 : unitInterval), trivial⟩).isInducing.perfectlyNormalSpace

end TopologyByExample.OpenProblems.Resolved.LongRayStalks
