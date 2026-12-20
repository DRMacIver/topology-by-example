/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LiphamGeneral
public import TopologyByExample.Spaces.LeafBundle021
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Instances.Rat

/-!
# A non-Baire Lipham space from rationally indexed sheets

Take the graphs over a metric space of multiples of the distance to a closed core.
The multipliers are the exponentials of all rationals and one isolated negative number.
The graphs meet above the core, and their positive parts lie in their respective frontiers.
The negative part is open and homeomorphic to the complement of the core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LiphamRationalSheets

/-- One isolated negative multiplier and a countable family dense in the positive half-line. -/
def slope : Option ℚ → ℝ
  | none => -1
  | some q => Real.exp q

variable {X : Type} [MetricSpace X]

/-- Sheets whose heights coincide above the core. -/
def carrier (D : Set X) : Set (X × ℝ) :=
  {z | ∃ i, z.2 = infDist z.1 D * slope i}

/-- The union of the sheets with the subspace metric. -/
abbrev Sheets (D : Set X) := ↥(carrier D)

variable {D : Set X}

private def proj (z : Sheets D) : X := z.val.1

private def height (z : Sheets D) : ℝ := z.val.2

private theorem continuous_proj : Continuous (proj (D := D)) :=
  continuous_subtypeVal.fst

private theorem continuous_height : Continuous (height (D := D)) :=
  continuous_subtypeVal.snd

private def sheet (D : Set X) (i : Option ℚ) (x : X) : Sheets D :=
  ⟨(x, infDist x D * slope i), i, rfl⟩

private theorem continuous_sheet (D : Set X) (i : Option ℚ) : Continuous (sheet D i) :=
  (continuous_id.prodMk ((continuous_infDist_pt D).mul continuous_const)).subtype_mk _

private theorem sheet_injective (D : Set X) (i : Option ℚ) : Function.Injective (sheet D i) :=
  Function.LeftInverse.injective (g := proj) fun _ ↦ rfl

private theorem exists_sheet (z : Sheets D) : ∃ i, sheet D i (proj z) = z := by
  obtain ⟨i, hi⟩ := z.property
  exact ⟨i, Subtype.ext (Prod.ext rfl hi.symm)⟩

private theorem eq_sheet_of_mem (z : Sheets D) (hz : proj z ∈ D) (i : Option ℚ) :
    z = sheet D i (proj z) := by
  obtain ⟨j, hj⟩ := exists_sheet z
  refine hj.symm.trans (Subtype.ext (Prod.ext rfl ?_))
  change infDist (proj z) D * slope j = infDist (proj z) D * slope i
  rw [infDist_zero_of_mem hz, zero_mul, zero_mul]

