/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Resolved.Invariance
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Compact covers of bounded transfinite dimension do not classify σ-compact pre-Hilbert spaces

There are two `σ`-compact linear subspaces of `ℓ²` with no countable cover by compacta of
transfinite small inductive dimension below any countable ordinal, but which are not homeomorphic.

Embed the Hilbert cube `Q` into `ℓ²` by listing all monomials in the coordinates with summable
weights. The images of distinct points are linearly independent. Let `M ⊆ Q` be the intersection of
countably many partitions, each between a pair of opposite faces and each a thickened topologist's
sine curve in two coordinates. Then `M` contains no nondegenerate path, but the infinitely many
pairs of faces which were not used remain essential on `M`. An induction on the ordinal shows that
a compactum in `Q` of transfinite dimension can be missed by partitions of any infinitely many pairs
of faces. Hence neither `M` nor `Q` is a countable union of compacta with transfinite dimension, so
neither of the linear spans of their images has such a cover. The span of the image of `Q` contains
a Hilbert cube, while the span of the image of `M` does not, as a Baire category argument and
invariance of domain show.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

public section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2724

private abbrev Q : Type := ℕ → unitInterval

private abbrev H : Type := TopologyByExample.WeakHilbert.H

/-! ### Partitions of the Hilbert cube -/

/-- `U` and `V` are disjoint open neighbourhoods of the two faces in direction `n`. -/
private structure Sep (n : ℕ) (U V : Set Q) : Prop where
  openU : IsOpen U
  openV : IsOpen V
  disj : Disjoint U V
  memU : ∀ x : Q, (x n : ℝ) = 0 → x ∈ U
  memV : ∀ x : Q, (x n : ℝ) = 1 → x ∈ V

/-- The Poincaré–Miranda theorem in the Hilbert cube. -/
private theorem miranda (U V : ℕ → Set Q) (h : ∀ n, Sep n (U n) (V n)) :
    ∃ x : Q, ∀ n, x ∉ U n ∧ x ∉ V n := by
  let _ : MetricSpace Q := metrizableSpaceMetric Q
  let g : ℕ → Q → ℝ := fun i x ↦ Metric.infDist x (U i)ᶜ - Metric.infDist x (V i)ᶜ
  have hg : ∀ i, Continuous (g i) := fun i ↦
    (Metric.continuous_infDist_pt (U i)ᶜ).sub (Metric.continuous_infDist_pt (V i)ᶜ)
  let f : Q → Q := fun x i ↦ projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + g i x)
  have hf : Continuous f := continuous_pi fun i ↦ continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (hg i))
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out f hf
  refine ⟨x, fun i ↦ ?_⟩
  have hfx : ((projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + g i x) : unitInterval) : ℝ) =
      (x i : ℝ) := congrArg (fun z : Q ↦ (z i : ℝ)) hx
  rw [coe_projIcc] at hfx
  constructor
  · intro hxU
    have hne : (U i)ᶜ.Nonempty := by
      refine ⟨fun _ ↦ 1, fun h1 ↦ ?_⟩
      exact disjoint_left.1 (h i).disj h1 ((h i).memV _ (by simp))
    have hdV : Metric.infDist x (V i)ᶜ = 0 :=
      Metric.infDist_zero_of_mem (disjoint_left.1 (h i).disj hxU)
    have hdU : 0 < Metric.infDist x (U i)ᶜ :=
      ((h i).openU.isClosed_compl.notMem_iff_infDist_pos hne).1 (by simpa using hxU)
    have hpos : 0 < g i x := by simp only [g, hdV, sub_zero]; exact hdU
    have h1 : (x i : ℝ) < 1 := lt_of_le_of_ne (x i).property.2 fun heq ↦
      disjoint_left.1 (h i).disj hxU ((h i).memV _ heq)
    have : (x i : ℝ) < max 0 (min 1 ((x i : ℝ) + g i x)) :=
      lt_max_of_lt_right (lt_min h1 (by linarith))
    linarith
  · intro hxV
    have hne : (V i)ᶜ.Nonempty := by
      refine ⟨fun _ ↦ 0, fun h0 ↦ ?_⟩
      exact disjoint_left.1 (h i).disj ((h i).memU _ (by simp)) h0
    have hdU : Metric.infDist x (U i)ᶜ = 0 :=
      Metric.infDist_zero_of_mem (disjoint_right.1 (h i).disj hxV)
    have hdV : 0 < Metric.infDist x (V i)ᶜ :=
      ((h i).openV.isClosed_compl.notMem_iff_infDist_pos hne).1 (by simpa using hxV)
    have hneg : g i x < 0 := by simp only [g, hdU, zero_sub]; linarith
    have h0 : (0 : ℝ) < (x i : ℝ) := lt_of_le_of_ne (x i).property.1 fun heq ↦
      disjoint_left.1 (h i).disj ((h i).memU _ heq.symm) hxV
    have : max 0 (min 1 ((x i : ℝ) + g i x)) < (x i : ℝ) :=
      max_lt h0 (min_lt_of_right_lt (by linarith))
    linarith

/-- On any infinitely many pairs of faces there are partitions which jointly miss `Y`. -/
private def Killable (Y : Set Q) : Prop :=
  ∀ c : ℕ → ℕ, Injective c → ∃ U V : ℕ → Set Q,
    (∀ i, Sep (c i) (U i) (V i)) ∧ ∀ x ∈ Y, ∃ i, x ∈ U i ∨ x ∈ V i

private theorem killable_iUnion {Y : ℕ → Set Q} (h : ∀ n, Killable (Y n)) :
    Killable (⋃ n, Y n) := by
  intro c hc
  have key : ∀ n, ∃ U V : ℕ → Set Q, (∀ i, Sep (c (Nat.pair n i)) (U i) (V i)) ∧
      ∀ x ∈ Y n, ∃ i, x ∈ U i ∨ x ∈ V i := fun n ↦
    h n (fun i ↦ c (Nat.pair n i)) fun a b hab ↦ (Nat.pair_eq_pair.1 (hc hab)).2
  choose U V hS hx using key
  refine ⟨fun j ↦ U j.unpair.1 j.unpair.2, fun j ↦ V j.unpair.1 j.unpair.2, fun j ↦ ?_,
    fun x hxY ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hS j.unpair.1 j.unpair.2
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hxY
    obtain ⟨i, hi⟩ := hx n x hn
    exact ⟨Nat.pair n i, by simpa only [Nat.unpair_pair] using hi⟩

private theorem killable_empty : Killable ∅ := by
  intro c _
  refine ⟨fun i ↦ {x | (x (c i) : ℝ) < 1 / 2}, fun i ↦ {x | 1 / 2 < (x (c i) : ℝ)}, fun i ↦ ?_,
    fun x hx ↦ hx.elim⟩
  have hco : Continuous fun x : Q ↦ (x (c i) : ℝ) :=
    continuous_subtypeVal.comp (continuous_apply (c i))
  refine ⟨isOpen_lt hco continuous_const, isOpen_lt continuous_const hco,
    disjoint_left.2 fun x h1 h2 ↦ lt_asymm (show (x (c i) : ℝ) < 1 / 2 from h1) h2,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change (x (c i) : ℝ) < 1 / 2
    rw [hx]
    norm_num
  · change 1 / 2 < (x (c i) : ℝ)
    rw [hx]
    norm_num

