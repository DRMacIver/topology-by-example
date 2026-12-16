/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.BernsteinMeagreReservoir
public import TopologyByExample.Theorems.MillerCurveTraces
public import TopologyByExample.Theorems.MillerLocalSubcontinua
public import TopologyByExample.Theorems.MillerVerticalFibres

/-!
# `TopologyByExample.Theorems.MillerFreshPoints`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerLocalCurves
section _Consolidated_001

/-!
# Local graph curves separate the actual Miller continuum

The explicit inside and outside of a graph curve both meet a retained vertical
fibre. Thus these constructed curves separate the actual carrier, not only the
ambient plane. Countable avoidance and the dense graph traces are retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerPlane

open MillerGraphs

/-- A graph curve lying across one retained fibre separates the actual continuum. -/
theorem separatingSet_graphCurve_carrier (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (x : cantorSet) (hx : (x : ℝ) ∈ Ioo a b)
    (hf : -1 < f x) (hg : g x < 1) :
    MillerTheory.SeparatingSet
      ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' graphCurve f g hfg a b) := by
  let e := verticalHomeomorph f g hfg
  let U := e '' (Ioo a b ×ˢ Ioo (0 : ℝ) 1)
  let V := e '' (Icc a b ×ˢ Icc (0 : ℝ) 1)ᶜ
  have hU : IsOpen U := e.isOpenMap _ (isOpen_Ioo.prod isOpen_Ioo)
  have hV : IsOpen V := e.isOpenMap _ (isClosed_Icc.prod isClosed_Icc).isOpen_compl
  have hdis : Disjoint U V := by
    apply Disjoint.image _ e.injective.injOn (subset_univ _) (subset_univ _)
    apply disjoint_left.mpr
    intro p hp hpn
    exact hpn ⟨⟨hp.1.1.le, hp.1.2.le⟩, ⟨hp.2.1.le, hp.2.2.le⟩⟩
  have hcover : U ∪ V = (graphCurve f g hfg a b)ᶜ := by
    rw [← image_union]
    have hset : (Ioo a b ×ˢ Ioo (0 : ℝ) 1) ∪ (Icc a b ×ˢ Icc (0 : ℝ) 1)ᶜ =
        (rectangleFrame a b)ᶜ := by
      ext p
      simp only [rectangleFrame, mem_union, mem_compl_iff, mem_sdiff]
      tauto
    rw [hset]
    exact e.toEquiv.image_compl _
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
    hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
    hdis.preimage Subtype.val, ?_, ?_, ?_⟩
  · let y : VerticalHeight := ⟨(f x + g x) / 2, by
      have h := hfg x
      constructor <;> linarith⟩
    refine ⟨verticalPoint x y, ?_⟩
    change ((x : ℝ), (f x + g x) / 2) ∈ U
    refine ⟨((x : ℝ), 1 / 2), ⟨hx, by norm_num⟩, ?_⟩
    apply Prod.ext
    · rfl
    · change f x + (g x - f x) * (1 / 2) = (f x + g x) / 2
      ring
  · refine ⟨verticalPoint x ⟨-1, by norm_num⟩, ?_⟩
    change ((x : ℝ), (-1 : ℝ)) ∈ V
    refine ⟨e.symm ((x : ℝ), -1), ?_, e.apply_symm_apply _⟩
    intro hp
    have hnonneg := hp.2.1
    change 0 ≤ (-1 - f x) / (g x - f x) at hnonneg
    have hneg : (-1 - f x) / (g x - f x) < 0 :=
      div_neg_of_neg_of_pos (by linarith) (sub_pos.mpr (hfg x))
    exact (not_le_of_gt hneg) hnonneg
  · rw [← preimage_union, hcover, preimage_compl]

/-- Countably avoiding graph curves in a Cantor window also separate the actual carrier. -/
theorem exists_avoiding_local_curve {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    (hCC : C ⊆ cantorSet) [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {a b c d : ℝ}
    (hab : a < b) (hcd : c < d) (hCab : C ⊆ Ioo a b)
    (haH : a ∉ Prod.fst '' H) (hbH : b ∉ Prod.fst '' H)
    (hc : -1 ≤ c) (hd : d ≤ 1)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), ∃ hfg : ∀ x, F x < G x,
      let J := graphCurve F G hfg a b
      IsCompact J ∧ MillerTheory.SeparatingSet J ∧
        MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J) ∧
        Disjoint J H ∧ J ⊆ Icc a b ×ˢ Ioo c d ∧
        (∀ x ∈ C, ∀ y, (x, y) ∈ J ↔ y = F x ∨ y = G x) ∧
        Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  obtain ⟨F, G, hfg, hJc, hJs, hJH, hJsub, hJf, hF, hG⟩ :=
    exists_avoiding_graph_curve hC hCne T hTc H hH hdis hab hcd hCab haH hbH hT
  refine ⟨F, G, hfg, hJc, hJs, ?_, hJH, hJsub, hJf, hF, hG⟩
  obtain ⟨x, hx⟩ := hCne
  have hxI := hCab hx
  have hf := (hJsub (lower_mem_graphCurve F G hfg ⟨hxI.1.le, hxI.2.le⟩)).2.1
  have hg := (hJsub (upper_mem_graphCurve F G hfg ⟨hxI.1.le, hxI.2.le⟩)).2.2
  exact separatingSet_graphCurve_carrier F G hfg ⟨x, hCC hx⟩ hxI
    (lt_of_le_of_lt hc hf) (lt_of_lt_of_le hg hd)

end TopologyByExample.MillerPlane

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerComposantProjections
section _Consolidated_002

/-!
# Composants have meagre horizontal projections in the literal strip

A compact subset of one composant projects to a closed nowhere-dense set of
Cantor coordinates. If its projection contained an open Cantor set, saturation
of every vertical fibre would put a nonempty open strip in that composant,
contradicting its empty interior. The canonical compact exhaustion then makes
the projection of a whole composant meagre, and the same holds for countably
many occupied composants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerPlane

/-- Horizontal Cantor coordinates whose literal vertical fibre meets a specified carrier subset. -/
def stripProjection (A : Set carrier) : Set cantorSet :=
  Prod.fst '' ((fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) ⁻¹' A)

/-- The horizontal projection of a compact carrier subset inside the strip is compact. -/
theorem isCompact_stripProjection {A : Set carrier} (hA : IsCompact A) :
    IsCompact (stripProjection A) := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  exact (hA.isClosed.preimage continuous_verticalPoint).isCompact.image continuous_fst

/-- Projection is monotone in the carrier subset. -/
theorem stripProjection_mono {A B : Set carrier} (hAB : A ⊆ B) :
    stripProjection A ⊆ stripProjection B := image_mono (preimage_mono hAB)

/-- A compact set in one composant has nowhere-dense horizontal projection. -/
theorem isNowhereDense_stripProjection {A : Set carrier} (hA : IsCompact A)
    {p : carrier} (hAp : A ⊆ composant p) : IsNowhereDense (stripProjection A) := by
  rw [IsNowhereDense, (isCompact_stripProjection hA).isClosed.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  let O : Set carrier := (fun q : cantorSet × VerticalHeight ↦ verticalPoint q.1 q.2) ''
    (interior (stripProjection A) ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1})
  have hOo : IsOpen O := isOpen_verticalStrip isOpen_interior
  have hOne : O.Nonempty := by
    refine ⟨verticalPoint x ⟨0, by norm_num⟩, ?_⟩
    exact ⟨(x, ⟨0, by norm_num⟩), ⟨hx, by norm_num⟩, rfl⟩
  have hOsub : O ⊆ composant p := by
    rintro z ⟨⟨u, v⟩, ⟨hu, _⟩, rfl⟩
    have huA : u ∈ stripProjection A := interior_subset hu
    obtain ⟨⟨s, t⟩, hst, hsu⟩ := huA
    change s = u at hsu
    subst s
    exact vertical_fibre_saturated (hAp hst) v
  have hOi : O ⊆ interior (composant p) := interior_maximal hOsub hOo
  rw [indecomposable_carrier.interior_composant_eq_empty p] at hOi
  exact hOne.ne_empty (subset_empty_iff.mp hOi)

/-- Strip projection commutes with arbitrary unions. -/
theorem stripProjection_iUnion {ι : Sort*} (A : ι → Set carrier) :
    stripProjection (⋃ i, A i) = ⋃ i, stripProjection (A i) := by
  simp only [stripProjection, preimage_iUnion, image_iUnion]

/-- The horizontal projection of a whole composant is meagre in Cantor space. -/
theorem isMeagre_stripProjection_composant (p : carrier) :
    IsMeagre (stripProjection (composant p)) := by
  rw [composant_eq_iUnion, stripProjection_iUnion]
  apply isMeagre_iUnion
  intro U
  apply (isNowhereDense_stripProjection (p := p) (isCompact_composantPiece p U) ?_).isMeagre
  intro z hz
  rw [composant_eq_iUnion]
  exact mem_iUnion.mpr ⟨U, hz⟩

/-- Countably many occupied composants have meagre combined horizontal projection. -/
theorem isMeagre_stripProjection_composants {D : Set carrier} (hD : D.Countable) :
    IsMeagre (stripProjection (⋃ p ∈ D, composant p)) := by
  simp only [stripProjection_iUnion]
  exact isMeagre_biUnion hD fun p _ ↦ isMeagre_stripProjection_composant p

/-- Every nonempty open Cantor window has a fibre missing all countably many occupied composants. -/
theorem exists_vertical_fibre_avoiding_composants {D : Set carrier} (hD : D.Countable)
    {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ x ∈ U, ∀ p ∈ D, ∀ y : VerticalHeight, verticalPoint x y ∉ composant p := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hd := dense_of_mem_residual (isMeagre_stripProjection_composants hD)
  obtain ⟨x, hx, hxU⟩ := hd.exists_mem_open hU hUne
  refine ⟨x, hxU, ?_⟩
  intro p hp y hy
  apply hx
  exact ⟨(x, y), mem_iUnion.mpr ⟨p, mem_iUnion.mpr ⟨hp, hy⟩⟩, rfl⟩

end TopologyByExample.MillerPlane

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerCantorWindows
section _Consolidated_003

/-!
# Actual Cantor windows for local Miller curves

Every open Cantor window has continuum many coordinates. Interval windows
with endpoints outside the Cantor set are compact and zero-dimensional.
The dense trace obstruction on one such window gives a nowhere-dense
projection in the whole Cantor set, as required for countable stage histories.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Cardinal

namespace TopologyByExample.MillerPlane

/-- Every nonempty open set of binary sequences contains a binary-sequence copy. -/
theorem exists_binary_injection_open {U : Set (ℕ → Bool)} (hU : IsOpen U)
    (hUne : U.Nonempty) : ∃ f : (ℕ → Bool) → U, Function.Injective f := by
  classical
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  let N := I.sup id + 1
  let f (z : ℕ → Bool) (n : ℕ) := if n < N then x n else z (n - N)
  have hf : ∀ z, f z ∈ U := by
    intro z
    apply hsub
    intro n hn
    have hnN : n < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)
    simpa [f, hnN] using (hu n hn).2
  refine ⟨fun z ↦ ⟨f z, hf z⟩, ?_⟩
  intro z w h
  funext n
  have he := congrFun (congrArg Subtype.val h) (N + n)
  simpa [f] using he

/-- Every nonempty open Cantor window has continuum many coordinates. -/
theorem cardinal_open_cantor {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty) :
    #U = 𝔠 := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  let e := cantorSetHomeomorphNatToBool
  obtain ⟨f, hf⟩ := exists_binary_injection_open (e.isOpenMap U hU) (hUne.image e)
  let g : (e '' U) → U := fun z ↦ ⟨e.symm z, by
    obtain ⟨x, hx, he⟩ := z.property
    simpa [← he] using hx⟩
  have hg : Function.Injective g := by
    intro x y h
    apply Subtype.ext
    exact e.symm.injective (congrArg Subtype.val h)
  have h := Cardinal.mk_le_of_injective (hg.comp hf)
  simpa using h

/-- A literal interval window in the Cantor set. -/
def cantorWindow (a b : ℝ) : Set ℝ := cantorSet ∩ Icc a b

/-- These windows are compact. -/
theorem isCompact_cantorWindow (a b : ℝ) : IsCompact (cantorWindow a b) :=
  isCompact_cantorSet.inter_right isClosed_Icc

/-- These windows are zero-dimensional with their literal induced topology. -/
theorem zeroDimensionalSpace_cantorWindow (a b : ℝ) :
    ZeroDimensionalSpace (cantorWindow a b) := by
  let : CompactSpace (cantorWindow a b) :=
    isCompact_iff_compactSpace.mp (isCompact_cantorWindow a b)
  let : TotallyDisconnectedSpace (cantorWindow a b) :=
    totallyDisconnectedSpace_subtype_iff.mpr
      (fun t ht hc ↦ BernsteinMeagreReservoir.totallyDisconnected_cantorSet t
        (fun x hx ↦ (ht hx).1) hc)
  infer_instance

/-- Endpoints outside Cantor space turn the closed window into its open interval trace. -/
theorem cantorWindow_subset_Ioo {a b : ℝ} (ha : a ∉ cantorSet) (hb : b ∉ cantorSet) :
    cantorWindow a b ⊆ Ioo a b := by
  rintro x ⟨hx, hax, hxb⟩
  exact ⟨hax.lt_of_ne (fun he ↦ ha (he ▸ hx)),
    hxb.lt_of_ne (fun he ↦ hb (he ▸ hx))⟩

/-- A nonempty interval window with exterior endpoints has continuum many coordinates. -/
theorem cardinal_cantorWindow {a b : ℝ} (ha : a ∉ cantorSet) (hb : b ∉ cantorSet)
    (hC : (cantorWindow a b).Nonempty) : #(cantorWindow a b) = 𝔠 := by
  let U : Set cantorSet := Subtype.val ⁻¹' Ioo a b
  have hU : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
  have hUne : U.Nonempty := by
    obtain ⟨x, hx⟩ := hC
    exact ⟨⟨x, hx.1⟩, cantorWindow_subset_Ioo ha hb hx⟩
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  rw [← cardinal_open_cantor hU hUne]
  apply Cardinal.mk_le_of_injective (f := fun x : U ↦
    (⟨(x.val : ℝ), x.val.property, x.property.1.le, x.property.2.le⟩ : cantorWindow a b))
  intro x y h
  apply Subtype.ext
  apply Subtype.ext
  exact congrArg (fun z : cantorWindow a b ↦ (z : ℝ)) h

/-- A countable forbidden set permits exterior interval endpoints around any Cantor point. -/
theorem exists_cantorWindow {x l r : ℝ} (hx : x ∈ cantorSet) (hxl : l < x) (hxr : x < r)
    {H : Set ℝ} (hH : H.Countable) :
    ∃ a b : ℝ, l < a ∧ a < x ∧ x < b ∧ b < r ∧ a ∉ cantorSet ∧ b ∉ cantorSet ∧
      a ∉ H ∧ b ∉ H ∧ x ∈ cantorWindow a b := by
  have hd : Dense cantorSetᶜ :=
    (isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_cantorSet,
      BernsteinMeagreReservoir.nowhereDense_of_closed_totallyDisconnected
        isClosed_cantorSet BernsteinMeagreReservoir.totallyDisconnected_cantorSet⟩).2
  obtain ⟨p, hp, hpl, hpx⟩ := hd.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hxl)
  obtain ⟨a, haH, haC, hal, hax⟩ := (hH.dense_compl (𝕜 := ℝ)).exists_mem_open
    (isClosed_cantorSet.isOpen_compl.inter isOpen_Ioo) ⟨p, hp, hpl, hpx⟩
  obtain ⟨q, hq, hqx, hqr⟩ := hd.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hxr)
  obtain ⟨b, hbH, hbC, hbx, hbr⟩ := (hH.dense_compl (𝕜 := ℝ)).exists_mem_open
    (isClosed_cantorSet.isOpen_compl.inter isOpen_Ioo) ⟨q, hq, hqx, hqr⟩
  exact ⟨a, b, hal, hax, hbx, hbr, haC, hbC, haH, hbH, hx, hax.le, hbx.le⟩

