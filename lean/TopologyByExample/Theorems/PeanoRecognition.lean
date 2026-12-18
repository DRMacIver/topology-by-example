/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle052
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.UniqueSequentialPaths
import all TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.PolishSpacesClassic1
import Mathlib.Topology.TietzeExtension

/-!
# Circle retracts in dimension at most one

For normal spaces of covering dimension at most one we extend maps to the circle
by perturbing a pair of real-valued extensions off the origin. A connected locally
path connected Hausdorff space without cut points contains a circle as soon as it
has two points. Thus the circle is a retract under both sets of hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two real coordinate functions can be replaced by two without a common zero,
preserving signs outside the interval [−1/2, 1/2]. -/
private theorem avoid_origin [NormalSpace X] [hd : DimAtMostOneSpace X] (f : ℕ → C(X, ℝ)) :
    ∃ g : ℕ → C(X, ℝ), (∀ x, g 0 x ≠ 0 ∨ g 1 x ≠ 0) ∧
      (∀ i x, 1 / 2 ≤ |f i x| → 0 < f i x * g i x) := by
  let A (i : ℕ) := {x | f i x ≤ -(1 / 2)}
  let B (i : ℕ) := {x | 1 / 2 ≤ f i x}
  have hdj (i : ℕ) : IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := by
    refine ⟨isClosed_le (f i).continuous continuous_const,
      isClosed_le continuous_const (f i).continuous, disjoint_left.mpr ?_⟩
    intro x (ha : f i x ≤ -(1 / 2)) (hb : 1 / 2 ≤ f i x)
    linarith
  have : Nonempty (SepSeq A B) := (nonempty_sepSeq A B hdj).to_subtype
  obtain ⟨g, δ, hδ, hg⟩ := (dense_avoidCenter hd.out A B {0, 1} (by decide)).nonempty
  refine ⟨fun i ↦ ⟨fun x ↦ g.val i x - 1 / 2, (g.val i).continuous.sub continuous_const⟩,
    fun x ↦ ?_, fun i x hx ↦ ?_⟩
  · obtain ⟨i, hi, h⟩ := hg x
    have hn : g.val i x - 1 / 2 ≠ 0 := abs_pos.mp (hδ.trans_le h)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hi
    rcases hi with rfl | rfl
    · exact Or.inl hn
    · exact Or.inr hn
  · change 0 < f i x * (g.val i x - 1 / 2)
    rcases le_abs.mp hx with hp | hn
    · rw [(g.property i).2.2 x hp]
      nlinarith
    · rw [(g.property i).2.1 x (by change f i x ≤ -(1 / 2); linarith)]
      nlinarith

