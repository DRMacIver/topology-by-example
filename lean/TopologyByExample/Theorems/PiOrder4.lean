/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMoreOrdered
public import TopologyByExample.Theorems.PiLocalOrder
public import TopologyByExample.Theorems.NormalRealProduct
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.NagataSmirnov
import all TopologyByExample.Theorems.PolishSpacesOrderDim
import all TopologyByExample.Theorems.Collectionwise
import Mathlib.Topology.ShrinkingLemma

/-!
# Separation in locally orderable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.LocallyOrderableSpace


universe u

variable {X : Type u} [TopologicalSpace X]

private theorem closedChart [LocallyOrderableSpace X] [RegularSpace X] (x : X)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ F ∈ 𝓝 x, IsClosed F ∧ F ⊆ U ∧ CompletelyNormalSpace F ∧ GeneralizedOrderedSpace F := by
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hv)
  have he := IsEmbedding.inclusion (hs.trans inter_subset_right : F ⊆ V)
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_orderable ⟨o, ht⟩
  exact ⟨F, hf, hc, hs.trans inter_subset_left, he.isInducing.completelyNormalSpace,
    generalizedOrdered_of_embedding he⟩

/-- Paste a separating function on a closed chart to the constant one outside it. -/
theorem tychonoff [LocallyOrderableSpace X] [RegularSpace X] :
    CompletelyRegularSpace X ∧ T2Space X := by
  classical
  have := locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  refine ⟨⟨fun x K hk hx ↦ ?_⟩, inferInstance⟩
  obtain ⟨F, hf, hc, hs, hn, ht⟩ := closedChart x (hk.isOpen_compl.mem_nhds hx)
  let p : F := ⟨x, mem_of_mem_nhds hf⟩
  obtain ⟨g, hg, hgp, hg1⟩ := CompletelyRegularSpace.completely_regular p
    (Subtype.val ⁻¹' (interior F)ᶜ) (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal)
    (fun h ↦ h (mem_interior_iff_mem_nhds.mpr hf))
  let f (y : X) := if hy : y ∈ F then g ⟨y, hy⟩ else 1
  have he : EqOn f 1 (interior F)ᶜ := by
    intro y hy
    dsimp [f]
    split
    · exact hg1 hy
    rfl
  refine ⟨f, ?_, (dite_eq_left p.property).trans hgp, fun y hy ↦
    he (fun h ↦ hs (interior_subset h) hy)⟩
  have hu : F ∪ (interior F)ᶜ = univ := eq_univ_of_forall fun y ↦
    or_iff_not_imp_right.mpr fun h ↦ interior_subset (of_not_not h)
  rw [← continuousOn_univ, ← hu,
    continuousOn_union_iff_of_isClosed hc isOpen_interior.isClosed_compl]
  refine ⟨continuousOn_iff_continuous_domRestrict.mpr ?_,
    (continuousOn_congr he).mpr continuousOn_const⟩
  exact hg.congr fun y ↦ by simp [domRestrict, f]

/-- A clopen subset of a closed neighbourhood lying in its interior is clopen globally. -/
theorem zeroDimensional [LocallyOrderableSpace X] [TotallyDisconnectedSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx hu ↦ ?_
  obtain ⟨F, hf, hc, hs, -, ht⟩ := closedChart x (hu.mem_nhds hx)
  let p : F := ⟨x, mem_of_mem_nhds hf⟩
  obtain ⟨W, hw, hp, hi⟩ := (GeneralizedOrderedSpace.ultranormal (X := F)).out
    {p} (Subtype.val ⁻¹' (interior F)ᶜ) isClosed_singleton
    (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal)
    (disjoint_singleton_left.mpr fun h ↦ h (mem_interior_iff_mem_nhds.mpr hf))
  refine ⟨Subtype.val '' W, ⟨hc.isClosedMap_subtypeVal _ hw.1, ?_⟩, ⟨p, hp rfl, rfl⟩,
    image_subset_iff.mpr fun y _ ↦ hs y.property⟩
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hw.2
  have eq : Subtype.val '' W = V ∩ interior F := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz, by_contra fun h ↦ hi h hz⟩
    · rintro ⟨hy, hy'⟩
      exact ⟨⟨y, interior_subset hy'⟩, he ▸ (show (⟨y, interior_subset hy'⟩ : F) ∈
        Subtype.val ⁻¹' V from hy), rfl⟩
  rw [eq]
  exact hv.inter isOpen_interior

/-- A locally finite closed cover by hereditarily normal spaces restricts to each subspace. -/
theorem completelyNormal [LocallyOrderableSpace X] [T2Space X] [ParacompactSpace X] :
    CompletelyNormalSpace X ∧ T2Space X := by
  choose F hf hc _ hn _ using fun x : X ↦ closedChart x (U := univ) univ_mem
  obtain ⟨V, -, hv, hl, hs⟩ := precise_refinement (fun x ↦ interior (F x))
    (fun _ ↦ isOpen_interior) (eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hf x)⟩)
  refine ⟨completelyNormalSpace_iff_forall_normalSpace.mpr fun S ↦ ?_, inferInstance⟩
  let G (x : X) := (Subtype.val : S → X) ⁻¹' closure (V x)
  have (x : X) : NormalSpace (G x) := by
    let f (z : G x) : F x := ⟨z.val.val,
      closure_minimal ((hs x).trans interior_subset) (hc x) z.property⟩
    have he' : IsEmbedding ((Subtype.val : F x → X) ∘ f) :=
      by
        change IsEmbedding ((Subtype.val : S → X) ∘ (Subtype.val : G x → S))
        exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    have he : IsEmbedding f := IsEmbedding.of_comp
      ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _) continuous_subtypeVal he'
    have := he.isInducing.completelyNormalSpace
    infer_instance
  apply normalSpace_of_locallyFinite_closed_cover G
    (fun _ ↦ isClosed_closure.preimage continuous_subtypeVal)
    (hl.closure.preimage_continuous continuous_subtypeVal)
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ y.val : y.val ∈ ⋃ x, V x)
  exact mem_iUnion.mpr ⟨x, subset_closure hx⟩