open MillerGraphs in
/-- Dense trace over the whole window gives globally nowhere-dense bad projection. -/
theorem isNowhereDense_global_curve_projection {a b : ℝ}
    (ha : a ∉ cantorSet) (hb : b ∉ cantorSet)
    (T : Set (cantorWindow a b × ℝ)) (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    (hf : Dense {x : cantorWindow a b | (x, f x) ∈ T})
    (hg : Dense {x : cantorWindow a b | (x, g x) ∈ T})
    {B : Set (ℝ × ℝ)} (hB : IsClosed B)
    (hBT : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ B) :
    IsNowhereDense {x : cantorSet | ∃ y : ℝ,
      ((x : ℝ), y) ∈ graphCurve f g hfg a b ∩ B} := by
  let j : cantorWindow a b → cantorSet := fun x ↦ ⟨x, x.property.1⟩
  have hj : Topology.IsInducing j := Topology.IsInducing.of_comp
    (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal Topology.IsInducing.subtypeVal
  have hn := hj.isNowhereDense_image
    (isNowhereDense_curve_projection T f g hfg (cantorWindow_subset_Ioo ha hb) hf hg hB hBT)
  apply hn.mono
  rintro x ⟨y, hyJ, hyB⟩
  have hbounds := (graphCurve_bounds f g hfg hyJ).1
  exact ⟨⟨x, x.property, hbounds⟩, ⟨y, hyJ, hyB⟩, rfl⟩

end TopologyByExample.MillerPlane

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerFreshPoints
section _Consolidated_004

/-!
# Fresh points on closed connected separators of the Miller continuum

Countably many one-sided isolated Cantor coordinates are discarded with the
occupied composants. At a remaining point of a separator, boundary bumping
gives a local subcontinuum. A vertical piece has uncountably many heights;
a piece crossing fibres projects onto an interval, where the Cantor-coordinate
Baire argument avoids the previous curves and occupied composants together.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Filter

namespace TopologyByExample.MillerTheory

/-- A composant is preconnected, since all its defining continua contain its base point. -/
theorem isPreconnected_composant {X : Type*} [TopologicalSpace X] (x : X) :
    IsPreconnected (composant x) := by
  apply isPreconnected_of_forall x
  rintro y ⟨K, hKc, hK, hKp, hx, hy⟩
  exact ⟨K, fun z hz ↦ ⟨K, hKc, hK, hKp, hx, hz⟩, hx, hy, hK⟩

end TopologyByExample.MillerTheory

namespace TopologyByExample.MillerPlane

/-- Cantor coordinates isolated from at least one side within the Cantor set. -/
def exceptionalCoordinates : Set cantorSet :=
  {x | 𝓝[cantorSet ∩ Ioi (x : ℝ)] (x : ℝ) = ⊥ ∨
    𝓝[cantorSet ∩ Iio (x : ℝ)] (x : ℝ) = ⊥}

/-- There are only countably many exceptional coordinates. -/
theorem countable_exceptionalCoordinates : exceptionalCoordinates.Countable := by
  have h := (countable_setOfPred_isolated_right_within (s := cantorSet)).union
    (countable_setOfPred_isolated_left_within (s := cantorSet))
  apply (h.preimage Subtype.val_injective).mono
  intro x hx
  exact hx.elim (fun h ↦ Or.inl ⟨x.property, h⟩) (fun h ↦ Or.inr ⟨x.property, h⟩)

/-- A nonexceptional coordinate has a Cantor point strictly before every larger coordinate. -/
theorem exists_cantor_between_right {x : cantorSet} (hx : x ∉ exceptionalCoordinates)
    {y : ℝ} (hxy : (x : ℝ) < y) : ∃ z : cantorSet, (z : ℝ) ∈ Ioo (x : ℝ) y := by
  have hn : (𝓝[cantorSet ∩ Ioi (x : ℝ)] (x : ℝ)).NeBot :=
    ⟨fun h ↦ hx (Or.inl h)⟩
  obtain ⟨z, hz, hzy⟩ := hn.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hxy)))
  exact ⟨⟨z, hz.1⟩, hz.2, hzy⟩

