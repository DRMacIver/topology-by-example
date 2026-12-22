/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.OscillatingFanJump
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanJump
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer048
import Mathlib.Tactic.LinearCombination
import Mathlib.Topology.MetricSpace.Polish

/-!
# The reciprocal wave on a Polish subspace of the oscillating cone

Use Jan J. Dijkstra's oscillating height idea, with the triangular wave in the
solution of TBE-OP-6932. The labels are binary. Each iterate changes only
finitely many bits unless the height is zero. At zero the labels are identified.

Parts of the cone and continuity arguments are adapted from the Dijkstra
formalization written by Codex under the direction of Evgenii Pavlov.
This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PolishBiconnectedVL
open TopologyByExample.OpenProblems.Solutions.Dijkstra
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

/-- The Cantor cone with all iterates of the height recorded. -/
public structure Fan where
  /-- Binary label. -/
  label : Cantor
  /-- Signed height. -/
  ht : ℝ
  /-- Use a single representative at the vertex. -/
  zero : ht = 0 → label = fun _ ↦ false

private def rayPt (p : Cantor) (t : ℝ) : Fan :=
  ⟨if t = 0 then fun _ ↦ false else p, t, fun e ↦ by simp [e]⟩

private def vertex := rayPt (fun _ ↦ false) 0

private theorem vertex_eq (p : Cantor) : rayPt p 0 = vertex := by
  simp [vertex, rayPt]

private theorem rayPt_eq (x : Fan) : rayPt x.label x.ht = x := by
  cases x with
  | mk p t h =>
    by_cases he : t = 0 <;> simp [rayPt, he, h]

private def digit (x : Fan) (i : ℕ) : ℝ := if x.label i then x.ht else 0

private theorem digit_ray (p : Cantor) (t : ℝ) (i : ℕ) :
    digit (rayPt p t) i = if p i then t else 0 := by
  by_cases ht : t = 0 <;> simp [digit, rayPt, ht]

private abbrev Ambient := (ℕ → ℝ) × (ℕ → ℝ)

private def encodeFan (x : Fan) : Ambient := (orbit x.ht, digit x)

private instance : TopologicalSpace Fan := induced encodeFan inferInstance

private theorem fanEmb : IsEmbedding encodeFan := by
  refine ⟨⟨rfl⟩, ?_⟩
  intro x y h
  have ht : x.ht = y.ht := congrFun (congrArg Prod.fst h) 0
  have hp : x.label = y.label := by
    by_cases hz : y.ht = 0
    · exact (x.zero (ht.trans hz)).trans (y.zero hz).symm
    funext i
    have he : digit x i = digit y i := congrFun (congrArg Prod.snd h) _
    cases hx : x.label i <;> cases hy : y.label i <;> simp_all [digit]
  exact (rayPt_eq x).symm.trans (by rw [hp, ht, rayPt_eq])