private theorem splitClosed {I : Set X} (hi : IsClosed I) (hn : ¬ IsPreconnected I)
    {x : X} (hx : x ∈ I) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ I = A ∪ B ∧ Disjoint A B ∧ x ∈ A ∧ B.Nonempty := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed hi] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, hd, hn, hn'⟩ := hn
  obtain ⟨a, ha, hau⟩ := not_subset.mp hn
  obtain ⟨b, hb, hbv⟩ := not_subset.mp hn'
  have he : I = I ∩ U ∪ I ∩ V := by rw [← inter_union_distrib_left, inter_eq_left.mpr hs]
  have hd' : Disjoint (I ∩ U) (I ∩ V) := hd.mono inter_subset_right inter_subset_right
  rcases hs hx with h | h
  · exact ⟨_, _, hi.inter hu, hi.inter hv, he, hd', ⟨hx, h⟩, a, ha, (hs ha).resolve_left hau⟩
  · exact ⟨_, _, hi.inter hv, hi.inter hu, he.trans (union_comm _ _), hd'.symm,
      ⟨hx, h⟩, b, hb, (hs hb).resolve_right hbv⟩

private theorem endpoint [PreconnectedSpace X] {a b : X} {I : Set X}
    (hi : ∀ y ∈ I, y ≠ a → y ≠ b → I ∈ 𝓝 y)
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (he : I = A ∪ B)
    (hd : Disjoint A B) (hne : A.Nonempty) (hne' : B.Nonempty) : a ∈ A ∨ b ∈ A := by
  by_contra! hn
  have ho : IsOpen A := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    have hx' : x ∈ I := he.symm ▸ Or.inl hx
    refine mem_of_superset (inter_mem (hi x hx' (ne_of_mem_of_not_mem hx hn.1)
      (ne_of_mem_of_not_mem hx hn.2)) (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hx))) ?_
    rintro y ⟨hy, hy'⟩
    rw [he] at hy
    exact hy.resolve_right hy'
  obtain ⟨y, hy⟩ := hne'
  exact disjoint_left.mp hd ((IsClopen.eq_univ ⟨ha, ho⟩ hne).symm ▸ mem_univ y) hy

