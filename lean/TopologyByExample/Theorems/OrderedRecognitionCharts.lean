/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedRecognitionCompact
public import TopologyByExample.Theorems.LongRecognitionClassification
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Spaces.TinyBundle010
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Theorems.CutMore
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.LocalOrder
import all TopologyByExample.Theorems.CutPointCharacterisations

/-!
# Local charts from paths in locally orderable spaces

A nonconstant path in a homogeneous space supplies line charts. A cut point in a
path connected space forces path images to give neighbourhoods, and hence supplies
half-line charts. Both assertions require local orderability and unique sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.OrderedRecognition

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- With unique sequential limits, first-countable local models force Hausdorffness. -/
theorem hausdorffCharts [FirstCountableTopology Y] [UniqueSequentialLimitsSpace X]
    (h : LocalModels.Charts X Y) : T2Space X := by
  have : FirstCountableTopology X := by
    constructor
    intro x
    obtain ⟨e, he⟩ := h.out x
    have hn : map e.symm (𝓝 (e x)) = 𝓝 x := by
      rw [e.symm.map_nhds_eq (e.map_source he), e.left_inv he]
    rw [← hn]
    infer_instance
  exact t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

variable [LocallyOrderableSpace X] [UniqueSequentialLimitsSpace X]

omit [UniqueSequentialLimitsSpace X] in
private theorem inside [Nonempty Y] {f : Y → X} (hf : IsEmbedding f)
    (h : LocalModels.Charts Y ℝ) : ∃ x : X, LocalModels.At x ℝ := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨f y, (h.out y).push ⟨hf, openManifold hf.continuous hf.injective h⟩⟩

/-- Homogeneity propagates a chart in a nonconstant path image to the whole space. -/
theorem homogeneous [HomogeneousSpace X] (hn : ¬TotallyPathDisconnectedSpace X) :
    LocalModels.Charts X ℝ := by
  rw [totallyPathDisconnectedSpace_iff] at hn
  push Not at hn
  obtain ⟨x, y, ⟨p⟩, hxy⟩ := hn
  have : Nontrivial (range p) :=
    ⟨⟨⟨x, 0, p.source⟩, ⟨y, 1, p.target⟩, fun h ↦ hxy (congrArg Subtype.val h)⟩⟩
  have hex : ∃ x : X, LocalModels.At x ℝ := by
    rcases arc_or_circle p.continuous with h | h
    · obtain ⟨e⟩ := h
      have : Nonempty (Ioo (0 : ℝ) 1) := (nonempty_Ioo.mpr zero_lt_one).to_subtype
      have hi : IsEmbedding (inclusion (Ioo_subset_Icc_self (a := (0 : ℝ)) (b := 1))) :=
        IsEmbedding.inclusion _
      apply inside (IsEmbedding.subtypeVal.comp (e.symm.isEmbedding.comp hi))
      exact ⟨fun t ↦ LocalModels.At.pull isOpen_Ioo.isOpenEmbedding_subtypeVal
        (LocalModels.self t.val)⟩
    · obtain ⟨e⟩ := h
      exact inside (IsEmbedding.subtypeVal.comp e.symm.isEmbedding) LocalModels.circle
  obtain ⟨z, hz⟩ := hex
  constructor
  intro w
  obtain ⟨e, he⟩ := HomogeneousSpace.out z w
  exact he ▸ hz.map e

omit [LocallyOrderableSpace X] [UniqueSequentialLimitsSpace X] in
private theorem crosses {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) {A : Set X} (ha : IsPreconnected A)
    {x z : X} (hx : x ∈ A) (hz : z ∈ A) (hxu : x ∈ U) (hzv : z ∈ V) :
    ¬A ⊆ U ∪ V := by
  intro hs
  obtain ⟨_, _, h1, h2⟩ := ha U V hu hv hs ⟨x, hx, hxu⟩ ⟨z, hz, hzv⟩
  exact disjoint_left.mp hd h1 h2