private theorem wave_graph : IsGδ {w : ℝ × ℝ | wave w.1 = w.2} := by
  let W := {w : ℝ × ℝ | w.1 ≠ 0}
  let T := {w : ℝ × ℝ | wave w.1 = w.2}
  have hw : IsOpen W := isOpen_ne_fun continuous_fst continuous_const
  have he : T = (W ∩ closure T) ∪ {(0, 1)} := by
    ext w
    constructor
    · intro h
      by_cases h0 : w.1 = 0
      · change wave w.1 = w.2 at h
        rw [h0, wave_zero] at h
        exact Or.inr (Prod.ext h0 h.symm)
      · exact Or.inl ⟨h0, subset_closure h⟩
    · rintro (⟨hw', ht⟩ | hw')
      · by_contra hn
        have ht1 : ContinuousAt (fun q : ℝ × ℝ ↦ wave q.1) w :=
          (wave_cont hw').comp continuous_fst.continuousAt
        exact mem_closure_iff_frequently.mp ht ((ht1.ne_iff_eventually_ne
          continuous_snd.continuousAt).mp hn)
      · rw [mem_singleton_iff.mp hw']
        exact wave_zero
  rw [show {w : ℝ × ℝ | wave w.1 = w.2} = T from rfl, he]
  exact (hw.isGδ.inter isClosed_closure.isGδ).union isClosed_singleton.isGδ

private theorem fan_gdelta : IsGδ (range encodeFan) := by
  let A (i : ℕ) := {w : Ambient | wave (w.1 i) = w.1 (i + 1)}
  let B (i : ℕ) := {w : Ambient | w.2 i = 0 ∨ w.2 i = w.1 0}
  have hA (i) : IsGδ (A i) := IsGδ.preimage (f := fun w : Ambient ↦ (w.1 i, w.1 (i + 1)))
    (by fun_prop) wave_graph
  have hB (i) : IsClosed (B i) :=
    (isClosed_eq ((continuous_apply i).comp continuous_snd) continuous_const).union
      (isClosed_eq ((continuous_apply i).comp continuous_snd)
        ((continuous_apply 0).comp continuous_fst))
  have he : range encodeFan = (⋂ i, A i) ∩ ⋂ i, B i := by
    ext w
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨mem_iInter.mpr fun i ↦ (orbit_succ x.ht i).symm, mem_iInter.mpr fun i ↦ ?_⟩
      change digit x i = 0 ∨ digit x i = x.ht
      unfold digit
      split <;> simp
    · rintro ⟨ha, hb⟩
      refine ⟨rayPt (fun i ↦ decide (w.2 i ≠ 0)) (w.1 0), Prod.ext ?_ ?_⟩
      · funext i
        change orbit (w.1 0) i = w.1 i
        induction i with
        | zero => rfl
        | succ i ih =>
          rw [orbit_succ, ih]
          exact mem_iInter.mp ha i
      · funext i
        change digit (rayPt _ _) i = w.2 i
        rw [digit_ray]
        have h : w.2 i = 0 ∨ w.2 i = w.1 0 := mem_iInter.mp hb i
        by_cases h0 : w.2 i = 0
        · simp [h0]
        · simpa [h0] using (h.resolve_left h0).symm
  rw [he]
  exact (IsGδ.iInter hA).inter (isClosed_iInter hB).isGδ

private instance : PolishSpace Fan := by
  have := fan_gdelta.polishSpace
  exact fanEmb.toHomeomorph.isClosedEmbedding.polishSpace

private theorem cont_height : Continuous Fan.ht :=
  (continuous_apply 0).comp fanEmb.continuous.fst

private theorem cont_digit (i : ℕ) : Continuous (fun x ↦ digit x i) :=
  (continuous_apply i).comp fanEmb.continuous.snd

private theorem stable {x : Fan} (h : x.ht ≠ 0) (i : ℕ) :
    ∀ᶠ y in 𝓝 x, y.label i = x.label i := by
  cases he : x.label i
  · filter_upwards [((cont_digit i).continuousAt.ne_iff_eventually_ne
      cont_height.continuousAt).mp (show digit x i ≠ x.ht by simpa [digit, he] using h.symm)]
      with y hy
    cases hb : y.label i
    · rfl
    · exact (hy (by simp [digit, hb])).elim
  · filter_upwards [(cont_digit i).continuousAt.eventually_ne
      (show digit x i ≠ 0 by simpa [digit, he] using h)] with y hy
    by_contra hn
    exact hy (by simp [digit, hn])

private theorem cont_label {x : Fan} (h : x.ht ≠ 0) : ContinuousAt Fan.label x := by
  apply continuousAt_pi.mpr
  intro i
  exact continuousAt_const.congr_of_eventuallyEq (stable h i)

private theorem cont_rayPt (t : ℝ) : Continuous (fun p ↦ rayPt p t) := by
  apply fanEmb.isInducing.continuous_iff.mpr
  apply Continuous.prodMk (continuous_const (y := orbit t))
  rw [continuous_pi_iff]
  intro i
  change Continuous (fun p ↦ digit (rayPt p t) i)
  simp_rw [digit_ray]
  exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then t else 0)).comp
    (continuous_apply i)

private def Keep : Set Fan := {x | x.ht = 0 ∨ Safe x.label x.ht}

private theorem keep_gdelta : IsGδ Keep := by
  let K (s : Finset ℕ) (m : Matrix) :=
    {x : Fan | x.ht ≠ 0 ∧ ¬Hole s m x.label x.ht}
  have ho (s m) : IsOpen (K s m) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    exact inter_mem (cont_height.continuousAt.eventually_ne hx.1)
      ((cont_label hx.1 |>.prodMk_nhds cont_height.continuousAt)
        ((hole_closed s m).isOpen_compl.mem_nhds hx.2))
  have he : Keep = {x : Fan | x.ht = 0} ∪ ⋂ s, ⋂ m, K s m := by
    ext x
    simp only [Keep, Safe, mem_ofPred_eq, mem_union, mem_iInter, K]
    by_cases h : x.ht = 0 <;> simp [h]
  rw [he]
  exact (isClosed_eq cont_height continuous_const).isGδ.union
    (IsGδ.iInter fun s ↦ IsGδ.iInter fun m ↦ (ho s m).isGδ)