private theorem blend_ne_zero {a b t : ℝ} (h : 0 < a * b) (ht : 0 < t) (ht' : t ≤ 1) :
    t * a + (1 - t) * b ≠ 0 := by
  have ha : a ≠ 0 := left_ne_zero_of_mul h.ne'
  have hpos := add_pos_of_pos_of_nonneg (mul_pos ht (sq_pos_of_ne_zero ha))
    (mul_nonneg (sub_nonneg.mpr ht') h.le)
  intro he
  nlinarith [congrArg (fun z ↦ a * z) he]

private theorem extend_plane [NormalSpace X] [DimAtMostOneSpace X] {e : Y → X}
    (he : IsClosedEmbedding e) (f : C(Y, Circle)) :
    ∃ g : C(X, ℂ), (∀ x, g x ≠ 0) ∧ ∀ y, g (e y) = (f y : ℂ) := by
  let u : C(Y, ℝ) := ⟨fun y ↦ (f y : ℂ).re, by fun_prop⟩
  let v : C(Y, ℝ) := ⟨fun y ↦ (f y : ℂ).im, by fun_prop⟩
  obtain ⟨a, ha⟩ := u.exists_extension he
  obtain ⟨b, hb⟩ := v.exists_extension he
  have ha' (y : Y) : a (e y) = (f y : ℂ).re := DFunLike.congr_fun ha y
  have hb' (y : Y) : b (e y) = (f y : ℂ).im := DFunLike.congr_fun hb y
  let K := {x | |a x| ≤ 1 / 2} ∩ {x | |b x| ≤ 1 / 2}
  have hk : IsClosed K := (isClosed_le a.continuous.abs continuous_const).inter
    (isClosed_le b.continuous.abs continuous_const)
  have hd : Disjoint K (range e) := by
    -- The central square lies strictly inside the unit disk.
    apply disjoint_left.mpr
    rintro _ hx ⟨y, rfl⟩
    have h₁ : |a (e y)| ≤ 1 / 2 := hx.1
    have h₂ : |b (e y)| ≤ 1 / 2 := hx.2
    rw [ha'] at h₁
    rw [hb'] at h₂
    have heq := Circle.normSq_coe (f y)
    rw [Complex.normSq_apply] at heq
    nlinarith [(abs_le.mp h₁).1, (abs_le.mp h₁).2, (abs_le.mp h₂).1, (abs_le.mp h₂).2]
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed hk he.isClosed_range hd
  let F : ℕ → C(X, ℝ) := fun i ↦ if i = 0 then a else b
  obtain ⟨g, hg, hs⟩ := avoid_origin F
  let G (i : ℕ) (x : X) := w x * F i x + (1 - w x) * g i x
  have hG (i : ℕ) : Continuous (G i) := by unfold G; fun_prop
  refine ⟨⟨fun x ↦ (G 0 x : ℂ) + G 1 x * Complex.I, by fun_prop⟩, ?_, ?_⟩
  · intro x hzero
    have h₀ : G 0 x = 0 := by
      simpa using congrArg Complex.re (show (G 0 x : ℂ) + G 1 x * Complex.I = 0 from hzero)
    have h₁ : G 1 x = 0 := by
      simpa using congrArg Complex.im (show (G 0 x : ℂ) + G 1 x * Complex.I = 0 from hzero)
    rcases (hw x).1.eq_or_lt with hx | hx
    · simp only [G, ← hx, zero_mul, sub_zero, one_mul, zero_add] at h₀ h₁
      exact (hg x).elim (· h₀) (· h₁)
    have small (i : ℕ) (hi : G i x = 0) : |F i x| ≤ 1 / 2 :=
      le_of_not_gt fun h ↦ blend_ne_zero (hs i x h.le) hx (hw x).2 hi
    have hxk : x ∈ K := ⟨small 0 h₀, small 1 h₁⟩
    exact hx.ne' (hw₀ hxk)
  · intro y
    have heq : w (e y) = 1 := hw₁ (mem_range_self y)
    change (G 0 (e y) : ℂ) + G 1 (e y) * Complex.I = (f y : ℂ)
    simp [G, heq, F, ha', hb', Complex.re_add_im]

/-- The circle is an absolute extensor for normal spaces of covering dimension at most one. -/
theorem circle_extension [NormalSpace X] [DimAtMostOneSpace X] {e : Y → X}
    (he : IsClosedEmbedding e) (f : C(Y, Circle)) :
    ∃ r : C(X, Circle), ∀ y, r (e y) = f y := by
  obtain ⟨g, hn, hg⟩ := extend_plane he f
  have hnorm (x : X) : ‖g x‖ ≠ 0 := norm_ne_zero_iff.mpr (hn x)
  let r (x : X) : Circle := ⟨g x / (‖g x‖ : ℂ), by
    apply mem_sphere_zero_iff_norm.mpr
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg
      (norm_nonneg _), div_self (hnorm x)]⟩
  have hr : Continuous r :=
    (g.continuous.div (by fun_prop) (fun x ↦ Complex.ofReal_ne_zero.mpr (hnorm x))).subtype_mk _
  refine ⟨⟨r, hr⟩, fun y ↦ Subtype.ext ?_⟩
  change g (e y) / (‖g (e y)‖ : ℂ) = (f y : ℂ)
  simp [hg]

/-- A nondegenerate connected locally path connected Hausdorff space without cut points
contains a simple closed curve. -/
theorem contains_circle_of_no_cutPoint [T2Space X] [Nontrivial X] [PreconnectedSpace X]
    [LocallyPathConnectedSpace X] (hc : ¬HasCutPoint X) :
    ∃ e : C(Circle, X), Injective e := by
  by_contra! hn
  have hnc : NoSimpleClosedCurve X := hn
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : KCSpace X := kcSpace_of_t2Space
  have : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨p⟩ := PathConnectedSpace.joined a b
  obtain ⟨q, hq, -⟩ := path_contains_injective_of_uniqueSequentialLimitsSpace p hab
  obtain ⟨t, ht, ht'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  apply hc
  refine ⟨q t, fun h ↦ ?_⟩
  have ha : a ∈ ({q t} : Set X)ᶜ := fun he ↦ ht.ne (hq (q.source.trans he))
  have hb : b ∈ ({q t} : Set X)ᶜ := fun he ↦ ht'.ne (hq (q.target.trans he)).symm
  exact hnc.arc_subset_of_isPreconnected h ha hb q hq (mem_range_self t) rfl

variable [T2Space X] [NormalSpace X] [Nontrivial X] [PreconnectedSpace X]
  [LocallyPathConnectedSpace X] [DimAtMostOneSpace X]

/-- In dimension at most one the embedded circle is a retract. -/
theorem circle_retract_of_no_cutPoint (hc : ¬HasCutPoint X) :
    ∃ (e : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (e z) = z := by
  obtain ⟨e, he⟩ := contains_circle_of_no_cutPoint hc
  obtain ⟨r, hr⟩ := circle_extension (e.continuous.isClosedEmbedding he) (ContinuousMap.id Circle)
  exact ⟨e, r, hr⟩

/-- A circle retract precludes contractibility. -/
theorem not_contractible_of_no_cutPoint (hc : ¬HasCutPoint X) : ¬ContractibleSpace X := by
  obtain ⟨e, r, hr⟩ := circle_retract_of_no_cutPoint hc
  exact not_contractible_of_retract e r hr circle_not_contractible

/-- The antipodal map on a circle retract gives a self-map without a fixed point. -/
theorem not_fixedPointProperty_of_no_cutPoint (hc : ¬HasCutPoint X) :
    ¬FixedPointProperty X := by
  obtain ⟨e, r, hr⟩ := circle_retract_of_no_cutPoint hc
  rintro ⟨h⟩
  obtain ⟨x, hx⟩ := h (fun x ↦ e (-(r x))) (e.continuous.comp r.continuous.neg)
  have he := congrArg r hx
  rw [hr] at he
  exact Circle.neg_ne_self _ he

end TopologyByExample.PolishSpaces
