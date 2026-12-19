/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.LiphamGeneral
public import TopologyByExample.Spaces.DoubledBaireMillerSet
public import TopologyByExample.Spaces.CantorTreeBiconnected
public import TopologyByExample.Theorems.SharpBouquet
public import TopologyByExample.Theorems.UniformBridgeProfile

/-!
# Doubling a point of a Lipham space

Let `X` be a `T₁` space and `p₀` a non-isolated point. The space `DoubledPoint X p₀` adds a twin
of `p₀`. If `X` is preconnected and has the core intersection property with respect to a set `E`
avoiding `p₀`, the doubled space is biconnected (`biconnectedSpace`); it has no dispersion point
when `X` has none (`not_hasDispersionPoint`). We also transfer first countability, separability,
the Lindelöf property, category, countable dispersion sets and local connectedness.

We apply this to five spaces: the planar Cantor tree biconnected set, the complete metric
amalgam, the countable and the uniform metric bridge trees, and the uniform bridge tree. Along
the way the planar set and the amalgam are shown to have countable dispersion sets.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LiphamDoubled

open BaireMiller DoubledPoint

/-! ### The doubled point -/

section General

variable {X : Type*} [TopologicalSpace X] {p₀ : X}

theorem isOpenEmbedding_of : IsOpenEmbedding (of : X → DoubledPoint X p₀) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective fun _ hV ↦ isOpen_of_image hV

omit [TopologicalSpace X] in
theorem surjective_proj : Function.Surjective (proj : DoubledPoint X p₀ → X) :=
  fun x ↦ ⟨of x, rfl⟩

theorem isOpenMap_proj : IsOpenMap (proj : DoubledPoint X p₀ → X) := by
  intro U hU
  by_cases ht : (twin : DoubledPoint X p₀) ∈ U
  · obtain ⟨V, hVo, hpV, hVU⟩ := hU.2 ht
    have he : proj '' U = of ⁻¹' U ∪ V := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        cases y with
        | of x => exact Or.inl hy
        | twin => exact Or.inr hpV
      · rintro (hx | hx)
        · exact ⟨of x, hx, rfl⟩
        · by_cases hxp : x = p₀
          · exact ⟨twin, ht, hxp.symm⟩
          · exact ⟨of x, hVU x hx hxp, rfl⟩
    rw [he]
    exact hU.1.union hVo
  · have he : proj '' U = of ⁻¹' U := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        cases y with
        | of x => exact hy
        | twin => exact (ht hy).elim
      · intro hx
        exact ⟨of x, hx, rfl⟩
    rw [he]
    exact hU.1

theorem denseRange_of (hni : ¬IsOpen ({p₀} : Set X)) :
    DenseRange (of : X → DoubledPoint X p₀) := by
  rw [denseRange_iff_closure_range, eq_univ_iff_forall]
  intro y
  cases y with
  | of x => exact subset_closure ⟨x, rfl⟩
  | twin =>
    rw [mem_closure_iff]
    intro U hUo hnU
    obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2 hnU
    have hne : (V \ {p₀}).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
    obtain ⟨z, hzV, hzne⟩ := hne
    exact ⟨of z, hVU z hzV hzne, z, rfl⟩

theorem preconnectedSpace [PreconnectedSpace X] (hni : ¬IsOpen ({p₀} : Set X)) :
    PreconnectedSpace (DoubledPoint X p₀) :=
  ⟨(denseRange_of hni).closure_range ▸ (isPreconnected_range continuous_of).closure⟩

omit [TopologicalSpace X] in
theorem nontrivial : Nontrivial (DoubledPoint X p₀) := ⟨⟨of p₀, twin, of_ne_twin p₀⟩⟩