omit [LocallyOrderableSpace X] [UniqueSequentialLimitsSpace X] in
private theorem between [LinearOrder Y] [OrderTopology Y] [PreconnectedSpace Y]
    {U V : Set X} {q : X} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (he : U ∪ V = ({q} : Set X)ᶜ)
    {f : Y → X} (hf : IsEmbedding f) {t : Y} (ht : f t = q)
    {x z : Y} (hx : f x ∈ U) (hz : f z ∈ V) :
    (x < t ∧ t < z) ∨ (z < t ∧ t < x) := by
  have hit {D : Set Y} (hc : IsPreconnected D) (h1 : x ∈ D) (h2 : z ∈ D) : t ∈ D := by
    by_contra hn
    apply crosses hu hv hd (hc.image _ hf.continuous.continuousOn)
      (mem_image_of_mem f h1) (mem_image_of_mem f h2) hx hz
    rw [he]
    rintro _ ⟨a, ha, rfl⟩ h
    exact hn ((hf.injective ((show f a = q from h).trans ht.symm)) ▸ ha)
  have nx : x ≠ t := by
    have h : f x ∈ U ∪ V := Or.inl hx
    rw [he] at h
    exact fun heq ↦ h ((congrArg f heq).trans ht)
  have nz : z ≠ t := by
    have h : f z ∈ U ∪ V := Or.inr hz
    rw [he] at h
    exact fun heq ↦ h ((congrArg f heq).trans ht)
  rcases le_total x z with h | h
  · obtain ⟨a, b⟩ := hit (CompactHausdorff.isPreconnected_Icc_of_preconnectedSpace h)
      (left_mem_Icc.mpr h) (right_mem_Icc.mpr h)
    exact Or.inl ⟨lt_of_le_of_ne a nx, lt_of_le_of_ne b nz.symm⟩
  · obtain ⟨a, b⟩ := hit (CompactHausdorff.isPreconnected_Icc_of_preconnectedSpace h)
      (right_mem_Icc.mpr h) (left_mem_Icc.mpr h)
    exact Or.inr ⟨lt_of_le_of_ne a nz, lt_of_le_of_ne b nx.symm⟩

omit [LocallyOrderableSpace X] [UniqueSequentialLimitsSpace X] in
private theorem orderedSide [LinearOrder Y] [OrderTopology Y] [PreconnectedSpace Y]
    {U V : Set X} {q : X} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (he : U ∪ V = ({q} : Set X)ᶜ)
    {f : Y → X} (hf : IsEmbedding f) {t : Y} (ht : f t = q)
    {x y z : Y} (hx : f x ∈ U) (hy : f y ∈ U) (hz : f z ∈ V)
    (hc : IsPreconnected (({x} : Set Y)ᶜ)) {A : Set Y}
    (hp : IsPreconnected A) (ha : x ∈ A) (hb : z ∈ A) : y ∈ A := by
  by_cases hxy : y = x
  · exact hxy.symm ▸ ha
  have hzx : z ≠ x := fun h ↦ disjoint_left.mp hd (h.symm ▸ hx) hz
  have h1 : y ≤ x → x ≤ z → False := fun h h' ↦
    hc.Icc_subset (show y ∈ ({x} : Set Y)ᶜ from hxy) hzx ⟨h, h'⟩ rfl
  have h2 : z ≤ x → x ≤ y → False := fun h h' ↦
    hc.Icc_subset (show z ∈ ({x} : Set Y)ᶜ from hzx) hxy ⟨h, h'⟩ rfl
  have h3 := between hu hv hd he hf ht hx hz
  have h4 := between hu hv hd he hf ht hy hz
  rcases le_total x z with hxz | hzx
  · exact hp.Icc_subset ha hb (by constructor <;> grind)
  · exact hp.Icc_subset hb ha (by constructor <;> grind)

local instance : PathConnectedSpace I :=
  isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)

private theorem side {U V : Set X} {q : X} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (he : U ∪ V = ({q} : Set X)ᶜ)
    {x y z : X} (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ V)
    {f : I → X} (hf : Continuous f) (hn : range f ∉ 𝓝 x) (hy' : y ∈ range f)
    {A : Set X} (ha : IsPreconnected A) (hs : A ⊆ range f) (hx' : x ∈ A) (hz' : z ∈ A) :
    y ∈ A := by
  have hq : q ∈ A := by
    by_contra hn
    apply crosses hu hv hd ha hx' hz' hx hz
    rw [he]
    exact fun _ h heq ↦ hn ((show _ = q from heq) ▸ h)
  obtain ⟨ht, -, hp⟩ := curve hf
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have : PreconnectedSpace (range f) := Subtype.preconnectedSpace (isPreconnected_range hf)
  have : LocallyOrderableSpace (range f) :=
    localOrder (IsEmbedding.subtypeVal (p := (· ∈ range f)))
  let a : range f := ⟨x, hs hx'⟩
  have ea : Endpoint a := endpoint IsEmbedding.subtypeVal (by rw [Subtype.range_val]; exact hn)
  obtain ⟨o, ho⟩ := ea.order
  let D : Set (range f) := Subtype.val ⁻¹' A
  have hc : IsPreconnected D := by
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [show Subtype.val '' D = A by
      dsimp [D]
      rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_self_of_subset_left hs]]
    exact ha
  exact orderedSide hu hv hd he IsEmbedding.subtypeVal (t := (⟨q, hs hq⟩ : range f))
    (y := ⟨y, hy'⟩) (z := ⟨z, hs hz'⟩) rfl hx hy hz ea.noncut hc hx' hz'