/-- A nonexceptional coordinate has a Cantor point strictly after every smaller coordinate. -/
theorem exists_cantor_between_left {x : cantorSet} (hx : x ∉ exceptionalCoordinates)
    {y : ℝ} (hyx : y < (x : ℝ)) : ∃ z : cantorSet, (z : ℝ) ∈ Ioo y (x : ℝ) := by
  have hn : (𝓝[cantorSet ∩ Iio (x : ℝ)] (x : ℝ)).NeBot :=
    ⟨fun h ↦ hx (Or.inr h)⟩
  obtain ⟨z, hz, hyz⟩ := hn.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hyx)))
  exact ⟨⟨z, hz.1⟩, hyz, hz.2⟩

/-- A separator of the continuum meets a composant avoiding any countable list. -/
theorem exists_separator_point_avoiding_composants {B : Set (ℝ × ℝ)}
    (hB : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    {D : Set carrier} (hD : D.Countable) :
    ∃ p : carrier, p.val ∈ B ∧ ∀ q ∈ D, p ∉ composant q := by
  obtain ⟨q, _, hq⟩ := indecomposable_carrier.exists_new_composant hD
    isOpen_univ Set.univ_nonempty
  obtain ⟨p, hpB, hpq⟩ := hB.inter_nonempty (MillerTheory.isPreconnected_composant q)
    (dense_composant q)
  exact ⟨p, hpB, fun z hz hpz ↦ hq z hz
    (indecomposable_carrier.mem_composant_trans hpz (mem_composant_symm hpq))⟩

/-- A separator of the actual continuum cannot be a singleton, even as a plane set. -/
theorem not_subsingleton_of_separating_carrier {B : Set (ℝ × ℝ)}
    (hB : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B)) :
    ¬ B.Subsingleton := by
  obtain ⟨p, hpB, _⟩ := exists_separator_point_avoiding_composants hB countable_empty
  obtain ⟨q, hqB, hq⟩ := exists_separator_point_avoiding_composants hB (countable_singleton p)
  intro hs
  have he : q = p := Subtype.ext (hs hqB hpB)
  exact hq p (mem_singleton p) (he ▸ mem_composant_self p)