private theorem twoEnds [PreconnectedSpace X] {a b x : X} {I : Set X}
    (hi : ∀ y ∈ I, y ≠ a → y ≠ b → I ∈ 𝓝 y) (hc : IsClosed I) (hx : I ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsPreconnected V ∧ V ⊆ I := by
  by_cases h : IsPreconnected I
  · exact ⟨I, hx, h, subset_rfl⟩
  obtain ⟨A, B, ha, hb, he, hd, hxa, hnb⟩ := splitClosed hc h (mem_of_mem_nhds hx)
  have hn := endpoint hi hb ha (he.trans (union_comm _ _)) hd.symm hnb ⟨x, hxa⟩
  refine ⟨A, ?_, ?_, he.symm ▸ subset_union_left⟩
  · rw [he] at hx
    exact mem_of_superset (inter_mem hx (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hxa)))
      fun _ hy ↦ hy.1.resolve_right hy.2
  by_contra hn'
  obtain ⟨C, D, hC, hD, he', hd', hxc, hnd⟩ := splitClosed ha hn' hxa
  rw [he'] at he hd
  have hc' := endpoint hi hC (hD.union hb) (he.trans (union_assoc _ _ _))
    (disjoint_union_right.mpr ⟨hd', hd.mono_left subset_union_left⟩)
    ⟨x, hxc⟩ (hnd.mono subset_union_left)
  have hd'' := endpoint hi hD (hC.union hb)
    (he.trans ((congrArg (· ∪ B) (union_comm C D)).trans (union_assoc _ _ _)))
    (disjoint_union_right.mpr ⟨hd'.symm, hd.mono_left subset_union_right⟩)
    hnd ⟨x, Or.inl hxc⟩
  have hdis := disjoint_left.mp hd
  have hdis' := disjoint_left.mp hd'
  grind

private theorem ambientNhds {U : Set X} {p : U} {S : Set U}
    (hu : U ∈ 𝓝 p.val) (hs : S ∈ 𝓝 p) : Subtype.val '' S ∈ 𝓝 p.val := by
  rw [← nhdsWithin_eq_nhds.mpr hu, ← map_nhds_subtypeVal p]
  exact image_mem_map hs

/-- A closed interval neighbourhood has at most two boundary points and so splits into
at most two connected pieces. -/
theorem connectedLocal [LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X] :
    LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hu
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hv)
  let p : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, -, hi, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto p) (interior_mem_nhds.mpr hf))
  let I := Subtype.val '' Icc a b
  have hIF : I ⊆ interior F := image_subset_iff.mpr hsub
  have hcl : IsClosed I := by
    obtain ⟨K, hk, he⟩ := isClosed_induced_iff.mp (isClosed_Icc (a := a) (b := b))
    have he' : I = K ∩ F := by
      have h : I = K ∩ V := by
        unfold I
        rw [← he, image_preimage_eq_inter_range, Subtype.range_val]
      exact Subset.antisymm (subset_inter (h.subset.trans inter_subset_left)
        (hIF.trans interior_subset)) ((inter_subset_inter_right _
          (hs.trans inter_subset_right)).trans
          h.symm.subset)
    exact he'.symm ▸ hk.inter hc
  have hbd (y : X) (hy : y ∈ I) (hya : y ≠ a.val) (hyb : y ≠ b.val) : I ∈ 𝓝 y := by
    have hv' : V ∈ 𝓝 y :=
      mem_of_superset (mem_interior_iff_mem_nhds.mp (hIF hy)) (hs.trans inter_subset_right)
    obtain ⟨z, hz, rfl⟩ := hy
    exact ambientNhds (p := z) hv' (Icc_mem_nhds (hz.1.lt_of_ne (fun e ↦ hya
      (congrArg Subtype.val e.symm))) (hz.2.lt_of_ne (fun e ↦ hyb (congrArg Subtype.val e))))
  obtain ⟨W, hw, hw', hw''⟩ := twoEnds hbd hcl (ambientNhds (p := p) hv hi)
  exact ⟨W, hw, hw', hw''.trans (hIF.trans (interior_subset.trans (hs.trans inter_subset_left)))⟩