variable [PathPreconnectedSpace X] [HasCutPoint X]

private theorem neighbourhood (x : X) :
    ∃ f : I → X, Continuous f ∧ range f ∈ 𝓝 x := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  obtain ⟨q, hq⟩ := HasCutPoint.exists_point (X := X)
  obtain ⟨U, V, hu, hv, hU, hV, hd, he⟩ :=
    Characterisations.exists_separation_of_not_isPreconnected isClosed_singleton hq
  by_contra! hn
  have impossible (A B : Set X) (ha : IsOpen A) (hb : IsOpen B) (hb' : B.Nonempty)
      (hdis : Disjoint A B) (hcov : A ∪ B = ({q} : Set X)ᶜ) (hx : x ∈ A) : False := by
    obtain ⟨z, hz⟩ := hb'
    obtain ⟨p⟩ := PathPreconnectedSpace.joined x z
    apply hn p p.continuous
    refine mem_of_superset (ha.mem_nhds hx) fun y hy ↦ ?_
    obtain ⟨r⟩ := PathPreconnectedSpace.joined z y
    exact side ha hb hdis hcov hx hy hz (p.trans r).continuous
      (hn _ (p.trans r).continuous) ⟨1, (p.trans r).target⟩
      (isPreconnected_range p.continuous) (by rw [Path.trans_range]; exact subset_union_left)
      ⟨0, p.source⟩ ⟨1, p.target⟩
  by_cases hx : x = q
  · subst x
    obtain ⟨u, hu'⟩ := hU
    obtain ⟨v, hv'⟩ := hV
    obtain ⟨p⟩ := PathPreconnectedSpace.joined u q
    obtain ⟨r⟩ := PathPreconnectedSpace.joined q v
    let f := p.trans r
    have hm : q ∈ range f := by
      rw [show f = p.trans r from rfl, Path.trans_range]
      exact Or.inl ⟨1, p.target⟩
    obtain ⟨ht, -, hp⟩ := curve f.continuous
    have : PreconnectedSpace (range f) := Subtype.preconnectedSpace
      (isPreconnected_range f.continuous)
    let t : range f := ⟨q, hm⟩
    have et : Endpoint t := endpoint IsEmbedding.subtypeVal
      (by rw [Subtype.range_val]; exact hn _ f.continuous)
    have hc := et.noncut.image Subtype.val continuous_subtypeVal.continuousOn
    apply crosses hu hv hd hc (x := u) (z := v) _ _ hu' hv'
    · rw [he]
      rintro _ ⟨a, ha, rfl⟩ heq
      exact ha (Subtype.ext heq)
    · refine ⟨⟨u, 0, f.source⟩, ?_, rfl⟩
      intro h
      have h' : u ∈ U ∪ V := Or.inl hu'
      rw [he] at h'
      exact h' (congrArg Subtype.val h)
    · refine ⟨⟨v, 1, f.target⟩, ?_, rfl⟩
      intro h
      have h' : v ∈ U ∪ V := Or.inr hv'
      rw [he] at h'
      exact h' (congrArg Subtype.val h)
  have h : x ∈ U ∪ V := by rw [he]; exact hx
  exact h.elim (impossible U V hu hv hV hd he)
    (impossible V U hv hu hU hd.symm ((union_comm _ _).trans he))

/-- A cut point forces local path connectedness throughout a path connected locally
orderable space with unique sequential limits. -/
theorem cutLocalPath : LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U hu hx
  obtain ⟨f, hf, hn⟩ := neighbourhood x
  have : LocallyPathConnectedSpace (range f) := (curve hf).2.2
  let p : range f := ⟨x, mem_of_mem_nhds hn⟩
  obtain ⟨V, ⟨hv, hp⟩, hs⟩ :=
    (path_connected_basis p).mem_iff.mp ((continuous_subtypeVal.tendsto p) (hu.mem_nhds hx))
  have h : Subtype.val '' V ∈ 𝓝 p.val := by
    rw [← nhdsWithin_eq_nhds.mpr (show range f ∈ 𝓝 p.val from hn), ← map_nhds_subtypeVal p]
    exact image_mem_map hv
  exact mem_of_superset h ((hp.image continuous_subtypeVal).subset_pathComponentIn
    ⟨p, mem_of_mem_nhds hv, rfl⟩ (image_subset_iff.mpr hs))

/-- A cut point also forces half-line charts. -/
theorem cutHalfLine : LocalModels.Charts X (Ici (0 : ℝ)) := by
  have : LocallyPathConnectedSpace X := cutLocalPath
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  apply LocallyOrderableSpace.pathHalfLine
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have hu := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
  obtain ⟨q, hq⟩ := HasCutPoint.exists_point (X := X)
  have hqx : q = x := show q ∈ ({x} : Set X) from hu.symm ▸ mem_univ q
  rw [hqx, hu, compl_univ] at hq
  exact hq isPreconnected_empty

end TopologyByExample.OrderedRecognition

namespace TopologyByExample.OrderedRecognition

variable {X : Type*} [TopologicalSpace X]

/-- Connected separable one-manifolds with boundary are second countable. -/
theorem separableCharts [T2Space X] [PreconnectedSpace X] [SeparableSpace X]
    (h : LocalModels.Charts X (Ici (0 : ℝ))) : SecondCountableTopology X := by
  by_cases hc : CompactSpace X
  · exact compactCharts h
  have := LocalModels.half_compact h
  have := LocalModels.half_order h
  obtain ⟨f, hf⟩ := (PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine
    (noncompact hc)).out
  exact hf.isInducing.secondCountableTopology

section Classification

variable [LocallyOrderableSpace X] [UniqueSequentialLimitsSpace X]

/-- The connected homogeneous case with a nonconstant path. -/
theorem homogeneousClassification [PreconnectedSpace X] [HomogeneousSpace X]
    (hn : ¬TotallyPathDisconnectedSpace X) :
    Nonempty (X ≃ₜ ℝ) ∨ Nonempty (X ≃ₜ Circle) ∨
      Nonempty (X ≃ₜ LongLine) ∨ Nonempty (X ≃ₜ OpenLongRay) := by
  have h : LocalModels.Charts X ℝ := homogeneous hn
  have : T2Space X := hausdorffCharts h
  by_cases hs : SeparableSpace X
  · have : SecondCountableTopology X := separableCharts (halfLineCharts_of_line h)
    have he : ¬IsEmpty X := fun hem ↦ hn ⟨fun x ↦ hem.elim x⟩
    exact (Characterisations.connected_oneManifold h he).imp_right Or.inl
  refine Or.inr (Or.inr ?_)
  by_cases hc : CountablyCompactSpace X
  · exact Or.inl (LongRecognition.longLine h hs)
  · exact Or.inr (LongRecognition.openLongRay h hs hc)

/-- The six possible types in the path connected case with a cut point. -/
theorem cutClassification [PathPreconnectedSpace X] [HasCutPoint X] :
    Nonempty (X ≃ₜ I) ∨ Nonempty (X ≃ₜ Ico (0 : ℝ) 1) ∨ Nonempty (X ≃ₜ ℝ) ∨
      Nonempty (X ≃ₜ LongRay) ∨ Nonempty (X ≃ₜ LongLine) ∨ Nonempty (X ≃ₜ OpenLongRay) := by
  have h : LocalModels.Charts X (Ici (0 : ℝ)) := cutHalfLine
  have : T2Space X := hausdorffCharts h
  by_cases hs : SeparableSpace X
  · have : SecondCountableTopology X := separableCharts h
    obtain ⟨q, -⟩ := HasCutPoint.exists_point (X := X)
    rcases Characterisations.connected_oneManifold_with_boundary h (fun he ↦ he.elim q)
      with h1 | h2 | h3 | h4
    · exact Or.inl h1
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr (Or.inl h3))
    · obtain ⟨e⟩ := h4
      exact (CutMore.circle ((Homeomorph.hasCutPoint_iff e).mp inferInstance)).elim
  exact Or.inr (Or.inr (Or.inr (LongRecognition.halfLineTrichotomy h hs)))

