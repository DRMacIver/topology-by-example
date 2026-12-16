/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.MillerFreshPoints
public import TopologyByExample.Theorems.MillerVerticalFibres
public import TopologyByExample.Theorems.SparseTwin006

/-!
# `TopologyByExample.Theorems.MillerStageCurves`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerBaireSections
section _Consolidated_001

/-!
# Uncountable sections of dense G-delta subsets of products

A dense G-delta subset of a product of Baire spaces has dense vertical
sections for a dense set of first coordinates, when the second factor has
a countable base. If the second factor is nonempty, T1, and has no isolated
points, each such section is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BaireSections

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open dense subset of a product meets every nonempty open vertical window
over a dense open set of horizontal coordinates. -/
theorem open_dense_projection_window {U : Set (X × Y)} (hUo : IsOpen U)
    (hUd : Dense U) {V : Set Y} (hVo : IsOpen V) (hVn : V.Nonempty) :
    IsOpen (Prod.fst '' (U ∩ Prod.snd ⁻¹' V)) ∧
      Dense (Prod.fst '' (U ∩ Prod.snd ⁻¹' V)) := by
  refine ⟨isOpenMap_fst _ (hUo.inter (hVo.preimage continuous_snd)), ?_⟩
  apply dense_iff_inter_open.mpr
  intro W hWo hWn
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, hxy⟩ :=
    hUd.inter_open_nonempty (W ×ˢ V) (hWo.prod hVo) (hWn.prod hVn)
  exact ⟨x, hx, (x, y), ⟨hxy, hy⟩, rfl⟩

/-- Dense G-delta sets have dense vertical sections over a dense set of points
in a Baire first factor, if the Baire second factor has a countable base. -/
theorem dense_setOf_dense_section [BaireSpace X] [BaireSpace Y]
    [SecondCountableTopology Y] {S : Set (X × Y)} (hSg : IsGδ S) (hSd : Dense S) :
    Dense {x : X | Dense ((fun y : Y ↦ (x, y)) ⁻¹' S)} := by
  obtain ⟨U, hUo, hSU⟩ := hSg.eq_iInter_nat
  have hUd (n : ℕ) : Dense (U n) := hSd.mono (by
    rw [hSU]
    exact iInter_subset U n)
  let A (i : ℕ × countableBasis Y) : Set X :=
    Prod.fst '' (U i.1 ∩ Prod.snd ⁻¹' (i.2 : Set Y))
  have hA (i : ℕ × countableBasis Y) : IsOpen (A i) ∧ Dense (A i) :=
    open_dense_projection_window (hUo i.1) (hUd i.1)
      (isOpen_of_mem_countableBasis i.2.property)
      (nonempty_of_mem_countableBasis i.2.property)
  apply (dense_iInter_of_isOpen (fun i ↦ (hA i).1) (fun i ↦ (hA i).2)).mono
  intro x hx
  have hd (n : ℕ) : Dense ((fun y : Y ↦ (x, y)) ⁻¹' U n) := by
    apply (isBasis_countableBasis Y).dense_iff.mpr
    intro V hV _
    obtain ⟨⟨z, y⟩, ⟨hu, hy⟩, he⟩ := mem_iInter.mp hx (n, ⟨V, hV⟩)
    change z = x at he
    subst z
    exact ⟨y, hy, hu⟩
  change Dense ((fun y : Y ↦ (x, y)) ⁻¹' S)
  rw [hSU, preimage_iInter]
  exact dense_iInter_of_isOpen
    (fun n ↦ (hUo n).preimage (continuous_const.prodMk continuous_id)) hd

/-- In a nonempty Baire T1 space without isolated points, a dense G-delta set
cannot be countable. -/
theorem not_countable_of_dense_isGδ [BaireSpace Y] [T1Space Y]
    [PerfectSpace Y] [Nonempty Y] {S : Set Y} (hSg : IsGδ S) (hSd : Dense S) :
    ¬S.Countable := by
  intro hSc
  have : Countable S := hSc.to_subtype
  have he : Sᶜ = ⋂ s : S, ({(s : Y)}ᶜ : Set Y) := by
    ext y
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
    constructor
    · intro hy i hi h
      exact hy (h.symm ▸ hi)
    · intro hy h
      exact hy y h rfl
  have hcd : Dense Sᶜ := by
    rw [he]
    exact dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton)
      (fun s ↦ dense_compl_singleton (s : Y))
  obtain ⟨y, hy, hny⟩ := (hSd.inter_of_Gδ hSg hSc.isGδ_compl hcd).nonempty
  exact hny hy

/-- A dense G-delta subset of this product has an uncountable vertical section. -/
theorem exists_uncountable_section [BaireSpace X] [Nonempty X] [BaireSpace Y]
    [SecondCountableTopology Y] [T1Space Y] [PerfectSpace Y] [Nonempty Y]
    {S : Set (X × Y)} (hSg : IsGδ S) (hSd : Dense S) :
    ∃ x : X, ¬((fun y : Y ↦ (x, y)) ⁻¹' S).Countable := by
  obtain ⟨x, hx⟩ := (dense_setOf_dense_section hSg hSd).nonempty
  exact ⟨x, not_countable_of_dense_isGδ
    (hSg.preimage (continuous_const.prodMk continuous_id)) hx⟩

end TopologyByExample.BaireSections

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerNoncomplete
section _Consolidated_002

/-!
# The non-completeness obstruction in the Miller plane continuum

A dense subset of the actual planar continuum which meets each composant
in a countable set cannot be a G-delta, and therefore cannot be completely
metrizable. The proof uses its literal open Cantor strip: some vertical
section of a dense G-delta is uncountable, whereas an entire vertical fibre
lies in one composant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerPlane

/-- The open height interval in the literal Cantor strip. -/
abbrev OpenVerticalHeight := Ioo (-1 : ℝ) 1

/-- The literal open Cantor strip as a map into the actual plane continuum. -/
def openVerticalPoint (p : cantorSet × OpenVerticalHeight) : carrier :=
  verticalPoint p.1 ⟨p.2.val, p.2.property.1.le, p.2.property.2.le⟩

/-- Literal open strip coordinates vary continuously. -/
theorem continuous_openVerticalPoint : Continuous openVerticalPoint := by
  apply Continuous.subtype_mk
  change Continuous (fun p : cantorSet × OpenVerticalHeight ↦ ((p.1 : ℝ), (p.2 : ℝ)))
  exact (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)

/-- The range of the open strip is exactly the open central height band. -/
theorem range_openVerticalPoint :
    range openVerticalPoint = {p : carrier | p.val.2 ∈ Ioo (-1 : ℝ) 1} := by
  ext p
  constructor
  · rintro ⟨⟨x, y⟩, rfl⟩
    exact y.property
  · intro hy
    have hx := fst_mem_cantorSet p.property ⟨hy.1.le, hy.2.le⟩
    exact ⟨(⟨p.val.1, hx⟩, ⟨p.val.2, hy⟩), Subtype.ext (Prod.eta p.val)⟩

/-- The literal open Cantor strip is open embedded in the plane continuum. -/
theorem isOpenEmbedding_openVerticalPoint : IsOpenEmbedding openVerticalPoint := by
  refine ⟨?_, ?_⟩
  · apply IsEmbedding.of_comp continuous_openVerticalPoint continuous_subtypeVal
    exact IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  · rw [range_openVerticalPoint]
    exact isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal)

/-- No dense G-delta in the plane continuum can have all vertical sections countable. -/
theorem not_isGδ_of_dense_countable_vertical_sections {S : Set carrier}
    (hSd : Dense S)
    (hSc : ∀ x : cantorSet, ((fun y : OpenVerticalHeight ↦
      openVerticalPoint (x, y)) ⁻¹' S).Countable) : ¬IsGδ S := by
  intro hSg
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let : Nonempty cantorSet := ⟨⟨0, zero_mem_cantorSet⟩⟩
  let : BaireSpace OpenVerticalHeight := isOpen_Ioo.baireSpace
  let : ConnectedSpace OpenVerticalHeight :=
    isConnected_iff_connectedSpace.mp (isConnected_Ioo (by norm_num))
  let : Nontrivial OpenVerticalHeight := ⟨⟨⟨0, by norm_num⟩, ⟨1 / 2, by norm_num⟩,
    by intro h; have := congrArg Subtype.val h; norm_num at this⟩⟩
  obtain ⟨x, hx⟩ := BaireSections.exists_uncountable_section
    (hSg.preimage continuous_openVerticalPoint)
    (hSd.preimage isOpenEmbedding_openVerticalPoint.isOpenMap)
  exact hx (hSc x)

/-- Countable intersections with composants force all literal vertical sections to be countable. -/
theorem countable_vertical_sections_of_countable_composant_intersections {S : Set carrier}
    (hSc : ∀ p : carrier, (S ∩ composant p).Countable) (x : cantorSet) :
    ((fun y : OpenVerticalHeight ↦ openVerticalPoint (x, y)) ⁻¹' S).Countable := by
  have hf : Function.Injective (fun y : OpenVerticalHeight ↦ openVerticalPoint (x, y)) := by
    intro y z h
    exact Subtype.ext (congrArg (fun p : carrier ↦ p.val.2) h)
  apply ((hSc (verticalPoint x ⟨0, by norm_num⟩)).preimage hf).mono
  intro y hy
  exact ⟨hy, verticalPoint_mem_composant x _ _⟩

/-- A dense subset meeting every composant countably cannot be a G-delta. -/
theorem not_isGδ_of_dense_countable_composant_intersections {S : Set carrier}
    (hSd : Dense S) (hSc : ∀ p : carrier, (S ∩ composant p).Countable) : ¬IsGδ S :=
  not_isGδ_of_dense_countable_vertical_sections hSd
    (countable_vertical_sections_of_countable_composant_intersections hSc)

/-- A dense subset meeting every composant countably is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    {S : Set carrier} (hSd : Dense S)
    (hSc : ∀ p : carrier, (S ∩ composant p).Countable) :
    ¬IsCompletelyMetrizableSpace S := by
  intro h
  exact not_isGδ_of_dense_countable_composant_intersections hSd hSc
    (isGδ_of_dense_of_completelyMetrizable hSd)

end TopologyByExample.MillerPlane

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerStageCurves
section _Consolidated_003

/-!
# Constructed local curves and the actual Miller stage extension

A countable subset locally dense in a region of the actual continuum supplies the traces
for each compact Cantor window. The resulting curves separate the continuum,
have continuum many retained fibres and avoid a prescribed countable set.
Their trace properties discharge the hypotheses of the fresh-point theorem
for every closed connected separator missing the fixed dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Cardinal

namespace TopologyByExample.MillerPlane

open MillerGraphs

/-- A constructed graph curve with dense traces in the specified plane set. -/
structure LocalCurve (Δ : Set (ℝ × ℝ)) where
  /-- The left cap longitude. -/
  left : ℝ
  /-- The right cap longitude. -/
  right : ℝ
  /-- The lower graph. -/
  lower : C(ℝ, ℝ)
  /-- The upper graph. -/
  upper : C(ℝ, ℝ)
  /-- The two graphs are strictly separated. -/
  separated : ∀ x, lower x < upper x
  /-- No retained fibre meets the left cap. -/
  leftOutside : left ∉ cantorSet
  /-- No retained fibre meets the right cap. -/
  rightOutside : right ∉ cantorSet
  /-- The horizontal window contains a Cantor coordinate. -/
  windowNonempty : (cantorWindow left right).Nonempty
  /-- The whole curve lies in the open retained height band. -/
  height : ∀ p ∈ graphCurve lower upper separated left right, p.2 ∈ Ioo (-1 : ℝ) 1
  /-- The lower graph has dense exact trace in the prescribed set. -/
  lowerTrace : Dense {x : cantorWindow left right | ((x : ℝ), lower x) ∈ Δ}
  /-- The upper graph has dense exact trace in the prescribed set. -/
  upperTrace : Dense {x : cantorWindow left right | ((x : ℝ), upper x) ∈ Δ}

namespace LocalCurve

variable {Δ : Set (ℝ × ℝ)}

/-- The literal plane curve determined by the two graphs and caps. -/
def curve (J : LocalCurve Δ) : Set (ℝ × ℝ) :=
  graphCurve J.lower J.upper J.separated J.left J.right

/-- The literal curve is compact. -/
theorem isCompact_curve (J : LocalCurve Δ) : IsCompact J.curve :=
  isCompact_graphCurve _ _ _ _ _

/-- The curve separates the actual continuum. -/
theorem separating_carrier (J : LocalCurve Δ) :
    MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) := by
  obtain ⟨x, hx⟩ := J.windowNonempty
  have hxi := cantorWindow_subset_Ioo J.leftOutside J.rightOutside hx
  apply separatingSet_graphCurve_carrier _ _ _ ⟨x, hx.1⟩ hxi
  · exact (J.height _ (lower_mem_graphCurve _ _ _ hx.2)).1
  · exact (J.height _ (upper_mem_graphCurve _ _ _ hx.2)).2

/-- The window has continuum many retained vertical fibres. -/
theorem cardinal_window (J : LocalCurve Δ) : #(cantorWindow J.left J.right) = 𝔠 :=
  cardinal_cantorWindow J.leftOutside J.rightOutside J.windowNonempty

/-- Each retained fibre has at most two intersections with the curve. -/
theorem countable_fibre (J : LocalCurve Δ) (x : cantorSet) :
    {y : ℝ | ((x : ℝ), y) ∈ J.curve}.Countable := by
  apply ((countable_singleton (J.upper x)).insert (J.lower x)).mono
  intro y hy
  have h := ((mem_graphCurve_iff_of_ne_caps J.lower J.upper J.separated
    (fun he : (x : ℝ) = J.left ↦ J.leftOutside (he ▸ x.property))
    (fun he : (x : ℝ) = J.right ↦ J.rightOutside (he ▸ x.property))).mp hy).2
  exact h.elim (fun h ↦ Or.inl h) (fun h ↦ Or.inr h)

/-- A closed set missing the fixed trace set has nowhere-dense curve-intersection projection. -/
theorem nowhereDense_projection (J : LocalCurve Δ) {B : Set (ℝ × ℝ)}
    (hB : IsClosed B) (hBΔ : Disjoint B Δ) :
    IsNowhereDense {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J.curve ∩ B} :=
  isNowhereDense_global_curve_projection J.leftOutside J.rightOutside
    ((fun p : cantorWindow J.left J.right × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' Δ)
    J.lower J.upper J.separated J.lowerTrace J.upperTrace hB
    (fun _ hp hb ↦ hBΔ.notMem_of_mem_left hb hp)

/-- Enlarging the prescribed trace set preserves the constructed geometric data. -/
def mono {Δ' : Set (ℝ × ℝ)} (J : LocalCurve Δ) (h : Δ ⊆ Δ') : LocalCurve Δ' where
  left := J.left
  right := J.right
  lower := J.lower
  upper := J.upper
  separated := J.separated
  leftOutside := J.leftOutside
  rightOutside := J.rightOutside
  windowNonempty := J.windowNonempty
  height := J.height
  lowerTrace := J.lowerTrace.mono (fun _ hx ↦ h hx)
  upperTrace := J.upperTrace.mono (fun _ hx ↦ h hx)

/-- Enlarging the trace set leaves the literal curve unchanged. -/
@[simp] theorem curve_mono {Δ' : Set (ℝ × ℝ)} (J : LocalCurve Δ) (h : Δ ⊆ Δ') :
    (J.mono h).curve = J.curve := rfl

end LocalCurve

/-- Inclusion of an exterior-endpoint window into Cantor space is open embedded. -/
theorem isOpenEmbedding_cantorWindow {a b : ℝ} (ha : a ∉ cantorSet) (hb : b ∉ cantorSet) :
    Topology.IsOpenEmbedding (fun x : cantorWindow a b ↦ (⟨x, x.property.1⟩ : cantorSet)) := by
  let j : cantorWindow a b → cantorSet := fun x ↦ ⟨x, x.property.1⟩
  have hj : Topology.IsEmbedding j := Topology.IsEmbedding.of_comp
    (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal Topology.IsEmbedding.subtypeVal
  refine ⟨hj, ?_⟩
  have he : range j = (Subtype.val : cantorSet → ℝ) ⁻¹' Ioo a b := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact cantorWindow_subset_Ioo ha hb y.property
    · intro hx
      exact ⟨⟨x, x.property, hx.1.le, hx.2.le⟩, rfl⟩
  rw [he]
  exact isOpen_Ioo.preimage continuous_subtypeVal

/-- Local density in the actual carrier supplies the prescribed traces in a smaller window. -/
theorem local_trace_in_window {δ : Set carrier} {a b l r c d : ℝ}
    (ha : a ∉ cantorSet) (hb : b ∉ cantorSet)
    (hC : cantorWindow a b ⊆ Ioo l r) (hc : -1 ≤ c) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    {p : cantorWindow a b × ℝ | p.2 ∈ Ioo c d} ⊆
      closure ((fun p : cantorWindow a b × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) '' δ)) := by
  let j : cantorWindow a b → cantorSet := fun x ↦ ⟨x, x.property.1⟩
  let f : cantorWindow a b × OpenVerticalHeight → carrier :=
    openVerticalPoint ∘ Prod.map j id
  have hf : IsOpenMap f := isOpenEmbedding_openVerticalPoint.isOpenMap.comp
    ((isOpenEmbedding_cantorWindow ha hb).isOpenMap.prodMap (Homeomorph.refl _).isOpenMap)
  let e : cantorWindow a b × OpenVerticalHeight → cantorWindow a b × ℝ :=
    Prod.map id Subtype.val
  have he : Continuous e := continuous_id.prodMap continuous_subtypeVal
  intro p hp
  let z : cantorWindow a b × OpenVerticalHeight :=
    (p.1, ⟨p.2, lt_of_le_of_lt hc hp.1, lt_of_lt_of_le hp.2 hd⟩)
  have hz : f z ∈ closure δ := hδ (f z) ⟨hC p.1.property, hp⟩
  have hm := mem_closure_image he.continuousAt (hf.preimage_closure_subset_closure_preimage hz)
  apply closure_mono (s := e '' (f ⁻¹' δ)) _ hm
  rintro q ⟨z, hz, rfl⟩
  exact ⟨f z, hz, rfl⟩

/-- Construct an actual local curve inside any prescribed rectangle meeting a retained fibre. -/
theorem exists_localCurve {δ : Set carrier} (hδc : δ.Countable)
    {H : Set (ℝ × ℝ)} (hH : H.Countable)
    (hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) H)
    (x : cantorSet) {l r c d : ℝ} (hl : l < (x : ℝ)) (hr : (x : ℝ) < r)
    (hc : -1 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    ∃ J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' δ),
      Disjoint J.curve H ∧ J.curve ⊆ Ioo l r ×ˢ Ioo c d := by
  obtain ⟨a, b, hla, hax, hxb, hbr, ha, hb, haH, hbH, hxC⟩ :=
    exists_cantorWindow x.property hl hr (hH.image Prod.fst)
  let C := cantorWindow a b
  let Δ := (Subtype.val : carrier → ℝ × ℝ) '' δ
  let T := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' Δ
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cantorWindow a b)
  let : ZeroDimensionalSpace C := zeroDimensionalSpace_cantorWindow a b
  have hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T := by
    intro p hp
    exact local_trace_in_window ha hb (fun z hz ↦
      ⟨hla.trans_le hz.2.1, hz.2.2.trans_lt hbr⟩) hc hd hδ hp
  obtain ⟨F, G, hfg, _, _, _, hJH, hJsub, _, hF, hG⟩ :=
    exists_avoiding_local_curve (isCompact_cantorWindow a b).isClosed ⟨x, hxC⟩
      inter_subset_left T ((hδc.image Subtype.val).preimage (injective_stripInclusion C))
      H hH (fun p hp ↦ hδH.notMem_of_mem_left hp) (hax.trans hxb) hcd
      (cantorWindow_subset_Ioo ha hb) haH hbH hc hd hT
  let J : LocalCurve Δ := ⟨a, b, F, G, hfg, ha, hb, ⟨x, hxC⟩,
    fun p hp ↦ ⟨lt_of_le_of_lt hc (hJsub hp).2.1, lt_of_lt_of_le (hJsub hp).2.2 hd⟩,
    hF, hG⟩
  refine ⟨J, hJH, fun p hp ↦ ?_⟩
  have h := hJsub hp
  exact ⟨⟨hla.trans_le h.1.1, h.1.2.trans_lt hbr⟩, h.2⟩

/-- The concrete curve data discharge every geometric hypothesis of fresh-point selection. -/
theorem exists_fresh_point_of_localCurves {ι : Type*} [Countable ι]
    {Δ B : Set (ℝ × ℝ)}
    (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    (hBΔ : Disjoint B Δ) (J : ι → LocalCurve Δ) {D : Set carrier} (hD : D.Countable) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ (J n).curve) ∧
      ∀ q ∈ D, p ∉ composant q :=
  exists_fresh_point hBc hBp hBs (fun n ↦ (J n).height)
    (fun n ↦ (J n).countable_fibre) (fun n ↦ ((J n).nowhereDense_projection hBc hBΔ).isMeagre) hD

/-- One actual Miller stage: a fresh separator point and a new curve avoiding all chosen points. -/
theorem exists_stage_extension {ι : Type*} [Countable ι] {Δ B : Set (ℝ × ℝ)}
    (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    (hBΔ : Disjoint B Δ) (history : ι → LocalCurve Δ)
    {D : Set carrier} (hD : D.Countable) {δ : Set carrier} (hδc : δ.Countable)
    (hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ ⊆ Δ)
    {H : Set (ℝ × ℝ)} (hH : H.Countable)
    (hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) H)
    (x : cantorSet) {l r c d : ℝ} (hl : l < (x : ℝ)) (hr : (x : ℝ) < r)
    (hc : -1 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    ∃ (p : carrier) (J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' δ)),
      p.val ∈ B ∧ (∀ i, p.val ∉ (history i).curve) ∧
        (∀ q ∈ D, p ∉ composant q) ∧ Disjoint J.curve (insert p.val H) ∧
        J.curve ⊆ Ioo l r ×ˢ Ioo c d := by
  obtain ⟨p, hpB, hpJ, hpD⟩ :=
    exists_fresh_point_of_localCurves hBc hBp hBs hBΔ history hD
  have hdis : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) (insert p.val H) := by
    apply disjoint_left.mpr
    intro q hq hqH
    rcases hqH with rfl | hqH
    · exact hBΔ.notMem_of_mem_left hpB (hδΔ hq)
    · exact hδH.notMem_of_mem_left hq hqH
  obtain ⟨J, hJH, hJr⟩ := exists_localCurve hδc (hH.insert p.val) hdis x hl hr hc hcd hd hδ
  exact ⟨p, J, hpB, hpJ, hpD, hJH, hJr⟩

end TopologyByExample.MillerPlane

end
end
end _Consolidated_003
