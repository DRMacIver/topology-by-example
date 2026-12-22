/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningRecognition
public import TopologyByExample.Theorems.CoarseningSequences
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Transfinite sequences and homeomorphisms of a cocountable coarsening

The coarsening of a metrizable space is pseudoradial and has the property α₁, and it
stays countable-dimensional. For a compact metrizable space with uncountably many points
the homeomorphisms fix the chosen point, and the compact-open topology is the one
obtained by restriction to the complement of that point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CocountableAt

universe u

variable {X : Type u} {p : Nonempty X → X} [TopologicalSpace X] [MetrizableSpace X]

/-- Uncountable closed sets contain a transfinite sequence converging to the chosen point. -/
theorem pseudo : RadialMore.Pseudo (CocountableAt X p) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ⟨?_, fun h hp ↦ ?_⟩⟩
  · exact ((RadialMore.pseudo_seq (X := X)).out _
      (ha.preimage (includeX p).continuous)).isOpen_compl
  rw [preimage_compl, compl_compl]
  by_contra hc
  have : Uncountable ↥(mk ⁻¹' A : Set X) := not_countable_iff.mp hc
  have hle : Cardinal.lift.{u} (Cardinal.mk OmegaOne) ≤
      Cardinal.lift.{0} (Cardinal.mk ↥(mk ⁻¹' A : Set X)) := by
    unfold OmegaOne
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.lift_aleph, Ordinal.lift_one,
      Cardinal.lift_uzero, Cardinal.aleph_one_le_iff]
    exact Cardinal.aleph0_lt_mk
  obtain ⟨e⟩ := Cardinal.lift_mk_le'.mp hle
  apply hp
  apply ha.mem (f := fun i ↦ mk (e i).val) (fun i ↦ (e i).property)
  apply tendsto_nhds.mpr
  intro U hu hU
  have he := (hu.2 h hU).preimage (Subtype.val_injective.comp e.injective)
  obtain ⟨a, h⟩ := OmegaOne.bddAbove_of_countable he
  exact (eventually_gt_atTop a).mono fun i hi ↦ by_contra fun hn ↦ hi.not_ge (h hn)

private theorem converges {x : X} {A : Set (CocountableAt X p)} (hc : A.Countable)
    (hi : A.Infinite) (h : Alpha.Converges (mk x) A) : Alpha.Converges x (mk ⁻¹' A) := by
  have := hc.to_subtype
  have := hi.to_subtype
  obtain ⟨_⟩ := nonempty_denumerable A
  let e := (Denumerable.eqv A).symm
  have he : Tendsto (fun n ↦ (e n).val) atTop (𝓝 (mk x)) := by
    rw [← Nat.cofinite_eq_atTop]
    intro U hu
    refine ((h U hu).preimage (Subtype.val_injective.comp e.injective).injOn).subset ?_
    exact fun n hn ↦ ⟨(e n).property, hn⟩
  have ht : Tendsto (fun n ↦ (e n).val.val) cofinite (𝓝 x) :=
    Nat.cofinite_eq_atTop ▸ seqContinuous_val he
  intro U hu
  refine (Set.Finite.image (fun n ↦ (e n).val.val) (ht hu)).subset fun y hy ↦ ?_
  have hs : (e (e.symm ⟨mk y, hy.1⟩)).val.val = y := by rw [e.apply_symm_apply]
  exact ⟨e.symm ⟨mk y, hy.1⟩, fun hm ↦ hy.2 (hs ▸ hm), hs⟩

/-- The coarsening has the property α₁, as it keeps the convergent sequences. -/
theorem alphaOne : Alpha.Space .one (CocountableAt X p) := by
  constructor
  intro x s hs _
  have hm : Injective (mk : X → CocountableAt X p) := (bijective p).injective
  have hr (S : Set (CocountableAt X p)) : mk '' (mk ⁻¹' S) = S :=
    image_preimage_eq _ (bijective p).surjective
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := (Alpha.firstCountable (X := X)).out x.val
    (fun n ↦ mk ⁻¹' s n) (fun n ↦ ⟨(hs n).1.preimage hm,
      .of_image mk (by rw [hr]; exact (hs n).2.1),
      converges (hs n).1 (hs n).2.1 (hs n).2.2⟩) (by simp)
  refine ⟨mk '' A, ?_, hc.image _, hi.image hm.injOn, fun U hu ↦ ?_, fun n ↦ ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    simpa using ha hy
  · refine ((ht _ ((includeX p).continuous.continuousAt.preimage_mem_nhds hu)).image mk).subset ?_
    rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
    exact ⟨y, ⟨hy, hn⟩, rfl⟩
  · refine ((hk n).image mk).subset fun y hy ↦ ⟨y.val, ⟨hy.1, fun h ↦ hy.2 ⟨_, h, rfl⟩⟩, rfl⟩

/-- Away from the chosen point the coarsening has the original topology. -/
theorem isOpenEmbedding_mk [a : Nonempty X] :
    IsOpenEmbedding (fun w : {x : X // x ≠ p a} ↦ (mk w.val : CocountableAt X p)) := by
  refine .of_continuous_injective_isOpenMap
    ((includeX p).continuous.comp continuous_subtypeVal)
    ((bijective p).injective.comp Subtype.val_injective) fun O ho ↦ ?_
  have ho' := (isOpen_ne (x := p a)).isOpenMap_subtypeVal O ho
  constructor
  · convert ho' using 1
    ext x
    exact ⟨fun ⟨w, hw, e⟩ ↦ ⟨w, hw, congrArg val e⟩, fun ⟨w, hw, e⟩ ↦ ⟨w, hw, congrArg mk e⟩⟩
  · rintro _ ⟨w, _, e⟩
    exact (w.property (congrArg val e)).elim

/-- The coarsening of a countable-dimensional metrizable space is countable-dimensional. -/
theorem countableDimensional [h : CountableDimensionalSpace X] :
    CountableDimensionalSpace (CocountableAt X p) := by
  rcases isEmpty_or_nonempty X with hX | a
  · have : IsEmpty (CocountableAt X p) := ⟨fun x ↦ hX.false x.val⟩
    exact ⟨fun _ ↦ ∅, Subsingleton.elim _ _, fun _ ↦ inferInstance⟩
  obtain ⟨A, hA, hz⟩ := h.out
  let j := fun w : {x : X // x ≠ p a} ↦ (mk w.val : CocountableAt X p)
  let B : ℕ → Set (CocountableAt X p) := fun n ↦
    n.casesOn {mk (p a)} fun n ↦ j '' (Subtype.val ⁻¹' A n)
  refine ⟨B, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x.val = p a
    · exact mem_iUnion.mpr ⟨0, congrArg mk hx⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm ▸ mem_univ x.val)
      exact mem_iUnion.mpr ⟨n + 1, ⟨x.val, hx⟩, hn, rfl⟩
  · cases n with
    | zero => exact (inferInstance : ZeroDimensionalSpace ({mk (p a)} : Set (CocountableAt X p)))
    | succ n =>
      have := hz n
      have he : IsEmbedding fun w : (Subtype.val ⁻¹' A n : Set {x : X // x ≠ p a}) ↦
          (⟨w.val.val, w.property⟩ : A n) :=
        (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal).codRestrict _ _
      have := zeroDimensionalSpace_of_isInducing he.isInducing
      exact (Homeomorph.zeroDimensionalSpace_iff
        (isOpenEmbedding_mk.isEmbedding.homeomorphImage (Subtype.val ⁻¹' A n))).mp this

section Group

variable [CompactSpace X] [a : Nonempty X]

attribute [local instance] compactOpenHomeoTopology

/-- Restrict a homeomorphism of the coarsening to the complement of the chosen point. -/
private def restrict [Uncountable X] (f : CocountableAt X p ≃ₜ CocountableAt X p) :
    {x : X // x ≠ p a} ≃ₜ {x : X // x ≠ p a} :=
  (restore f).subtype fun x ↦ by
    rw [not_iff_not]
    exact ⟨fun h ↦ h ▸ restore_point f,
      fun h ↦ (restore f).injective (h.trans (restore_point f).symm)⟩

private theorem mk_restrict [Uncountable X] (f : CocountableAt X p ≃ₜ CocountableAt X p)
    (w : {x : X // x ≠ p a}) : mk (restrict f w).val = f (mk w.val) := rfl

private theorem fix [Uncountable X] (f : CocountableAt X p ≃ₜ CocountableAt X p) :
    f (mk (p a)) = mk (p a) := congrArg mk (restore_point f)

private theorem isOpen_mapsTo {Y : Type*} [TopologicalSpace Y] {K U : Set Y}
    (hk : IsCompact K) (hu : IsOpen U) : IsOpen {f : Y ≃ₜ Y | MapsTo f K U} :=
  (ContinuousMap.isOpen_setOfPred_mapsTo hk hu).preimage
    (show Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) from
      continuous_induced_dom)

private theorem inducing_restrict [Uncountable X]
    [CompactOpenHomeoGroup {x : X // x ≠ p a}] : IsInducing (restrict (p := p)) := by
  let j := fun w : {x : X // x ≠ p a} ↦ (mk w.val : CocountableAt X p)
  have hj : IsOpenEmbedding j := isOpenEmbedding_mk
  have hc : Continuous (restrict (p := p)) := by
    rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
    intro K hk U hu
    convert isOpen_mapsTo (hk.image hj.continuous) (hj.isOpenMap U hu) using 1
    ext f
    constructor
    · rintro h _ ⟨w, hw, rfl⟩
      exact ⟨_, h hw, rfl⟩
    · intro h w hw
      obtain ⟨z, hz, e⟩ := h ⟨w, hw, rfl⟩
      exact hj.injective (a₁ := restrict f w) (a₂ := z) e.symm ▸ hz
  refine ⟨le_antisymm (continuous_iff_le_induced.mp hc) ?_⟩
  rw [← continuous_id_iff_le, continuous_induced_rng]
  let t := (compactOpenHomeoTopology {x : X // x ≠ p a}).induced (restrict (p := p))
  refine (@ContinuousMap.continuous_compactOpen (CocountableAt X p ≃ₜ CocountableAt X p)
    (CocountableAt X p) (CocountableAt X p) t _ _
    Homeomorph.toContinuousMap).mpr fun K hk U hu ↦ ?_
  have hr : @Continuous _ _ t _ (restrict (p := p)) := continuous_induced_dom
  have : UniqueSequentialLimitsSpace X := ⟨tendsto_nhds_unique⟩
  have hK : IsClosed (mk ⁻¹' K : Set X) := isClosed_of_isCompact hk
  by_cases ha : mk (p a) ∈ K
  · by_cases hm : mk (p a) ∈ U
    · let D := j ⁻¹' Uᶜ
      have hD : IsCompact D := by
        refine IsEmbedding.subtypeVal.isCompact_iff.mpr ?_
        convert hu.1.isClosed_compl.isCompact using 1
        ext x
        exact ⟨fun ⟨w, hw, e⟩ ↦ e ▸ hw, fun hx ↦ ⟨⟨x, fun e ↦ hx (e ▸ hm)⟩, hx, rfl⟩⟩
      have ho : IsOpen (j ⁻¹' K)ᶜ := (hK.preimage continuous_subtypeVal).isOpen_compl
      convert ((isOpen_mapsTo hD ho).preimage
        (CompactOpenHomeoGroup.continuous_symm (X := {x : X // x ≠ p a}))).preimage hr using 1
      ext f
      constructor
      · intro h w hw hn
        apply hw
        have ht : mk (restrict f ((restrict f).symm w)).val ∈ U := h hn
        rwa [Homeomorph.apply_symm_apply] at ht
      · intro h x hx
        by_contra hn
        by_cases hxa : x.val = p a
        · apply hn
          have : x = mk (p a) := congrArg mk hxa
          rw [this]
          exact (fix f).symm ▸ hm
        · refine h (x := restrict f ⟨x.val, hxa⟩) hn ?_
          rw [mem_preimage, Homeomorph.symm_apply_apply]
          exact hx
    · convert isOpen_empty (X := CocountableAt X p ≃ₜ CocountableAt X p) using 1
      ext f
      exact iff_of_false (fun h ↦ hm (fix f ▸ h ha)) id
  · have hC : IsCompact (j ⁻¹' K) := by
      refine IsEmbedding.subtypeVal.isCompact_iff.mpr ?_
      convert hK.isCompact using 1
      ext x
      exact ⟨fun ⟨w, hw, e⟩ ↦ e ▸ hw, fun hx ↦ ⟨⟨x, fun e ↦ ha (e ▸ hx)⟩, hx, rfl⟩⟩
    convert (isOpen_mapsTo hC (hu.preimage hj.continuous)).preimage hr using 1
    ext f
    constructor
    · exact fun h w hw ↦ h hw
    · exact fun h x hx ↦ h (x := ⟨x.val, fun e ↦ ha (e ▸ hx)⟩) hx

/-- The compact-open topology on the homeomorphisms of the coarsening is a group topology
when the original space is compact, metrizable and locally connected. -/
theorem compactOpen [Uncountable X] [LocallyConnectedSpace X] :
    CompactOpenHomeoGroup (CocountableAt X p) := by
  have ho : IsOpen {x : X | x ≠ p a} := isOpen_ne
  have : LocallyConnectedSpace {x : X // x ≠ p a} := ho.locallyConnectedSpace
  have : LocallyCompactSpace {x : X // x ≠ p a} := ho.locallyCompactSpace
  have : CompactOpenHomeoGroup {x : X // x ≠ p a} :=
    HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
  have hr := inducing_restrict (p := p)
  constructor
  · exact hr.continuous_iff.mpr
      (CompactOpenHomeoGroup.continuous_comp.comp (hr.continuous.prodMap hr.continuous))
  · exact hr.continuous_iff.mpr (CompactOpenHomeoGroup.continuous_symm.comp hr.continuous)

end Group

end TopologyByExample.CocountableAt