private theorem rayPt_keep (p : Cantor) (t : ℝ) (h : Safe p t) : rayPt p t ∈ Keep := by
  by_cases h0 : t = 0
  · exact Or.inl h0
  · exact Or.inr (by simpa only [rayPt, h0, ↓reduceIte] using h)

private def reset (q : Cantor) (k : ℕ) (p : Cantor) (i : ℕ) :=
  if i < k then q i else if k = i then !p i else p i

private theorem reset_flip (q : Cantor) (k : ℕ) (p : Cantor) :
    ∃ s : Finset ℕ, reset q k p = flipAt s p := by
  refine ⟨(Finset.range (k+1)).filter (fun i ↦ reset q k p i ≠ p i), ?_⟩
  funext i
  by_cases hi : i < k + 1
  · simp only [flipAt, Finset.mem_filter, Finset.mem_range, hi, true_and]
    cases reset q k p i <;> cases p i <;> decide
  · simp only [flipAt, Finset.mem_filter, Finset.mem_range, hi, false_and, ↓reduceIte]
    simp only [reset, show ¬i < k by omega, show k ≠ i by omega, ↓reduceIte]

private def nextLabel (q : Cantor) (x : Fan) : Cantor :=
  if x.ht = 0 then q else reset q (band x.ht) x.label

private def stepFan (q : Cantor) (x : Fan) : Fan :=
  rayPt (nextLabel q x) (wave x.ht)

private theorem step_ne (q : Cantor) (x : Fan) : stepFan q x ≠ x := by
  intro h
  have he : wave x.ht = x.ht := congrArg Fan.ht h
  by_cases ht : x.ht = 0
  · rw [ht, wave_zero] at he
    exact one_ne_zero he
  have hp := congrFun (congrArg Fan.label h) (band x.ht)
  simp [stepFan, rayPt, he, nextLabel, reset, ht] at hp

private theorem safe_wave {x : Fan} (hx : x.ht ≠ 0) (h : Safe x.label x.ht)
    (q : Cantor) : Safe (nextLabel q x) (wave x.ht) := by
  obtain ⟨r, hr⟩ := reset_flip q (band x.ht) x.label
  simp only [nextLabel, hx, ↓reduceIte, hr]
  rintro s m ⟨z, he, hm⟩
  have hform : ∃ a b : ℚ, a ≠ 0 ∧ wave x.ht = a / x.ht + b := by
    let b : ℚ := -2 * (⌊x.ht⁻¹⌋ : ℚ) - 1
    have e : 2 * Int.fract x.ht⁻¹ - 1 = 2 / x.ht + (b : ℝ) := by
      unfold b Int.fract
      push_cast
      rw [div_eq_mul_inv]
      ring
    unfold wave
    rw [e]
    rcases le_total 0 (2 / x.ht + (b : ℝ)) with hn | hn
    · refine ⟨2, b, by norm_num, ?_⟩
      rw [abs_of_nonneg hn]
      norm_num
    · refine ⟨-2, -b, by norm_num, ?_⟩
      rw [abs_of_nonpos hn]
      push_cast
      ring
  obtain ⟨a, b, ha, hw⟩ := hform
  rw [hw] at hm
  obtain ⟨n, hn⟩ := rel_inv hx a b ha m hm
  rw [flip_comp] at he
  exact h (s ∆ r) n ⟨z, he, hn⟩

private theorem step_keep {q : Cantor} (hq : Safe q 1) : MapsTo (stepFan q) Keep Keep := by
  intro x hx
  apply rayPt_keep
  by_cases h0 : x.ht = 0
  · simpa only [nextLabel, h0, ↓reduceIte, wave_zero] using hq
  · exact safe_wave h0 (hx.resolve_left h0) q

private theorem cont_wave_ht : Continuous (fun x : Fan ↦ wave x.ht) :=
  (continuous_apply 1).comp fanEmb.continuous.fst