/-- A closed subset of the Hilbert cube which maps injectively to a space of transfinite small
inductive dimension at most `β` can be missed by partitions. -/
private theorem killable_of_trind {Z : Type} [TopologicalSpace Z] [T2Space Z] {β : Ordinal.{0}}
    (hZ : TransfiniteSmallIndLe β Z) (D : Set Q) (hD : IsClosed D) (g : D → Z)
    (hg : Continuous g) (hinj : Injective g) : Killable D := by
  have key := hZ (fun _ S ↦ IsClosed S → Killable (Subtype.val '' (g ⁻¹' S))) ?_ isClosed_univ
  · simpa only [preimage_univ, image_univ, Subtype.range_coe] using key
  intro γ S hstep hS c hc
  have : CompactSpace D := isCompact_iff_compactSpace.1 hD.isCompact
  set T : Set D := g ⁻¹' S with hT
  have hTc : IsClosed T := hS.preimage hg
  have hco : Continuous fun y : D ↦ (y.val (c 0) : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply (c 0)).comp continuous_subtypeVal)
  set A : Set D := T ∩ {y | (y.val (c 0) : ℝ) = 0} with hA
  have hAc : IsCompact A := (hTc.inter (isClosed_eq hco continuous_const)).isCompact
  have hloc : ∀ a : A, ∃ V : Set Z, IsOpen V ∧ g a.val ∈ V ∧
      (∀ y : D, g y ∈ V → (y.val (c 0) : ℝ) < 1 / 3) ∧
      Killable (Subtype.val '' (g ⁻¹' ((S ∩ closure (S ∩ V)) \ V))) := by
    intro a
    have hcl : IsClosed (g '' {y : D | 1 / 3 ≤ (y.val (c 0) : ℝ)}) :=
      ((isClosed_le continuous_const hco).isCompact.image hg).isClosed
    have haU : g a.val ∈ (g '' {y : D | 1 / 3 ≤ (y.val (c 0) : ℝ)})ᶜ := by
      rintro ⟨y, hy, hya⟩
      rw [hinj hya] at hy
      have h0 : (a.val.val (c 0) : ℝ) = 0 := a.property.2
      have : (1 : ℝ) / 3 ≤ (a.val.val (c 0) : ℝ) := hy
      linarith
    obtain ⟨V, hVo, haV, hVU, hfr⟩ := hstep (g a.val) _ a.property.1 hcl.isOpen_compl haU
    refine ⟨V, hVo, haV, fun y hy ↦ ?_, ?_⟩
    · by_contra hle
      exact hVU hy ⟨y, le_of_not_gt hle, rfl⟩
    · rcases hfr with hfr | ⟨δ, _, hP⟩
      · rw [hfr, preimage_empty, image_empty]
        exact killable_empty
      · exact hP ((hS.inter isClosed_closure).sdiff hVo)
  choose V hVo haV hVlow hVk using hloc
  obtain ⟨t, ht⟩ := hAc.elim_finite_subcover (fun a : A ↦ g ⁻¹' V a)
    (fun a ↦ (hVo a).preimage hg) (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, haV _⟩)
  set O : Set D := ⋃ a ∈ t, g ⁻¹' V a with hO
  have hOo : IsOpen O := isOpen_biUnion fun a _ ↦ (hVo a).preimage hg
  set W : Set D := T ∩ O with hW
  have hWlow : closure W ⊆ {y | (y.val (c 0) : ℝ) ≤ 1 / 3} := by
    refine closure_minimal (fun y hy ↦ ?_) (isClosed_le hco continuous_const)
    obtain ⟨a, _, hya⟩ := mem_iUnion₂.1 hy.2
    exact (hVlow a y hya).le
  have hWT : closure W ⊆ T := closure_minimal inter_subset_left hTc
  have hTW : closure (T \ closure W) ⊆ T ∩ Oᶜ := by
    refine closure_minimal (fun y hy ↦ ⟨hy.1, fun hyO ↦ ?_⟩) (hTc.inter hOo.isClosed_compl)
    exact hy.2 (subset_closure ⟨hy.1, hyO⟩)
  -- the frontiers are missed by partitions on the remaining directions
  have hfr : Killable (⋃ n : ℕ, ⋃ a ∈ t, ⋃ _ : n = 0,
      Subtype.val '' (g ⁻¹' ((S ∩ closure (S ∩ V a)) \ V a))) := by
    refine killable_iUnion fun n ↦ ?_
    have hfin : ∀ s : Finset A, Killable (⋃ a ∈ s, ⋃ _ : n = 0,
        Subtype.val '' (g ⁻¹' ((S ∩ closure (S ∩ V a)) \ V a))) := by
      classical
      intro s
      induction s using Finset.induction_on with
      | empty => simpa using killable_empty
      | insert a s _ ih =>
        rw [Finset.set_biUnion_insert]
        have h2 : ∀ Y₁ Y₂ : Set Q, Killable Y₁ → Killable Y₂ → Killable (Y₁ ∪ Y₂) := by
          intro Y₁ Y₂ h₁ h₂
          have h := killable_iUnion (Y := fun k ↦ if k = 0 then Y₁ else Y₂) fun k ↦ by
            split_ifs
            exacts [h₁, h₂]
          intro c' hc'
          obtain ⟨U, V', hUV, hx⟩ := h c' hc'
          refine ⟨U, V', hUV, fun x hx' ↦ hx x ?_⟩
          rcases hx' with hx' | hx'
          · exact mem_iUnion.2 ⟨0, by simpa using hx'⟩
          · exact mem_iUnion.2 ⟨1, by simpa using hx'⟩
        refine h2 _ _ ?_ ih
        by_cases hn : n = 0
        · simpa [hn] using hVk a
        · simpa [hn] using killable_empty
    exact hfin t
  obtain ⟨U', V', hUV', hx'⟩ := hfr (fun i ↦ c (i + 1)) fun a b hab ↦ Nat.succ_injective (hc hab)
  -- the partition in the first direction
  have hval : IsClosedEmbedding (Subtype.val : D → Q) := hD.isClosedEmbedding_subtypeVal
  set X : Set Q := Subtype.val '' W with hX
  set Y : Set Q := Subtype.val '' (T \ closure W) with hY
  set F₀ : Set Q := {x | (x (c 0) : ℝ) = 0} with hF0
  set F₁ : Set Q := {x | (x (c 0) : ℝ) = 1} with hF1
  have hcoQ : Continuous fun x : Q ↦ (x (c 0) : ℝ) :=
    continuous_subtypeVal.comp (continuous_apply (c 0))
  have hF0c : IsClosed F₀ := isClosed_eq hcoQ continuous_const
  have hF1c : IsClosed F₁ := isClosed_eq hcoQ continuous_const
  have hclX : closure X = Subtype.val '' closure W := hval.closure_image_eq W
  have hclY : closure Y = Subtype.val '' closure (T \ closure W) := hval.closure_image_eq _
  have h01 : Disjoint F₀ F₁ := disjoint_left.2 fun x h0 h1 ↦ by
    have h0' : (x (c 0) : ℝ) = 0 := h0
    have h1' : (x (c 0) : ℝ) = 1 := h1
    linarith
  have hXF1 : Disjoint (closure X) F₁ := by
    rw [hclX, disjoint_left]
    rintro x ⟨y, hy, rfl⟩ h1
    have h1' : (y.val (c 0) : ℝ) = 1 := h1
    have h3 : (y.val (c 0) : ℝ) ≤ 1 / 3 := hWlow hy
    linarith
  have hF0O : ∀ y ∈ T, y.val ∈ F₀ → y ∈ O := fun y hy h0 ↦ ht ⟨hy, h0⟩
  have hsep1 : Disjoint (closure (F₀ ∪ X)) (F₁ ∪ Y) := by
    rw [closure_union, hF0c.closure_eq, disjoint_union_left, disjoint_union_right,
      disjoint_union_right]
    refine ⟨⟨h01, ?_⟩, hXF1, ?_⟩
    · rw [disjoint_right]
      rintro x ⟨y, hy, rfl⟩ h0
      exact hy.2 (subset_closure ⟨hy.1, hF0O y hy.1 h0⟩)
    · rw [hclX, hY, disjoint_image_iff Subtype.val_injective]
      exact disjoint_sdiff_right
  have hsep2 : Disjoint (F₀ ∪ X) (closure (F₁ ∪ Y)) := by
    rw [closure_union, hF1c.closure_eq, disjoint_union_left, disjoint_union_right,
      disjoint_union_right]
    refine ⟨⟨h01, ?_⟩, hXF1.mono_left subset_closure, ?_⟩
    · rw [hclY, disjoint_right]
      rintro x ⟨y, hy, rfl⟩ h0
      exact (hTW hy).2 (hF0O y (hTW hy).1 h0)
    · rw [hclY, hX, disjoint_image_iff Subtype.val_injective, disjoint_right]
      intro y hy hyW
      exact (hTW hy).2 hyW.2
  obtain ⟨U₀, V₀, hU0, hV0, hsU, hsV, hUV0⟩ : SeparatedNhds (F₀ ∪ X) (F₁ ∪ Y) :=
    separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
  have h0 : Sep (c 0) U₀ V₀ :=
    ⟨hU0, hV0, hUV0, fun x hx ↦ hsU (Or.inl hx), fun x hx ↦ hsV (Or.inl hx)⟩
  refine ⟨fun i ↦ Nat.casesOn i U₀ U', fun i ↦ Nat.casesOn i V₀ V', fun i ↦ ?_, ?_⟩
  · cases i with
    | zero => exact h0
    | succ i => exact hUV' i
  rintro x ⟨y, hyT, rfl⟩
  by_cases h : y.val ∈ U₀ ∨ y.val ∈ V₀
  · exact ⟨0, h⟩
  have hyW : y ∉ W := fun hy ↦ h (Or.inl (hsU (Or.inr ⟨y, hy, rfl⟩)))
  have hycl : y ∈ closure W := by
    by_contra hy
    exact h (Or.inr (hsV (Or.inr ⟨y, ⟨hyT, hy⟩, rfl⟩)))
  have hWu : W = ⋃ a ∈ t, T ∩ g ⁻¹' V a := by rw [hW, hO, inter_iUnion₂]
  rw [hWu, Finset.closure_biUnion] at hycl
  obtain ⟨a, hat, hya⟩ := mem_iUnion₂.1 hycl
  have hmem : y.val ∈ Subtype.val '' (g ⁻¹' ((S ∩ closure (S ∩ V a)) \ V a)) := by
    refine ⟨y, ⟨⟨hyT, ?_⟩, fun hyV ↦ hyW ⟨hyT, mem_iUnion₂.2 ⟨a, hat, hyV⟩⟩⟩, rfl⟩
    exact closure_minimal (s := T ∩ g ⁻¹' V a) (t := g ⁻¹' closure (S ∩ V a))
      (fun z hz ↦ subset_closure (show g z ∈ S ∩ V a from hz))
      (isClosed_closure.preimage hg) hya
  obtain ⟨i, hi⟩ := hx' y.val
    (mem_iUnion.2 ⟨0, mem_iUnion₂.2 ⟨a, hat, mem_iUnion.2 ⟨rfl, hmem⟩⟩⟩)
  exact ⟨i + 1, hi⟩

/-! ### A compactum without paths -/

private noncomputable def wave (c s : ℝ) : ℝ := 1 / 2 + Real.sin (s - c)⁻¹ / 4

private theorem wave_mem (c s : ℝ) : 1 / 4 ≤ wave c s ∧ wave c s ≤ 3 / 4 := by
  have h1 := Real.neg_one_le_sin (s - c)⁻¹
  have h2 := Real.sin_le_one (s - c)⁻¹
  constructor <;> (unfold wave; linarith)

private def lower (m i : ℕ) (c : ℝ) : Set Q :=
  {x | (x i : ℝ) < 1 / 4} ∪ {x | (x m : ℝ) ≠ c ∧ (x i : ℝ) < wave c (x m)}

private def upper (m i : ℕ) (c : ℝ) : Set Q :=
  {x | 3 / 4 < (x i : ℝ)} ∪ {x | (x m : ℝ) ≠ c ∧ wave c (x m) < (x i : ℝ)}

private theorem sep_wave (m i : ℕ) (c : ℝ) : Sep i (lower m i c) (upper m i c) := by
  have hco : ∀ j : ℕ, Continuous fun x : Q ↦ (x j : ℝ) := fun j ↦
    continuous_subtypeVal.comp (continuous_apply j)
  have hO : IsOpen {x : Q | (x m : ℝ) ≠ c} := isOpen_ne.preimage (hco m)
  have hw : ContinuousOn (fun x : Q ↦ wave c (x m)) {x : Q | (x m : ℝ) ≠ c} := by
    unfold wave
    refine continuousOn_const.add (ContinuousOn.div_const ?_ 4)
    exact Real.continuous_sin.comp_continuousOn
      (((hco m).sub continuous_const).continuousOn.inv₀ fun x hx ↦ sub_ne_zero.2 hx)
  refine ⟨?_, ?_, ?_, fun x hx ↦ Or.inl ?_, fun x hx ↦ Or.inl ?_⟩
  · refine (isOpen_lt (hco i) continuous_const).union ?_
    have := ((hco i).continuousOn.sub hw).isOpen_inter_preimage hO (isOpen_Iio (a := (0 : ℝ)))
    convert this using 1
    ext x
    simp [sub_neg]
  · refine (isOpen_lt continuous_const (hco i)).union ?_
    have := (hw.sub (hco i).continuousOn).isOpen_inter_preimage hO (isOpen_Iio (a := (0 : ℝ)))
    convert this using 1
    ext x
    simp [sub_neg]
  · rw [disjoint_left]
    rintro x (h1 | ⟨h1, h1'⟩) (h2 | ⟨h2, h2'⟩)
    · exact lt_irrefl (x i : ℝ) (by
        have a : (x i : ℝ) < 1 / 4 := h1
        have b : (3 : ℝ) / 4 < x i := h2
        linarith)
    · have a : (x i : ℝ) < 1 / 4 := h1
      linarith [(wave_mem c (x m)).1]
    · have b : (3 : ℝ) / 4 < x i := h2
      linarith [(wave_mem c (x m)).2]
    · linarith
  · change (x i : ℝ) < 1 / 4
    rw [hx]
    norm_num
  · change 3 / 4 < (x i : ℝ)
    rw [hx]
    norm_num

private noncomputable def code : ℕ → ℕ × ℚ := (exists_surjective_nat (ℕ × ℚ)).choose

private noncomputable def M : Set Q :=
  ⋂ n, (lower (code n).1 (2 * n) (code n).2 ∪ upper (code n).1 (2 * n) (code n).2)ᶜ

private theorem isClosed_M : IsClosed M := by
  refine isClosed_iInter fun n ↦ IsOpen.isClosed_compl ?_
  exact (sep_wave _ _ _).openU.union (sep_wave _ _ _).openV

private theorem not_killable_M : ¬Killable M := by
  intro h
  obtain ⟨U, V, hUV, hx⟩ := h (fun i ↦ 2 * i + 1) fun a b hab ↦ by simpa using hab
  let U' : ℕ → Set Q := fun n ↦
    if n % 2 = 0 then lower (code (n / 2)).1 n (code (n / 2)).2 else U (n / 2)
  let V' : ℕ → Set Q := fun n ↦
    if n % 2 = 0 then upper (code (n / 2)).1 n (code (n / 2)).2 else V (n / 2)
  obtain ⟨x, hxx⟩ := miranda U' V' fun n ↦ by
    by_cases hn : n % 2 = 0
    · simp only [U', V', ite_eq_left hn]
      exact sep_wave _ _ _
    · simp only [U', V', ite_eq_right hn]
      have h2 : 2 * (n / 2) + 1 = n := by omega
      have h3 := hUV (n / 2)
      rwa [h2] at h3
  have hxM : x ∈ M := by
    refine mem_iInter.2 fun n ↦ ?_
    have h2 := hxx (2 * n)
    simp only [U', V', Nat.mul_mod_right, ite_true, Nat.mul_div_cancel_left n two_pos] at h2
    exact fun hmem ↦ hmem.elim h2.1 h2.2
  obtain ⟨i, hi⟩ := hx x hxM
  have h1 : (2 * i + 1) % 2 ≠ 0 := by omega
  have h2 : (2 * i + 1) / 2 = i := by omega
  have h3 := hxx (2 * i + 1)
  simp only [U', V', ite_eq_right h1, h2] at h3
  exact hi.elim h3.1 h3.2

private theorem not_killable_univ : ¬Killable univ := by
  intro h
  obtain ⟨U, V, hUV, hx⟩ := h id injective_id
  obtain ⟨x, hxx⟩ := miranda U V hUV
  obtain ⟨i, hi⟩ := hx x (mem_univ x)
  exact hi.elim (hxx i).1 (hxx i).2

/-- A path in a thickened sine curve cannot cross the singular line. -/
private theorem no_crossing {u v : ℝ → ℝ} (hu : Continuous u) (hv : Continuous v) {c : ℝ}
    (h0 : u 0 < c) (h1 : c < u 1)
    (hw : ∀ s ∈ Icc (0 : ℝ) 1, u s ≠ c → v s = wave c (u s)) : False := by
  set T : Set ℝ := Icc 0 1 ∩ u ⁻¹' {c} with hT
  have hTc : IsCompact T := isCompact_Icc.inter_right (isClosed_singleton.preimage hu)
  have hTne : T.Nonempty := by
    obtain ⟨s, hs, hsc⟩ := intermediate_value_Icc zero_le_one hu.continuousOn
      (show c ∈ Icc (u 0) (u 1) from ⟨h0.le, h1.le⟩)
    exact ⟨s, hs, hsc⟩
  obtain ⟨t, ht, hmin⟩ := hTc.exists_isLeast hTne
  have htc : u t = c := ht.2
  have ht0 : 0 < t := ht.1.1.lt_of_ne fun h ↦ by
    rw [← h] at htc
    exact h0.ne htc
  have hlt : ∀ s ∈ Ico 0 t, u s < c := by
    intro s hs
    by_contra hle
    obtain ⟨r, hr, hrc⟩ := intermediate_value_Icc hs.1 hu.continuousOn
      (show c ∈ Icc (u 0) (u s) from ⟨h0.le, le_of_not_gt hle⟩)
    have := hmin ⟨⟨hr.1, hr.2.trans (hs.2.le.trans ht.1.2)⟩, hrc⟩
    linarith [hr.2, hs.2]
  obtain ⟨δ, hδ, hclose⟩ := Metric.continuous_iff.1 hv t (1 / 4) (by norm_num)
  set s := max 0 (t - δ / 2) with hs
  have hst : s < t := max_lt ht0 (by linarith)
  have hsc : u s < c := hlt s ⟨le_max_left _ _, hst⟩
  obtain ⟨k, hk⟩ := exists_nat_gt (c - u s)⁻¹
  have hpi := Real.two_le_pi
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have key : ∀ θ : ℝ, (k : ℝ) < θ → ∃ r, |v r - v t| < 1 / 4 ∧ v r = 1 / 2 - Real.sin θ / 4 := by
    intro θ hθ
    have hθ0 : 0 < θ := lt_of_le_of_lt hk0 hθ
    have hinv : θ⁻¹ < c - u s := inv_lt_of_inv_lt₀ (by linarith) (hk.trans hθ)
    obtain ⟨r, hr, hrc⟩ := intermediate_value_Icc hst.le hu.continuousOn
      (show c - θ⁻¹ ∈ Icc (u s) (u t) from
        ⟨by linarith, by rw [htc]; linarith [inv_pos.2 hθ0]⟩)
    have hrc' : u r ≠ c := by
      rw [hrc]
      linarith [inv_pos.2 hθ0]
    have hr0 : 0 ≤ r := le_trans (le_max_left _ _) hr.1
    refine ⟨r, ?_, ?_⟩
    · have : dist r t < δ := by
        rw [Real.dist_eq, abs_sub_lt_iff]
        have : t - δ / 2 ≤ r := le_trans (le_max_right _ _) hr.1
        constructor <;> linarith [hr.2]
      simpa only [Real.dist_eq] using hclose r this
    · rw [hw r ⟨hr0, hr.2.trans ht.1.2⟩ hrc', hrc]
      unfold wave
      rw [show (c - θ⁻¹ - c)⁻¹ = -θ by rw [sub_sub_cancel_left, inv_neg, inv_inv],
        Real.sin_neg]
      ring
  have hkpi : (k : ℝ) ≤ k * (2 * Real.pi) := le_mul_of_one_le_right hk0 (by linarith)
  obtain ⟨r₁, hr₁, e₁⟩ := key (Real.pi / 2 + k * (2 * Real.pi)) (by linarith)
  obtain ⟨r₂, hr₂, e₂⟩ := key (3 * (Real.pi / 2) + k * (2 * Real.pi)) (by linarith)
  have s1 : Real.sin (Real.pi / 2 + k * (2 * Real.pi)) = 1 := by
    rw [Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]
  have s2 : Real.sin (3 * (Real.pi / 2) + k * (2 * Real.pi)) = -1 := by
    rw [Real.sin_add_nat_mul_two_pi,
      show 3 * (Real.pi / 2) = Real.pi / 2 + Real.pi by ring, Real.sin_add_pi,
      Real.sin_pi_div_two]
  rw [s1] at e₁
  rw [s2] at e₂
  rw [abs_sub_lt_iff] at hr₁ hr₂
  linarith [hr₁.1, hr₁.2, hr₂.1, hr₂.2]

private theorem path_coord_le (p : ℝ → Q) (hp : Continuous p) (hM : ∀ s ∈ Icc (0 : ℝ) 1, p s ∈ M)
    (m : ℕ) : (p 1 m : ℝ) ≤ p 0 m := by
  by_contra hlt
  obtain ⟨c, hc0, hc1⟩ := exists_rat_btwn (lt_of_not_ge hlt)
  obtain ⟨n, hn⟩ := (exists_surjective_nat (ℕ × ℚ)).choose_spec (m, c)
  have hn' : code n = (m, c) := hn
  have hco : ∀ j : ℕ, Continuous fun s ↦ (p s j : ℝ) := fun j ↦
    continuous_subtypeVal.comp ((continuous_apply j).comp hp)
  refine no_crossing (hco m) (hco (2 * n)) hc0 hc1 fun s hs hsc ↦ ?_
  have h := mem_iInter.1 (hM s hs) n
  rw [hn'] at h
  refine le_antisymm (le_of_not_gt fun h' ↦ h (Or.inr (Or.inr ⟨hsc, h'⟩)))
    (le_of_not_gt fun h' ↦ h (Or.inl (Or.inr ⟨hsc, h'⟩)))

private theorem path_const (p : ℝ → Q) (hp : Continuous p) (hM : ∀ s ∈ Icc (0 : ℝ) 1, p s ∈ M) :
    p 0 = p 1 := by
  funext m
  refine Subtype.ext (le_antisymm ?_ (path_coord_le p hp hM m))
  have h := path_coord_le (fun s ↦ p (1 - s)) (hp.comp (continuous_const.sub continuous_id))
    (fun s hs ↦ hM _ ⟨by linarith [hs.2], by linarith [hs.1]⟩) m
  simpa using h

/-! ### The Hilbert cube in `ℓ²` with linearly independent points -/

private noncomputable def mono : ℕ → (ℕ →₀ ℕ) := (exists_surjective_nat (ℕ →₀ ℕ)).choose

private noncomputable def coef (x : Q) (k : ℕ) : ℝ :=
  (1 / 2) ^ k * MvPolynomial.eval (fun i ↦ (x i : ℝ)) (MvPolynomial.monomial (mono k) 1)

private theorem abs_coef_le (x : Q) (k : ℕ) : ‖coef x k‖ ≤ (1 / 2) ^ k := by
  have h : ‖MvPolynomial.eval (fun i ↦ (x i : ℝ)) (MvPolynomial.monomial (mono k) 1)‖ ≤ 1 := by
    rw [MvPolynomial.eval_monomial, one_mul, Finsupp.prod, Real.norm_eq_abs, Finset.abs_prod]
    refine Finset.prod_le_one₀ (fun _ _ ↦ abs_nonneg _) fun i _ ↦ ?_
    rw [abs_pow, abs_of_nonneg (x i).property.1]
    exact pow_le_one₀ (x i).property.1 (x i).property.2
  rw [coef, norm_mul, norm_pow, show ‖(1 / 2 : ℝ)‖ = 1 / 2 by norm_num]
  exact mul_le_of_le_one_right (by positivity) h

private noncomputable def term (k : ℕ) (x : Q) : H := lp.single 2 k (coef x k)

private theorem norm_term_le (k : ℕ) (x : Q) : ‖term k x‖ ≤ (1 / 2) ^ k := by
  rw [term, lp.norm_single (by norm_num)]
  exact abs_coef_le x k

private noncomputable def ι (x : Q) : H := ∑' k, term k x

private theorem continuous_ι : Continuous ι := by
  refine continuous_tsum (u := fun k ↦ (1 / 2 : ℝ) ^ k) (fun k ↦ ?_) summable_geometric_two
    norm_term_le
  have hc : Continuous fun x : Q ↦ coef x k := by
    unfold coef
    refine continuous_const.mul ?_
    exact (MvPolynomial.continuous_eval _).comp
      (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i))
  exact (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) k).continuous.comp hc

private theorem ι_apply (x : Q) (j : ℕ) : ι x j = coef x j := by
  have hs : Summable fun k ↦ term k x :=
    Summable.of_norm_bounded summable_geometric_two fun k ↦ norm_term_le k x
  have h := (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 j).map_tsum hs
  change ι x j = ∑' k, (term k x) j at h
  rw [h, tsum_eq_single j]
  · rw [term, lp.single_apply_self]
  · intro k hk
    rw [term, lp.single_apply_ne _ _ _ hk.symm]

private theorem independent {n : ℕ} (a : Fin n → ℝ) (x : Fin n → Q) (hx : Injective x)
    (h : ∑ j, a j • ι (x j) = 0) : a = 0 := by
  classical
  have hmono : ∀ d : ℕ →₀ ℕ,
      ∑ j, a j * MvPolynomial.eval (fun i ↦ (x j i : ℝ)) (MvPolynomial.monomial d 1) = 0 := by
    intro d
    obtain ⟨k, hk⟩ := (exists_surjective_nat (ℕ →₀ ℕ)).choose_spec d
    have hk' : mono k = d := hk
    have h1 := congrArg (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 k) h
    rw [map_sum, map_zero] at h1
    have h2 : ∑ j, a j * coef (x j) k = 0 := by
      rw [← h1]
      refine Finset.sum_congr rfl fun j _ ↦ ?_
      rw [map_smul, smul_eq_mul, ← ι_apply]
      rfl
    simp only [coef, hk'] at h2
    have h3 : (1 / 2 : ℝ) ^ k *
        ∑ j, a j * MvPolynomial.eval (fun i ↦ (x j i : ℝ)) (MvPolynomial.monomial d 1) = 0 := by
      rw [Finset.mul_sum, ← h2]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    exact (mul_eq_zero.1 h3).resolve_left (pow_ne_zero _ (by norm_num))
  have hpoly : ∀ P : MvPolynomial ℕ ℝ,
      ∑ j, a j * MvPolynomial.eval (fun i ↦ (x j i : ℝ)) P = 0 := by
    intro P
    induction P using MvPolynomial.induction_on' with
    | monomial d r =>
      have : ∀ y : ℕ → ℝ, MvPolynomial.eval y (MvPolynomial.monomial d r) =
          r * MvPolynomial.eval y (MvPolynomial.monomial d 1) := by
        intro y
        rw [MvPolynomial.eval_monomial, MvPolynomial.eval_monomial, one_mul]
      simp only [this, mul_left_comm (a _) r]
      rw [← Finset.mul_sum, hmono d, mul_zero]
    | add p q hp hq =>
      simp only [map_add, mul_add, Finset.sum_add_distrib, hp, hq, add_zero]
  funext j
  have hdiff : ∀ l, l ≠ j → ∃ i, (x j i : ℝ) ≠ x l i := by
    intro l hl
    obtain ⟨i, hi⟩ := Function.ne_iff.1 (hx.ne hl.symm)
    exact ⟨i, fun h ↦ hi (Subtype.ext h)⟩
  choose κ hκ using hdiff
  let P : MvPolynomial ℕ ℝ := ∏ l, if h : l ≠ j then
    MvPolynomial.X (κ l h) - MvPolynomial.C (x l (κ l h) : ℝ) else 1
  have h0 := hpoly P
  rw [Finset.sum_eq_single j] at h0
  · refine (mul_eq_zero.1 h0).resolve_right ?_
    rw [map_prod]
    refine Finset.prod_ne_zero_iff.2 fun l _ ↦ ?_
    split_ifs with hl
    · rw [map_sub, MvPolynomial.eval_X, MvPolynomial.eval_C]
      exact sub_ne_zero.2 (hκ l hl)
    · simp
  · intro l _ hl
    refine mul_eq_zero_of_right _ ?_
    rw [map_prod]
    refine Finset.prod_eq_zero (Finset.mem_univ l) ?_
    rw [dite_eq_left hl, map_sub, MvPolynomial.eval_X, MvPolynomial.eval_C, sub_self]
  · simp

private theorem injective_ι : Injective ι := by
  intro x y h
  funext i
  obtain ⟨k, hk⟩ := (exists_surjective_nat (ℕ →₀ ℕ)).choose_spec (Finsupp.single i 1)
  have hk' : mono k = Finsupp.single i 1 := hk
  have h1 : coef x k = coef y k := by rw [← ι_apply, ← ι_apply, h]
  have h2 : ∀ z : Q, coef z k = (1 / 2) ^ k * (z i : ℝ) := by
    intro z
    rw [coef, hk', MvPolynomial.eval_monomial, one_mul, Finsupp.prod_single_index
      (h := fun n e ↦ (z n : ℝ) ^ e) (pow_zero _),
      pow_one]
  rw [h2, h2] at h1
  exact Subtype.ext (mul_left_cancel₀ (pow_ne_zero _ (by norm_num)) h1)

/-! ### The two spaces -/

private noncomputable def V (C : Set Q) : Set H := Submodule.span ℝ (ι '' C)

private theorem isPreHilbert_V (C : Set Q) : IsPreHilbertSubspace (V C) :=
  ⟨Submodule.zero_mem _, fun _ hx _ hy ↦ Submodule.add_mem _ hx hy,
    fun c _ hx ↦ Submodule.smul_mem _ c hx⟩

/-- The linear combination with the given coefficients and points. -/
private noncomputable def Φ {n : ℕ} (p : (Fin n → ℝ) × (Fin n → Q)) : H :=
  ∑ j, p.1 j • ι (p.2 j)

private theorem continuous_Φ (n : ℕ) : Continuous (Φ (n := n)) :=
  continuous_finsetSum _ fun j _ ↦ ((continuous_apply j).comp continuous_fst).smul
    (continuous_ι.comp ((continuous_apply j).comp continuous_snd))

private def params (C : Set Q) (n R : ℕ) : Set ((Fin n → ℝ) × (Fin n → Q)) :=
  (univ.pi fun _ ↦ Icc (-(R : ℝ)) R) ×ˢ (univ.pi fun _ ↦ C)

private theorem isCompact_params {C : Set Q} (hC : IsClosed C) (n R : ℕ) :
    IsCompact (params C n R) :=
  (isCompact_univ_pi fun _ ↦ isCompact_Icc).prod (isCompact_univ_pi fun _ ↦ hC.isCompact)

private theorem isCompact_piece {C : Set Q} (hC : IsClosed C) (n R : ℕ) :
    IsCompact (Φ '' params C n R) := (isCompact_params hC n R).image (continuous_Φ n)

private theorem V_eq (C : Set Q) :
    V C = ⋃ q : ℕ × ℕ, Φ '' params C q.1 q.2 := by
  apply Subset.antisymm
  · intro z hz
    obtain ⟨n, f, g, hfg⟩ := Submodule.mem_span_set'.1 hz
    have hg : ∀ j, ∃ y ∈ C, ι y = (g j).val := fun j ↦ (g j).property
    choose y hy hyg using hg
    obtain ⟨R, hR⟩ := exists_nat_ge (∑ j, |f j|)
    refine mem_iUnion.2 ⟨(n, R), (f, y), ⟨fun j _ ↦ ?_, fun j _ ↦ hy j⟩, ?_⟩
    · exact abs_le.1 (le_trans
        (Finset.single_le_sum (f := fun j ↦ |f j|) (fun _ _ ↦ abs_nonneg _)
          (Finset.mem_univ j)) hR)
    · rw [← hfg]
      exact Finset.sum_congr rfl fun j _ ↦ by rw [← hyg j]
  · refine iUnion_subset fun q ↦ ?_
    rintro _ ⟨p, hp, rfl⟩
    exact Submodule.sum_mem _ fun j _ ↦ Submodule.smul_mem _ _
      (Submodule.subset_span (mem_image_of_mem ι (hp.2 j (mem_univ _))))

private theorem sigmaCompact_V {C : Set Q} (hC : IsClosed C) :
    IsSigmaCompactSpace (V C) := by
  refine ⟨fun k ↦ Subtype.val ⁻¹' (Φ '' params C k.unpair.1 k.unpair.2), fun k ↦ ?_, ?_⟩
  · rw [Subtype.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.2]
    · exact isCompact_piece hC _ _
    · rw [V_eq C]
      exact subset_iUnion (fun q : ℕ × ℕ ↦ Φ '' params C q.1 q.2) (k.unpair.1, k.unpair.2)
  · refine eq_univ_of_forall fun z ↦ ?_
    have hz : z.val ∈ ⋃ q : ℕ × ℕ, Φ '' params C q.1 q.2 := by
      rw [← V_eq C]
      exact z.property
    obtain ⟨q, hq⟩ := mem_iUnion.1 hz
    refine mem_iUnion.2 ⟨Nat.pair q.1 q.2, ?_⟩
    rw [mem_preimage, Nat.unpair_pair]
    exact hq

/-- If the span of the image of `C` has a cover of the forbidden kind, `C` can be missed. -/
private theorem killable_of_cover {C : Set Q} (hC : IsClosed C) {α : Ordinal.{0}}
    (h : ∃ K : ℕ → Set (V C), (∀ n, IsCompact (K n) ∧ ∃ β < α, TransfiniteSmallIndLe β (K n)) ∧
      ⋃ n, K n = univ) : Killable C := by
  obtain ⟨K, hK, hcov⟩ := h
  set D : ℕ → Set Q := fun n ↦ C ∩ ι ⁻¹' (Subtype.val '' K n) with hD
  have hDc : ∀ n, IsClosed (D n) := fun n ↦
    hC.inter (((hK n).1.image continuous_subtypeVal).isClosed.preimage continuous_ι)
  have hDk : ∀ n, Killable (D n) := by
    intro n
    obtain ⟨β, _, hβ⟩ := (hK n).2
    have hg : ∀ x : D n, ∃ z : K n, z.val.val = ι x.val := by
      intro x
      obtain ⟨z, hz, he⟩ := x.property.2
      exact ⟨⟨z, hz⟩, he⟩
    choose g hg using hg
    refine killable_of_trind hβ (D n) (hDc n) g ?_ ?_
    · refine IsInducing.subtypeVal.continuous_iff.2 (IsInducing.subtypeVal.continuous_iff.2 ?_)
      have : (Subtype.val ∘ Subtype.val ∘ g : D n → H) = fun x ↦ ι x.val := funext hg
      rw [this]
      exact continuous_ι.comp continuous_subtypeVal
    · intro x y hxy
      exact Subtype.val_injective (injective_ι (by rw [← hg x, ← hg y, hxy]))
  have hun : C = ⋃ n, D n := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun n ↦ inter_subset_left)
    have hz : (⟨ι x, Submodule.subset_span (mem_image_of_mem ι hx)⟩ : V C) ∈ ⋃ n, K n := by
      rw [hcov]
      exact mem_univ _
    obtain ⟨n, hn⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨n, hx, _, hn, rfl⟩
  rw [hun]
  exact killable_iUnion hDk

/-- The Hilbert cube does not map injectively to a Euclidean space. -/
private theorem no_injective_cube {n : ℕ} (φ : Q → (Fin n → ℝ)) (hφ : Continuous φ)
    (hinj : Injective φ) : False := by
  let σ : ℝ → unitInterval := fun s ↦ ⟨(Real.arctan s + Real.pi / 2) / Real.pi, by
    have h1 := Real.neg_pi_div_two_lt_arctan s
    have h2 := Real.arctan_lt_pi_div_two s
    exact ⟨div_nonneg (by linarith) Real.pi_pos.le,
      (div_le_one Real.pi_pos).2 (by linarith)⟩⟩
  have hσ : Continuous σ := by
    refine Continuous.subtype_mk ?_ _
    exact (Real.continuous_arctan.add continuous_const).div_const _
  have hσi : Injective σ := by
    intro a b h
    have h1 := congrArg Subtype.val h
    change (Real.arctan a + Real.pi / 2) / Real.pi = (Real.arctan b + Real.pi / 2) / Real.pi at h1
    rw [div_left_inj₀ Real.pi_ne_zero] at h1
    exact Real.arctan_injective (by linarith)
  let e : (Fin n → ℝ) → unitInterval → Q := fun s t i ↦
    if h : i < n then σ (s ⟨i, h⟩) else t
  have he : Continuous fun p : (Fin n → ℝ) × unitInterval ↦ e p.1 p.2 := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i < n
    · simp only [e, dite_eq_left h]
      exact hσ.comp ((continuous_apply _).comp continuous_fst)
    · simp only [e, dite_eq_right h]
      exact continuous_snd
  have hF : Continuous fun s ↦ φ (e s 0) :=
    hφ.comp (he.comp (continuous_id.prodMk continuous_const))
  have hFi : Injective fun s ↦ φ (e s 0) := by
    intro a b h
    funext j
    have h1 := congrFun (hinj h) j.val
    simp only [e, dite_eq_left j.isLt] at h1
    exact hσi h1
  have hopen : IsOpen (range fun s ↦ φ (e s 0)) := by
    rw [← image_univ]
    open TopologyByExample.OpenProblems.Resolved in
    exact Invariance.isOpenMap_of_injective hF hFi _ isOpen_univ
  have hG : Continuous fun t : unitInterval ↦ φ (e 0 t) :=
    hφ.comp (he.comp (continuous_const.prodMk continuous_id))
  have hnhds : (fun t : unitInterval ↦ φ (e 0 t)) ⁻¹' (range fun s ↦ φ (e s 0)) ∈
      𝓝 (0 : unitInterval) := (hopen.preimage hG).mem_nhds ⟨0, rfl⟩
  have : (𝓝[≠] (0 : unitInterval)).NeBot := by
    refine mem_closure_iff_nhdsWithin_neBot.1 (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
    have hm : 0 < min (ε / 2) 1 := lt_min (half_pos hε) one_pos
    refine ⟨⟨min (ε / 2) 1, hm.le, min_le_right _ _⟩, ?_, ?_⟩
    · intro h
      exact hm.ne' (congrArg Subtype.val h)
    · rw [Subtype.dist_eq, Real.dist_eq]
      change |0 - min (ε / 2) 1| < ε
      rw [zero_sub, abs_neg, abs_of_pos hm]
      exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  obtain ⟨t, ⟨s, hs⟩, ht⟩ := Filter.nonempty_of_mem
    (inter_mem (mem_nhdsWithin_of_mem_nhds hnhds)
      (self_mem_nhdsWithin : ({0}ᶜ : Set unitInterval) ∈ 𝓝[≠] 0))
  have h1 := congrFun (hinj hs) n
  simp only [e, lt_irrefl, dite_eq_right, not_false_eq_true] at h1
  exact ht h1.symm

/-- A nonempty open subset of the Hilbert cube contains a copy of the cube. -/
private theorem exists_box {W : Set Q} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ b : Q → Q, Continuous b ∧ Injective b ∧ (∀ t, b t ∈ W) ∧
      ∃ path : Q → Q → ℝ → Q, ∀ s t, Continuous (path s t) ∧ path s t 0 = b s ∧
        path s t 1 = b t ∧ ∀ r ∈ Icc (0 : ℝ) 1, path s t r ∈ range b := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hW x hx
  have hε : ∀ i ∈ I, ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ y : unitInterval, |(y : ℝ) - x i| ≤ ε → y ∈ u i := by
    intro i hi
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hu i hi).1 (x i) (hu i hi).2
    filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε y hy
    refine hball ?_
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact lt_of_le_of_lt hy hε.2
  obtain ⟨ε, hε, hε1⟩ := ((I.eventually_all.2 hε).and
    (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 by norm_num))).exists
  have hmem : ∀ (i : ℕ) (t : unitInterval),
      (1 - ε) * (x i : ℝ) + ε * t ∈ unitInterval := by
    intro i t
    exact convex_Icc (0 : ℝ) 1 (x i).property t.property (by linarith [hε1.2]) hε1.1.le (by ring)
  let b : Q → Q := fun t i ↦ if i ∈ I then ⟨_, hmem i (t i)⟩ else t i
  have hb : Continuous b := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i ∈ I
    · simp only [b, ite_eq_left h]
      refine Continuous.subtype_mk ?_ _
      exact continuous_const.add (continuous_const.mul
        (continuous_subtypeVal.comp (continuous_apply i)))
    · simp only [b, ite_eq_right h]
      exact continuous_apply i
  refine ⟨b, hb, fun s t h ↦ ?_, fun t ↦ hsub fun i hi ↦ ?_, ?_⟩
  · funext i
    have h1 := congrFun h i
    by_cases hi : i ∈ I
    · simp only [b, ite_eq_left hi] at h1
      have h2 := congrArg Subtype.val h1
      exact Subtype.ext (mul_left_cancel₀ hε1.1.ne' (add_left_cancel h2))
    · simpa only [b, ite_eq_right hi] using h1
  · have hi' : i ∈ I := hi
    simp only [b, ite_eq_left hi']
    refine hε i hi' _ ?_
    change |(1 - ε) * (x i : ℝ) + ε * (t i : ℝ) - x i| ≤ ε
    rw [show (1 - ε) * (x i : ℝ) + ε * (t i : ℝ) - x i = ε * ((t i : ℝ) - x i) by ring,
      abs_mul, abs_of_pos hε1.1]
    refine mul_le_of_le_one_right hε1.1.le (abs_sub_le_iff.2 ?_)
    constructor <;> linarith [(t i).property.1, (t i).property.2, (x i).property.1,
      (x i).property.2]
  · refine ⟨fun s t r ↦ b fun i ↦ projIcc 0 1 zero_le_one ((1 - r) * s i + r * t i),
      fun s t ↦ ⟨?_, ?_, ?_, fun r _ ↦ ⟨_, rfl⟩⟩⟩
    · refine hb.comp (continuous_pi fun i ↦ continuous_projIcc.comp ?_)
      exact ((continuous_const.sub continuous_id).mul continuous_const).add
        (continuous_id.mul continuous_const)
    · refine congrArg b (funext fun i ↦ ?_)
      simp
    · refine congrArg b (funext fun i ↦ ?_)
      simp

/-- Two representations of the same vector, the first with distinct points and nonzero
coefficients and the second with distinct points, have the same terms. -/
private theorem compare {n : ℕ} {p q : (Fin n → ℝ) × (Fin n → Q)} (hp : Injective p.2)
    (hp0 : ∀ j, p.1 j ≠ 0) (hq : Injective q.2) (h : Φ p = Φ q) (k : Fin n) :
    ∃ j, q.2 j = p.2 k ∧ q.1 j = p.1 k := by
  classical
  let S : Finset Q := Finset.univ.image p.2 ∪ Finset.univ.image q.2
  let c : Q → ℝ := fun y ↦ (∑ j, if p.2 j = y then p.1 j else 0) -
    ∑ j, if q.2 j = y then q.1 j else 0
  have hsum : ∀ (a : Fin n → ℝ) (z : Fin n → Q), (∀ j, z j ∈ S) →
      ∑ y ∈ S, (∑ j, if z j = y then a j else 0) • ι y = ∑ j, a j • ι (z j) := by
    intro a z hz
    simp only [Finset.sum_smul, ite_smul, zero_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [Finset.sum_ite_eq, ite_eq_left (hz j)]
  have hc : ∑ y ∈ S, c y • ι y = 0 := by
    simp only [c, sub_smul, Finset.sum_sub_distrib]
    rw [hsum p.1 p.2 fun j ↦ Finset.mem_union_left _ (Finset.mem_image_of_mem _
        (Finset.mem_univ _)),
      hsum q.1 q.2 fun j ↦ Finset.mem_union_right _ (Finset.mem_image_of_mem _
        (Finset.mem_univ _)), sub_eq_zero]
    exact h
  have hc0 := independent (fun t : Fin S.card ↦ c (S.equivFin.symm t).val)
    (fun t ↦ (S.equivFin.symm t).val)
    (Subtype.val_injective.comp S.equivFin.symm.injective) (by
      rw [← hc, ← Finset.sum_coe_sort S (fun y ↦ c y • ι y)]
      exact Equiv.sum_comp S.equivFin.symm (fun y : S ↦ c y.val • ι y.val))
  have hk : p.2 k ∈ S :=
    Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
  have h1 := congrFun hc0 (S.equivFin ⟨_, hk⟩)
  simp only [Equiv.symm_apply_apply, Pi.zero_apply, c, sub_eq_zero] at h1
  simp only [hp.eq_iff, Finset.sum_ite_eq', Finset.mem_univ, ite_true] at h1
  obtain ⟨j, hj⟩ : ∃ j, q.2 j = p.2 k := by
    by_contra hcon
    push Not at hcon
    rw [Finset.sum_eq_zero fun j _ ↦ ite_eq_right (hcon j)] at h1
    exact hp0 k h1
  refine ⟨j, hj, ?_⟩
  rw [← hj] at h1
  simpa only [hq.eq_iff, Finset.sum_ite_eq', Finset.mem_univ, ite_true] using h1.symm

/-- A cube mapped into the span of the image of `M` has an open set on which every representation
with the least possible number of terms is reduced. -/
private theorem exists_reduced (h : Q → H) (hh : Continuous h) (hmem : ∀ x, h x ∈ V M) :
    ∃ n R : ℕ, ∃ W : Set Q, IsOpen W ∧ W.Nonempty ∧
      (∀ x ∈ W, h x ∈ Φ '' params M n R) ∧
      ∀ x ∈ W, ∀ p ∈ params M n R, Φ p = h x → Injective p.2 ∧ ∀ j, p.1 j ≠ 0 := by
  classical
  have hex : ∃ n, ∃ R : ℕ, (interior (h ⁻¹' (Φ '' params M n R))).Nonempty := by
    obtain ⟨q, hq⟩ := nonempty_interior_of_iUnion_of_closed
      (f := fun q : ℕ × ℕ ↦ h ⁻¹' (Φ '' params M q.1 q.2))
      (fun q ↦ (isCompact_piece isClosed_M _ _).isClosed.preimage hh)
      (eq_univ_of_forall fun x ↦ by
        have := hmem x
        rw [V_eq M] at this
        obtain ⟨q, hq⟩ := mem_iUnion.1 this
        exact mem_iUnion.2 ⟨q, hq⟩)
    exact ⟨q.1, q.2, hq⟩
  obtain ⟨n, ⟨R, hR⟩, hmin⟩ : ∃ n, (∃ R : ℕ, (interior (h ⁻¹' (Φ '' params M n R))).Nonempty) ∧
      ∀ m < n, ¬∃ R : ℕ, (interior (h ⁻¹' (Φ '' params M m R))).Nonempty :=
    ⟨Nat.find hex, Nat.find_spec hex, fun m hm ↦ Nat.find_min hex hm⟩
  -- an open set where every representation is reduced
  refine ⟨n, R, ?_⟩
  cases n with
  | zero =>
    refine ⟨_, isOpen_interior, hR, fun x hx ↦ (interior_subset (s := h ⁻¹' _) hx),
      fun x _ p _ _ ↦ ⟨fun a ↦ a.elim0, fun j ↦ j.elim0⟩⟩
  | succ m =>
    set Z : Set Q := h ⁻¹' (Φ '' params M m (R + R)) with hZ
    have hZc : IsClosed Z := (isCompact_piece isClosed_M _ _).isClosed.preimage hh
    have hZi : ¬(interior Z).Nonempty := fun hZ' ↦ hmin m (Nat.lt_succ_self m) ⟨_, hZ'⟩
    refine ⟨interior (h ⁻¹' (Φ '' params M (m + 1) R)) \ Z, isOpen_interior.sdiff hZc, ?_,
      fun x hx ↦ (interior_subset (s := h ⁻¹' _) hx.1), ?_⟩
    · by_contra hcon
      refine hZi (hR.mono (interior_maximal (fun x hx ↦ ?_) isOpen_interior))
      by_contra hxZ
      exact hcon ⟨x, hx, hxZ⟩
    intro x hx p hp hpx
    -- a representation with a removable term would give a shorter one
    have short : ∀ (j : Fin (m + 1)) (a : Fin m → ℝ),
        (∀ k, |a k| ≤ (R : ℝ) + R) → ∑ k, a k • ι (p.2 (j.succAbove k)) = h x → False := by
      intro j a ha hsum
      refine hx.2 ⟨(a, fun k ↦ p.2 (j.succAbove k)),
        ⟨fun k _ ↦ ?_, fun k _ ↦ hp.2 _ (mem_univ _)⟩, hsum⟩
      push_cast
      exact abs_le.1 (ha k)
    have hbound : ∀ k, |p.1 k| ≤ (R : ℝ) := fun k ↦ abs_le.2 (hp.1 k (mem_univ _))
    have hR0 : (0 : ℝ) ≤ R := Nat.cast_nonneg R
    have hsplit : ∀ j : Fin (m + 1), h x = p.1 j • ι (p.2 j) +
        ∑ k, p.1 (j.succAbove k) • ι (p.2 (j.succAbove k)) := fun j ↦ by
      rw [← hpx, Φ, Fin.sum_univ_succAbove _ j]
    refine ⟨fun k l hkl ↦ ?_, fun j hj ↦ ?_⟩
    · by_contra hne'
      obtain ⟨i, hi⟩ := Fin.exists_succAbove_eq (Ne.symm hne')
      refine short k (fun t ↦ p.1 (k.succAbove t) + if t = i then p.1 k else 0) (fun t ↦ ?_) ?_
      · refine (abs_add_le _ _).trans (add_le_add (hbound _) ?_)
        split_ifs
        · exact hbound _
        · simp
      · simp only [add_smul, Finset.sum_add_distrib, ite_smul, zero_smul,
          Finset.sum_ite_eq', Finset.mem_univ, ite_true]
        rw [hsplit k, add_comm, hi, hkl]
    · refine short j (fun t ↦ p.1 (j.succAbove t)) (fun t ↦ ?_) ?_
      · exact (hbound _).trans (by linarith)
      · rw [hsplit j, hj, zero_smul, zero_add]

/-- The span of the image of `M` contains no Hilbert cube. -/
private theorem no_cube (h : Q → H) (hh : Continuous h) (hinj : Injective h)
    (hmem : ∀ x, h x ∈ V M) : False := by
  classical
  obtain ⟨n, R, W, hWo, hWne, hWsub, hred⟩ := exists_reduced h hh hmem
  obtain ⟨x₀, hx₀⟩ := hWne
  obtain ⟨p₀, hp₀, hpx₀⟩ := hWsub x₀ hx₀
  have hp₀i : Injective p₀.2 := (hred x₀ hx₀ p₀ hp₀ hpx₀).1
  obtain ⟨N, hN, hNd⟩ := (finite_range p₀.2).t2_separation
  -- neighbourhoods of the points with disjoint closures
  have hL : ∀ j : Fin n, ∃ L : Set Q, IsOpen L ∧ p₀.2 j ∈ L ∧ closure L ⊆ N (p₀.2 j) :=
    fun j ↦ by
      obtain ⟨L, hLo, hxL, hLN⟩ := normal_exists_closure_subset (isClosed_singleton (x := p₀.2 j))
        (hN (p₀.2 j)).2 (singleton_subset_iff.2 (hN (p₀.2 j)).1)
      exact ⟨L, hLo, singleton_subset_iff.1 hxL, hLN⟩
  choose L hLo hpL hLN using hL
  have hdisj : ∀ j k : Fin n, ∀ y, y ∈ closure (L j) → y ∈ closure (L k) → j = k := by
    intro j k y hj hk
    by_contra hjk
    exact disjoint_left.1
      (hNd (mem_range_self j) (mem_range_self k) (hp₀i.ne hjk)) (hLN j hj) (hLN k hk)
  -- representations of nearby points lie near a permutation of the given one
  set B : Set ((Fin n → ℝ) × (Fin n → Q)) :=
    params M n R ∩ ⋂ e : Equiv.Perm (Fin n), ⋃ j, {p | p.2 (e j) ∉ L j} with hB
  have hBc : IsCompact B := by
    refine (isCompact_params isClosed_M n R).inter_right (isClosed_iInter fun e ↦ ?_)
    refine isClosed_iUnion_of_finite fun j ↦ ?_
    have hev : Continuous fun p : (Fin n → ℝ) × (Fin n → Q) ↦ p.2 (e j) := by fun_prop
    exact (hLo j).isClosed_compl.preimage hev
  have hx₀B : h x₀ ∉ Φ '' B := by
    rintro ⟨q, hq, hqx⟩
    have hqi := (hred x₀ hx₀ q hq.1 hqx).1
    -- independence identifies the points of the two representations
    have hsub : ∀ k, ∃ j, q.2 j = p₀.2 k := fun k ↦
      (compare hp₀i (hred x₀ hx₀ p₀ hp₀ hpx₀).2 hqi (hpx₀.trans hqx.symm) k).imp fun _ h ↦ h.1
    choose e he using hsub
    have hei : Injective e := fun a b hab ↦ hp₀i (by rw [← he a, ← he b, hab])
    let e' : Equiv.Perm (Fin n) := Equiv.ofBijective e (Finite.injective_iff_bijective.1 hei)
    obtain ⟨j, hj⟩ := mem_iUnion.1 (mem_iInter.1 hq.2 e')
    exact hj (by
      change q.2 (e j) ∈ L j
      rw [he j]
      exact hpL j)
  obtain ⟨b, hb, hbi, hbW, path, hpath⟩ := exists_box
    (W := W \ h ⁻¹' (Φ '' B))
    (hWo.sdiff ((hBc.image (continuous_Φ n)).isClosed.preimage hh)) ⟨x₀, hx₀, hx₀B⟩
  -- the representation, ordered by the neighbourhoods, depends continuously on the point
  set P : Set ((Fin n → ℝ) × (Fin n → Q)) :=
    (params M n R ∩ {p | ∀ j, p.2 j ∈ closure (L j)}) ∩ Φ ⁻¹' (h '' range b) with hP
  have hPc : IsCompact P := by
    refine ((isCompact_params isClosed_M n R).inter_right ?_).inter_right
      (((isCompact_range hb).image hh).isClosed.preimage (continuous_Φ n))
    rw [ofPred_forall]
    exact isClosed_iInter fun j ↦
      isClosed_closure.preimage ((continuous_apply j).comp continuous_snd)
  have hex' : ∀ t : Q, ∃ p ∈ P, Φ p = h (b t) := by
    intro t
    obtain ⟨p, hp, hpx⟩ := hWsub _ (hbW t).1
    have hpB : p ∉ B := fun hpB ↦ (hbW t).2 ⟨p, hpB, hpx⟩
    obtain ⟨e, he⟩ : ∃ e : Equiv.Perm (Fin n), ∀ j, p.2 (e j) ∈ L j := by
      by_contra hcon
      refine hpB ⟨hp, mem_iInter.2 fun e ↦ mem_iUnion.2 ?_⟩
      exact not_forall.1 fun h' ↦ hcon ⟨e, h'⟩
    have hΦ : Φ (p.1 ∘ e, p.2 ∘ e) = h (b t) := by
      rw [← hpx]
      exact Equiv.sum_comp e (fun j ↦ p.1 j • ι (p.2 j))
    refine ⟨(p.1 ∘ e, p.2 ∘ e), ⟨⟨⟨fun j _ ↦ hp.1 _ (mem_univ _),
      fun j _ ↦ hp.2 _ (mem_univ _)⟩, fun j ↦ subset_closure (he j)⟩, ?_⟩, hΦ⟩
    exact ⟨b t, mem_range_self t, hΦ.symm⟩
  have hPinj : ∀ p ∈ P, ∀ q ∈ P, Φ p = Φ q → p = q := by
    intro p hp q hq hpq
    obtain ⟨_, ⟨t, rfl⟩, hpx⟩ := hp.2
    have hpr := hred _ (hbW t).1 p hp.1.1 hpx.symm
    have hqr := hred _ (hbW t).1 q hq.1.1 (hpq.symm.trans hpx.symm)
    have hpoints : ∀ k, q.2 k = p.2 k ∧ q.1 k = p.1 k := by
      intro k
      obtain ⟨j, hj, hj'⟩ := compare hpr.1 hpr.2 hqr.1 hpq k
      have hjk : j = k := hdisj j k (p.2 k) (hj ▸ hq.1.2 j) (hp.1.2 k)
      subst hjk
      exact ⟨hj, hj'⟩
    exact Prod.ext (funext fun k ↦ (hpoints k).2.symm) (funext fun k ↦ (hpoints k).1.symm)
  -- the inverse of the representation
  have : CompactSpace P := isCompact_iff_compactSpace.1 hPc
  have hemb : IsClosedEmbedding fun p : P ↦ Φ p.val :=
    ((continuous_Φ n).comp continuous_subtypeVal).isClosedEmbedding fun p q hpq ↦
      Subtype.ext (hPinj _ p.property _ q.property hpq)
  choose r hrP hr using hex'
  let ρ : Q → P := fun t ↦ ⟨r t, hrP t⟩
  have hρ : Continuous ρ := by
    refine hemb.isInducing.continuous_iff.2 ?_
    have : (fun p : P ↦ Φ p.val) ∘ ρ = h ∘ b := funext hr
    rw [this]
    exact hh.comp hb
  have hconst : ∀ s t : Q, (r s).2 = (r t).2 := by
    intro s t
    funext j
    obtain ⟨hpc, hp0, hp1, hpr⟩ := hpath s t
    choose τ hτ using fun u : Icc (0 : ℝ) 1 ↦ hpr u.val u.property
    have hτc : Continuous τ := by
      have : CompactSpace Q := inferInstance
      refine (hb.isClosedEmbedding hbi).isInducing.continuous_iff.2 ?_
      have : b ∘ τ = fun u : Icc (0 : ℝ) 1 ↦ path s t u.val := funext hτ
      rw [this]
      exact hpc.comp continuous_subtypeVal
    have hq : Continuous fun u : ℝ ↦ (r (τ (projIcc 0 1 zero_le_one u))).2 j :=
      (continuous_apply j).comp (continuous_snd.comp (continuous_subtypeVal.comp
        (hρ.comp (hτc.comp continuous_projIcc))))
    have h01 := path_const _ hq fun u _ ↦ (hrP _).1.1.2 j (mem_univ _)
    have e0 : τ (projIcc 0 1 zero_le_one 0) = s := by
      apply hbi
      rw [hτ, projIcc_left]
      exact hp0
    have e1 : τ (projIcc 0 1 zero_le_one 1) = t := by
      apply hbi
      rw [hτ, projIcc_right]
      exact hp1
    rwa [e0, e1] at h01
  refine no_injective_cube (fun t ↦ (r t).1)
    (continuous_fst.comp (continuous_subtypeVal.comp hρ)) fun s t hst ↦ ?_
  have : r s = r t := Prod.ext hst (hconst s t)
  exact hbi (hinj (by rw [← hr s, ← hr t, this]))

/-- Countable covers by compacta of bounded transfinite dimension do not classify `σ`-compact
pre-Hilbert spaces. -/
theorem disproved : ¬DobrowolskiMogilskiTransfiniteCompactaOrdDeterminesPreHilbert := by
  intro h
  have hMne : M.Nonempty := by
    by_contra hM
    rw [not_nonempty_iff_eq_empty] at hM
    exact not_killable_M (hM ▸ killable_empty)
  obtain ⟨e⟩ := h (V univ) (V M) (isPreHilbert_V _) (sigmaCompact_V isClosed_univ)
    (isPreHilbert_V _) (sigmaCompact_V isClosed_M) fun α _ ↦
      ⟨fun hc ↦ (not_killable_univ (killable_of_cover isClosed_univ hc)).elim,
        fun hc ↦ (not_killable_M (killable_of_cover isClosed_M hc)).elim⟩
  let c : Q → V (univ : Set Q) := fun x ↦
    ⟨ι x, Submodule.subset_span (mem_image_of_mem ι (mem_univ x))⟩
  have hc : Continuous c := continuous_ι.subtype_mk _
  refine no_cube (fun x ↦ (e (c x)).val) (continuous_subtypeVal.comp (e.continuous.comp hc))
    (fun x y hxy ↦ ?_) fun x ↦ (e (c x)).property
  exact injective_ι (congrArg Subtype.val (e.injective (Subtype.val_injective hxy)))

end TopologyByExample.OpenProblems.Resolved.TbeOp2724