/-- A horizontal open Cantor window in a connected projection permits simultaneous avoidance. -/
theorem exists_fresh_point_over_window {ι : Type*} [Countable ι]
    {B : Set (ℝ × ℝ)} {J : ι → Set (ℝ × ℝ)}
    (hJ : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B})
    {D : Set carrier} (hD : D.Countable) {R : Set (ℝ × ℝ)} (hRB : R ⊆ B)
    (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty)
    (hUR : ∀ x ∈ U, (x : ℝ) ∈ Prod.fst '' R) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ ∀ q ∈ D, p ∉ composant q := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hm := (isMeagre_iUnion hJ).union (isMeagre_stripProjection_composants hD)
  obtain ⟨x, hx, hxU⟩ := (dense_of_mem_residual hm).exists_mem_open hU hUne
  obtain ⟨p, hpR, hpx⟩ := hUR x hxU
  have hpK : p ∈ carrier := by
    have h := mem_carrier_vertical x ⟨p.2, hRy p hpR⟩
    simpa [← hpx] using h
  refine ⟨⟨p, hpK⟩, hRB hpR, ?_, ?_⟩
  · intro n hpn
    exact hx (Or.inl (mem_iUnion.mpr ⟨n, p.2, by simpa [← hpx] using hpn, by
      simpa [← hpx] using hRB hpR⟩))
  · intro q hq hpq
    apply hx
    right
    refine ⟨(x, ⟨p.2, hRy p hpR⟩), ?_, rfl⟩
    refine mem_iUnion.mpr ⟨q, mem_iUnion.mpr ⟨hq, ?_⟩⟩
    have he : verticalPoint x ⟨p.2, hRy p hpR⟩ = ⟨p, hpK⟩ := by
      apply Subtype.ext
      simp [verticalPoint, ← hpx]
    change verticalPoint x ⟨p.2, hRy p hpR⟩ ∈ composant q
    exact he.symm ▸ hpq

