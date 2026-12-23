/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Axioms.ProperForcingAxiom
import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Functions without uncountable monotone restrictions and the open colouring axiom at `ℵ₁`

Let `f` be a real function on an uncountable set `X` of reals such that `f` is neither increasing
nor decreasing on any uncountable subset of `X`. Then the Open Colouring Axiom for sets of reals of
size `ℵ₁` fails: colour a pair of points of the graph of `f` open when it is strictly increasing.

There is a function `twist : ℝ → ℝ` of period `1` such that every set on which it is monotone is
Lebesgue null. It acts on ternary expansions by exchanging the digits `1` and `2`. A set on which it
is monotone misses one of the three thirds of the unit interval, and its other two parts, magnified
by three, are again sets of this kind. So the supremum `c` of the outer measures of such sets
satisfies `c ≤ 2 c / 3`. Consequently a Sierpiński set refutes the axiom, and so does the continuum
hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal MeasureTheory Set
open scoped ENNReal

namespace TopologyByExample

/-- The open colouring axiom at `ℵ₁` applies to subsets of any Polish space. -/
theorem SetTheory.OCAAleph1.exists_homogeneous {P : Type} [TopologicalSpace P] [PolishSpace P]
    (h : SetTheory.OCAAleph1) {X : Set P} (hX : #X ≤ ℵ₁) {K : Set (P × P)} (hK : IsOpen K)
    (hsymm : ∀ x y, (x, y) ∈ K → (y, x) ∈ K) :
    (∃ H ⊆ X, ¬H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K) ∨
      ∃ C : ℕ → Set P, X ⊆ ⋃ n, C n ∧ ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K := by
  rcases isEmpty_or_nonempty P with hP | hP
  · exact Or.inr ⟨fun _ ↦ ∅, fun x ↦ (hP.false x).elim, by simp⟩
  obtain ⟨g, hg, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  let r := Function.surjInv hs
  have hr : ∀ x, g (r x) = x := Function.surjInv_eq hs
  have hri : Function.Injective r := Function.injective_surjInv hs
  rcases h (r '' X) (mk_image_le.trans hX) (Prod.map g g ⁻¹' K) (hK.preimage (hg.prodMap hg))
      (fun _ _ ↦ hsymm _ _) with ⟨H, hHX, hH, hhom⟩ | ⟨C, hcov, hhom⟩
  · have hrg : ∀ x ∈ H, r (g x) = x := fun x hx ↦ by
      obtain ⟨y, -, rfl⟩ := hHX hx
      rw [hr]
    refine Or.inl ⟨g '' H, ?_, fun hc ↦ hH ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      obtain ⟨y, hy, rfl⟩ := hHX hx
      rwa [hr]
    · refine (hc.image r).mono fun x hx ↦ hrg x hx ▸ mem_image_of_mem r (mem_image_of_mem g hx)
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hhom x hx y hy fun he ↦ hne (congrArg g he)
  · refine Or.inr ⟨fun n ↦ r ⁻¹' C n, fun x hx ↦ ?_, fun n x hx y hy hne hxy ↦ ?_⟩
    · simpa using hcov (mem_image_of_mem r hx)
    · exact hhom n _ hx _ hy (hri.ne hne) (by simpa [hr] using hxy)

/-- If a real function is neither increasing nor decreasing on any uncountable subset of some
uncountable set of reals, then the open colouring axiom at `ℵ₁` fails. -/
theorem not_ocaAleph1_of_no_uncountable_monotoneOn {f : ℝ → ℝ} {X : Set ℝ} (hX : ¬X.Countable)
    (hf : ∀ H ⊆ X, MonotoneOn f H ∨ AntitoneOn f H → H.Countable) : ¬SetTheory.OCAAleph1 := by
  intro h
  obtain ⟨Y, hYX, hY⟩ : ∃ Y ⊆ X, #Y = ℵ₁ := le_mk_iff_exists_subset.mp
    (aleph_one_le_iff.mpr (not_le.mp fun hc ↦ hX (le_aleph0_iff_set_countable.mp hc)))
  have hYu : ¬Y.Countable := fun hc ↦
    (aleph0_lt_aleph_one.trans_eq hY.symm).not_ge (le_aleph0_iff_set_countable.mpr hc)
  let g : ℝ → ℝ × ℝ := fun x ↦ (x, f x)
  let U : Set ((ℝ × ℝ) × ℝ × ℝ) := {p | p.1.1 < p.2.1 ∧ p.1.2 < p.2.2}
  have hU : IsOpen U :=
    (isOpen_lt (f := fun p : (ℝ × ℝ) × ℝ × ℝ ↦ p.1.1) (g := fun p ↦ p.2.1)
      (by fun_prop) (by fun_prop)).inter
    (isOpen_lt (f := fun p : (ℝ × ℝ) × ℝ × ℝ ↦ p.1.2) (g := fun p ↦ p.2.2)
      (by fun_prop) (by fun_prop))
  rcases h.exists_homogeneous (X := g '' Y) (mk_image_le.trans hY.le)
      (hU.union (hU.preimage continuous_swap)) (fun _ _ ↦ Or.symm) with
    ⟨H, hHY, hH, hhom⟩ | ⟨C, hcov, hhom⟩
  · have hHg : g '' (g ⁻¹' H) = H :=
      image_preimage_eq_of_subset (hHY.trans (image_subset_range _ _))
    refine hH (hHg ▸ (hf (g ⁻¹' H) (fun x hx ↦ ?_) (Or.inl fun x hx y hy hxy ↦ ?_)).image g)
    · obtain ⟨y, hy, he⟩ := hHY hx
      obtain rfl : y = x := congrArg Prod.fst he
      exact hYX hy
    · rcases hxy.eq_or_lt with rfl | hlt
      · exact le_rfl
      rcases hhom _ hx _ hy fun he ↦ hlt.ne (congrArg Prod.fst he) with hl | hl
      · exact hl.2.le
      · exact (hl.1.not_gt hlt).elim
  · refine hYu ((countable_iUnion fun n ↦ hf (Y ∩ g ⁻¹' C n) (inter_subset_left.trans hYX)
      (Or.inr fun x hx y hy hxy ↦ ?_)).mono fun x hx ↦ ?_)
    · rcases hxy.eq_or_lt with rfl | hlt
      · exact le_rfl
      · exact not_lt.mp fun hl ↦ hhom n _ hx.2 _ hy.2
          (fun he ↦ hlt.ne (congrArg Prod.fst he)) (Or.inl ⟨hlt, hl⟩)
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_image_of_mem g hx))
      exact mem_iUnion.mpr ⟨n, hx, hn⟩

namespace OpenColouringMonotone

/-- The value of `twist` that a ternary digit contributes. -/
private noncomputable def weight (t : ℝ) : ℝ :=
  if t < 1 / 3 then 0 else if t < 2 / 3 then 2 / 3 else 1 / 3

private theorem weight_nonneg (t : ℝ) : 0 ≤ weight t := by
  unfold weight; split_ifs <;> norm_num

private theorem weight_le (t : ℝ) : weight t ≤ 2 / 3 := by
  unfold weight; split_ifs <;> norm_num

/-- The function exchanging the ternary digits `1` and `2`, read in base `6` to separate
values. -/
private noncomputable def twist (x : ℝ) : ℝ :=
  ∑' n : ℕ, weight (Int.fract (3 ^ n * x)) * (1 / 6) ^ n

private theorem summable_twist (x : ℝ) :
    Summable fun n : ℕ ↦ weight (Int.fract (3 ^ n * x)) * (1 / 6) ^ n :=
  Summable.of_nonneg_of_le (fun _ ↦ mul_nonneg (weight_nonneg _) (by positivity))
    (fun _ ↦ mul_le_mul_of_nonneg_right (weight_le _) (by positivity))
    ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left (2 / 3))

private theorem twist_eq (x : ℝ) : twist x = weight (Int.fract x) + twist (3 * x) / 6 := by
  rw [twist, (summable_twist x).tsum_eq_zero_add, twist, ← tsum_div_const]
  simp only [pow_zero, one_mul, mul_one]
  congr 1
  refine tsum_congr fun n ↦ ?_
  rw [pow_succ, pow_succ, mul_assoc (3 ^ n)]
  ring

private theorem twist_nonneg (x : ℝ) : 0 ≤ twist x :=
  tsum_nonneg fun _ ↦ mul_nonneg (weight_nonneg _) (by positivity)

private theorem twist_lt (x : ℝ) : twist x < 1 := by
  have h := (summable_twist x).tsum_le_tsum
    (fun _ ↦ mul_le_mul_of_nonneg_right (weight_le _) (by positivity))
    ((summable_geometric_of_lt_one (r := (1 / 6 : ℝ)) (by norm_num) (by norm_num)).mul_left (2 / 3))
  rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at h
  exact h.trans_lt (by norm_num)

private theorem twist_sub_int (x : ℝ) (k : ℤ) : twist (x - k) = twist x := by
  refine tsum_congr fun n ↦ ?_
  have : (3 : ℝ) ^ n * (x - k) = 3 ^ n * x - ((3 ^ n * k : ℤ) : ℝ) := by push_cast; ring
  rw [this, Int.fract_sub_intCast]

/-- The sets on which `twist` is increasing, or decreasing. -/
private def IsMono (H : Set ℝ) : Prop := MonotoneOn twist H ∨ AntitoneOn twist H

private theorem IsMono.mono {H K : Set ℝ} (h : IsMono K) (hK : H ⊆ K) : IsMono H :=
  h.imp (·.mono hK) (·.mono hK)

/-- The points of the unit interval with first ternary digit `i`. -/
private noncomputable def third (i : ℕ) : Set ℝ := Ico (i / 3 : ℝ) ((i + 1) / 3)

private theorem mem_third {i : ℕ} {x : ℝ} : x ∈ third i ↔ (i / 3 : ℝ) ≤ x ∧ x < (i + 1) / 3 :=
  Iff.rfl

private theorem fract_eq_of_mem_third {i : ℕ} (hi : i < 3) {x : ℝ} (hx : x ∈ third i) :
    Int.fract x = x := by
  refine Int.fract_eq_self.mpr ⟨le_trans (by positivity) hx.1, hx.2.trans_le ?_⟩
  have : (i : ℝ) ≤ 2 := by exact_mod_cast Nat.lt_succ_iff.mp hi
  linarith

private theorem weight_eq_of_mem_third {i : ℕ} {x : ℝ} (hx : x ∈ third i) :
    weight x = weight (i / 3) := by
  obtain ⟨h₁, h₂⟩ := hx
  rcases i with _ | _ | i
  · norm_num at h₁ h₂
    rw [weight, ite_eq_left (by linarith), weight, ite_eq_left (by norm_num)]
  · norm_num at h₁ h₂
    have : ¬x < 1 / 3 := by linarith
    norm_num [weight, this, h₂]
  · push_cast at h₁ h₂ ⊢
    have h : (0 : ℝ) ≤ i := Nat.cast_nonneg i
    have h₃ : ¬x < 1 / 3 := by linarith
    have h₄ : ¬x < 2 / 3 := by linarith
    have h₅ : ¬((i : ℝ) + 1 + 1) / 3 < 1 / 3 := by linarith
    have h₆ : ¬((i : ℝ) + 1 + 1) / 3 < 2 / 3 := by linarith
    simp only [weight, h₃, h₄, h₅, h₆, ite_false]

/-- A set on which `twist` is monotone misses one of the thirds. -/
private theorem IsMono.exists_disjoint {H : Set ℝ} (h : IsMono H) :
    ∃ i < 3, H ∩ third i = ∅ := by
  by_contra! hne
  have key (i : ℕ) (hi : i < 3) : ∃ x ∈ H, x ∈ third i ∧ weight (i / 3) ≤ twist x ∧
      twist x < weight (i / 3) + 1 / 6 := by
    obtain ⟨x, hx, hxi⟩ := hne i hi
    refine ⟨x, hx, hxi, ?_⟩
    rw [twist_eq, fract_eq_of_mem_third hi hxi, weight_eq_of_mem_third hxi]
    constructor <;> linarith [twist_nonneg (3 * x), twist_lt (3 * x)]
  obtain ⟨x, hx, hx₀, hx₁, hx₂⟩ := key 0 (by norm_num)
  obtain ⟨y, hy, hy₀, hy₁, hy₂⟩ := key 1 (by norm_num)
  obtain ⟨z, hz, hz₀, hz₁, hz₂⟩ := key 2 (by norm_num)
  rw [mem_third] at hx₀ hy₀ hz₀
  norm_num [weight] at hx₀ hy₀ hz₀ hx₁ hx₂ hy₁ hy₂ hz₁ hz₂
  rcases h with h | h
  · linarith [h hy hz (hy₀.2.trans_le hz₀.1).le]
  · linarith [h hx hy (hx₀.2.trans_le hy₀.1).le]

/-- Magnifying the part of such a set in one third gives a set of the same kind. -/
private theorem IsMono.magnify {H : Set ℝ} (h : IsMono H) {i : ℕ} (hi : i < 3) :
    ∃ K ⊆ Ico (0 : ℝ) 1, IsMono K ∧ volume (H ∩ third i) = volume K / 3 := by
  let g : ℝ → ℝ := fun x ↦ (x + i) / 3
  have hg : Monotone g := fun x y hxy ↦ by dsimp only [g]; linarith
  have htw {x : ℝ} (hx : g x ∈ third i) : twist x = 6 * (twist (g x) - weight (i / 3)) := by
    rw [twist_eq (g x), fract_eq_of_mem_third hi hx, weight_eq_of_mem_third hx,
      show 3 * g x = x - ((-i : ℤ) : ℝ) by simp only [g]; push_cast; ring, twist_sub_int]
    ring
  refine ⟨g ⁻¹' (H ∩ third i), fun x hx ↦ ?_, ?_, ?_⟩
  · obtain ⟨-, h₁, h₂⟩ := hx
    dsimp only [g] at h₁ h₂
    constructor <;> linarith
  · refine h.imp (fun h x hx y hy hxy ↦ ?_) fun h x hx y hy hxy ↦ ?_
    · rw [htw hx.2, htw hy.2]
      linarith [h hx.1 hy.1 (hg hxy)]
    · rw [htw hx.2, htw hy.2]
      linarith [h hx.1 hy.1 (hg hxy)]
  · have hge : g = (fun x ↦ (1 / 3 : ℝ) * x) ∘ fun x ↦ x + i := by
      funext x; simp only [g, Function.comp_apply]; ring
    rw [hge, preimage_comp, measure_preimage_add_right,
      Real.volume_preimage_mul_left (by norm_num)]
    norm_num
    rw [mul_comm, ENNReal.mul_div_cancel_right] <;> norm_num

/-- A subset of the unit interval on which `twist` is monotone is null. -/
private theorem IsMono.volume_eq_zero_of_subset {H : Set ℝ} (h : IsMono H)
    (hH : H ⊆ Ico (0 : ℝ) 1) : volume H = 0 := by
  let c : ℝ≥0∞ := ⨆ K : {K : Set ℝ // K ⊆ Ico (0 : ℝ) 1 ∧ IsMono K}, volume K.val
  have hle {K : Set ℝ} (hK : K ⊆ Ico (0 : ℝ) 1) (hm : IsMono K) : volume K ≤ c :=
    le_iSup (fun K : {K : Set ℝ // K ⊆ Ico (0 : ℝ) 1 ∧ IsMono K} ↦ volume K.val) ⟨K, hK, hm⟩
  have hc1 : c ≤ 1 := iSup_le fun K ↦ (measure_mono K.property.1).trans (by simp)
  have hpart {K : Set ℝ} (hm : IsMono K) {i : ℕ} (hi : i < 3) : volume (K ∩ third i) ≤ c / 3 := by
    obtain ⟨L, hL, hLm, he⟩ := hm.magnify hi
    exact he ▸ ENNReal.div_le_div_right (hle hL hLm) _
  have hc : c ≤ c / 3 + c / 3 := by
    refine iSup_le fun ⟨K, hK, hm⟩ ↦ ?_
    have hcov : K ⊆ K ∩ third 0 ∪ (K ∩ third 1 ∪ K ∩ third 2) := fun x hx ↦ by
      have := hK hx
      rw [mem_Ico] at this
      simp only [mem_union, mem_inter_iff, hx, true_and, mem_third]
      norm_num
      by_cases h₁ : x < 1 / 3
      · exact Or.inl ⟨this.1, h₁⟩
      by_cases h₂ : x < 2 / 3
      · exact Or.inr (Or.inl ⟨not_lt.mp h₁, h₂⟩)
      · exact Or.inr (Or.inr ⟨not_lt.mp h₂, this.2⟩)
    have hsum := (measure_mono hcov).trans ((measure_union_le (μ := volume) _ _).trans
      (add_le_add le_rfl (measure_union_le _ _)))
    refine hsum.trans ?_
    have h₀ := hpart hm (show 0 < 3 by norm_num)
    have h₁ := hpart hm (show 1 < 3 by norm_num)
    have h₂ := hpart hm (show 2 < 3 by norm_num)
    obtain ⟨i, hi, he⟩ := hm.exists_disjoint
    interval_cases i
    · rw [he, measure_empty, zero_add]
      exact add_le_add h₁ h₂
    · rw [he, measure_empty, zero_add]
      exact add_le_add h₀ h₂
    · rw [he, measure_empty, add_zero]
      exact add_le_add h₀ h₁
  have hcr : c ≠ ∞ := (hc1.trans_lt ENNReal.one_lt_top).ne
  have hc0 : c = 0 := by
    have h3 : c / 3 ≠ ∞ := ENNReal.div_ne_top hcr (by norm_num)
    have h := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨h3, h3⟩) hc
    rw [ENNReal.toReal_add h3 h3, ENNReal.toReal_div, ENNReal.toReal_ofNat] at h
    refine (ENNReal.toReal_eq_zero_iff c).mp ?_ |>.resolve_right hcr
    linarith [ENNReal.toReal_nonneg (a := c)]
  exact le_antisymm (hc0 ▸ hle hH h) zero_le

private theorem IsMono.volume_eq_zero {H : Set ℝ} (h : IsMono H) : volume H = 0 := by
  have hcov : H ⊆ ⋃ k : ℤ, H ∩ Ico (k : ℝ) (k + 1) := fun x hx ↦
    mem_iUnion.mpr ⟨⌊x⌋, hx, Int.floor_le x, Int.lt_floor_add_one x⟩
  refine measure_mono_null hcov (measure_iUnion_null fun k ↦ ?_)
  rw [← measure_preimage_add_right volume (k : ℝ)]
  have htw (x : ℝ) : twist (x + k) = twist x := by
    rw [← twist_sub_int (x + k) k, add_sub_cancel_right]
  refine IsMono.volume_eq_zero_of_subset ?_ fun x hx ↦ ?_
  · refine h.imp (fun h x hx y hy hxy ↦ ?_) fun h x hx y hy hxy ↦ ?_
    all_goals rw [← htw x, ← htw y]; exact h hx.1 hy.1 (by linarith)
  · obtain ⟨-, h₁, h₂⟩ := hx
    constructor <;> linarith

end OpenColouringMonotone

open OpenColouringMonotone in
/-- There is a real function all of whose monotone restrictions have Lebesgue null domain. -/
theorem exists_volume_eq_zero_of_monotoneOn :
    ∃ f : ℝ → ℝ, ∀ H : Set ℝ, MonotoneOn f H ∨ AntitoneOn f H → volume H = 0 :=
  ⟨twist, fun _ ↦ IsMono.volume_eq_zero⟩

/-- On a Sierpiński set there is a real function which is not monotone on any uncountable
subset. -/
theorem SetTheory.IsSierpinskiSet.exists_no_uncountable_monotoneOn {S : Set ℝ}
    (hS : SetTheory.IsSierpinskiSet S) :
    ∃ f : ℝ → ℝ, ∀ H ⊆ S, MonotoneOn f H ∨ AntitoneOn f H → H.Countable := by
  obtain ⟨f, hf⟩ := exists_volume_eq_zero_of_monotoneOn
  exact ⟨f, fun H hH hm ↦ inter_eq_right.mpr hH ▸ hS.2 H (hf H hm)⟩

/-- A Sierpiński set refutes the open colouring axiom at `ℵ₁`. -/
theorem not_ocaAleph1_of_existsSierpinskiSet (h : SetTheory.ExistsSierpinskiSet) :
    ¬SetTheory.OCAAleph1 := by
  obtain ⟨S, hS⟩ := h
  obtain ⟨f, hf⟩ := hS.exists_no_uncountable_monotoneOn
  exact not_ocaAleph1_of_no_uncountable_monotoneOn hS.1 hf

/-- The continuum hypothesis refutes the open colouring axiom at `ℵ₁`. -/
theorem not_ocaAleph1_of_ch (h : continuum.{0} = ℵ₁) : ¬SetTheory.OCAAleph1 :=
  not_ocaAleph1_of_existsSierpinskiSet (SetTheory.existsSierpinskiSet_of_ch h)

end TopologyByExample
