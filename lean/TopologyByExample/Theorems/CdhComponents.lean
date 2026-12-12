/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.SeparatedActions
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import all TopologyByExample.Theorems.PolishSpacesSmallStrata

/-!
# Connected components in homogeneous countable dense homogeneous spaces

In a homogeneous space with a nontrivial connected component, one can choose
a countable dense set meeting no component exactly once. Countable dense
homogeneity then makes each component open. Matching dense sets repeated
across the components proves that
the components are themselves countable dense homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.PolishSpaces

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem component_image (h : X ≃ₜ X) (x : X) :
    h '' connectedComponent x = connectedComponent (h x) := by
  simpa [connectedComponentIn_univ] using h.image_connectedComponentIn (mem_univ x)

variable [SecondCountableTopology X] [CountableDenseHomogeneousSpace X]

variable [HomogeneousSpace X]

private theorem component_interior (ht : ¬TotallyDisconnectedSpace X) (x : X) :
    (interior (connectedComponent x)).Nonempty := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton] at ht
  obtain ⟨a,ha⟩ := not_forall.mp ht
  obtain ⟨u,hu,v,hv,huv⟩ := not_subsingleton_iff.mp ha
  have step (b : X) : ∃ c ∈ connectedComponent b, c ≠ b := by
    obtain ⟨h,hh⟩ := HomogeneousSpace.out u b
    refine ⟨h v,?_,fun eq ↦ huv (h.injective (hh.trans eq.symm))⟩
    rw [← hh,← component_image,← connectedComponent_eq hu]
    exact mem_image_of_mem _ hv
  choose f hf hne using step
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense X
  let E := D ∪ f '' D
  have paired (b : X) (hb : b ∈ E) : ∃ c ∈ E, c ∈ connectedComponent b ∧ c ≠ b := by
    rcases hb with hb | ⟨c,hc,rfl⟩
    · exact ⟨f b,Or.inr (mem_image_of_mem _ hb),hf b,hne b⟩
    exact ⟨c,Or.inl hc,connectedComponent_eq_iff_mem.mp (connectedComponent_eq (hf c)),
      (hne c).symm⟩
  by_contra h
  have hc := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp h)
  obtain ⟨B,hs,hB,hdB⟩ := hc.exists_countable_dense_subset
  obtain ⟨g,hg⟩ := CountableDenseHomogeneousSpace.out E (insert x B)
    (hd.union (hd.image f)) (hd'.mono subset_union_left)
    (hB.insert x) (hdB.mono (subset_insert _ _))
  obtain ⟨b,hb,rfl⟩ := (show x ∈ g '' E by rw [hg]; exact mem_insert _ _)
  obtain ⟨c,he,hc,hne⟩ := paired b hb
  have hm : g c ∈ insert (g b) B := hg ▸ mem_image_of_mem g he
  apply hs (hm.resolve_left fun h ↦ hne (g.injective h))
  rw [← component_image]
  exact mem_image_of_mem g hc

/-- In a homogeneous second-countable CDH space which is not totally disconnected,
all components are open. -/
theorem homogeneous_cdh_components_open (ht : ¬TotallyDisconnectedSpace X)
    (x : X) : IsOpen (connectedComponent x) := by
  obtain ⟨q,hq⟩ := component_interior ht x
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  obtain ⟨f,hf⟩ := HomogeneousSpace.out q y
  refine ⟨_,?_,f.isOpenMap _ isOpen_interior,q,hq,hf⟩
  apply (image_mono interior_subset).trans
  conv_lhs => rw [connectedComponent_eq (interior_subset hq),component_image,hf]
  rw [connectedComponent_eq hy]

omit [SecondCountableTopology X] [CountableDenseHomogeneousSpace X] in
private theorem component_equiv (x y : X) :
    Nonempty (connectedComponent x ≃ₜ connectedComponent y) := by
  obtain ⟨h,hh⟩ := HomogeneousSpace.out x y
  exact ⟨h.subtype fun z ↦ by
    rw [← hh,← component_image,h.injective.mem_set_image]⟩

/-- When all components are open in a second-countable homogeneous CDH space, each is CDH. -/
theorem cdh_component_of_open (ho : ∀ x : X, IsOpen (connectedComponent x)) (x : X) :
    CountableDenseHomogeneousSpace (connectedComponent x) := by
  classical
  let I := range (connectedComponent : X → Set X)
  obtain ⟨D,hD,hd⟩ := exists_countable_dense X
  have hc : I.Countable := by
    apply (hD.image connectedComponent).mono
    rintro _ ⟨a,rfl⟩
    obtain ⟨b,hb,hba⟩ := hd.exists_mem_open (ho a) ⟨a,mem_connectedComponent⟩
    exact ⟨b,hb,(connectedComponent_eq hba).symm⟩
  have := hc.to_subtype
  have he (i : I) : Nonempty (connectedComponent x ≃ₜ i.val) := by
    obtain ⟨y,hy⟩ := i.property
    rw [← hy]
    exact component_equiv x y
  let e := fun i ↦ Classical.choice (he i)
  let idx (a : X) : I := ⟨connectedComponent a,a,rfl⟩
  let lift (A : Set (connectedComponent x)) := ⋃ i : I, Subtype.val '' (e i '' A)
  have count {A : Set (connectedComponent x)} (ha : A.Countable) : (lift A).Countable :=
    countable_iUnion fun i ↦ (ha.image (e i)).image _
  have dense {A : Set (connectedComponent x)} (ha : Dense A) : Dense (lift A) := by
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨y,hy⟩
    let i := idx y
    have hn : ((Subtype.val : i.val → X) ⁻¹' U).Nonempty :=
      ⟨⟨y,mem_connectedComponent⟩,hy⟩
    have hdi := (e i).surjective.denseRange.dense_image (e i).continuous ha
    obtain ⟨a,ha,hU⟩ := hdi.exists_mem_open (hu.preimage continuous_subtypeVal) hn
    exact ⟨a.val,hU,mem_iUnion.mpr ⟨i,a,ha,rfl⟩⟩
  have trace (A : Set (connectedComponent x)) (i : I) (z : i.val) :
      z.val ∈ lift A ↔ z ∈ e i '' A := by
    have uniq (j : I) (w : j.val) : j = idx w.val := by
      apply Subtype.ext
      obtain ⟨a,ha⟩ := j.property
      exact ha.symm.trans (connectedComponent_eq (ha.symm ▸ w.property))
    constructor
    · intro hz
      obtain ⟨j,w,hw,he⟩ := mem_iUnion.mp hz
      have : j = i := (uniq j w).trans ((congrArg idx he).trans (uniq i z).symm)
      subst j
      exact (Subtype.ext he : w = z) ▸ hw
    exact fun hz ↦ mem_iUnion.mpr ⟨i,z,hz,rfl⟩
  constructor
  intro A B hA hdA hB hdB
  obtain ⟨f,hf⟩ := CountableDenseHomogeneousSpace.out (lift A) (lift B)
    (count hA) (dense hdA) (count hB) (dense hdB)
  let g : (idx x).val ≃ₜ (idx (f x)).val := f.subtype fun z ↦ by
    change z ∈ connectedComponent x ↔ f z ∈ connectedComponent (f x)
    rw [← component_image,f.injective.mem_set_image]
  let F := ((e (idx x)).trans g).trans (e (idx (f x))).symm
  refine ⟨F, ?_⟩
  suffices heq : ∀ a, g (e (idx x) a) ∈ e (idx (f x)) '' B ↔ a ∈ A by
    ext b
    obtain ⟨a,rfl⟩ := F.surjective b
    rw [F.injective.mem_set_image, ← heq, ← (e _).preimage_symm]
    rfl
  intro a
  rw [← trace,← hf]
  change f (e (idx x) a).val ∈ _ ↔ _
  rw [f.injective.mem_set_image,trace,(e _).injective.mem_set_image]

open CdhLocallyCompact

omit [HomogeneousSpace X] in
/-- Every nontrivial connected component of a second-countable CDH space is clopen,
homogeneous and CDH. -/
theorem nontrivial_component_cdh (x : X) (hn : ¬ (connectedComponent x).Subsingleton) :
    IsClopen (connectedComponent x) ∧ HomogeneousSpace (connectedComponent x) ∧
      CountableDenseHomogeneousSpace (connectedComponent x) := by
  obtain ⟨ho,hh,hc⟩ := (CdhOrbits.decomposition X).2 x
  let y : orbit x := ⟨x,mem_orbit_self x⟩
  have he : Subtype.val '' connectedComponent y = connectedComponent x := by
    rw [← connectedComponentIn_eq_image (mem_orbit_self x)]
    exact Subset.antisymm
      (isPreconnected_connectedComponentIn.subset_connectedComponent
        (mem_connectedComponentIn (mem_orbit_self x)))
      (isPreconnected_connectedComponent.subset_connectedComponentIn mem_connectedComponent
        (ho.connectedComponent_subset (mem_orbit_self x)))
  have ht : ¬TotallyDisconnectedSpace (orbit x) := by
    intro h
    exact hn (he ▸ (totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mp h y).image _)
  have hop := homogeneous_cdh_components_open ht
  have hom : HomogeneousSpace (connectedComponent y) := by
    constructor
    intro a b
    obtain ⟨f,hf⟩ := HomogeneousSpace.out a.val b.val
    have heq : f '' connectedComponent y = connectedComponent y := by
      conv_lhs => rw [connectedComponent_eq a.property,component_image,hf]
      exact (connectedComponent_eq b.property).symm
    exact ⟨f.subtype fun z ↦ (f.injective.mem_set_image (s := connectedComponent y)).symm.trans
      (by rw [heq]),Subtype.ext hf⟩
  refine ⟨⟨isClosed_connectedComponent,he ▸ ho.isOpen.isOpenMap_subtypeVal _ (hop y)⟩,?_⟩
  rw [← he]
  let e := IsEmbedding.subtypeVal.homeomorphImage (connectedComponent y)
  exact ⟨(Homeomorph.homogeneousSpace_iff e).mp hom,
    (Homeomorph.countableDenseHomogeneousSpace_iff e).mp (cdh_component_of_open hop y)⟩

variable [T2Space X] [LocallyCompactSpace X]

private theorem good_component (ho : ∀ x : X, IsOpen (connectedComponent x)) (x : X) :
    BihomogeneousSpace (connectedComponent x) := by
  have := cdh_component_of_open ho x
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : LocallyCompactSpace (connectedComponent x) :=
    isClosed_connectedComponent.locallyCompactSpace
  have : IsCompletelyMetrizableSpace (connectedComponent x) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact connected_locallyCompact_polish_cdh_bihomogeneous

/-- Homogeneity implies bihomogeneity among second-countable locally compact Hausdorff
countable dense homogeneous spaces. -/
theorem homogeneous_cdh_bihomogeneous : BihomogeneousSpace X := by
  by_cases ht : TotallyDisconnectedSpace X
  · have : StronglyTwoHomogeneousSpace X := stronglyTwoHomogeneous_of_totallySeparated
    exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  have ho := homogeneous_cdh_components_open ht
  constructor
  intro x y
  have hc : IsClopen (connectedComponent x) := ⟨isClosed_connectedComponent,ho x⟩
  by_cases hy : y ∈ connectedComponent x
  · have := good_component ho x
    obtain ⟨f,hfx,hfy⟩ := BihomogeneousSpace.out (⟨x,mem_connectedComponent⟩ : connectedComponent x)
      ⟨y,hy⟩
    exact ⟨extendClopenHomeomorph hc f,by simp [extendClopenHomeomorph, mem_connectedComponent,hfx],
      by simp [extendClopenHomeomorph, hy,hfy]⟩
  obtain ⟨f,hf⟩ := HomogeneousSpace.out x y
  have hd (z) (hz : z ∈ connectedComponent x) : f z ∉ connectedComponent x := by
    have hm : f z ∈ connectedComponent y := by
      rw [← hf,← component_image]
      exact mem_image_of_mem _ hz
    exact disjoint_left.mp (connectedComponent_disjoint (mt connectedComponent_eq_iff_mem.mp hy)) hm
  refine ⟨clopenSwap f _ hc hd,(clopenSwap_apply_of_mem _ _ _ _ mem_connectedComponent).trans hf,?_⟩
  have hfy : f.symm y = x := f.symm_apply_eq.mpr hf.symm
  simp [clopenSwap,hy,hfy,mem_connectedComponent]

end TopologyByExample.PolishSpaces