private theorem fibre_countable (D : Set X) (x : X) :
    (proj (D := D) ⁻¹' {x}).Countable := by
  refine (countable_range (fun i ↦ sheet D i x)).mono ?_
  intro z hz
  change proj z = x at hz
  subst x
  exact exists_sheet z

private theorem core_countable_of_countable (hc : D.Countable) :
    (proj ⁻¹' D : Set (Sheets D)).Countable := by
  refine (hc.image (sheet D none)).mono ?_
  exact fun z hz ↦ ⟨proj z, hz, (eq_sheet_of_mem z hz none).symm⟩

private theorem coreIntersection_sheets (hi : CoreIntersection X D) :
    CoreIntersection (Sheets D) (proj ⁻¹' D) := by
  refine coreIntersection_of_light continuous_proj
    (fun x ↦ (fibre_countable D x).isTotallyDisconnected) ?_ hi
  intro x hx z hz w hw
  change proj z = x at hz
  change proj w = x at hw
  rw [eq_sheet_of_mem z (hz ▸ hx) none, eq_sheet_of_mem w (hw ▸ hx) none, hz, hw]

private theorem preconnected_sheets_compl_finite (hD : D.Infinite)
    (hc : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {E : Set (Sheets D)} (he : E.Finite) : IsPreconnected Eᶜ := by
  let S := fun i ↦ sheet D i '' (sheet D i ⁻¹' E)ᶜ
  have hS : Eᶜ = ⋃ i, S i := by
    ext z
    rw [mem_iUnion]
    constructor
    · intro hz
      obtain ⟨i, hi⟩ := exists_sheet z
      refine ⟨i, proj z, ?_, hi⟩
      exact fun h ↦ hz (hi ▸ (show sheet D i (proj z) ∈ E from h))
    · rintro ⟨i, x, hx, rfl⟩
      exact hx
  rw [hS]
  refine isPreconnected_iUnion ?_ (fun i ↦ (hc _ (he.preimage (sheet_injective D i).injOn)).image
    _ (continuous_sheet D i).continuousOn)
  obtain ⟨x, hx, hxE⟩ := hD.exists_notMem_finite (he.image proj)
  refine ⟨sheet D none x, mem_iInter.mpr fun i ↦ ⟨x, ?_, ?_⟩⟩
  · exact fun h ↦ hxE ⟨sheet D i x, h, rfl⟩
  · exact (eq_sheet_of_mem (sheet D none x) hx i).symm

private def positive (D : Set X) : Set (Sheets D) := {z | 0 < height z}

private theorem isOpen_positive (D : Set X) : IsOpen (positive D) :=
  isOpen_lt continuous_const continuous_height

private def graph (D : Set X) (q : ℚ) : Set (Sheets D) :=
  {z | height z = infDist (proj z) D * Real.exp q}

private theorem isClosed_graph (D : Set X) (q : ℚ) : IsClosed (graph D q) :=
  isClosed_eq continuous_height
    (((continuous_infDist_pt D).comp continuous_proj).mul continuous_const)

private theorem mem_frontier_graph {q : ℚ} {x : X} (hx : infDist x D ≠ 0) :
    sheet D (some q) x ∈ frontier (graph D q) := by
  let f := fun r : ℚ ↦ sheet D (some r) x
  have hf : Continuous f := by
    exact (continuous_const.prodMk (continuous_const.mul
      (Real.continuous_exp.comp Rat.continuous_coe_real))).subtype_mk _
  refine (mem_frontier_iff_notMem_interior (s := graph D q) rfl).mpr ?_
  intro hint
  have hs : f ⁻¹' interior (graph D q) = {q} := by
    ext r
    constructor
    · intro hr
      have he : infDist x D * Real.exp r = infDist x D * Real.exp q :=
        interior_subset (s := graph D q) (show f r ∈ interior (graph D q) from hr)
      exact Rat.cast_injective (Real.exp_injective (mul_left_cancel₀ hx he))
    · rintro (rfl : r = q)
      exact hint
  have hq : (𝓝[≠] q).NeBot :=
    (inferInstance : (𝓝[>] q).NeBot).mono (nhdsWithin_mono _ fun z (hz : q < z) ↦ hz.ne')
  exact not_isOpen_singleton q (hs ▸ isOpen_interior.preimage hf)

private theorem isMeagre_positive (D : Set X) : IsMeagre (positive D) := by
  have hm : ∀ q, IsMeagre (frontier (graph D q)) := by
    intro q
    apply IsNowhereDense.isMeagre
    rw [IsNowhereDense, isClosed_frontier.closure_eq, interior_frontier (isClosed_graph D q)]
  refine (isMeagre_iUnion hm).mono ?_
  intro z hz
  obtain ⟨i, hi⟩ := exists_sheet z
  have hp : 0 < infDist (proj z) D * slope i :=
    show 0 < height (sheet D i (proj z)) from hi.symm ▸ (show 0 < height z from hz)
  cases i with
  | none =>
    exact ((mul_nonpos_of_nonneg_of_nonpos infDist_nonneg (neg_nonpos.mpr zero_le_one)).not_gt
      hp).elim
  | some q =>
    have hd : infDist (proj z) D ≠ 0 := left_ne_zero_of_mul hp.ne'
    exact mem_iUnion.mpr ⟨q, hi ▸ mem_frontier_graph (q := q) hd⟩

private theorem negative_section_open (hD : IsClosed D) (hne : D.Nonempty) :
    IsOpenMap (fun x : ↥Dᶜ ↦ sheet D none x.val) := by
  intro U hU
  have he : (fun x : ↥Dᶜ ↦ sheet D none x.val) '' U =
      proj ⁻¹' (Subtype.val '' U) ∩ {z : Sheets D | height z < 0} := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨x, hx, rfl⟩, ?_⟩
      change infDist x.val D * -1 < 0
      rw [mul_neg_one, neg_lt_zero]
      exact (hD.notMem_iff_infDist_pos hne).mp x.property
    · rintro ⟨⟨x, hx, he⟩, hz⟩
      obtain ⟨i, hi⟩ := exists_sheet z
      cases i with
      | none => exact ⟨x, hx, (congrArg (sheet D none) he).trans hi⟩
      | some q =>
        have hpos : 0 ≤ height (sheet D (some q) (proj z)) :=
          mul_nonneg infDist_nonneg (Real.exp_pos _).le
        rw [hi] at hpos
        exact (hpos.not_gt hz).elim
  rw [he]
  exact ((hD.isOpen_compl.isOpenMap_subtypeVal _ hU).preimage continuous_proj).inter
    (isOpen_lt continuous_height continuous_const)

private theorem not_homogeneous_sheets [BaireSpace X] (hD : IsClosed D) (hne : D.Nonempty)
    (hout : Dᶜ.Nonempty) (hp : (positive D).Nonempty) : ¬HomogeneousSpace (Sheets D) := by
  intro hh
  obtain ⟨x, hx⟩ := hout
  obtain ⟨z, hz⟩ := hp
  let f := fun y : ↥Dᶜ ↦ sheet D none y.val
  obtain ⟨e, he⟩ := hh.out (f ⟨x, hx⟩) z
  have hc : Continuous (e ∘ f) :=
    e.continuous.comp ((continuous_sheet D none).comp continuous_subtypeVal)
  have ho : IsOpenMap (e ∘ f) := e.isOpenMap.comp (negative_section_open hD hne)
  have hn : ((e ∘ f) ⁻¹' positive D).Nonempty :=
    ⟨⟨x, hx⟩, show e (f ⟨x, hx⟩) ∈ positive D from he.symm ▸ hz⟩
  have := hD.isOpen_compl.baireSpace
  exact not_isMeagre_of_isOpen ((isOpen_positive D).preimage hc) hn
    ((isMeagre_positive D).preimage_of_isOpenMap hc ho)

private theorem positive_nonempty_of_compl_nonempty (hD : IsClosed D) (hne : D.Nonempty)
    (hout : Dᶜ.Nonempty) : (positive D).Nonempty := by
  obtain ⟨x, hx⟩ := hout
  exact ⟨sheet D (some 0) x, mul_pos ((hD.notMem_iff_infDist_pos hne).mp hx) (Real.exp_pos _)⟩

private theorem biconnected_sheets (hp : IsPreconnected (univ : Set (Sheets D)))
    (hc : CoreIntersection (Sheets D) (proj ⁻¹' D)) : BiconnectedSpace (Sheets D) where
  isPreconnected_univ := hp
  partition_subsingleton A B hA hB hd _ := by
    by_contra! he
    obtain ⟨z, ⟨ha, hb⟩, _⟩ := hc A B hA hB he.1.not_subsingleton he.2.not_subsingleton
    exact disjoint_left.mp hd ha hb

open PolishBiconnectedVL hiding Space

variable (h : VidnyanszkyCoanalyticInduction)

/-- The rational sheets over Rodrigues's Polish biconnected space. -/
abbrev Space := Sheets (setDX (spaceData h))

/-- The common marked points of the sheets. -/
def core : Set (Space h) := {z | z.val.1 ∈ setDX (spaceData h)}

private theorem marks_infinite : (setDX (spaceData h)).Infinite :=
  infinite_range_of_injective QuotX.mark_injective

/-- The marks of the Polish space are countable. -/
theorem marks_countable : (setDX (spaceData h)).Countable :=
  countable_range QuotX.mark

/-- Nondegenerate preconnected sets of the Polish space have a common mark. -/
theorem marks_coreIntersection :
    CoreIntersection (PolishBiconnectedVL.Space h) (setDX (spaceData h)) := by
  intro A B hA hB ha hb
  rw [Set.not_subsingleton_iff] at ha hb
  obtain ⟨d, hdA, hdB⟩ := exists_common_mark_of_isConnected_nontrivial (spaceData h)
    ⟨ha.nonempty, hA⟩ ha ⟨hb.nonempty, hB⟩ hb
  exact ⟨QuotX.mark d, ⟨hdA, hdB⟩, d, rfl⟩

/-- The common marked points form a countable set. -/
theorem core_countable : (core h).Countable :=
  core_countable_of_countable (marks_countable h)

/-- Nondegenerate preconnected sets in the sheet space have a common mark. -/
theorem coreIntersection : CoreIntersection (Space h) (core h) :=
  coreIntersection_sheets (marks_coreIntersection h)

/-- Removing any finite subset leaves a preconnected space. -/
theorem isPreconnected_compl_finite {E : Set (Space h)} (he : E.Finite) : IsPreconnected Eᶜ :=
  preconnected_sheets_compl_finite (marks_infinite h)
    (fun _ hF ↦ (isConnected_compl_finite (spaceData h) hF).isPreconnected) he

instance : Nontrivial (Space h) :=
  (sheet_injective (setDX (spaceData h)) none).nontrivial

instance : BiconnectedSpace (Space h) := by
  refine biconnected_sheets (D := setDX (spaceData h)) ?_ (coreIntersection h)
  simpa only [compl_empty] using isPreconnected_compl_finite h Set.finite_empty

/-- The sheet space is separable in its subspace metric. -/
theorem separableSpace : SeparableSpace (Space h) := inferInstance

private theorem positive_nonempty : (positive (setDX (spaceData h))).Nonempty :=
  positive_nonempty_of_compl_nonempty (isClosed_setDX _) (marks_infinite h).nonempty
    (exists_notMem_of_countable (marks_countable h))

/-- The positive part is a nonempty meagre open set. -/
theorem not_baireSpace : ¬BaireSpace (Space h) := by
  intro _
  exact not_isMeagre_of_isOpen (isOpen_positive _) (positive_nonempty h) (isMeagre_positive _)

/-- The open negative sheet is Baire, whereas the positive part is meagre. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace (Space h) :=
  not_homogeneous_sheets (isClosed_setDX _) (marks_infinite h).nonempty
    (exists_notMem_of_countable (marks_countable h)) (positive_nonempty h)

end TopologyByExample.LiphamRationalSheets