private theorem intervalChart (x : X) {K : Set X} (hk : K ∈ 𝓝 x)
    [PreconnectedSpace K] [CompactSpace K] [SeparableSpace K] [GeneralizedOrderedSpace K]
    (hne : ¬ HasIsolatedPoint X) : LocalModels.At x (Ici (0 : ℝ)) := by
  have hxi := mem_interior_iff_mem_nhds.mpr hk
  have : Nontrivial K := by
    by_contra! hs
    have he : interior K = {x} := Subset.antisymm (fun y hy ↦
      congrArg Subtype.val (Subsingleton.elim (⟨y, interior_subset hy⟩ : K)
        ⟨x, mem_of_mem_nhds hk⟩)) (singleton_subset_iff.mpr hxi)
    exact hne ⟨x, he ▸ isOpen_interior⟩
  have : EmbeddableInRealLine K :=
    PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine
      GeneralizedOrderedSpace.orderable_of_connected
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_unitInterval_of_connected_compact_nontrivial (X := K)
  have h := (LocalModels.charts_iff e).mpr LocalModels.interval
  let p : interior K := ⟨x, hxi⟩
  have hi := IsOpenEmbedding.inclusion (interior_subset : interior K ⊆ K)
    (isOpen_interior.preimage continuous_subtypeVal)
  exact (LocalModels.At.pull (x := p) hi (h.out _)).push isOpen_interior.isOpenEmbedding_subtypeVal