end Classification

section LongCircle

local instance : PathConnectedSpace I :=
  isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)

variable [LocallyOrderableSpace X] [T2Space X] [PathPreconnectedSpace X]

omit [LocallyOrderableSpace X] in
private theorem noIsolation (hn : ¬SeparableSpace X) : ¬HasIsolatedPoint X := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have hu := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
  apply hn
  apply isSeparable_univ_iff.mp
  rw [← hu]
  exact (countable_singleton x).isSeparable

private theorem puncturePath (p : X) (h : ¬LocalModels.At p (Ici (0 : ℝ))) :
    PathPreconnectedSpace (({p} : Set X)ᶜ : Set X) := by
  have : UniqueSequentialLimitsSpace X := ⟨fun h₁ h₂ ↦ tendsto_nhds_unique h₁ h₂⟩
  constructor
  intro a b
  obtain ⟨l⟩ := PathPreconnectedSpace.joined a.val p
  obtain ⟨r⟩ := PathPreconnectedSpace.joined p b.val
  let f := l.trans r
  let K := range f
  have hp : p ∈ K := by
    dsimp only [K, f]
    rw [Path.trans_range]
    exact Or.inl ⟨1, l.target⟩
  let x : K := ⟨p, hp⟩
  let y : K := ⟨a.val, 0, f.source⟩
  let z : K := ⟨b.val, 1, f.target⟩
  have hy : y ≠ x := fun he ↦ a.property (congrArg Subtype.val he)
  have hz : z ≠ x := fun he ↦ b.property (congrArg Subtype.val he)
  have : Nontrivial K := ⟨⟨y, x, hy⟩⟩
  obtain ⟨ht, _, hl⟩ := curve f.continuous
  have : PreconnectedSpace K := Subtype.preconnectedSpace (isPreconnected_range f.continuous)
  have hn : K ∉ 𝓝 p := by
    intro hk
    have hh : LocalModels.Charts K (Ici (0 : ℝ)) := by
      rcases arc_or_circle f.continuous with h1 | h2
      · obtain ⟨e⟩ := h1
        exact (LocalModels.charts_iff e).mpr LocalModels.interval
      · obtain ⟨e⟩ := h2
        exact (LocalModels.charts_iff e).mpr (halfLineCharts_of_line LocalModels.circle)
    let q : interior K := ⟨p, mem_interior_iff_mem_nhds.mpr hk⟩
    have hi := IsOpenEmbedding.inclusion (interior_subset : interior K ⊆ K)
      (isOpen_interior.preimage continuous_subtypeVal)
    exact h ((LocalModels.At.pull (x := q) hi (hh.out _)).push
      isOpen_interior.isOpenEmbedding_subtypeVal)
  have he : Endpoint x := endpoint IsEmbedding.subtypeVal (by rw [Subtype.range_val]; exact hn)
  let D := ({x} : Set K)ᶜ
  have : PreconnectedSpace D := Subtype.preconnectedSpace he.noncut
  have : LocallyPathConnectedSpace D :=
    (show IsOpen D from isClosed_singleton.isOpen_compl).locallyPathConnectedSpace
  have : PathPreconnectedSpace D := pathPreconnectedSpace_of_locallyPathConnectedSpace
  let g : D → (({p} : Set X)ᶜ : Set X) :=
    fun u ↦ ⟨u.val.val, fun he ↦ u.property (Subtype.ext he)⟩
  have hg : Continuous g := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  exact (PathPreconnectedSpace.joined (⟨y, hy⟩ : D) ⟨z, hz⟩).map hg