omit [TopologicalSpace X] in
theorem proj_fiber_subset (m : X) :
    (proj ⁻¹' {m} : Set (DoubledPoint X p₀)) ⊆ {of m, twin} := by
  intro y hy
  cases y with
  | of x =>
    have hx : x = m := hy
    exact Or.inl (hx ▸ rfl)
  | twin => exact Or.inr rfl

omit [TopologicalSpace X] in
theorem proj_fiber_subsingleton {m : X} (hm : m ≠ p₀) :
    (proj ⁻¹' {m} : Set (DoubledPoint X p₀)).Subsingleton := by
  intro y hy z hz
  have hy' : proj y = m := hy
  have hz' : proj z = m := hz
  cases y with
  | twin => exact (hm hy'.symm).elim
  | of x =>
    cases z with
    | twin => exact (hm hz'.symm).elim
    | of x' => exact congrArg of (hy'.trans hz'.symm)

theorem isTotallyDisconnected_fiber [T1Space X] (m : X) :
    IsTotallyDisconnected (proj ⁻¹' {m} : Set (DoubledPoint X p₀)) := by
  have : T1Space (DoubledPoint X p₀) := t1Space
  intro R hR hRc
  have hfin : R.Finite :=
    ((finite_singleton twin).insert (of m)).subset (hR.trans (proj_fiber_subset m))
  exact hRc.isDiscrete_iff_subsingleton.mp hfin.isDiscrete

/-- The core intersection property lifts to the doubled space. -/
theorem coreIntersection [T1Space X] {E : Set X} (hE : p₀ ∉ E) (h : CoreIntersection X E) :
    CoreIntersection (DoubledPoint X p₀) (proj ⁻¹' E) :=
  coreIntersection_of_light continuous_proj isTotallyDisconnected_fiber
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- **Theorem M** (biconnectedness). Doubling a non-isolated point outside a core keeps a
preconnected space with the core intersection property biconnected. -/
theorem biconnectedSpace [T1Space X] [PreconnectedSpace X] (hni : ¬IsOpen ({p₀} : Set X))
    {E : Set X} (hE : p₀ ∉ E) (h : CoreIntersection X E) :
    BiconnectedSpace (DoubledPoint X p₀) :=
  have := preconnectedSpace hni
  biconnectedSpace_of_core_intersection continuous_proj isTotallyDisconnected_fiber E
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- **Theorem M** (dispersion). Doubling a point of a nondegenerate preconnected space without a
dispersion point creates none. -/
theorem not_hasDispersionPoint [PreconnectedSpace X] [Nontrivial X]
    (hX : ¬HasDispersionPoint X) : ¬HasDispersionPoint (DoubledPoint X p₀) := by
  intro h
  obtain ⟨y, hy⟩ := h.exists_point
  cases y with
  | twin =>
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have hsub : range (of : X → DoubledPoint X p₀) ⊆ {twin}ᶜ := by
      rintro _ ⟨x, rfl⟩ e
      cases e
    exact hab (of_injective (hy _ hsub (isPreconnected_range continuous_of) ⟨a, rfl⟩ ⟨b, rfl⟩))
  | of q =>
    have hnot : ¬IsTotallyDisconnected ({q}ᶜ : Set X) := fun ht ↦ hX { exists_point := ⟨q, ht⟩ }
    simp only [IsTotallyDisconnected, not_forall] at hnot
    obtain ⟨C, hCs, hCc, hCn⟩ := hnot
    have hsub : of '' C ⊆ ({of q}ᶜ : Set (DoubledPoint X p₀)) := by
      rintro _ ⟨x, hx, rfl⟩ e
      exact hCs hx (of_injective e)
    have hs := hy _ hsub (hCc.image _ continuous_of.continuousOn)
    exact hCn fun a ha b hb ↦ of_injective (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A countable dispersion set of `X` gives one of the doubled space (add the twin). -/
theorem hasCountableDispersionSet (h : HasCountableDispersionSet X) :
    HasCountableDispersionSet (DoubledPoint X p₀) := by
  obtain ⟨D, hDc, hD⟩ := h.exists_set
  refine ⟨⟨insert twin (of '' D), (hDc.image _).insert _, ?_⟩⟩
  intro C hCs hCc
  have key : ∀ y ∈ C, ∃ x, x ∉ D ∧ y = of x := by
    intro y hy
    cases y with
    | twin => exact (hCs hy (mem_insert _ _)).elim
    | of x => exact ⟨x, fun hx ↦ hCs hy (Or.inr ⟨x, hx, rfl⟩), rfl⟩
  have hsub : proj '' C ⊆ Dᶜ := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, rfl⟩ := key y hy
    exact hx
  have hs := hD _ hsub (hCc.image _ continuous_proj.continuousOn)
  intro a ha b hb
  obtain ⟨x, -, rfl⟩ := key a ha
  obtain ⟨x', -, rfl⟩ := key b hb
  exact congrArg of (hs ⟨of x, ha, rfl⟩ ⟨of x', hb, rfl⟩)

theorem not_hasCountableDispersionSet (h : ¬HasCountableDispersionSet X) :
    ¬HasCountableDispersionSet (DoubledPoint X p₀) := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  have he := (isOpenEmbedding_of (X := X) (p₀ := p₀)).isEmbedding
  apply h
  refine ⟨⟨of ⁻¹' D, hc.preimage he.injective, ?_⟩⟩
  intro C hs hC x hx y hy
  exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

open Classical in
/-- The second copy of `X` in the doubled space: `p₀` goes to the twin. -/
def twinMap (p₀ : X) : X → DoubledPoint X p₀ := fun x ↦ if x = p₀ then twin else of x

omit [TopologicalSpace X] in
theorem twinMap_self : twinMap p₀ p₀ = twin := by simp [twinMap]

omit [TopologicalSpace X] in
theorem twinMap_of_ne {x : X} (hx : x ≠ p₀) : twinMap p₀ x = of x := by simp [twinMap, hx]

theorem isOpenEmbedding_twinMap [T1Space X] : IsOpenEmbedding (twinMap p₀) := by
  have hinj : Function.Injective (twinMap p₀) := by
    intro x y hxy
    by_cases hx : x = p₀ <;> by_cases hy : y = p₀
    · rw [hx, hy]
    · rw [hx, twinMap_self, twinMap_of_ne hy] at hxy
      exact (of_ne_twin y hxy.symm).elim
    · rw [hy, twinMap_self, twinMap_of_ne hx] at hxy
      exact (of_ne_twin x hxy).elim
    · rw [twinMap_of_ne hx, twinMap_of_ne hy] at hxy
      exact of_injective hxy
  refine .of_continuous_injective_isOpenMap ?_ hinj ?_
  · rw [continuous_def]
    intro U hU
    by_cases ht : (twin : DoubledPoint X p₀) ∈ U
    · obtain ⟨V, hVo, hpV, hVU⟩ := hU.2 ht
      have he : twinMap p₀ ⁻¹' U = (of ⁻¹' U \ {p₀}) ∪ V := by
        ext x
        by_cases hx : x = p₀
        · subst hx
          simp only [mem_preimage, twinMap_self, mem_union, Set.mem_sdiff, mem_singleton_iff]
          exact ⟨fun _ ↦ Or.inr hpV, fun _ ↦ ht⟩
        · simp only [mem_preimage, twinMap_of_ne hx, mem_union, Set.mem_sdiff, mem_singleton_iff]
          exact ⟨fun h ↦ Or.inl ⟨h, hx⟩, fun h ↦ h.elim (·.1) fun hV ↦ hVU x hV hx⟩
      rw [he]
      exact (hU.1.sdiff isClosed_singleton).union hVo
    · have he : twinMap p₀ ⁻¹' U = of ⁻¹' U \ {p₀} := by
        ext x
        by_cases hx : x = p₀
        · subst hx
          simp only [mem_preimage, twinMap_self, Set.mem_sdiff, mem_singleton_iff,
            not_true_eq_false, and_false, iff_false]
          exact ht
        · simp only [mem_preimage, twinMap_of_ne hx, Set.mem_sdiff, mem_singleton_iff, hx,
            not_false_eq_true, and_true]
      rw [he]
      exact hU.1.sdiff isClosed_singleton
  · intro V hV
    by_cases hp : p₀ ∈ V
    · have he : twinMap p₀ '' V = insert twin (of '' (V \ {p₀})) := by
        ext y
        constructor
        · rintro ⟨x, hx, rfl⟩
          by_cases hxp : x = p₀
          · rw [hxp, twinMap_self]
            exact mem_insert _ _
          · rw [twinMap_of_ne hxp]
            exact Or.inr ⟨x, ⟨hx, hxp⟩, rfl⟩
        · rintro (rfl | ⟨x, ⟨hx, hxp⟩, rfl⟩)
          · exact ⟨p₀, hp, twinMap_self⟩
          · exact ⟨x, hx, twinMap_of_ne hxp⟩
      rw [he]
      exact isOpen_twin_nbhd hV hp
    · have he : twinMap p₀ '' V = of '' V := by
        refine image_congr fun x hx ↦ twinMap_of_ne ?_
        rintro rfl
        exact hp hx
      rw [he]
      exact isOpen_of_image hV

theorem firstCountableTopology [T1Space X] [FirstCountableTopology X] :
    FirstCountableTopology (DoubledPoint X p₀) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | of x =>
    rw [← isOpenEmbedding_of.map_nhds_eq x]
    infer_instance
  | twin =>
    rw [← twinMap_self, ← isOpenEmbedding_twinMap.map_nhds_eq p₀]
    infer_instance

theorem not_firstCountableTopology (h : ¬FirstCountableTopology X) :
    ¬FirstCountableTopology (DoubledPoint X p₀) := fun _ ↦
  h (isOpenEmbedding_of (p₀ := p₀)).isInducing.firstCountableTopology

theorem separableSpace [SeparableSpace X] (hni : ¬IsOpen ({p₀} : Set X)) :
    SeparableSpace (DoubledPoint X p₀) :=
  (denseRange_of hni).separableSpace continuous_of

theorem not_separableSpace (h : ¬SeparableSpace X) :
    ¬SeparableSpace (DoubledPoint X p₀) := fun _ ↦
  h ((surjective_proj (p₀ := p₀)).denseRange.separableSpace continuous_proj)

theorem not_lindelofSpace (h : ¬LindelofSpace X) : ¬LindelofSpace (DoubledPoint X p₀) := fun _ ↦
  h (LindelofSpace.of_continuous_surjective continuous_proj (surjective_proj (p₀ := p₀)))

theorem not_baireSpace (h : IsMeagre (univ : Set X)) : ¬BaireSpace (DoubledPoint X p₀) :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ ⟨twin, trivial⟩
    (by simpa only [preimage_univ] using
      h.preimage_of_isOpenMap continuous_proj (isOpenMap_proj (p₀ := p₀)))

theorem not_locallyConnectedSpace (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (DoubledPoint X p₀) := fun _ ↦
  h (isOpenEmbedding_of (p₀ := p₀)).locallyConnectedSpace

/-- If `X` is a nondegenerate biconnected metric space, the doubled space is not σ-compact. -/
theorem not_sigmaCompactSpace {Y : Type*} [MetricSpace Y] [BiconnectedSpace Y] [Nontrivial Y]
    {q : Y} : ¬SigmaCompactSpace (DoubledPoint Y q) := by
  intro _
  have hsc : IsSigmaCompact (univ : Set Y) := by
    rw [← (surjective_proj (p₀ := q)).range_eq]
    exact isSigmaCompact_range continuous_proj
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  exact hab (isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace hsc univ Subset.rfl
    isPreconnected_univ trivial trivial)

end General

/-! ### Facts about the five models -/

section Models

/-- A frame's ports form a core. -/
theorem frame_coreIntersection {J : Type} {U : Ultrafilter J} {Y : Type} [TopologicalSpace Y]
    (F : LiphamBouquet.IndexedFrame U Y) : CoreIntersection Y (range F.a) := by
  intro A B hA hB hAn hBn
  obtain ⟨i, hiA, hiB⟩ := U.nonempty_of_mem (U.inter_mem (F.large hA hAn) (F.large hB hBn))
  exact ⟨F.a i, ⟨hiA, hiB⟩, mem_range_self i⟩

/-- A space carrying a frame with uncountably many ports is not Lindelöf. -/
theorem frame_not_lindelofSpace {Y : Type} [TopologicalSpace Y] (F : LiphamBouquet.Frame Y) :
    ¬LindelofSpace Y := by
  intro _
  have hd : IsDiscrete (range F.a) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, F.closed _ hs, inter_eq_left.mpr hs⟩
  have hc := (F.closed _ Subset.rfl).isLindelof.countable_of_isDiscrete hd
  exact UniformUltrafilterOmegaOne.notMem_ultra_of_countable
    (by simpa using hc.preimage F.inj) Filter.univ_mem

/-- A paracompact space that is not Lindelöf is not separable: a separable space has the
countable chain condition. -/
theorem not_separableSpace_of_paracompactSpace {Y : Type*} [TopologicalSpace Y]
    [ParacompactSpace Y] (h : ¬LindelofSpace Y) : ¬SeparableSpace Y := by
  intro _
  apply h
  apply lindelofSpace_of_paracompactSpace_of_ccc
  intro S hS hdisj
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Y
  have key : ∀ s : S, ∃ d : D, (d : Y) ∈ (s : Set Y) := fun s ↦
    let ⟨d, hd, hds⟩ := hDd.exists_mem_open (hS s s.property).1 (hS s s.property).2
    ⟨⟨d, hd⟩, hds⟩
  choose f hf using key
  have hinj : Function.Injective f := by
    intro s t hst
    by_contra hne
    have hst' := hdisj s.property t.property (Subtype.coe_injective.ne hne)
    exact disjoint_left.mp hst' (hf s) (by rw [hst]; exact hf t)
  have := hDc.to_subtype
  exact countable_coe_iff.mp hinj.countable

/-! #### The planar Cantor tree set -/

open MetricZFC in
/-- The countable dense core of the planar set. -/
def planarCore : Set MetricZFC.Planar := (Subtype.val : MetricZFC.Planar → _) ⁻¹' plan.D.points

theorem planarCore_countable : planarCore.Countable :=
  MetricZFC.plan.D.countable.preimage Subtype.val_injective

theorem planar_coreIntersection : CoreIntersection MetricZFC.Planar planarCore :=
  fun S T hS hT hSn hTn ↦ MetricZFC.plan.meet S T hS hT hSn hTn

/-- The planar Cantor tree set has a countable dispersion set. -/
theorem planar_hasCountableDispersionSet : HasCountableDispersionSet MetricZFC.Planar :=
  hasCountableDispersionSet_of_coreIntersection planarCore_countable planar_coreIntersection

/-- A point of the planar set outside its core. -/
def planarPoint : MetricZFC.Planar := (exists_notMem_of_countable planarCore_countable).choose

theorem planarPoint_notMem : planarPoint ∉ planarCore :=
  (exists_notMem_of_countable planarCore_countable).choose_spec

/-! #### The complete metric amalgam -/

/-- The countable closed discrete core of the amalgam. -/
abbrev amalgamCore : Set MetricZFC.Amalgam :=
  range (MetricAmalgam.core (MetricZFC.Complete.port MetricZFC.plan)
    (MetricZFC.Complete.isometry_port MetricZFC.plan))

theorem amalgamCore_countable : amalgamCore.Countable := by
  have : Countable MetricZFC.plan.D.points := MetricZFC.plan.D.countable.to_subtype
  have : Countable (MetricZFC.Complete.Core MetricZFC.plan) :=
    MetricAmalgam.DiscreteCore.equiv.injective.countable
  exact countable_range _

/-- The complete metric amalgam has a countable dispersion set. -/
theorem amalgam_hasCountableDispersionSet : HasCountableDispersionSet MetricZFC.Amalgam :=
  ⟨⟨amalgamCore, amalgamCore_countable, @MetricAmalgam.isTotallyDisconnected_compl_core _ _ _ _ _ _
    (MetricZFC.Complete.port MetricZFC.plan) (MetricZFC.Complete.isometry_port MetricZFC.plan)
    _ _ _ (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.fst)⟩⟩

theorem amalgam_coreIntersection : CoreIntersection MetricZFC.Amalgam amalgamCore := by
  have hDM := MetricZFC.plan.sub
  let e := MetricZFC.Complete.port MetricZFC.plan
  let he := MetricZFC.Complete.isometry_port MetricZFC.plan
  let g := fun i : MetricZFC.Complete.Copies MetricZFC.plan ↦ Conj5CompletePieces.map i.fst hDM
  let c := MetricZFC.Complete.coreMap MetricZFC.plan
  have hg : ∀ i, LipschitzWith 1 (g i) := fun i ↦ Conj5CompletePieces.lipschitz_map i.fst hDM
  have hc : ∀ i k, g i (e i k) = c k := fun i k ↦ Conj5CompletePieces.map_port i.fst hDM k
  have hcore : ∀ i x k, g i x = c k → x = e i k :=
    fun i x k ↦ Conj5CompletePieces.eq_port_of_map_eq i.fst hDM x k
  have hD : ∀ m ∈ range c, (MetricAmalgam.map e he g c hg hc ⁻¹' {m}).Subsingleton := by
    rintro _ ⟨k, rfl⟩ x hx y hy
    exact ((MetricAmalgam.map_eq_core_iff e he g c hg hc hcore x k).mp hx).trans
      ((MetricAmalgam.map_eq_core_iff e he g c hg hc hcore y k).mp hy).symm
  have h := coreIntersection_of_light (MetricAmalgam.lipschitz_map e he g c hg hc).continuous
    (@MetricAmalgam.isTotallyDisconnected_fiber _ _ _ _ _ _ _ _ e he g c hg hc _ _ _
      (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.fst) hcore) hD
    (MetricZFC.Complete.carrier_core_intersection MetricZFC.plan)
  intro A B hA hB hAn hBn
  obtain ⟨x, hx, k, hk⟩ := h A B hA hB hAn hBn
  exact ⟨x, hx, k, ((MetricAmalgam.map_eq_core_iff e he g c hg hc hcore x k).mp hk.symm).symm⟩

theorem exists_amalgam_point : ∃ x : MetricZFC.Amalgam, x ∉ amalgamCore := by
  by_contra! h
  have : Countable MetricZFC.Amalgam :=
    countable_univ_iff.mp (amalgamCore_countable.mono fun x _ ↦ h x)
  exact MetricZFC.amalgam_not_separable inferInstance

/-- A point of the amalgam outside its core. -/
def amalgamPoint : MetricZFC.Amalgam := exists_amalgam_point.choose

theorem amalgamPoint_notMem : amalgamPoint ∉ amalgamCore := exists_amalgam_point.choose_spec

theorem amalgam_not_lindelofSpace : ¬LindelofSpace MetricZFC.Amalgam := fun _ ↦
  MetricZFC.amalgam_not_separable inferInstance

/-! #### The metric bridge trees -/

section MetricBridgeModel

open MetricBridge
open PrunedFan (Scale)

variable (A : Type) [FanTests.System A] [Infinite A]

theorem bridge_t2Space : T2Space (MetricBridge.Space A) := by
  let := metrizableSpaceMetric (MetricBridge.Space A)
  infer_instance

theorem bridge_firstCountableTopology : FirstCountableTopology (MetricBridge.Space A) := by
  let := metrizableSpaceMetric (MetricBridge.Space A)
  infer_instance

theorem bridge_paracompactSpace : ParacompactSpace (MetricBridge.Space A) := by
  let := metrizableSpaceMetric (MetricBridge.Space A)
  infer_instance

theorem bridge_nontrivial : Nontrivial (MetricBridge.Space A) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne A
  exact ⟨⟨_, _, fun h ↦ hij ((ports (A := A)).inj h)⟩⟩

theorem bridge_not_separableSpace : ¬SeparableSpace (MetricBridge.Space A) := by
  intro _
  let := metrizableSpaceMetric (MetricBridge.Space A)
  exact notLindelof (A := A) inferInstance

theorem bridge_not_hasDispersionPoint [Scale A] : ¬HasDispersionPoint (MetricBridge.Space A) :=
  noPoint IsEmbedding.id

theorem exists_bridge_point [Scale A] :
    ∃ x : MetricBridge.Space A, x ∉ range (ports (A := A)).a := by
  have := bridge_t2Space A
  have := bridge_nontrivial A
  exact exists_notMem_of_forall_isClosed (ports (A := A)).closed

/-- A point of a metric bridge tree that is not a port. -/
def bridgePoint [Scale A] : MetricBridge.Space A := (exists_bridge_point A).choose

theorem bridgePoint_notMem [Scale A] : bridgePoint A ∉ range (ports (A := A)).a :=
  (exists_bridge_point A).choose_spec

end MetricBridgeModel

/-! #### The uniform bridge tree -/

theorem uniformBridge_not_hasDispersionPoint : ¬HasDispersionPoint UniformBridgeTree := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact UniformBridgeTree.not_hasCountableDispersionSet ⟨⟨{p}, countable_singleton p, hp⟩⟩

theorem uniformBridge_not_lindelofSpace : ¬LindelofSpace UniformBridgeTree :=
  frame_not_lindelofSpace LiphamBouquet.uniform

theorem uniformBridge_not_separableSpace : ¬SeparableSpace UniformBridgeTree :=
  not_separableSpace_of_paracompactSpace uniformBridge_not_lindelofSpace

theorem uniformBridge_not_firstCountableTopology : ¬FirstCountableTopology UniformBridgeTree :=
  fun _ ↦ UniformBridgeTree.not_countablyTightSpace countablyTightSpace_of_firstCountableTopology

theorem exists_uniformBridge_point :
    ∃ x : UniformBridgeTree, x ∉ range LiphamBouquet.uniform.a :=
  exists_notMem_of_forall_isClosed LiphamBouquet.uniform.closed

/-- A point of the uniform bridge tree that is not a port. -/
def uniformBridgePoint : UniformBridgeTree := exists_uniformBridge_point.choose

theorem uniformBridgePoint_notMem : uniformBridgePoint ∉ range LiphamBouquet.uniform.a :=
  exists_uniformBridge_point.choose_spec

end Models

/-! ### The five witnesses -/

/-- The planar Cantor tree set with one non-core point doubled. -/
abbrev DoubledPlanar := DoubledPoint MetricZFC.Planar (planarPoint)

namespace DoubledPlanar

theorem not_isOpen_singleton : ¬IsOpen ({planarPoint} : Set MetricZFC.Planar) := by
  exact not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledPlanar := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledPlanar := DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledPlanar := by
  exact LiphamDoubled.biconnectedSpace not_isOpen_singleton planarPoint_notMem
      planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledPlanar := by
  exact LiphamDoubled.not_hasDispersionPoint MetricZFC.planar_no_dispersion

theorem not_t2Space : ¬T2Space DoubledPlanar := DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledPlanar :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledPlanar :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledPlanar :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledPlanar :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledPlanar :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledPlanar :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem paracompactSpace : ParacompactSpace DoubledPlanar := DoubledPoint.paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledPlanar := by
  exact DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne (planarPoint)).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledPlanar := by
  exact LiphamDoubled.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem firstCountableTopology : FirstCountableTopology DoubledPlanar :=
  LiphamDoubled.firstCountableTopology

theorem separableSpace : SeparableSpace DoubledPlanar :=
  LiphamDoubled.separableSpace not_isOpen_singleton

theorem secondCountableTopology : SecondCountableTopology DoubledPlanar :=
  DoubledPoint.secondCountableTopology

theorem lindelofSpace : LindelofSpace DoubledPlanar :=
  have := secondCountableTopology
  inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledPlanar :=
  LiphamDoubled.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace DoubledPlanar :=
  fun _ ↦ not_sigmaCompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledPlanar :=
  LiphamDoubled.hasCountableDispersionSet planar_hasCountableDispersionSet

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace DoubledPlanar :=
  have := secondCountableTopology
  have := (biconnectedSpace).toPreconnectedSpace
  not_countableDenseHomogeneousSpace_of_not_homogeneousSpace not_homogeneousSpace

end DoubledPlanar

/-- The complete metric amalgam with one non-core point doubled. -/
abbrev DoubledAmalgam := DoubledPoint MetricZFC.Amalgam (amalgamPoint)

namespace DoubledAmalgam

theorem not_isOpen_singleton : ¬IsOpen ({amalgamPoint} : Set MetricZFC.Amalgam) := by
  exact not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledAmalgam := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledAmalgam := DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledAmalgam := by
  exact LiphamDoubled.biconnectedSpace not_isOpen_singleton amalgamPoint_notMem
      amalgam_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledAmalgam := by
  exact LiphamDoubled.not_hasDispersionPoint MetricZFC.amalgam_no_dispersion

theorem not_t2Space : ¬T2Space DoubledAmalgam := DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledAmalgam :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledAmalgam :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledAmalgam :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledAmalgam :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledAmalgam :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledAmalgam :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem paracompactSpace : ParacompactSpace DoubledAmalgam := DoubledPoint.paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledAmalgam := by
  exact DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne
      (amalgamPoint)).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledAmalgam := by
  exact LiphamDoubled.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem firstCountableTopology : FirstCountableTopology DoubledAmalgam :=
  LiphamDoubled.firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace DoubledAmalgam :=
  LiphamDoubled.not_separableSpace MetricZFC.amalgam_not_separable

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledAmalgam := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace DoubledAmalgam :=
  LiphamDoubled.not_lindelofSpace (amalgam_not_lindelofSpace)

theorem not_compactSpace : ¬CompactSpace DoubledAmalgam := fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledAmalgam := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledAmalgam :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem baireSpace : BaireSpace DoubledAmalgam := DoubledPoint.baireSpace not_isOpen_singleton

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledAmalgam :=
  LiphamDoubled.hasCountableDispersionSet amalgam_hasCountableDispersionSet

end DoubledAmalgam

/-- The countable metric bridge tree with one non-core point doubled. -/
abbrev DoubledCountableBridge := DoubledPoint MetricBridge.Countable (bridgePoint ℕ)

namespace DoubledCountableBridge

theorem not_isOpen_singleton : ¬IsOpen ({bridgePoint ℕ} : Set MetricBridge.Countable) := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  exact not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledCountableBridge := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledCountableBridge := DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  exact LiphamDoubled.biconnectedSpace not_isOpen_singleton (bridgePoint_notMem ℕ)
      (frame_coreIntersection _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  exact LiphamDoubled.not_hasDispersionPoint (bridge_not_hasDispersionPoint ℕ)

theorem not_t2Space : ¬T2Space DoubledCountableBridge :=
  DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledCountableBridge :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledCountableBridge :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledCountableBridge :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledCountableBridge :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledCountableBridge :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledCountableBridge :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem paracompactSpace : ParacompactSpace DoubledCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_paracompactSpace ℕ
  exact DoubledPoint.paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  exact DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne (bridgePoint
      ℕ)).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  exact LiphamDoubled.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem firstCountableTopology : FirstCountableTopology DoubledCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_firstCountableTopology ℕ
  exact LiphamDoubled.firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace DoubledCountableBridge :=
  LiphamDoubled.not_separableSpace (bridge_not_separableSpace ℕ)

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledCountableBridge := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace DoubledCountableBridge :=
  LiphamDoubled.not_lindelofSpace (MetricBridge.notLindelof (A := ℕ))

theorem not_compactSpace : ¬CompactSpace DoubledCountableBridge :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledCountableBridge := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledCountableBridge :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace DoubledCountableBridge :=
  LiphamDoubled.not_baireSpace (MetricBridge.meagre (A := ℕ))

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledCountableBridge :=
  LiphamDoubled.hasCountableDispersionSet MetricBridge.disperse

end DoubledCountableBridge

/-- The uniform metric bridge tree with one non-core point doubled. -/
abbrev DoubledUniformMetricBridge :=
  DoubledPoint MetricBridge.Uniform (bridgePoint SequentialBridge.I)

namespace DoubledUniformMetricBridge

theorem not_isOpen_singleton : ¬IsOpen ({bridgePoint SequentialBridge.I} : Set
    MetricBridge.Uniform) := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  exact not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledUniformMetricBridge := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledUniformMetricBridge := DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledUniformMetricBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  exact LiphamDoubled.biconnectedSpace not_isOpen_singleton (bridgePoint_notMem SequentialBridge.I)
    (frame_coreIntersection _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledUniformMetricBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  exact LiphamDoubled.not_hasDispersionPoint (bridge_not_hasDispersionPoint SequentialBridge.I)

theorem not_t2Space : ¬T2Space DoubledUniformMetricBridge :=
  DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledUniformMetricBridge :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledUniformMetricBridge :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledUniformMetricBridge :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledUniformMetricBridge :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledUniformMetricBridge :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledUniformMetricBridge :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem paracompactSpace : ParacompactSpace DoubledUniformMetricBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_paracompactSpace SequentialBridge.I
  exact DoubledPoint.paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledUniformMetricBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  exact DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne (bridgePoint
    SequentialBridge.I)).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledUniformMetricBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  exact LiphamDoubled.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem firstCountableTopology : FirstCountableTopology DoubledUniformMetricBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact LiphamDoubled.firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace DoubledUniformMetricBridge :=
  LiphamDoubled.not_separableSpace (bridge_not_separableSpace SequentialBridge.I)

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledUniformMetricBridge := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace DoubledUniformMetricBridge :=
  LiphamDoubled.not_lindelofSpace (MetricBridge.notLindelof (A := SequentialBridge.I))

theorem not_compactSpace : ¬CompactSpace DoubledUniformMetricBridge :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledUniformMetricBridge := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledUniformMetricBridge
  :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace DoubledUniformMetricBridge :=
  LiphamDoubled.not_baireSpace (MetricBridge.meagre (A := SequentialBridge.I))

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet DoubledUniformMetricBridge :=
  LiphamDoubled.not_hasCountableDispersionSet MetricBridge.noCountable

end DoubledUniformMetricBridge

/-- The uniform bridge tree with one non-core point doubled. -/
abbrev DoubledUniformBridge := DoubledPoint UniformBridgeTree (uniformBridgePoint)

namespace DoubledUniformBridge

theorem not_isOpen_singleton : ¬IsOpen ({uniformBridgePoint} : Set UniformBridgeTree) := by
  exact not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledUniformBridge := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledUniformBridge := DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledUniformBridge := by
  exact LiphamDoubled.biconnectedSpace not_isOpen_singleton uniformBridgePoint_notMem
      (frame_coreIntersection _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledUniformBridge := by
  exact LiphamDoubled.not_hasDispersionPoint uniformBridge_not_hasDispersionPoint

theorem not_t2Space : ¬T2Space DoubledUniformBridge := DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledUniformBridge :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledUniformBridge :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledUniformBridge :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledUniformBridge :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledUniformBridge :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledUniformBridge :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem paracompactSpace : ParacompactSpace DoubledUniformBridge := DoubledPoint.paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledUniformBridge := by
  exact DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne
      (uniformBridgePoint)).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledUniformBridge := by
  exact LiphamDoubled.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_firstCountableTopology : ¬FirstCountableTopology DoubledUniformBridge :=
  LiphamDoubled.not_firstCountableTopology uniformBridge_not_firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace DoubledUniformBridge :=
  LiphamDoubled.not_separableSpace uniformBridge_not_separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledUniformBridge := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace DoubledUniformBridge :=
  LiphamDoubled.not_lindelofSpace (uniformBridge_not_lindelofSpace)

theorem not_compactSpace : ¬CompactSpace DoubledUniformBridge :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledUniformBridge := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledUniformBridge :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace DoubledUniformBridge :=
  LiphamDoubled.not_baireSpace (UniformBridgeTree.meagre)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet DoubledUniformBridge :=
  LiphamDoubled.not_hasCountableDispersionSet UniformBridgeTree.not_hasCountableDispersionSet

end DoubledUniformBridge


end TopologyByExample.LiphamDoubled
