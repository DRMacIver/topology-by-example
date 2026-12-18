/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.TinyBundle063
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.SparseTwin042

/-!
# Connected components in compact spaces with an abelian homeomorphism group

Each orbit meets at most two components. Indeed, a swap between clopen
neighbourhoods of two orbit points cannot fix a third point of that orbit.
Finitely many orbits thus give a finite clopen decomposition. An infinite
component is invariant, since moving it away would force every homeomorphism
supported on it to act trivially and leave at most one point per orbit in it.

Select a nonmetrizable component preserving separability status. In the other
direction, add two isolated points. Their interchange permits a fixed-point-free
map and their permutation group is abelian.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AbelianProfileComponents

open HomeoGroups CdhLocallyCompact HomeomorphismProfiles ClopenTranslationSwap

variable {X : Type} [TopologicalSpace X]

private theorem cut [T2Space X] [CompactSpace X] {x y : X}
    (hy : y ∉ connectedComponent x) : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∉ U := by
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at hy
  obtain ⟨U, hu⟩ := not_forall.mp hy
  exact ⟨U, U.property.1, U.property.2, hu⟩

private theorem two_components [T2Space X] [CompactSpace X] [AbelianHomeomorphismGroup X]
    (x : X) : ∃ y : X, ∀ g : X ≃ₜ X, g x ∈ connectedComponent x ∨
      g x ∈ connectedComponent y := by
  by_cases h : ∀ f : X ≃ₜ X, f x ∈ connectedComponent x
  · exact ⟨x, fun g ↦ .inl (h g)⟩
  obtain ⟨f, hf⟩ := not_forall.mp h
  refine ⟨f x, fun g ↦ ?_⟩
  by_contra! hg
  obtain ⟨U, hu, hx, hfU⟩ := cut hf
  obtain ⟨V, hv, hxV, hgV⟩ := cut hg.1
  obtain ⟨W, hw, hfW, hgW⟩ := cut hg.2
  let A := (U ∩ V) ∩ f ⁻¹' (Uᶜ ∩ W)
  have ha : IsClopen A := (hu.inter hv).inter ((hu.compl.inter hw).preimage f.continuous)
  have hxd : x ∈ A := ⟨⟨hx, hxV⟩, hfU, hfW⟩
  have hd : ∀ z ∈ A, f z ∉ A := fun _ hz h ↦ hz.2.1 h.1.1
  have he : g (clopenSwap f A ha hd x) = clopenSwap f A ha hd (g x) :=
    DFunLike.congr_fun (AbelianHomeomorphismGroup.out _ g) x
  rw [clopenSwap_apply_of_mem f A ha hd hxd,
    clopenSwap_apply_of_not_mem f A ha hd (fun h ↦ hgV h.1.2)
      (fun h ↦ hgW (by simpa using (show f (f.symm (g x)) ∈ W from h.2.2)))] at he
  exact hfU ((g.injective he).symm ▸ hx)

private theorem component_clopen [T2Space X] [CompactSpace X] [AbelianHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] (p : X) : IsClopen (connectedComponent p) := by
  obtain ⟨S, hs, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  choose y hy using two_components (X := X)
  have hf : (range (connectedComponent : X → Set X)).Finite := by
    refine ((hs.union (hs.image y)).image connectedComponent).subset ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨z, hz, g, rfl⟩ := hcov x
    rcases hy z g with h | h
    · exact ⟨z, .inl hz, connectedComponent_eq h⟩
    · exact ⟨y z, .inr (mem_image_of_mem _ hz), connectedComponent_eq h⟩
  have he : (connectedComponent p)ᶜ =
      ⋃ C ∈ (range connectedComponent \ {connectedComponent p}), C := by
    ext x
    constructor
    · intro hx
      exact mem_iUnion₂.mpr ⟨connectedComponent x,
        ⟨mem_range_self _, fun h ↦ hx (connectedComponent_eq_iff_mem.mp h)⟩,
        mem_connectedComponent⟩
    · intro hx hp
      obtain ⟨C, ⟨⟨y, rfl⟩, hn⟩, h⟩ := mem_iUnion₂.mp hx
      exact hn ((connectedComponent_eq h).trans (connectedComponent_eq hp).symm)
  refine ⟨isClosed_connectedComponent, isClosed_compl_iff.mp ?_⟩
  rw [he]
  apply hf.sdiff.isClosed_biUnion
  rintro _ ⟨⟨x, rfl⟩, _⟩
  exact isClosed_connectedComponent