private theorem punctureNotCountablyCompact (p : X) (hn : ¬SeparableSpace X) :
    ¬CountablyCompactSpace (({p} : Set X)ᶜ : Set X) := by
  intro h
  have : UniqueSequentialLimitsSpace X := ⟨fun h₁ h₂ ↦ tendsto_nhds_unique h₁ h₂⟩
  let U := ({p} : Set X)ᶜ
  obtain ⟨y, hy⟩ : U.Nonempty := by
    by_contra he
    have hu : ({p} : Set X) = univ := eq_univ_of_forall fun z ↦
      by_contra fun hz ↦ he ⟨z, hz⟩
    exact noIsolation hn ⟨p, hu.symm ▸ isOpen_univ⟩
  obtain ⟨f⟩ := PathPreconnectedSpace.joined p y
  let K := range f
  have hK : IsClosed K := (isCompact_range f.continuous).isClosed
  have : SecondCountableTopology K := (curve f.continuous).2.1
  have : SecondCountableTopology (K ∩ U : Set X) :=
    (IsEmbedding.inclusion (inter_subset_left : K ∩ U ⊆ K)).isInducing.secondCountableTopology
  have hcc : IsCountablyCompact (K ∩ U) := by
    have hc : IsClosed ((Subtype.val : U → X) ⁻¹' K) := hK.preimage continuous_subtypeVal
    simpa only [image_preimage_eq_inter_range, Subtype.range_val] using
      hc.isCountablyCompact.image continuous_subtypeVal
  have hl : IsLindelof (K ∩ U) := isLindelof_iff_lindelofSpace.mpr inferInstance
  have hc := (hl.isCompact hcc).isClosed
  have hp : p ∈ K := ⟨0, f.source⟩
  have hy' : y ∈ K := ⟨1, f.target⟩
  obtain ⟨w, hw, hwu, hwn⟩ := (isPreconnected_range f.continuous) U (K ∩ U)ᶜ
    isClosed_singleton.isOpen_compl hc.isOpen_compl
    (fun _ _ ↦ or_iff_not_imp_left.mpr fun hu h' ↦ hu h'.2)
    ⟨y, hy', hy⟩ ⟨p, hp, fun h' ↦ h'.2 rfl⟩
  exact hwn ⟨hw, hwu⟩

end LongCircle

/-- A nonseparable regular path connected locally orderable space without half-line
charts is a long circle. -/
theorem longCircle [LocallyOrderableSpace X] [RegularSpace X] [PathPreconnectedSpace X]
    (hn : ¬SeparableSpace X) (hh : ¬LocalModels.Charts X (Ici (0 : ℝ))) :
    Nonempty (X ≃ₜ OnePoint OpenLongRay) := by
  have : T2Space X := LocallyOrderableSpace.tychonoff.2
  have : CompactSpace X := by
    by_contra hc
    have := locallyPathConnectedSpace_of_exists_linearOrder (noncompact hc)
    exact hh (LocallyOrderableSpace.pathHalfLine (noIsolation hn))
  obtain ⟨p, hp⟩ : ∃ p : X, ¬LocalModels.At p (Ici (0 : ℝ)) := by
    by_contra! h
    exact hh ⟨h⟩
  let U := ({p} : Set X)ᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have : PathPreconnectedSpace U := puncturePath p hp
  have : LocallyConnectedSpace X := LocallyOrderableSpace.connectedLocal
  have : LocallyConnectedSpace U := hu.locallyConnectedSpace
  have : LocallyCompactSpace U := hu.locallyCompactSpace
  have ho : ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder := by
    apply orderedUnion
    intro K hk hc
    have hproper : (Subtype.val : U → X) '' K ≠ univ := by
      intro he
      obtain ⟨x, _, hx⟩ := he.symm ▸ mem_univ p
      exact x.property hx
    exact (Homeomorph.linearlyOrderable_iff (IsEmbedding.subtypeVal.homeomorphImage K)).mpr
      (properOrder (hk.image continuous_subtypeVal)
        (hc.isPreconnected.image _ continuous_subtypeVal.continuousOn) hproper)
  have hs : ¬SeparableSpace U := by
    intro h
    apply hn
    apply isSeparable_univ_iff.mp
    rw [← union_compl_self ({p} : Set X)]
    exact (countable_singleton p).isSeparable.union (IsSeparable.of_subtype U)
  have hnc : ¬CountablyCompactSpace U := punctureNotCountablyCompact p hn
  rcases LongRecognition.trichotomyOfOrder ho hs with h1 | h2 | h3
  · obtain ⟨e⟩ := h1
    exact (hnc ((Homeomorph.countablyCompactSpace_iff e).mpr
      (countablyCompactSpace_of_omegaBounded LongRay.omegaBounded))).elim
  · obtain ⟨e⟩ := h2
    exact (hnc ((Homeomorph.countablyCompactSpace_iff e).mpr inferInstance)).elim
  obtain ⟨e⟩ := h3
  let d : OnePoint U ≃ₜ X := OnePoint.equivOfIsEmbeddingOfRangeEq p
    Subtype.val IsEmbedding.subtypeVal (Subtype.range_val (s := U))
  exact ⟨d.symm.trans e.onePointCongr⟩

end TopologyByExample.OrderedRecognition