private theorem step_digit (q : Cantor) (i : ℕ) :
    Continuous (fun x ↦ digit (stepFan q x) i) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hw : wave x.ht = 0
  · have hu : Tendsto (fun y : Fan ↦ wave y.ht) (𝓝 x) (𝓝 0) := hw ▸ cont_wave_ht.continuousAt
    have hx : digit (stepFan q x) i = 0 := by simp only [stepFan, hw, digit_ray, ite_self]
    rw [ContinuousAt, hx]
    refine squeeze_zero' (Eventually.of_forall fun y ↦ ?_)
      (Eventually.of_forall fun y ↦ ?_) hu
    · rw [stepFan, digit_ray]
      split <;> first | exact abs_nonneg _ | exact le_rfl
    · rw [stepFan, digit_ray]
      split <;> first | exact abs_nonneg _ | exact le_rfl
  have hs : ∀ᶠ y in 𝓝 x, nextLabel q y i = nextLabel q x i := by
    by_cases ht : x.ht = 0
    · have hh : ∀ᶠ t in 𝓝 x.ht, t ≠ 0 → i < band t := ht.symm ▸ band_large i
      filter_upwards [cont_height.continuousAt.eventually hh] with y hy
      by_cases h : y.ht = 0
      · simp only [nextLabel, h, ↓reduceIte, ht]
      · simp only [nextLabel, h, ↓reduceIte, reset, hy h, ht]
    · filter_upwards [stable ht i, cont_height.continuousAt.eventually_ne ht,
        cont_height.continuousAt.eventually (band_stable ht hw)] with y hy hn hb
      simp only [nextLabel, hn, ↓reduceIte, reset, hb, hy, ht]
  have hc : Continuous (fun y : Fan ↦ if nextLabel q x i then wave y.ht else 0) := by
    split <;> first | exact cont_wave_ht | exact continuous_const
  refine hc.continuousAt.congr_of_eventuallyEq ?_
  filter_upwards [hs] with y hy
  change digit (rayPt (nextLabel q y) (wave y.ht)) _ = _
  rw [digit_ray, hy]

private theorem step_cont (q : Cantor) : Continuous (stepFan q) := by
  apply fanEmb.isInducing.continuous_iff.mpr
  change Continuous (fun x : Fan ↦ (orbit (wave x.ht), digit (stepFan q x)))
  exact (continuous_pi fun n ↦ (continuous_apply (n + 1)).comp fanEmb.continuous.fst).prodMk
    (continuous_pi (step_digit q))

private theorem no_fixed : ¬FixedPointProperty Keep := by
  obtain ⟨q, hq⟩ := safe_label
  let f : Keep → Keep := fun x ↦ ⟨stepFan q x.val, step_keep hq x.property⟩
  intro h
  obtain ⟨x, hx⟩ := h.out f (((step_cont q).comp continuous_subtypeVal).subtype_mk _)
  exact step_ne q x.val (congrArg Subtype.val hx)

private theorem vertex_in : vertex ∈ Keep := Or.inl rfl

private theorem disp : IsTotallyDisconnected ({⟨vertex, vertex_in⟩}ᶜ : Set Keep) := by
  intro C hC hc
  have hne {x : Keep} (hx : x ∈ C) : x.val.ht ≠ 0 := by
    intro h
    exact hC hx (Subtype.ext ((rayPt_eq x.val).symm.trans (by rw [h, vertex_eq])))
  have hp : ContinuousOn Fan.label (Subtype.val '' C) := by
    rintro _ ⟨x, hx, rfl⟩
    exact (cont_label (hne hx)).continuousWithinAt
  have hc' := hc.image Subtype.val continuous_subtypeVal.continuousOn
  have him := (hc'.image _ hp).subsingleton
  have he {x y : Keep} (hx : x ∈ C) (hy : y ∈ C) : x.val.label = y.val.label :=
    him (mem_image_of_mem _ (mem_image_of_mem _ hx)) (mem_image_of_mem _ (mem_image_of_mem _ hy))
  have ho := isPreconnected_iff_ordConnected.mp (hc'.image _ cont_height.continuousOn)
  have hm {x y : Keep} (hx : x ∈ C) (hy : y ∈ C) : x.val.ht ≤ y.val.ht := by
    by_contra! h
    obtain ⟨t, ht, hs⟩ := hole_dense x.val.label h
    obtain ⟨_, ⟨u, hu, rfl⟩, rfl⟩ := ho.out
      (mem_image_of_mem _ (mem_image_of_mem _ hy))
      (mem_image_of_mem _ (mem_image_of_mem _ hx)) (Ioo_subset_Icc_self ht)
    rw [he hx hu] at hs
    exact hs (u.property.resolve_left (hne hu))
  intro x hx y hy
  apply Subtype.ext
  exact (rayPt_eq x.val).symm.trans (by
    rw [he hx hy, le_antisymm (hm hx hy) (hm hy hx), rayPt_eq])

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