/-- A path joining endpoints of a small interval sweeps out a compact interval chart. -/
theorem pathHalfLine [LocallyOrderableSpace X] [LocallyPathConnectedSpace X]
    (hne : ¬ HasIsolatedPoint X) : LocalModels.Charts X (Ici (0 : ℝ)) := by
  constructor
  intro x
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨U, ⟨hu, hp⟩, hs⟩ := (path_connected_basis x).mem_iff.mp hv
  let q : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, hx, hi, hu'⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto q) hu)
  have hab := hx.1.trans hx.2
  obtain ⟨p, hpu⟩ := hp.joinedIn a.val (hu' (left_mem_Icc.mpr hab))
    b.val (hu' (right_mem_Icc.mpr hab))
  let f (t : unitInterval) : V := ⟨p t, hs (hpu t)⟩
  have hf : Continuous f := p.continuous.subtype_mk _
  have hsub : Icc a b ⊆ range f :=
    (isPreconnected_range hf).ordConnected.out ⟨0, Subtype.ext p.source⟩ ⟨1, Subtype.ext p.target⟩
  have hk : range p ∈ 𝓝 x := by
    refine mem_of_superset (ambientNhds (p := q) hv hi) ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨t, rfl⟩ := hsub hy
    exact mem_range_self t
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_orderable ⟨o, ht⟩
  have : GeneralizedOrderedSpace (range p) := generalizedOrdered_of_embedding
    (IsEmbedding.inclusion (show range p ⊆ V from range_subset_iff.mpr fun t ↦ hs (hpu t)))
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have := isCompact_iff_compactSpace.mp (isCompact_range p.continuous)
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  exact intervalChart x hk hne

private theorem devDiagonal [LinearOrder X] [OrderTopology X] (hd : IsGδ (diagonal X)) :
    Develop.Developable X := by
  obtain ⟨D, ho, he⟩ := hd.eq_iInter_nat
  have aux (n : ℕ) (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ OrdConnected V ∧
      V ×ˢ V ⊆ D n := by
    have hx : (x, x) ∈ D n := mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨U, W, hu, hw, hxu, hxw, hs⟩ := isOpen_prod_iff.mp (ho n) x x hx
    obtain ⟨V, ⟨⟨hv, hvc⟩, hxv⟩, hsub⟩ :=
      (nhds_basis_isOpen_ordConnected x).mem_iff.mp ((hu.inter hw).mem_nhds ⟨hxu, hxw⟩)
    exact ⟨V, hv, hxv, hvc, fun p hp ↦ hs ⟨(hsub hp.1).1, (hsub hp.2).2⟩⟩
  choose V hv hx hc hs using aux
  have miss (x b : X) (hne : x ≠ b) : ∃ n, ∀ y, x ∈ V n y → b ∉ V n y := by
    have h : (x, b) ∉ ⋂ n, D n := he ▸ (show (x, b) ∉ diagonal X from hne)
    rw [mem_iInter] at h
    obtain ⟨n, hn⟩ := not_forall.mp h
    exact ⟨n, fun y hy hb ↦ hn (hs n y ⟨hy, hb⟩)⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun n y ↦ V (e n).1 y ∩ V (e n).2 y, fun n y ↦
    ⟨(hv _ _).inter (hv _ _), hx _ _, hx _ _⟩, fun x U hu ↦ ?_⟩
  have left : ∃ n, ∀ y, x ∈ V n y → ∀ z ∈ V n y, z ≤ x → z ∈ U := by
    by_cases h : ∃ a, a < x
    · obtain ⟨a, ha, has⟩ := exists_Ioc_subset_of_mem_nhds hu h
      obtain ⟨n, hn⟩ := miss x a ha.ne'
      exact ⟨n, fun y hy z hz hzx ↦ has ⟨lt_of_not_ge fun hza ↦
        hn y hy ((hc n y).out hz hy ⟨hza, ha.le⟩), hzx⟩⟩
    exact ⟨0, fun _ _ z _ hz ↦ (hz.eq_or_lt.resolve_right fun h' ↦ h ⟨z, h'⟩).symm ▸
      mem_of_mem_nhds hu⟩
  have right : ∃ n, ∀ y, x ∈ V n y → ∀ z ∈ V n y, x ≤ z → z ∈ U := by
    by_cases h : ∃ b, x < b
    · obtain ⟨b, hb, hbs⟩ := (nhdsGE_basis_of_exists_gt h).mem_iff.mp (nhdsWithin_le_nhds hu)
      obtain ⟨n, hn⟩ := miss x b hb.ne
      exact ⟨n, fun y hy z hz hxz ↦ hbs ⟨hxz, lt_of_not_ge fun hbz ↦
        hn y hy ((hc n y).out hy hz ⟨hb.le, hbz⟩)⟩⟩
    exact ⟨0, fun _ _ z _ hz ↦ (hz.eq_or_lt.resolve_right fun h' ↦ h ⟨z, h'⟩) ▸
      mem_of_mem_nhds hu⟩
  obtain ⟨l, hl⟩ := left
  obtain ⟨r, hr⟩ := right
  obtain ⟨n, hn⟩ := he' (l, r)
  refine ⟨n, fun y ↦ ?_⟩
  dsimp only
  rw [hn]
  exact fun hy z hz ↦ (le_total z x).elim (hl y hy.1 z hz.1) (hr y hy.2 z hz.2)

/-- A diagonal given by countably many open sets supplies a development for the order topology. -/
theorem metricDiagonal (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hd : IsGδ (diagonal X)) : MetrizableSpace X := by
  have := generalizedOrdered_of_orderable h
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  obtain ⟨o, ht⟩ := h
  have := devDiagonal hd
  have := SatK.sigmaLocallyFiniteBase_of_developable (X := X)
  exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- Restrict a countable diagonal description to each orderable neighbourhood. -/
theorem localMetricDiagonal [LocallyOrderableSpace X] (hd : IsGδ (diagonal X)) :
    LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  exact ⟨U, hu, metricDiagonal ho
    (gdeltaDiagonal_of_injective continuous_subtypeVal Subtype.val_injective hd)⟩

private theorem rootOfCover [NormalSpace X] {ι : Type*} {R : X → X → Prop}
    (U : ι → Set X) (hu : ∀ i, IsOpen (U i)) (hl : LocallyFinite U)
    (hc : ⋃ i, U i = univ) (hr : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y) :
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z := by
  classical
  obtain ⟨V, hv, -, hs⟩ := exists_iUnion_eq_closure_subset hu hl.point_finite hc
  let P (x y : X) := ∀ i, y ∈ closure (V i) → x ∈ U i
  refine ⟨fun x y ↦ P x y ∧ P y x, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · obtain ⟨W, hw, hf⟩ := hl x
    let J := {i | (U i ∩ W).Nonempty}
    let B (i : ι) := if x ∈ U i then U i else (closure (V i))ᶜ
    have hb (i : ι) : B i ∈ 𝓝 x := by
      unfold B
      split
      · exact (hu _).mem_nhds ‹_›
      · exact isClosed_closure.isOpen_compl.mem_nhds (mt (@hs i x) ‹_›)
    obtain ⟨A, ha, ho, hx⟩ := mem_nhds_iff.mp
      (inter_mem hw ((biInter_mem (s := B) hf).mpr fun i _ ↦ hb i))
    have aux (y : X) (hy : y ∈ A) (z : X) (hz : z ∈ A) : P y z := by
      intro i hi
      have hj : i ∈ J := ⟨z, hs i hi, (ha hz).1⟩
      have hy' : y ∈ B i := mem_iInter₂.mp (ha hy).2 i hj
      have hz' : z ∈ B i := mem_iInter₂.mp (ha hz).2 i hj
      by_cases h : x ∈ U i
      · simpa [B, h] using hy'
      · exact False.elim ((show z ∉ closure (V i) by simpa [B, h] using hz') hi)
    exact ⟨A, ho, hx, fun y hy z hz ↦ ⟨aux y hy z hz, aux z hz y hy⟩⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ y : y ∈ ⋃ i, V i)
  exact hr i x (hxy.1 i (subset_closure hi)) z (hyz.2 i (subset_closure hi))

omit [TopologicalSpace X] in
private theorem anchors (U : X → Set X) (hu : ∀ x, x ∈ U x) :
    ∃ D : Set X, (∀ i, (D ∩ U i).Subsingleton) ∧
      ∀ x : X, ∃ d ∈ D, ∃ i, d ∈ U i ∧ x ∈ U i := by
  let F := {D : Set X | ∀ i, (D ∩ U i).Subsingleton}
  obtain ⟨D, hd, hm⟩ := zorn_subset F (by
    intro C hc hC
    refine ⟨⋃₀ C, fun i x hx y hy ↦ ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp hx.1
    obtain ⟨B, hb, hyb⟩ := mem_sUnion.mp hy.1
    rcases hC.total ha hb with h | h
    · exact hc hb i ⟨h hxa, hx.2⟩ ⟨hyb, hy.2⟩
    exact hc ha i ⟨hxa, hx.2⟩ ⟨h hyb, hy.2⟩)
  refine ⟨D, hd, fun x ↦ ?_⟩
  by_contra! hn
  have hi : insert x D ∈ F := by
    rintro i a ⟨rfl | ha, ha'⟩ b ⟨rfl | hb, hb'⟩
    · rfl
    · exact (hn b hb i hb' ha').elim
    · exact (hn a ha i ha' hb').elim
    exact hd i ⟨ha, ha'⟩ ⟨hb, hb'⟩
  exact hn x (hm hi (subset_insert x D) (mem_insert _ _)) x (hu x) (hu x)

omit [TopologicalSpace X] in
private theorem nearLeft [LinearOrder X] {U : X → Set X} (hc : ∀ i, OrdConnected (U i))
    {D : Set X} (hd : ∀ i, (D ∩ U i).Subsingleton) (W : Set X) :
    {d : D | (∀ y ∈ W, d.val < y) ∧ ∃ i, d.val ∈ U i ∧ (U i ∩ W).Nonempty}.Subsingleton := by
  have aux (d e : D) (h : ∃ i, d.val ∈ U i ∧ (U i ∩ W).Nonempty)
      (he : ∀ y ∈ W, e.val < y) (hle : d.val ≤ e.val) : d = e := by
    obtain ⟨i, hi, y, hy, hyw⟩ := h
    exact Subtype.ext (hd i ⟨d.property, hi⟩
      ⟨e.property, (hc i).out hi hy ⟨hle, (he _ hyw).le⟩⟩)
  intro d hd e he
  exact (le_total d.val e.val).elim (aux d e hd.2 he.1) fun h ↦ (aux e d he.2 hd.1 h).symm

omit [TopologicalSpace X] in
private theorem sameSide [LinearOrder X] {U : X → Set X} (hc : ∀ i, OrdConnected (U i))
    {d x y : X} (hx : ∃ i, d ∈ U i ∧ x ∈ U i) (hy : ∃ i, d ∈ U i ∧ y ∈ U i)
    (hxd : x < d) (hyd : y < d) : ∃ i, x ∈ U i ∧ y ∈ U i := by
  obtain ⟨i, hid, hi⟩ := hx
  obtain ⟨j, hjd, hj⟩ := hy
  rcases le_total x y with h | h
  · exact ⟨i, hi, (hc i).out hi hid ⟨h, hyd.le⟩⟩
  exact ⟨j, (hc j).out hj hjd ⟨h, hxd.le⟩, hj⟩

/-- Split the stars of a maximal separated family into one-sided pieces and central
neighbourhoods. Each convex cover member meets at most three stars. -/
theorem strongCollectionwise [h : GeneralizedOrderedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  obtain ⟨o, ho⟩ := h.out
  constructor
  intro R hr
  have aux (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ OrdConnected U ∧
      ∀ y ∈ U, ∀ z ∈ U, R y z := by
    obtain ⟨W, hw, hx, hrw⟩ := hr x
    refine ⟨ordConnectedComponent W x, isOpen_iff_mem_nhds.mpr ?_,
      self_mem_ordConnectedComponent.mpr hx, inferInstance,
      fun y hy z hz ↦ hrw y (ordConnectedComponent_subset hy) z (ordConnectedComponent_subset hz)⟩
    intro y hy
    obtain ⟨V, hv, hv', hs⟩ := ho y _ (hw.mem_nhds (ordConnectedComponent_subset hy))
    rw [ordConnectedComponent_eq hy]
    exact mem_of_superset hv (subset_ordConnectedComponent (mem_of_mem_nhds hv) hs)
  choose U hu hx hc hR using aux
  obtain ⟨D, hd, hD⟩ := anchors U hx
  let S (d : D) := {x : X | ∃ i, d.val ∈ U i ∧ x ∈ U i}
  have hs (d : D) : IsOpen (S d) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨i, hi, hxi⟩
    exact mem_of_superset ((hu i).mem_nhds hxi) fun y hy ↦ ⟨i, hi, hy⟩
  let V : D × Option Bool → Set X
    | (d, none) => U d
    | (d, some false) => S d ∩ Iio d.val
    | (d, some true) => S d ∩ Ioi d.val
  have hdual (i : Xᵒᵈ) : OrdConnected (α := Xᵒᵈ) (U i) := (hc i).dual
  apply rootOfCover V
  · rintro ⟨d, _ | (_ | _)⟩
    · exact hu _
    · exact (hs d).inter (SatV1.isOpen_Iio_of_convex_nhds ho _)
    · exact (hs d).inter (SatV1.isOpen_Ioi_of_convex_nhds ho _)
  · intro x
    have hl := (nearLeft hc hd (U x)).finite
    have hr := (nearLeft (X := Xᵒᵈ) (U := U) hdual hd (U x)).finite
    have hm : {d : D | d.val ∈ U x}.Subsingleton :=
      fun d hd' e he ↦ Subtype.ext (hd x ⟨d.property, hd'⟩ ⟨e.property, he⟩)
    refine ⟨U x, (hu x).mem_nhds (hx x), (((hl.union hr).union hm.finite).prod
      (finite_univ (α := Option Bool))).subset ?_⟩
    rintro ⟨d, t⟩ ⟨y, hy, hyx⟩
    have hsy : y ∈ S d := by
      match t with
      | none => exact ⟨d, hx _, hy⟩
      | some false => exact hy.1
      | some true => exact hy.1
    obtain ⟨i, hi, hiy⟩ := hsy
    refine ⟨?_, trivial⟩
    by_cases hdx : d.val ∈ U x
    · exact Or.inr hdx
    left
    rcases lt_or_ge d.val y with hdy | hyd
    · exact Or.inl ⟨fun z hz ↦ lt_of_not_ge fun hzd ↦
        hdx ((hc x).out hz hyx ⟨hzd, hdy.le⟩), i, hi, y, hiy, hyx⟩
    exact Or.inr ⟨fun z hz ↦ lt_of_not_ge fun hdz ↦
      hdx ((hc x).out hyx hz ⟨hyd, hdz⟩), i, hi, y, hiy, hyx⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨d, hd', i, hi, hxi⟩ := hD x
    let p : D := ⟨d, hd'⟩
    apply mem_iUnion.mpr
    rcases lt_trichotomy x d with h | h | h
    · exact ⟨(p, some false), ⟨i, hi, hxi⟩, h⟩
    · exact ⟨(p, none), h.symm ▸ hx d⟩
    exact ⟨(p, some true), ⟨i, hi, hxi⟩, h⟩
  · rintro ⟨d, _ | (_ | _)⟩ x hx y hy
    · exact hR _ x hx y hy
    · obtain ⟨i, hi, hj⟩ := sameSide hc hx.1 hy.1 hx.2 hy.2
      exact hR i x hi y hj
    obtain ⟨i, hi, hj⟩ := sameSide (X := Xᵒᵈ) (U := U) hdual hx.1 hy.1 hx.2 hy.2
    exact hR i x hi y hj

end TopologyByExample.LocallyOrderableSpace