/-- A nontrivial vertical piece has a point avoiding countably many thin curves. -/
theorem exists_fresh_point_vertical {ι : Type*} [Countable ι]
    {x : cantorSet} {y : VerticalHeight}
    {D : Set carrier} (hD : ∀ q ∈ D, verticalPoint x y ∉ composant q)
    {R : Set (ℝ × ℝ)} (hRc : IsPreconnected R) (hRn : ¬R.Subsingleton)
    (hRx : ∀ p ∈ R, p.1 = (x : ℝ)) (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {J : ι → Set (ℝ × ℝ)} (hJ : ∀ n, {t : ℝ | ((x : ℝ), t) ∈ J n}.Countable) :
    ∃ p : carrier, p.val ∈ R ∧ (∀ n, p.val ∉ J n) ∧ ∀ q ∈ D, p ∉ composant q := by
  have hunc : ¬(Prod.snd '' R).Countable := by
    intro hc
    have hs := hc.isTotallyDisconnected _ subset_rfl
      (hRc.image Prod.snd continuous_snd.continuousOn)
    exact hRn (fun u hu v hv ↦ Prod.ext ((hRx u hu).trans (hRx v hv).symm)
      (hs (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)))
  have hcnt := countable_iUnion hJ
  obtain ⟨t, ⟨p, hpR, hpt⟩, ht⟩ := not_subset.mp (show
      ¬ Prod.snd '' R ⊆ ⋃ n, {t : ℝ | ((x : ℝ), t) ∈ J n} from
    fun h ↦ hunc (hcnt.mono h))
  have hpK : p ∈ carrier := by
    simpa [← hRx p hpR] using mem_carrier_vertical x ⟨p.2, hRy p hpR⟩
  have he : (⟨p, hpK⟩ : carrier) = verticalPoint x ⟨p.2, hRy p hpR⟩ := by
    apply Subtype.ext
    simp [verticalPoint, ← hRx p hpR]
  refine ⟨⟨p, hpK⟩, hpR, ?_, ?_⟩
  · intro n hpn
    apply ht
    exact mem_iUnion.mpr ⟨n, by simpa [← hpt, ← hRx p hpR] using hpn⟩
  · intro q hq hpq
    rw [he] at hpq
    exact hD q hq (vertical_fibre_saturated hpq y)

/-- Actual fresh-point selection on a closed connected separator, for a countable curve history. -/
theorem exists_fresh_point {ι : Type*} [Countable ι]
    {B : Set (ℝ × ℝ)} (hBc : IsClosed B)
    (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    {J : ι → Set (ℝ × ℝ)}
    (hJy : ∀ n p, p ∈ J n → p.2 ∈ Ioo (-1 : ℝ) 1)
    (hJf : ∀ n (x : cantorSet), {y : ℝ | ((x : ℝ), y) ∈ J n}.Countable)
    (hJb : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B})
    {D : Set carrier} (hD : D.Countable) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ ∀ q ∈ D, p ∉ composant q := by
  let E := (fun x : cantorSet ↦ verticalPoint x ⟨0, by norm_num⟩) '' exceptionalCoordinates
  have hE : E.Countable := countable_exceptionalCoordinates.image _
  obtain ⟨p, hpB, hp⟩ := exists_separator_point_avoiding_composants hBs (hD.union hE)
  have hpD : ∀ q ∈ D, p ∉ composant q := fun q hq ↦ hp q (Or.inl hq)
  by_cases hpy : p.val.2 ∈ Ioo (-1 : ℝ) 1
  swap
  · exact ⟨p, hpB, fun n hn ↦ hpy (hJy n p.val hn), hpD⟩
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  let y : VerticalHeight := ⟨p.val.2, hpy.1.le, hpy.2.le⟩
  have hpxy : p = verticalPoint x y := Subtype.ext (Prod.eta p.val).symm
  have hx : x ∉ exceptionalCoordinates := by
    intro hxE
    exact hp _ (Or.inr ⟨x, hxE, rfl⟩)
      (hpxy ▸ verticalPoint_mem_composant x ⟨0, by norm_num⟩ y)
  obtain ⟨R, hpR, hRB, _, hRc, hRn⟩ := MillerTheory.exists_local_subcontinuum hBc hBp
    (not_subsingleton_of_separating_carrier hBs) hpB
    ((isOpen_Ioo.preimage continuous_snd).mem_nhds hpy)
  have hRy : ∀ z ∈ R, z.2 ∈ Icc (-1 : ℝ) 1 :=
    fun z hz ↦ ⟨(hRB hz).2.1.le, (hRB hz).2.2.le⟩
  by_cases hRx : ∀ z ∈ R, z.1 = (x : ℝ)
  · obtain ⟨q, hqR, hqJ, hqD⟩ := exists_fresh_point_vertical
      (x := x) (y := y) (hpxy ▸ hpD) hRc hRn hRx hRy (fun n ↦ hJf n x)
    exact ⟨q, (hRB hqR).1, hqJ, hqD⟩
  push Not at hRx
  obtain ⟨q, hqR, hqx⟩ := hRx
  have hi := (hRc.image Prod.fst continuous_fst.continuousOn).ordConnected
  have hxR : (x : ℝ) ∈ Prod.fst '' R := mem_image_of_mem _ hpR
  rcases lt_or_gt_of_ne hqx with hqx | hxq
  · obtain ⟨z, hz⟩ := exists_cantor_between_left hx hqx
    apply exists_fresh_point_over_window hJb hD (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out (mem_image_of_mem _ hqR) hxR ⟨hz.1.le, hz.2.le⟩
  · obtain ⟨z, hz⟩ := exists_cantor_between_right hx hxq
    apply exists_fresh_point_over_window hJb hD (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out hxR (mem_image_of_mem _ hqR) ⟨hz.1.le, hz.2.le⟩

end TopologyByExample.MillerPlane

end
end
end _Consolidated_004