private theorem preserves {p : X} (f : X ≃ₜ X) (h : f p ∈ connectedComponent p) (z : X) :
    z ∈ connectedComponent p ↔ f z ∈ connectedComponent p := by
  constructor
  · intro hz
    rw [connectedComponent_eq h]
    exact f.continuous.mapsTo_connectedComponent p hz
  · intro hz
    rw [connectedComponent_eq h] at hz
    simpa using f.symm.continuous.mapsTo_connectedComponent (f p) hz

private theorem invariant [T2Space X] [CompactSpace X] [AbelianHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] {p : X} (hm : ¬ MetrizableSpace (connectedComponent p))
    (g : X ≃ₜ X) (z : X) : z ∈ connectedComponent p ↔ g z ∈ connectedComponent p := by
  classical
  apply preserves
  by_contra hg
  let C := connectedComponent p
  have hc : IsClopen C := component_clopen p
  have mov (a : X) (ha : a ∈ C) (f : X ≃ₜ X) (hb : f a ∈ C) : f a = a := by
    have hinv (x : X) : x ∈ C ↔ f x ∈ C := by
      have he : C = connectedComponent a := connectedComponent_eq ha
      rw [he] at hb ⊢
      exact preserves f hb x
    let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
      (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
      (isOpenMap_sum.mpr ⟨hc.isOpen.isOpenMap_subtypeVal,
        hc.compl.isOpen.isOpenMap_subtypeVal⟩)
    let m := (f.subtype hinv).sumCongr (Homeomorph.refl ↥(Cᶜ))
    let k := (e.symm.trans m).trans e
    have hk : k a = f a := by
      change e (m (e.symm (e (Sum.inl ⟨a, ha⟩)))) = _
      rw [e.symm_apply_apply]
      rfl
    have hn : g a ∉ C := by
      intro h
      exact hg ((hc.preimage g.continuous).connectedComponent_subset h
        (connectedComponent_eq_iff_mem.mp (connectedComponent_eq ha)))
    have hk' : k (g a) = g a := by
      change e (m (e.symm (e (Sum.inr ⟨g a, hn⟩)))) = _
      rw [e.symm_apply_apply]
      rfl
    have h : g (k a) = k (g a) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k g) a
    rw [hk, hk'] at h
    exact g.injective h
  obtain ⟨S, hs, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have aux (x : X) : (C ∩ orbit x).Subsingleton := by
    rintro a ⟨ha, f, rfl⟩ b ⟨hb, h, rfl⟩
    simpa using (mov (f x) ha (f.symm.trans h) (by simpa using hb)).symm
  have hfin : C.Finite := by
    refine (hs.biUnion (fun x _ ↦ (aux x).finite)).subset ?_
    intro a ha
    obtain ⟨x, hx, g, rfl⟩ := hcov a
    exact mem_iUnion₂.mpr ⟨x, hx, ha, g, rfl⟩
  have : Finite (connectedComponent p) := hfin.to_subtype
  exact hm inferInstance

private theorem cdh_iff [T2Space X] [TorsionHomeomorphismGroup X]
    (hd : ¬ DiscreteTopology X) :
    CountableDenseHomogeneousSpace X ↔ ¬ SeparableSpace X := by
  constructor
  · intro hc hs
    exact hd separable_t1_cdh_torsion_discrete
  · intro hs
    exact ⟨fun D _ hc hd _ _ ↦ (hs ⟨⟨D, hc, hd⟩⟩).elim⟩

private theorem choose_component [T2Space X] [CompactSpace X] [AbelianHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] (hm : ¬ MetrizableSpace X) :
    ∃ p : X, ¬ MetrizableSpace (connectedComponent p) ∧
      (SeparableSpace (connectedComponent p) ↔ SeparableSpace X) := by
  classical
  have ho := component_clopen (X := X)
  have hk (x : X) : CompactSpace (connectedComponent x) :=
    isCompact_iff_compactSpace.mp (ho x).isClosed.isCompact
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover connectedComponent (fun x ↦ (ho x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_connectedComponent⟩)
  have he : ⋃ x : t, connectedComponent x.val = univ := by
    rw [eq_univ_iff_forall]
    intro x
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hx⟩
  by_cases hs : SeparableSpace X
  · have hn : ¬ ∀ p : X, MetrizableSpace (connectedComponent p) := by
      intro h
      have hi (x : t) : SecondCountableTopology (connectedComponent x.val) := by
        have := h x
        have := hk x
        infer_instance
      have := secondCountableTopology_of_countable_cover (U := fun x : t ↦ connectedComponent x.val)
        (fun x ↦ (ho x).isOpen) he
      exact hm (metrizableSpace_of_t3_secondCountable X)
    obtain ⟨p, hp⟩ := not_forall.mp hn
    exact ⟨p, hp, iff_of_true (ho p).isOpen.isOpenEmbedding_subtypeVal.separableSpace hs⟩
  · have hn : ¬ ∀ p : X, SeparableSpace (connectedComponent p) := by
      intro h
      apply hs
      rw [← isSeparable_univ_iff, ← he]
      exact IsSeparable.iUnion fun x ↦ IsSeparable.of_subtype _
    obtain ⟨p, hp⟩ := not_forall.mp hn
    refine ⟨p, fun _ ↦ hp ?_, iff_of_false hp hs⟩
    have := hk p
    infer_instance

private theorem extract [T2Space X] [CompactSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] (hm : ¬ MetrizableSpace X)
    (hf : ¬ HomeomorphismFixedPointProperty X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CompactSpace Y ∧ PreconnectedSpace Y ∧
      ¬ MetrizableSpace Y ∧ AbelianHomeomorphismGroup Y ∧ TorsionHomeomorphismGroup Y ∧
      FinitelyManyOrbitsSpace Y ∧ ¬ OpenOrbitsSpace Y ∧ ¬ HomeomorphismFixedPointProperty Y ∧
      (CountableDenseHomogeneousSpace Y ↔ CountableDenseHomogeneousSpace X) := by
  classical
  obtain ⟨p, hp, hsep⟩ := choose_component hm
  let C := connectedComponent p
  have ho : IsClopen C := component_clopen p
  have hc : CompactSpace C := isCompact_iff_compactSpace.mp ho.isClosed.isCompact
  have hpc : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponent
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨ho.isOpen.isOpenMap_subtypeVal,
      ho.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr inferInstance
  have ht : TorsionHomeomorphismGroup C :=
    (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1
  have : AbelianHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.abelianHomeomorphismGroup_iff e).mpr inferInstance
  have ha : AbelianHomeomorphismGroup C := (sum_abelian_reflects (X := C) (Y := ↥(Cᶜ))).1
  refine ⟨C, inferInstance, inferInstance, hc, hpc, hp, ha, ht, ?_, ?_, ?_, ?_⟩
  · obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
      (inferInstance : FinitelyManyOrbitsSpace X)
    refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
      ⟨Subtype.val ⁻¹' S, hS.preimage Subtype.val_injective.injOn, ?_⟩
    rintro ⟨y, hy⟩
    obtain ⟨z, hz, g, rfl⟩ := hcov y
    exact ⟨⟨z, (invariant hp g z).mpr hy⟩, hz, g.subtype (invariant hp g), rfl⟩
  · intro _
    have : HomogeneousSpace C := openOrbits_connected_homogeneous
    have : Finite C := compact_t2_homogeneous_abelian_finite
    exact hp inferInstance
  · intro _
    apply hf
    refine ⟨fun g ↦ ?_⟩
    obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (g.subtype (invariant hp g))
    exact ⟨x, congrArg Subtype.val hx⟩
  · rw [cdh_iff (X := C) (fun _ ↦ hp inferInstance),
      cdh_iff (X := X) (fun _ ↦ hm inferInstance)]
    exact hsep.not

private theorem adjoin [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hm : ¬ MetrizableSpace X) (ho : ¬ OpenOrbitsSpace X)
    (hf : ¬ HomeomorphismFixedPointProperty X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CompactSpace Y ∧ ¬ PreconnectedSpace Y ∧
      ¬ MetrizableSpace Y ∧ AbelianHomeomorphismGroup Y ∧ TorsionHomeomorphismGroup Y ∧
      FinitelyManyOrbitsSpace Y ∧ ¬ OpenOrbitsSpace Y ∧ ¬ HomeomorphismFixedPointProperty Y ∧
      (CountableDenseHomogeneousSpace Y ↔ CountableDenseHomogeneousSpace X) := by
  have : Infinite X := ⟨fun _ ↦ hm inferInstance⟩
  have hi : ¬ HasIsolatedPoint X := by
    rintro ⟨⟨x, hx⟩⟩
    have hc : IsClopen ({x} : Set X) := ⟨isClosed_singleton, hx⟩
    rcases preconnectedSpace_iff_clopen.mp ‹PreconnectedSpace X› _ hc with h | h
    · exact (singleton_nonempty x).ne_empty h
    · exact infinite_univ (h ▸ finite_singleton x)
  have hab := bool_abelian
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Bool := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : FinitelyManyOrbitsSpace Bool := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := Bool) hi
  have ht := sum_torsion_of_inv hinv
  have hm' : ¬ MetrizableSpace (X ⊕ Bool) := fun h ↦ hm (metrizableSpace_sum_iff.mp h).1
  refine ⟨X ⊕ Bool, inferInstance, inferInstance, inferInstance, not_preconnectedSpace_sum, hm',
    sum_abelian_of_inv hinv, ht, sum_finitelyManyOrbits,
    fun _ ↦ ho (sum_openOrbits_reflects_of_inv hinv).1,
    sum_not_hfpp_of_both hf (fun _ ↦ not_subsingleton Bool discrete_hfpp_subsingleton), ?_⟩
  rw [cdh_iff (X := X ⊕ Bool) (fun _ ↦ hm' inferInstance),
    cdh_iff (X := X) (fun _ ↦ hm inferInstance), separableSpace_sum_iff]
  exact (and_iff_left (inferInstance : SeparableSpace Bool)).not

/-- The connected and disconnected witnesses in TBE-OP-6079 and TBE-OP-6078 are equivalent. -/
public theorem op6079_iff_op6078 :
    HomeomorphismProfile00011100001000001111000 ↔
      HomeomorphismProfile00011100001000001110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, ho, hf, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, hcd⟩ := adjoin hm ho hf
    exact ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, mt hcd.mp hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, hf, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, hcd⟩ := extract hm hf
    exact ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, mt hcd.mp hd⟩

assert_standard_axioms op6079_iff_op6078

/-- The connected and disconnected witnesses in TBE-OP-6081 and TBE-OP-6080 are equivalent. -/
public theorem op6081_iff_op6080 :
    HomeomorphismProfile00011100001000101111000 ↔
      HomeomorphismProfile00011100001000101110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, ho, hf, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, hcd⟩ := adjoin hm ho hf
    exact ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, hcd.mpr hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, hf, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, hcd⟩ := extract hm hf
    exact ⟨Y, t, ht, hc, hp, hmet, ha, htor, hfin, hop, hfp, hcd.mpr hd⟩

assert_standard_axioms op6081_iff_op6080

end TopologyByExample.OpenProblems.Solutions.AbelianProfileComponents
