/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Sets.VietorisTopology
public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.IllanesContinuum`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: IllanesContinuum/Defs.lean
section _Consolidated_001

/-!
# A continuum whose hyperspace of subcontinua is not its continuous image: definitions

This file fixes the continuum `X` used to show that some metric continuum admits no continuous
surjection onto its hyperspace `C(X)` of subcontinua. The example is that of A. Illanes,
*A continuum whose hyperspace of subcontinua is not its continuous image*, Proc. Amer. Math. Soc.
135 (2007), no. 12, 4019–4022. The published version was not read; the construction and the
argument follow the author's preprint of the same title (dated 7 April 2005), and the numbering
of properties and claims below is that of the preprint.

The preprint takes a circle `S` and a sequence of "packman" continua `Y_n`, each the union of `S`
and a ray winding around `S` whose oscillations turn back at a point `z_n` of `S` (a copy of the
`sin (1/x)`-continuum with the two ends of its limit arc identified), with the rays pairwise
disjoint and converging to `S`; it allows any such sequence satisfying a path-lifting property.
We choose an explicit model. Angles are measured in turns, in `𝕋 = ℝ/ℤ`, and we work in
`E = 𝕋 × ℝ × ℝ` with the sup metric.

* `S` is the circle `{(θ, 0, 0)}`.
* The peaks are `z n = 1/(n+2)` (in turns), `n ∈ ℕ`; they converge to `0`.
* `tri` is the triangle wave of period `2` (the distance to the nearest even integer).
* The `n`-th ray is `P n s = (z n + tri s, h, h/(n+1))` for `s ≥ 0`, where
  `h = hgt n s = 1/((n+1)(1+s))`. As `s` runs through `[2k, 2k+1]` the angle runs once
  around `𝕋`, starting and ending at `z n`, and back again on `[2k+1, 2k+2]`; the height tends
  to `0`. The ratio of the third coordinate to the second is `1/(n+1)`, so the rays are pairwise
  disjoint.
* `X` is the union of `S` and the rays.

The explicit model is our choice; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- The circle `ℝ/ℤ`, angles measured in turns. -/
abbrev Circ : Type := UnitAddCircle

/-- The ambient space `𝕋 × ℝ × ℝ` (with the sup metric). -/
abbrev E : Type := Circ × ℝ × ℝ

/-- The triangle wave of period `2`: the distance from `s` to the nearest even integer. -/
def tri (s : ℝ) : ℝ := 2 * ‖((s / 2 : ℝ) : Circ)‖

/-- The peaks `z n = 1/(n+2)` (in turns); they converge to `0`. -/
def z (n : ℕ) : Circ := ((1 / ((n : ℝ) + 2) : ℝ) : Circ)

/-- The height of the `n`-th ray at parameter `s`. -/
def hgt (n : ℕ) (s : ℝ) : ℝ := 1 / (((n : ℝ) + 1) * (1 + s))

/-- The `n`-th ray, parametrized by `s ≥ 0`. -/
def P (n : ℕ) (s : ℝ) : E :=
  (z n + ((tri s : ℝ) : Circ), hgt n s, hgt n s / ((n : ℝ) + 1))

/-- The circle `S`, embedded in `E`. -/
def σE (θ : Circ) : E := (θ, 0, 0)

/-- The continuum: the circle together with all the rays. -/
def XSet : Set E := range σE ∪ ⋃ n : ℕ, P n '' Ici 0

/-- The continuum, as a type (a metric space with the metric of `E`). -/
abbrev X : Type := XSet

/-- The point of the circle `S ⊆ X` at angle `θ`. -/
def σ (θ : Circ) : X := ⟨σE θ, mem_union_left _ ⟨θ, rfl⟩⟩

/-- The point of the `n`-th ray at parameter `max s 0`. -/
def PX (n : ℕ) (s : ℝ) : X :=
  ⟨P n (max s 0), mem_union_right _ (mem_iUnion.2 ⟨n, max s 0, le_max_right s 0, rfl⟩)⟩

/-- The angle of a point of `X`. -/
def θX (x : X) : Circ := x.val.1

/-- The circle `S` as a subset of `X`. -/
def SX : Set X := range σ

/-- The `n`-th ray `R_n` as a subset of `X`. -/
def RX (n : ℕ) : Set X := PX n '' Ici 0

/-- The arc of the circle `S ⊆ X` of angles `c + t`, `t ∈ [y₁, y₂]`. -/
def arcX (c : Circ) (y₁ y₂ : ℝ) : Set X := σ '' ((fun t : ℝ => c + (t : Circ)) '' Icc y₁ y₂)

/-- The condition of Property (f) of the preprint, on the circle: a set `A ⊆ 𝕋` does not
contain points on both sides of a point not in `A`, in the chart `y ↦ u + y`, `y ∈ (0, 1)`, of
`𝕋 ∖ {u}`. -/
def OneSide (A : Set Circ) (u : Circ) : Prop :=
  ∀ y₁ y y₂ : ℝ, 0 < y₁ → y₁ < y → y < y₂ → y₂ < 1 →
    u + (y₁ : Circ) ∈ A → u + (y₂ : Circ) ∈ A → u + (y : Circ) ∈ A

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_001

-- Source: IllanesContinuum/Circle.lean
section _Consolidated_002

/-!
# Combinatorics of arcs of the circle `ℝ/ℤ` used for Illanes's continuum

Elementary facts about the circle `ℝ/ℤ` (angles in turns) used in the proof that the continuum
`X` of A. Illanes, *A continuum whose hyperspace of subcontinua is not its continuous image*,
Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022, is not mapped continuously onto its
hyperspace of subcontinua. The published version was not read; the argument follows the author's
preprint of the same title (2005).

* Lifts and charts: `norm_coe_le_abs`, `exists_short_lift`, `exists_chart`.
* Arcs: `exists_arc` (the complementary arc of a closed set through a given point, with
  endpoints in the set), `exists_mem_arc_of_norm_lt`, `side_of_ne`, `add_coe_ne_of_mem`,
  `exists_near_arc`.
* `eq_univ_of_oneSide`: a set satisfying the one-side condition at two distinct points and
  coming within a third of their distance of every point is the whole circle. This replaces the
  classification of subcontinua of the circle used in the preprint's final step; the
  formulation and its case analysis are our own.

These facts are elementary and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- Integers vanish on the circle. -/
theorem coe_intCast_eq_zero (n : ℤ) : ((n : ℝ) : Circ) = 0 := by
  rw [AddCircle.coe_eq_zero_iff]; exact ⟨n, by simp only [zsmul_eq_mul, mul_one]⟩

/-- Two reals with the same image on the circle differ by an integer. -/
theorem exists_int_of_coe_eq {a b : ℝ} (h : (a : Circ) = b) : ∃ n : ℤ, b - a = n := by
  have : ((b - a : ℝ) : Circ) = 0 := by rw [AddCircle.coe_sub, h, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff 1).1 this
  exact ⟨n, by simpa only [zsmul_eq_mul, mul_one] using hn.symm⟩

/-- No integer lies strictly between `0` and `1`. -/
theorem not_int_of_mem_Ioo {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (n : ℤ) : x ≠ n := by
  rintro rfl
  have a : (0 : ℤ) < n := by exact_mod_cast h0
  have b : n < 1 := by exact_mod_cast h1
  omega

/-- The norm of a real number on the circle is at most its absolute value. -/
theorem norm_coe_le_abs (d : ℝ) : ‖(d : Circ)‖ ≤ |d| := by
  rw [UnitAddCircle.norm_eq]
  simpa only [Int.cast_zero, sub_zero] using round_le d 0

/-- Any two points of the circle are joined by a lift of length the distance between them. -/
theorem exists_short_lift (x y : Circ) : ∃ d : ℝ, |d| = ‖y - x‖ ∧ x + (d : Circ) = y := by
  obtain ⟨r, hr⟩ := QuotientAddGroup.mk_surjective (y - x)
  change ((r : ℝ) : Circ) = y - x at hr
  refine ⟨r - round r, ?_, ?_⟩
  · rw [← hr, UnitAddCircle.norm_eq]
  · rw [AddCircle.coe_sub, coe_intCast_eq_zero, sub_zero, hr, add_sub_cancel]

/-- Every point of the circle is `c + y` for some `y ∈ [0, 1)`. -/
theorem exists_chart (c x : Circ) : ∃ y : ℝ, 0 ≤ y ∧ y < 1 ∧ c + (y : Circ) = x := by
  obtain ⟨r, hr⟩ := QuotientAddGroup.mk_surjective (x - c)
  change ((r : ℝ) : Circ) = x - c at hr
  refine ⟨Int.fract r, Int.fract_nonneg r, Int.fract_lt_one r, ?_⟩
  rw [Int.fract, AddCircle.coe_sub, coe_intCast_eq_zero, sub_zero, hr, add_sub_cancel]

/-- The component of the complement of a nonempty closed set containing a point `x₀` is an open
arc `κ + (α, β)`, with `0 ≤ α < u₀ < β ≤ 1`, whose endpoints lie in the closed set. -/
theorem exists_arc {K : Set Circ} (hK : IsClosed K) (hne : K.Nonempty) {x₀ : Circ}
    (hx₀ : x₀ ∉ K) :
    ∃ κ ∈ K, ∃ α u₀ β : ℝ, 0 ≤ α ∧ α < u₀ ∧ u₀ < β ∧ β ≤ 1 ∧ κ + (α : Circ) ∈ K ∧
      κ + (β : Circ) ∈ K ∧ κ + (u₀ : Circ) = x₀ ∧ ∀ t ∈ Ioo α β, κ + (t : Circ) ∉ K := by
  obtain ⟨κ, hκ⟩ := hne
  obtain ⟨u₀, hu₀0, hu₀1, hu₀⟩ := exists_chart κ x₀
  have hcont : Continuous fun t : ℝ => κ + (t : Circ) :=
    continuous_const.add (AddCircle.continuous_mk' 1)
  set T : Set ℝ := {t | κ + (t : Circ) ∈ K} with hT
  have hTc : IsClosed T := hK.preimage hcont
  have hAc : IsCompact (T ∩ Icc 0 u₀) := isCompact_Icc.inter_left hTc
  have hBc : IsCompact (T ∩ Icc u₀ 1) := isCompact_Icc.inter_left hTc
  have h0 : (0 : ℝ) ∈ T ∩ Icc 0 u₀ := ⟨by simpa [hT] using hκ, le_rfl, hu₀0⟩
  have h1 : (1 : ℝ) ∈ T ∩ Icc u₀ 1 := by
    refine ⟨?_, hu₀1.le, le_rfl⟩
    simp only [hT, mem_ofPred_eq]
    rw [show ((1 : ℝ) : Circ) = 0 by exact_mod_cast coe_intCast_eq_zero 1, add_zero]
    exact hκ
  have hα := hAc.sSup_mem ⟨0, h0⟩
  have hβ := hBc.sInf_mem ⟨1, h1⟩
  have hu₀T : u₀ ∉ T := fun h => hx₀ (hu₀ ▸ h)
  have hαu : sSup (T ∩ Icc 0 u₀) < u₀ :=
    lt_of_le_of_ne hα.2.2 fun h => hu₀T (h ▸ hα.1)
  have huβ : u₀ < sInf (T ∩ Icc u₀ 1) :=
    lt_of_le_of_ne hβ.2.1 fun h => hu₀T (h ▸ hβ.1)
  refine ⟨κ, hκ, sSup (T ∩ Icc 0 u₀), u₀, sInf (T ∩ Icc u₀ 1), hα.2.1, hαu, huβ, hβ.2.2,
    hα.1, hβ.1, hu₀, fun t ht htK => ?_⟩
  rcases le_total t u₀ with h | h
  · have : t ≤ sSup (T ∩ Icc 0 u₀) :=
      le_csSup hAc.bddAbove ⟨htK, hα.2.1.trans ht.1.le, h⟩
    exact absurd ht.1 (not_lt.2 this)
  · have : sInf (T ∩ Icc u₀ 1) ≤ t :=
      csInf_le hBc.bddBelow ⟨htK, h, ht.2.le.trans hβ.2.2⟩
    exact absurd ht.2 (not_lt.2 this)

/-- An open arc is a neighbourhood of each of its points. -/
theorem exists_mem_arc_of_norm_lt (κ : Circ) {α u₀ β : ℝ} (x : Circ)
    (hx : ‖x - (κ + (u₀ : Circ))‖ < min (u₀ - α) (β - u₀)) :
    ∃ t ∈ Ioo α β, κ + (t : Circ) = x := by
  obtain ⟨d, hd, hdx⟩ := exists_short_lift (κ + (u₀ : Circ)) x
  rw [← hd, lt_min_iff, abs_lt, abs_lt] at hx
  refine ⟨u₀ + d, ⟨by linarith [hx.1.1], by linarith [hx.2.2]⟩, ?_⟩
  rw [AddCircle.coe_add, ← add_assoc, hdx]

/-- A point `ζ` of the circle other than `κ + t` lies on at most one side of `t` in an arc
`κ + (α, β)` of length at most one. -/
theorem side_of_ne {κ ζ : Circ} {α β t : ℝ} (hαβ : β - α ≤ 1) (ht : t ∈ Ioo α β)
    (hζ : κ + (t : Circ) ≠ ζ) :
    (∀ u ∈ Ioc α t, κ + (u : Circ) ≠ ζ) ∨ (∀ u ∈ Ico t β, κ + (u : Circ) ≠ ζ) := by
  by_contra hc
  push Not at hc
  obtain ⟨⟨u₁, hu₁, h₁⟩, ⟨u₂, hu₂, h₂⟩⟩ := hc
  have hne₁ : u₁ ≠ t := by rintro rfl; exact hζ h₁
  have hne₂ : u₂ ≠ t := by rintro rfl; exact hζ h₂
  have hlt₁ : u₁ < t := lt_of_le_of_ne hu₁.2 hne₁
  have hlt₂ : t < u₂ := lt_of_le_of_ne hu₂.1 (Ne.symm hne₂)
  have h : ((u₁ : ℝ) : Circ) = u₂ := add_left_cancel (h₁.trans h₂.symm)
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq h
  exact not_int_of_mem_Ioo (x := u₂ - u₁) (by linarith) (by linarith [hu₁.1, hu₂.2]) n hn

/-- An arc `c + [y₁, y₂]` with `0 < y₁ ≤ y₂ < 1` misses `c`. -/
theorem add_coe_ne_of_mem {c : Circ} {y₁ y₂ t : ℝ} (h₁ : 0 < y₁) (h₂ : y₂ < 1)
    (ht : t ∈ Icc y₁ y₂) : c + (t : Circ) ≠ c := by
  intro h
  have h0 : ((t : ℝ) : Circ) = ((0 : ℝ) : Circ) := by
    rw [AddCircle.coe_zero]; simpa only [QuotientAddGroup.eq_zero_iff, add_eq_left] using h
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq h0
  exact not_int_of_mem_Ioo (x := t) (by linarith [ht.1]) (by linarith [ht.2]) (-n)
    (by push_cast; linarith)

/-- Every point of the circle is within `max y₁ (1 - y₂)` of the arc `c + [y₁, y₂]`, for
`0 ≤ y₁ ≤ y₂ ≤ 1`. -/
theorem exists_near_arc (c x : Circ) {y₁ y₂ : ℝ} (h₀ : 0 ≤ y₁) (h₁₂ : y₁ ≤ y₂) (h₂ : y₂ ≤ 1) :
    ∃ t ∈ Icc y₁ y₂, ‖x - (c + (t : Circ))‖ ≤ max y₁ (1 - y₂) := by
  obtain ⟨y, hy0, hy1, rfl⟩ := exists_chart c x
  have key : ∀ t : ℝ, ‖c + (y : Circ) - (c + (t : Circ))‖ ≤ |y - t| := fun t => by
    rw [add_sub_add_left_eq_sub, ← AddCircle.coe_sub]; exact norm_coe_le_abs _
  rcases lt_or_ge y y₁ with h | h
  · refine ⟨y₁, ⟨le_rfl, h₁₂⟩, (key y₁).trans ?_⟩
    rw [abs_of_neg (by linarith)]
    exact le_max_of_le_left (by linarith)
  rcases le_or_gt y y₂ with h' | h'
  · refine ⟨y, ⟨h, h'⟩, (key y).trans ?_⟩
    rw [sub_self, abs_zero]; exact le_max_of_le_left h₀
  · refine ⟨y₂, ⟨h₁₂, le_rfl⟩, (key y₂).trans ?_⟩
    have := h₂
    rw [abs_of_pos (by linarith)]
    exact le_max_of_le_right (by linarith)

/-- Change of chart: if `y + n = c + z` for an integer `n`, then `u + y = (u + c) + z`. -/
theorem add_coe_eq_add_coe_add {c y z : ℝ} (u : Circ) (n : ℤ) (h : y + n = c + z) :
    u + (y : Circ) = u + (c : Circ) + (z : Circ) := by
  have : ((y : ℝ) : Circ) = ((c + z : ℝ) : Circ) := by
    rw [← h, AddCircle.coe_add, coe_intCast_eq_zero, add_zero]
  rw [this, AddCircle.coe_add, add_assoc]

/-- The final step of the preprint, on the circle: a set satisfying the one-side condition at two
distinct points `u`, `v` and coming within a third of their distance of every point is the whole
circle. -/
theorem eq_univ_of_oneSide {A : Set Circ} {u v : Circ} (huv : u ≠ v) (hu : OneSide A u)
    (hv : OneSide A v) (hA : ∀ x : Circ, ∃ a ∈ A, ‖x - a‖ < ‖u - v‖ / 3) : A = univ := by
  obtain ⟨c, hc0, hc1, rfl⟩ := exists_chart u v
  have hcpos : 0 < c := by
    refine lt_of_le_of_ne hc0 ?_
    rintro rfl
    exact huv (by simp only [QuotientAddGroup.mk_zero, add_zero])
  have hδc : ‖u - (u + (c : Circ))‖ ≤ c := by
    rw [sub_add_cancel_left, norm_neg]
    simpa only [abs_of_pos hcpos] using norm_coe_le_abs c
  have hδc' : ‖u - (u + (c : Circ))‖ ≤ 1 - c := by
    rw [sub_add_cancel_left, norm_neg]
    have : ((c : ℝ) : Circ) = ((c - 1 : ℝ) : Circ) := by
      rw [AddCircle.coe_sub, show ((1 : ℝ) : Circ) = 0 by exact_mod_cast coe_intCast_eq_zero 1,
        sub_zero]
    rw [this]
    refine (norm_coe_le_abs _).trans ?_
    rw [abs_of_neg (by linarith)]
    linarith
  have near : ∀ m : ℝ, ∃ y, |y - m| < ‖u - (u + (c : Circ))‖ / 3 ∧ u + (y : Circ) ∈ A := by
    intro m
    obtain ⟨a, ha, had⟩ := hA (u + (m : Circ))
    obtain ⟨d, hd, hda⟩ := exists_short_lift (u + (m : Circ)) a
    refine ⟨m + d, ?_, ?_⟩
    · rwa [add_sub_cancel_left, hd, norm_sub_rev]
    · rw [AddCircle.coe_add, ← add_assoc, hda]; exact ha
  obtain ⟨y₁, hy₁, ha₁⟩ := near (c / 2)
  obtain ⟨y₂, hy₂, ha₂⟩ := near ((1 + c) / 2)
  rw [abs_lt] at hy₁ hy₂
  have hy₁0 : 0 < y₁ := by linarith
  have hy₁c : y₁ < c := by linarith
  have hy₂c : c < y₂ := by linarith
  have hy₂1 : y₂ < 1 := by linarith
  have e₁ : u + (y₁ : Circ) = u + (c : Circ) + ((y₁ + 1 - c : ℝ) : Circ) :=
    add_coe_eq_add_coe_add u 1 (by push_cast; ring)
  have e₂ : u + (y₂ : Circ) = u + (c : Circ) + ((y₂ - c : ℝ) : Circ) :=
    add_coe_eq_add_coe_add u 0 (by push_cast; ring)
  refine eq_univ_of_forall fun p => ?_
  obtain ⟨y, hy0, hy1, rfl⟩ := exists_chart u p
  rcases lt_trichotomy y y₁ with h | rfl | h
  · rw [add_coe_eq_add_coe_add (c := c) (y := y) u 1 (z := y + 1 - c) (by push_cast; ring)]
    exact hv (y₂ - c) (y + 1 - c) (y₁ + 1 - c) (by linarith) (by linarith) (by linarith)
      (by linarith) (e₂ ▸ ha₂) (e₁ ▸ ha₁)
  · exact ha₁
  rcases lt_trichotomy y y₂ with h' | rfl | h'
  · exact hu y₁ y y₂ hy₁0 h h' hy₂1 ha₁ ha₂
  · exact ha₂
  · rw [add_coe_eq_add_coe_add (c := c) (y := y) u 0 (z := y - c) (by push_cast; ring)]
    exact hv (y₂ - c) (y - c) (y₁ + 1 - c) (by linarith) (by linarith) (by linarith)
      (by linarith) (e₂ ▸ ha₂) (e₁ ▸ ha₁)

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_002

-- Source: IllanesContinuum/Hyper.lean
section _Consolidated_003

/-!
# Hyperspaces of compact metric spaces: the facts used for Illanes's continuum

General facts about hyperspaces used in the proof that the continuum `X` of A. Illanes,
*A continuum whose hyperspace of subcontinua is not its continuous image*, Proc. Amer. Math. Soc.
135 (2007), no. 12, 4019–4022, is not mapped continuously onto its hyperspace of subcontinua. The
published version was not read; the argument follows the author's preprint of the same title
(2005), which cites these facts from Nadler's *Hyperspaces of Sets* (not read by us).

* `continuous_toNC`, `exists_toNC_eq`: the hyperspace of subcontinua, with the Vietoris topology
  defined from the generating sets, maps continuously onto the connected members of Mathlib's
  `NonemptyCompacts` (whose topology is again the Vietoris topology, and in a metric space that of
  the Hausdorff metric).
* `isCompact_biUnion_nc`, `isConnected_biUnion_nc`: the union of a compact (connected) continuous
  family of compact (connected) sets is compact (connected); these are Mathlib results applied to
  the image family.
* `subset_of_chain`, `subset_thickening_of_dist_lt`, `dist_le_of_subset_thickening`: elementary
  facts about the Hausdorff distance.
* `exists_mapClusterPt_of_tendsto`: a cluster point of preimages of a convergent sequence maps to
  the limit.

The statements and proofs are standard and not claimed as new; the formulations are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

section Bridge

variable {α : Type*} [TopologicalSpace α] [CompactSpace α]

/-- A subcontinuum, as a nonempty compact set. -/
def toNC (K : SubcontinuumHyperspace α) : NonemptyCompacts α :=
  ⟨⟨K.val.val, K.val.property.1.isCompact⟩, K.val.property.2⟩

@[simp] theorem coe_toNC (K : SubcontinuumHyperspace α) : (toNC K : Set α) = K.val.val := rfl

/-- The passage from the project's Vietoris hyperspace of subcontinua to Mathlib's
`NonemptyCompacts` (with its Vietoris topology, which for a metric space is the topology of the
Hausdorff metric) is continuous. -/
theorem continuous_toNC : Continuous (toNC (α := α)) := by
  let _ := TopologicalSpace.vietoris α
  rw [NonemptyCompacts.isEmbedding_coe.continuous_iff]
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : IsOpen {F : VietorisHyperspace α | F.val ⊆ U} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal
  · have : IsOpen {F : VietorisHyperspace α | (F.val ∩ U).Nonempty} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal

/-- Every connected nonempty compact set is a subcontinuum. -/
theorem exists_toNC_eq [T2Space α] (L : NonemptyCompacts α) (hL : IsConnected (L : Set α)) :
    ∃ K, toNC K = L :=
  ⟨⟨⟨L, L.isCompact.isClosed, L.nonempty⟩, hL⟩, rfl⟩

end Bridge

section Union

variable {α : Type*} [MetricSpace α]

/-- The union of a compact family of nonempty compact sets is compact. -/
theorem isCompact_biUnion_nc {β : Type*} [TopologicalSpace β] {B : Set β} (hB : IsCompact B)
    {γ : β → NonemptyCompacts α} (hγ : ContinuousOn γ B) :
    IsCompact (⋃ y ∈ B, (γ y : Set α)) := by
  have := NonemptyCompacts.isCompact_biUnion_coe_of_isCompact (hB.image_of_continuousOn hγ)
  rwa [biUnion_image] at this

/-- The union of a connected family of connected nonempty compact sets is connected (the
preprint cites Nadler, *Hyperspaces of Sets*, Lemmas 1.43 and 1.48). -/
theorem isConnected_biUnion_nc {β : Type*} [TopologicalSpace β] {B : Set β}
    (hB : IsConnected B) {γ : β → NonemptyCompacts α} (hγ : ContinuousOn γ B)
    (hc : ∀ y ∈ B, IsConnected (γ y : Set α)) :
    IsConnected (⋃ y ∈ B, (γ y : Set α)) := by
  obtain ⟨y, hy⟩ := hB.nonempty
  refine ⟨?_, ?_⟩
  · obtain ⟨x, hx⟩ := (γ y).nonempty
    exact ⟨x, mem_biUnion hy hx⟩
  · let _ := TopologicalSpace.vietoris α
    exact vietoris.isPreconnected_biUnion hB.2
      (NonemptyCompacts.continuous_coe.comp_continuousOn hγ) ⟨y, hy, (hc y hy).2⟩

/-- If every point of `T` lies in sets `γ u` for parameters `u` arbitrarily close to `t₀`,
then `T ⊆ γ t₀`. -/
theorem subset_of_chain {γ : ℝ → NonemptyCompacts α} {I : Set ℝ} (hγ : ContinuousOn γ I)
    {t₀ : ℝ} (ht₀ : t₀ ∈ I) {T : Set α}
    (h : ∀ η > 0, ∀ x ∈ T, ∃ u ∈ I, |u - t₀| < η ∧ x ∈ (γ u : Set α)) :
    T ⊆ (γ t₀ : Set α) := by
  intro x hx
  rw [← (γ t₀).isCompact.isClosed.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨η, hη, hη'⟩ := Metric.continuousOn_iff.1 hγ t₀ ht₀ ε hε
  obtain ⟨u, hu, hut, hxu⟩ := h η hη x hx
  have hd : dist (γ u) (γ t₀) < ε := hη' u hu (by rwa [Real.dist_eq])
  rw [TopologicalSpace.NonemptyCompacts.dist_eq] at hd
  exact exists_dist_lt_of_hausdorffDist_lt hxu hd
    (hausdorffEDist_ne_top_of_nonempty_of_bounded (γ u).nonempty (γ t₀).nonempty
      (γ u).isCompact.isBounded (γ t₀).isCompact.isBounded)

/-- Sets at Hausdorff distance less than `ε` lie in each other's `ε`-thickenings. -/
theorem subset_thickening_of_dist_lt {K L : NonemptyCompacts α} {ε : ℝ} (h : dist K L < ε) :
    (K : Set α) ⊆ thickening ε (L : Set α) := by
  intro x hx
  rw [TopologicalSpace.NonemptyCompacts.dist_eq] at h
  rw [mem_thickening_iff]
  exact exists_dist_lt_of_hausdorffDist_lt hx h
    (hausdorffEDist_ne_top_of_nonempty_of_bounded K.nonempty L.nonempty
      K.isCompact.isBounded L.isCompact.isBounded)

/-- Sets lying in each other's `ε`-thickenings are at Hausdorff distance at most `ε`. -/
theorem dist_le_of_subset_thickening {K L : NonemptyCompacts α} {ε : ℝ} (hε : 0 ≤ ε)
    (h₁ : (K : Set α) ⊆ thickening ε (L : Set α)) (h₂ : (L : Set α) ⊆ thickening ε (K : Set α)) :
    dist K L ≤ ε := by
  rw [TopologicalSpace.NonemptyCompacts.dist_eq]
  refine hausdorffDist_le_of_mem_dist hε (fun x hx => ?_) (fun x hx => ?_)
  · obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 (h₁ hx)
    exact ⟨y, hy, hxy.le⟩
  · obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 (h₂ hx)
    exact ⟨y, hy, hxy.le⟩

end Union

/-- Preimages of a convergent sequence under a continuous map on a compact space have a cluster
point which is a preimage of the limit. -/
theorem exists_mapClusterPt_of_tendsto {α β : Type*} [TopologicalSpace α] [CompactSpace α]
    [TopologicalSpace β] [T2Space β] {g : α → β} (hg : Continuous g) {L : ℕ → β} {L₀ : β}
    (hL : Tendsto L atTop (𝓝 L₀)) {p : ℕ → α} (hp : ∀ k, g (p k) = L k) :
    ∃ p₀, MapClusterPt p₀ atTop p ∧ g p₀ = L₀ := by
  obtain ⟨p₀, -, hp₀⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := p)
    (by simp only [principal_univ, le_top])
  refine ⟨p₀, hp₀, ?_⟩
  have h1 : MapClusterPt (g p₀) atTop L := by
    have := hp₀.continuousAt_comp hg.continuousAt
    have hgp : g ∘ p = L := funext hp
    rwa [hgp] at this
  have h2 : (𝓝 (g p₀) ⊓ 𝓝 L₀).NeBot := h1.neBot.mono (inf_le_inf_left _ hL)
  exact eq_of_nhds_neBot h2

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_003

-- Source: IllanesContinuum/Model.lean
section _Consolidated_004

/-!
# Illanes's continuum: the model

This file establishes the basic properties of the explicit model `X` of `Defs.lean` used for
the continuum of A. Illanes, *A continuum whose hyperspace of subcontinua is not its continuous
image*, Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022. The published version was not read;
the argument follows the author's 2005 preprint of the same title (numbering as in the preprint).
The preprint works with any sequence of "packman" continua with its properties (a)–(e); the
explicit model and all the proofs in this file are our own elementary verifications for that
model, and nothing here is claimed as new.

* The triangle wave `tri`, the heights `hgt` and the peaks `z`: elementary facts.
* `X` is a closed, bounded, hence compact subset of `E`; it is a metric continuum
  (`isMetricContinuum`): the circle `S` is connected, and each ray `R_n` is connected with
  every tail of `R_n` accumulating on all of `S` (`SX_subset_closure_tail`), so `X` is a union
  of connected sets `R_n ∪ S` sharing `S`.
* The rays are pairwise disjoint, open in `X`, miss `S`, and the closure of `R_n` adds only
  points of `S` (`closure_RX_subset`); each ray is parametrized injectively by `[0, ∞)`, with a
  continuous inverse `sOf n` read off from the height.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- The triangle wave is continuous. -/
theorem continuous_tri : Continuous tri :=
  continuous_const.mul (continuous_norm.comp
    ((AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_id.div_const 2)))

/-- The triangle wave is nonnegative. -/
theorem tri_nonneg (s : ℝ) : 0 ≤ tri s := by
  unfold tri; positivity

/-- The triangle wave is at most one. -/
theorem tri_le_one (s : ℝ) : tri s ≤ 1 := by
  unfold tri
  have := AddCircle.norm_le_half_period (1 : ℝ) (x := ((s / 2 : ℝ) : Circ)) one_ne_zero
  simp only [abs_one, one_div] at this; linarith

theorem tri_even (k : ℤ) {y : ℝ} (h₀ : 0 ≤ y) (h₁ : y ≤ 1) : tri (2 * k + y) = y := by
  unfold tri
  have : ((((2 * k + y) / 2 : ℝ)) : Circ) = ((y / 2 : ℝ) : Circ) := by
    rw [show (2 * (k : ℝ) + y) / 2 = y / 2 + (k : ℝ) by ring]
    simp only [AddSubgroup.intCast_mem_zmultiples_one, QuotientAddGroup.mk_add_of_mem]
  rw [this, (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by
    rw [abs_of_nonneg (by linarith)]; norm_num; linarith), abs_of_nonneg (by linarith)]
  ring

theorem tri_odd (k : ℤ) {y : ℝ} (h₀ : 0 ≤ y) (h₁ : y ≤ 1) :
    tri (2 * k + 1 + y) = 1 - y := by
  unfold tri
  have : ((((2 * k + 1 + y) / 2 : ℝ)) : Circ) = (((y - 1) / 2 : ℝ) : Circ) := by
    rw [show (2 * (k : ℝ) + 1 + y) / 2 = (y - 1) / 2 + ((k + 1 : ℤ) : ℝ) by
      push_cast; ring]
    simp
  rw [this, (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by
    rw [abs_of_nonpos (by linarith)]; norm_num; linarith), abs_of_nonpos (by linarith)]
  ring

/-- The heights of the rays are positive. -/
theorem hgt_pos (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : 0 < hgt n s := by
  unfold hgt; positivity

/-- The height of every ray at parameter `s` is at most `1/(1+s)`. -/
theorem hgt_le (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : hgt n s ≤ 1 / (1 + s) := by
  unfold hgt
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- The height decreases along each ray. -/
theorem hgt_antitoneOn (n : ℕ) : AntitoneOn (hgt n) (Ici 0) := by
  intro a ha b hb hab
  simp only [mem_Ici] at ha hb
  unfold hgt
  apply one_div_le_one_div_of_le (by positivity)
  have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

/-- The peaks are pairwise distinct. -/
theorem z_injective : Function.Injective z := by
  intro m n h
  unfold z at h
  have hm : (1 / ((m : ℝ) + 2)) ∈ Ico (0 : ℝ) (0 + 1) := by
    constructor
    · positivity
    · rw [div_lt_iff₀ (by positivity)]; linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  have hn : (1 / ((n : ℝ) + 2)) ∈ Ico (0 : ℝ) (0 + 1) := by
    constructor
    · positivity
    · rw [div_lt_iff₀ (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico hm hn).1 h
  rw [div_eq_div_iff (by positivity) (by positivity)] at this
  exact_mod_cast (by linarith : (m : ℝ) = n)

/-- No peak is the point `0` of the circle. -/
theorem z_ne_zero (n : ℕ) : z n ≠ 0 := by
  intro h
  unfold z at h
  have hn : (1 / ((n : ℝ) + 2)) ∈ Ico (0 : ℝ) (0 + 1) := by
    constructor
    · positivity
    · rw [div_lt_iff₀ (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have h0 : (0 : ℝ) ∈ Ico (0 : ℝ) (0 + 1) := by norm_num
  rw [← AddCircle.coe_zero] at h
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico hn h0).1 h
  have : 0 < 1 / ((n : ℝ) + 2) := by positivity
  linarith

/-- The peaks converge to `0`. -/
theorem tendsto_z : Tendsto z atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => (1 / ((n : ℝ) + 2))) atTop (𝓝 0) := by
    have := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
    have h2 : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1 + 1)) atTop (𝓝 0) :=
      this.comp (tendsto_add_atTop_nat 1) |>.congr (fun n => by simp)
    exact h2.congr (fun n => by ring_nf)
  have := ((AddCircle.continuous_mk' (1 : ℝ)).tendsto 0).comp h
  exact this


/-! ### The space -/

/-- The parametrization of the `n`-th ray, clamped to `s ≥ 0`, as a map into `E`. -/
theorem continuous_P_max (n : ℕ) : Continuous fun s : ℝ => P n (max s 0) := by
  have hh : Continuous fun s : ℝ => hgt n (max s 0) := by
    unfold hgt
    refine continuous_const.div (continuous_const.mul
      (continuous_const.add (continuous_id.max continuous_const))) fun s => ?_
    have : 0 ≤ max s 0 := le_max_right _ _
    positivity
  refine (continuous_const.add ((AddCircle.continuous_mk' (1 : ℝ)).comp
    (continuous_tri.comp (continuous_id.max continuous_const)))).prodMk
    (hh.prodMk (hh.div_const _))

/-- A point of `X` lies on the circle or on a ray. -/
theorem X_cases (x : X) : (∃ θ, x.val = σE θ) ∨ ∃ n s, 0 ≤ s ∧ x.val = P n s := by
  rcases x.property with ⟨θ, h⟩ | h
  · exact Or.inl ⟨θ, h.symm⟩
  · obtain ⟨n, s, hs, h⟩ := mem_iUnion.1 h
    exact Or.inr ⟨n, s, hs, h.symm⟩

/-- For `s ≥ 0`, `PX n s` is the point `P n s` of `E`. -/
theorem PX_val (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : (PX n s).val = P n s := by
  simp only [PX, max_eq_left hs]

/-- Membership in the `n`-th ray, in terms of the parametrization in `E`. -/
theorem mem_RX_iff {n : ℕ} {x : X} : x ∈ RX n ↔ ∃ s, 0 ≤ s ∧ x.val = P n s := by
  constructor
  · rintro ⟨s, hs, rfl⟩
    exact ⟨s, hs, PX_val n hs⟩
  · rintro ⟨s, hs, h⟩
    exact ⟨s, hs, Subtype.ext ((PX_val n hs).trans h.symm)⟩

/-- Every point of `XSet` has nonnegative height, and third coordinate at most its height. -/
theorem XSet_subset : XSet ⊆ {q : E | 0 ≤ q.2.1 ∧ |q.2.2| ≤ q.2.1} := by
  rintro q (⟨θ, rfl⟩ | hq)
  · simp only [σE, mem_ofPred_eq, Std.le_refl, abs_zero, and_self]
  · obtain ⟨n, s, hs, rfl⟩ := mem_iUnion.1 hq
    have h := hgt_pos n (s := s) hs
    simp only [P, mem_ofPred_eq]
    refine ⟨h.le, ?_⟩
    rw [abs_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
    nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- `X` is closed in `E`: near a point of positive height only finitely many
rays, each along a compact piece, come close; a limit of points of height tending to zero
lies on the circle. -/
theorem isClosed_XSet : IsClosed XSet := by
  refine isClosed_of_closure_subset fun p hp => ?_
  have hcl : IsClosed {q : E | 0 ≤ q.2.1 ∧ |q.2.2| ≤ q.2.1} :=
    (isClosed_le continuous_const (continuous_fst.comp continuous_snd)).inter
      (isClosed_le (continuous_abs.comp (continuous_snd.comp continuous_snd))
        (continuous_fst.comp continuous_snd))
  obtain ⟨h0, h1⟩ := closure_minimal XSet_subset hcl hp
  rcases h0.eq_or_lt with h | h
  · refine Or.inl ⟨p.1, ?_⟩
    have h2 : p.2.2 = 0 := abs_nonpos_iff.1 (h ▸ h1)
    ext <;> simp [σE, h2, ← h]
  · set c := p.2.1 / 2 with hc
    have hc0 : 0 < c := by positivity
    let F : Set E := ⋃ n ∈ Finset.range ⌈1 / c⌉₊, (fun s : ℝ => P n (max s 0)) '' Icc 0 (1 / c)
    have hF : IsClosed F :=
      ((Finset.range _).isCompact_biUnion fun n _ =>
        isCompact_Icc.image (continuous_P_max n)).isClosed
    have hFX : F ⊆ XSet := by
      intro q hq
      obtain ⟨n, -, s, -, rfl⟩ := mem_iUnion₂.1 hq
      exact mem_union_right _ (mem_iUnion.2 ⟨n, max s 0, le_max_right _ _, rfl⟩)
    have hU : IsOpen {q : E | c < q.2.1} :=
      isOpen_lt continuous_const (continuous_fst.comp continuous_snd)
    have hpc : p ∈ closure ({q : E | c < q.2.1} ∩ XSet) :=
      hU.inter_closure ⟨by simp only [mem_ofPred_eq]; linarith, hp⟩
    refine hFX (closure_minimal ?_ hF hpc)
    rintro q ⟨hq, (⟨θ, rfl⟩ | hq')⟩
    · simp only [σE, mem_ofPred_eq] at hq; linarith
    · obtain ⟨n, s, hs, rfl⟩ := mem_iUnion.1 hq'
      have hs : 0 ≤ s := hs
      simp only [mem_ofPred_eq, P, hgt] at hq
      have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      have hlt : ((n : ℝ) + 1) * (1 + s) < 1 / c := by
        rw [lt_div_iff₀ hc0]
        rw [lt_div_iff₀ (by positivity)] at hq
        linarith
      refine mem_iUnion₂.2 ⟨n, Finset.mem_range.2 ?_, s, ⟨hs, ?_⟩, by simp only [max_eq_left hs]⟩
      · have : (n : ℝ) < ⌈1 / c⌉₊ := by
          have := Nat.le_ceil (1 / c)
          nlinarith
        exact_mod_cast this
      · nlinarith

/-- `X` is a compact subset of `E`. -/
theorem isCompact_XSet : IsCompact XSet :=
  (isCompact_univ.prod ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
    (isCompact_Icc (a := (-1 : ℝ)) (b := 1)))).of_isClosed_subset isClosed_XSet (by
    intro q hq
    obtain ⟨h0, h1⟩ := XSet_subset hq
    have h2 : q.2.1 ≤ 1 := by
      rcases hq with ⟨θ, rfl⟩ | hq
      · simp only [σE, zero_le_one]
      · obtain ⟨n, s, hs, rfl⟩ := mem_iUnion.1 hq
        have hs : 0 ≤ s := hs
        exact (hgt_le n hs).trans (by
          rw [div_le_one (by linarith)]; linarith)
    refine ⟨mem_univ _, ⟨h0, h2⟩, ?_, ?_⟩
    · linarith [neg_abs_le q.2.2]
    · linarith [le_abs_self q.2.2])

/-- `X` is compact. -/
instance : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XSet


/-- The embedding of the circle is continuous. -/
theorem continuous_σ : Continuous σ :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The angle is continuous on `X`. -/
theorem continuous_θX : Continuous θX := continuous_fst.comp continuous_subtypeVal

/-- The angle of the point of `S` at angle `θ` is `θ`. -/
@[simp] theorem θX_σ (θ : Circ) : θX (σ θ) = θ := rfl

/-- The distance between two points of `S` is their angular distance. -/
theorem dist_σ (a b : Circ) : dist (σ a) (σ b) = ‖a - b‖ := by
  simp only [σ, σE, Subtype.dist_eq, dist_eq_norm, Prod.mk_sub_mk, sub_self, Prod.norm_mk,
      norm_zero, norm_nonneg, sup_of_le_left]

/-- The distance from a point of the circle to any point is at least the angular distance. -/
theorem norm_sub_θX_le_dist (a : Circ) (x : X) : ‖a - θX x‖ ≤ dist (σ a) x := by
  rw [Subtype.dist_eq, Prod.dist_eq, ← dist_eq_norm]
  exact le_max_left _ _

/-- A point of `X` lies on the circle if and only if its last two coordinates vanish. -/
theorem mem_SX_iff (x : X) : x ∈ SX ↔ x.val.2 = 0 := by
  constructor
  · rintro ⟨θ, rfl⟩; rfl
  · intro h
    rcases X_cases x with ⟨θ, hθ⟩ | ⟨n, s, hs, hx⟩
    · exact ⟨θ, Subtype.ext hθ.symm⟩
    · have := congrArg (fun q : ℝ × ℝ => q.1) h
      simp only [hx, P, Prod.fst_zero] at this
      exact absurd this (hgt_pos n hs).ne'

/-- A point of the circle is determined by its angle. -/
theorem σ_θX {x : X} (hx : x ∈ SX) : σ (θX x) = x := by
  obtain ⟨θ, rfl⟩ := hx; rfl

/-- The circle is closed in `X`. -/
theorem isClosed_SX : IsClosed SX := by
  have : SX = {x : X | x.val.2 = 0} := Set.ext mem_SX_iff
  rw [this]
  exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

/-- The circle is compact. -/
theorem isCompact_SX : IsCompact SX := isCompact_range continuous_σ

/-- The circle, as a nonempty compact subset of `X`. -/
def Snc : NonemptyCompacts X := ⟨⟨SX, isCompact_SX⟩, ⟨σ 0, 0, rfl⟩⟩

/-- The underlying set of `Snc` is the circle. -/
@[simp] theorem coe_Snc : (Snc : Set X) = SX := rfl

/-! ### The rays -/

/-- The parametrization of each ray is continuous. -/
theorem continuous_PX (n : ℕ) : Continuous (PX n) := (continuous_P_max n).subtype_mk _

/-- The angle of the point of the `n`-th ray at parameter `s`. -/
theorem θX_PX (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : θX (PX n s) = z n + ((tri s : ℝ) : Circ) := by
  simp only [θX, PX_val n hs, P]

/-- The distance from a point of a ray to a point of the circle. -/
theorem dist_PX_σ (n : ℕ) {s : ℝ} (hs : 0 ≤ s) (θ : Circ) :
    dist (PX n s) (σ θ) = max ‖z n + ((tri s : ℝ) : Circ) - θ‖ (hgt n s) := by
  rw [Subtype.dist_eq, PX_val n hs, Prod.dist_eq, Prod.dist_eq, dist_eq_norm]
  have h := hgt_pos n hs
  have h2 : hgt n s / ((n : ℝ) + 1) ≤ hgt n s := by
    rw [div_le_iff₀ (by positivity)]; nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  simp only [P, σ, σE, Real.dist_eq, sub_zero]
  rw [abs_of_pos h, abs_of_pos (by positivity), max_eq_left h2]

/-- The height of a point of a ray is at most its distance to any point of the circle. -/
theorem hgt_le_dist (n : ℕ) {s : ℝ} (hs : 0 ≤ s) {y : X} (hy : y ∈ SX) :
    hgt n s ≤ dist (PX n s) y := by
  obtain ⟨θ, rfl⟩ := hy
  rw [dist_PX_σ n hs]
  exact le_max_right _ _

/-- The parameter of a point of the `n`-th ray (read off from its height). -/
def sOf (n : ℕ) (x : X) : ℝ := 1 / (((n : ℝ) + 1) * x.val.2.1) - 1

/-- `sOf n` recovers the parameter of a point of the `n`-th ray. -/
theorem sOf_PX (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : sOf n (PX n s) = s := by
  simp only [sOf, PX_val n hs, P, hgt]
  have : (0 : ℝ) < ((n : ℝ) + 1) := by positivity
  have : (0 : ℝ) < 1 + s := by linarith
  field_simp
  ring

/-- Each ray is injectively parametrized by `[0, ∞)`. -/
theorem PX_injOn (n : ℕ) : InjOn (PX n) (Ici 0) := by
  intro a ha b hb h
  rw [← sOf_PX n ha, ← sOf_PX n hb, h]

/-- The parameter is continuous on the `n`-th ray. -/
theorem continuousOn_sOf (n : ℕ) : ContinuousOn (sOf n) (RX n) := by
  refine (continuousOn_const.div (continuous_const.mul
    ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal)).continuousOn
    ?_).sub continuousOn_const
  rintro x ⟨s, hs, rfl⟩
  change ((n : ℝ) + 1) * (PX n s).val.2.1 ≠ 0
  rw [PX_val n hs]
  exact mul_ne_zero (by positivity) (hgt_pos n hs).ne'

/-- The parameter of a point of the `n`-th ray is nonnegative. -/
theorem sOf_nonneg (n : ℕ) {x : X} (hx : x ∈ RX n) : 0 ≤ sOf n x := by
  obtain ⟨s, hs, rfl⟩ := hx
  rw [sOf_PX n hs]; exact hs

/-- Every point of the `n`-th ray is the point at its parameter. -/
theorem PX_sOf (n : ℕ) {x : X} (hx : x ∈ RX n) : PX n (sOf n x) = x := by
  obtain ⟨s, hs, rfl⟩ := hx
  rw [sOf_PX n hs]

/-- Distinct ray indices give slopes `1/(m+1)`, `1/(n+1)` at distance more than
`1/(2(n+1)(n+2))`. -/
theorem slope_sep {m n : ℕ} (h : m ≠ n) :
    1 / (2 * ((n : ℝ) + 1) * ((n : ℝ) + 2)) < |1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)| := by
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  rw [div_sub_div _ _ (by positivity) (by positivity), abs_div,
    abs_of_pos (by positivity : (0 : ℝ) < ((m : ℝ) + 1) * ((n : ℝ) + 1)),
    div_lt_div_iff₀ (by positivity) (by positivity)]
  rcases lt_or_gt_of_ne h with h | h
  · have h' : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
    rw [abs_of_pos (by linarith)]
    have h1 : (1 : ℝ) ≤ 1 * ((n : ℝ) + 1) - ((m : ℝ) + 1) * 1 := by linarith
    have h2 : (0 : ℝ) ≤ 2 * ((n : ℝ) + 1) * ((n : ℝ) + 2) := by positivity
    nlinarith [mul_le_mul_of_nonneg_right h1 h2, mul_nonneg hm0 hn0]
  · have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
    rw [abs_of_neg (by linarith)]
    nlinarith [mul_nonneg hm0 hn0, mul_nonneg (sub_nonneg.2 h') hn0]

/-- The `n`-th ray, described by an open condition. -/
theorem RX_eq (n : ℕ) : RX n = {x : X | |x.val.2.2 - x.val.2.1 / ((n : ℝ) + 1)| <
    x.val.2.1 * (1 / (2 * ((n : ℝ) + 1) * ((n : ℝ) + 2)))} := by
  ext x
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨s, hs, rfl⟩
    simp only [PX_val n hs, P, sub_self, abs_zero]
    have := hgt_pos n hs
    positivity
  · intro hx
    rcases X_cases x with ⟨θ, hθ⟩ | ⟨m, s, hs, hx'⟩
    · simp only [hθ, σE, zero_div, sub_self, abs_zero, one_div, mul_inv_rev, zero_mul,
        lt_self_iff_false] at hx
    · rcases eq_or_ne m n with rfl | hmn
      · exact mem_RX_iff.2 ⟨s, hs, hx'⟩
      · exfalso
        simp only [hx', P] at hx
        have hh := hgt_pos m hs
        have := slope_sep hmn
        rw [show hgt m s / ((m : ℝ) + 1) - hgt m s / ((n : ℝ) + 1) =
          hgt m s * (1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)) by ring, abs_mul,
          abs_of_pos hh] at hx
        have := lt_of_mul_lt_mul_left hx hh.le
        linarith

/-- Each ray is open in `X`. -/
theorem isOpen_RX (n : ℕ) : IsOpen (RX n) := by
  rw [RX_eq]
  have h1 : Continuous fun x : X => x.val.2.1 :=
    (continuous_fst.comp continuous_snd).comp continuous_subtypeVal
  have h2 : Continuous fun x : X => x.val.2.2 :=
    (continuous_snd.comp continuous_snd).comp continuous_subtypeVal
  exact isOpen_lt ((h2.sub (h1.div_const _)).abs) (h1.mul continuous_const)

/-- The rays miss the circle. -/
theorem disjoint_RX_SX (n : ℕ) : Disjoint (RX n) SX := by
  rw [Set.disjoint_left]
  rintro x ⟨s, hs, rfl⟩ hx
  have := congrArg Prod.fst ((mem_SX_iff _).1 hx)
  simp only [PX_val n hs, P, Prod.fst_zero] at this
  exact (hgt_pos n hs).ne' this

/-- Distinct rays are disjoint. -/
theorem disjoint_RX {m n : ℕ} (h : m ≠ n) : Disjoint (RX m) (RX n) := by
  rw [Set.disjoint_left]
  intro x hm hn
  rw [RX_eq] at hn
  obtain ⟨s, hs, rfl⟩ := hm
  simp only [mem_ofPred_eq, PX_val m hs, P] at hn
  have hh := hgt_pos m hs
  have := slope_sep h
  rw [show hgt m s / ((m : ℝ) + 1) - hgt m s / ((n : ℝ) + 1) =
    hgt m s * (1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)) by ring, abs_mul,
    abs_of_pos hh] at hn
  have := lt_of_mul_lt_mul_left hn hh.le
  linarith

/-- Every point of `X` lies on the circle or on a ray. -/
theorem mem_SX_or_RX (x : X) : x ∈ SX ∨ ∃ n, x ∈ RX n := by
  rcases X_cases x with ⟨θ, hθ⟩ | ⟨n, s, hs, hx⟩
  · exact Or.inl ⟨θ, Subtype.ext hθ.symm⟩
  · exact Or.inr ⟨n, mem_RX_iff.2 ⟨s, hs, hx⟩⟩

/-- The closure of a ray adds only points of the circle. -/
theorem closure_RX_subset (n : ℕ) : closure (RX n) ⊆ RX n ∪ SX := by
  intro x hx
  have h0 : 0 ≤ x.val.2.1 := (XSet_subset x.property).1
  rcases h0.eq_or_lt with h | h
  · right
    have h1 := (XSet_subset x.property).2
    rw [← h] at h1
    rw [mem_SX_iff]
    exact Prod.ext h.symm (abs_nonpos_iff.1 h1)
  · left
    set c := x.val.2.1 / 2 with hc
    have hc0 : 0 < c := by positivity
    have hU : IsOpen {y : X | c < y.val.2.1} :=
      isOpen_lt continuous_const
        ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal)
    have hxc : x ∈ closure ({y : X | c < y.val.2.1} ∩ RX n) :=
      hU.inter_closure ⟨by simp only [mem_ofPred_eq]; linarith, hx⟩
    have hK : IsClosed (PX n '' Icc 0 (1 / c)) :=
      (isCompact_Icc.image (continuous_PX n)).isClosed
    have hsub : {y : X | c < y.val.2.1} ∩ RX n ⊆ PX n '' Icc 0 (1 / c) := by
      rintro y ⟨hy, s, hs, rfl⟩
      have hs : 0 ≤ s := hs
      simp only [mem_ofPred_eq, PX_val n hs, P, hgt] at hy
      refine ⟨s, ⟨hs, ?_⟩, rfl⟩
      have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      rw [lt_div_iff₀ (by positivity)] at hy
      rw [le_div_iff₀ hc0]
      nlinarith
    obtain ⟨s, hs, rfl⟩ := closure_minimal hsub hK hxc
    exact ⟨s, hs.1, rfl⟩

/-- Every tail of a ray accumulates on the whole circle. -/
theorem SX_subset_closure_tail (n : ℕ) (s₀ : ℝ) : SX ⊆ closure (PX n '' Ici s₀) := by
  rintro _ ⟨θ, rfl⟩
  obtain ⟨x, hx⟩ := QuotientAddGroup.mk_surjective (θ - z n)
  set y := Int.fract x
  have hy0 : 0 ≤ y := Int.fract_nonneg x
  have hy1 : y ≤ 1 := (Int.fract_lt_one x).le
  have hθ : z n + ((y : ℝ) : Circ) = θ := by
    simp only [y, AddCircle.coe_fract]
    change z n + ((x : ℝ) : Circ) = θ
    rw [show ((x : ℝ) : Circ) = θ - z n from hx]
    abel
  rw [Metric.mem_closure_iff]
  intro ε hε
  set k : ℕ := ⌈max s₀ (1 / ε)⌉₊
  have hk : max s₀ (1 / ε) ≤ k := Nat.le_ceil _
  have hk1 : s₀ ≤ k := (le_max_left _ _).trans hk
  have hk2 : 1 / ε ≤ k := (le_max_right _ _).trans hk
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hs : 0 ≤ 2 * ((k : ℤ) : ℝ) + y := by push_cast; linarith
  refine ⟨PX n (2 * ((k : ℤ) : ℝ) + y), ⟨_, by rw [mem_Ici]; push_cast; linarith, rfl⟩, ?_⟩
  rw [dist_comm, dist_PX_σ n hs, tri_even k hy0 hy1, hθ, sub_self, norm_zero,
    max_eq_right (hgt_pos n hs).le]
  refine (hgt_le n hs).trans_lt ?_
  rw [div_lt_iff₀ (by linarith)]
  rw [div_le_iff₀ hε] at hk2
  push_cast
  nlinarith


/-! ### `X` is a metric continuum -/

/-- The circle is connected. -/
theorem isConnected_SX : IsConnected SX := by
  have : SX = range (σ ∘ ((↑) : ℝ → Circ)) := by
    rw [Set.range_comp, QuotientAddGroup.mk_surjective.range_eq, image_univ]; rfl
  rw [this]
  exact isConnected_range (continuous_σ.comp (AddCircle.continuous_mk' (1 : ℝ)))

/-- Each ray together with the circle is connected. -/
theorem isConnected_RX_union_SX (n : ℕ) : IsConnected (RX n ∪ SX) := by
  have hR : IsConnected (RX n) := isConnected_Ici.image _ (continuous_PX n).continuousOn
  exact hR.subset_closure subset_union_left
    (union_subset subset_closure (SX_subset_closure_tail n 0))

/-- `X` is a metric continuum. -/
theorem isMetricContinuum : IsMetricContinuum X := by
  refine ⟨⟨?_, inferInstance, ?_, inferInstance⟩, inferInstance⟩
  · refine nontrivial_of_ne (σ 0) (σ ((1 / 2 : ℝ) : Circ)) fun h => ?_
    have := congrArg (fun x => ‖θX x‖) h
    simp only [θX_σ, norm_zero] at this
    rw [(AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by norm_num)] at this
    norm_num at this
  · rw [connectedSpace_iff_univ]
    have : (univ : Set X) = ⋃ n, (RX n ∪ SX) := by
      refine (eq_univ_of_forall fun x => ?_).symm
      rcases mem_SX_or_RX x with h | ⟨n, h⟩
      · exact mem_iUnion.2 ⟨0, Or.inr h⟩
      · exact mem_iUnion.2 ⟨n, Or.inl h⟩
    rw [this]
    refine ⟨⟨σ 0, mem_iUnion.2 ⟨0, Or.inr ⟨0, rfl⟩⟩⟩, isPreconnected_iUnion
      ⟨σ 0, mem_iInter.2 fun n => Or.inr ⟨0, rfl⟩⟩ fun n => (isConnected_RX_union_SX n).2⟩

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_004

-- Source: IllanesContinuum/Packman.lean
section _Consolidated_005

/-!
# Illanes's continuum: Properties (e)–(h) of the preprint

This file proves the properties of the continuum `X` (defined in `Defs`) that the argument of
A. Illanes, *A continuum whose hyperspace of subcontinua is not its continuous image*, Proc. Amer.
Math. Soc. 135 (2007), no. 12, 4019–4022, requires of its packman continua. The published version
was not read; the argument follows the author's preprint of the same title (dated 7 April 2005),
whose numbering of properties we use. Nothing here is claimed as new.

* `terminal`, Property (h): a closed connected set meeting the circle `S` and not contained in it
  contains `S`. As in the preprint, an initial segment of a ray would otherwise be relatively
  clopen in the set.
* `local_arc_ray`, `local_arc_circle`: nearby points are joined by small connected sets (arcs of
  a ray, or the short arc of `S`).
* `approx`, Property (g): an arc `z n + [y₁, y₂]` of `S` is a Hausdorff limit of arcs of the
  `n`-th ray, here explicitly the images of `[2k + y₁, 2k + y₂]`.
* `lift`, Property (e): paths `t ↦ c₀ ± t` of `S` staying away from the peak `z N` lift to the
  `N`-th ray from any point close to their endpoint, along the monotone branch of the triangle
  wave through that point. The explicit model and the explicit lift (with closeness bound
  independent of `N`) are our own.
* `oneSide`: a closed subset of `S` that is a limit of connected subsets of the `n`-th ray
  cannot contain points on both sides (in the chart at `z n`) of a point it misses. This
  one-sided form of Property (f), proved by the intermediate value theorem along the ray, is
  our own replacement for the preprint's description of such limits.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

namespace Packman

/-- The norm of `r` on the circle is at most the distance from `r` to any integer. -/
theorem norm_coe_le_abs_sub_int (r : ℝ) (m : ℤ) : ‖(r : Circ)‖ ≤ |r - m| := by
  rw [UnitAddCircle.norm_eq]; exact round_le r m

/-- A real number which is small on the circle and not too large is small. -/
theorem abs_lt_of_norm_coe_lt {r ε : ℝ} (h : ‖(r : Circ)‖ < ε) (hr : |r| < 1 - ε) : |r| < ε := by
  rw [UnitAddCircle.norm_eq] at h
  by_cases h0 : round r = 0
  · simpa only [h0, Int.cast_zero, sub_zero] using h
  · have h1 : (1 : ℝ) ≤ |((round r : ℤ) : ℝ)| := by
      exact_mod_cast Int.one_le_abs h0
    have := abs_sub_abs_le_abs_sub ((round r : ℤ) : ℝ) r
    rw [abs_sub_comm] at this
    linarith

/-- The angular distance between `u + a` and `u + b`. -/
theorem norm_add_sub_add (u : Circ) (a b : ℝ) :
    ‖u + (a : Circ) - (u + (b : Circ))‖ = ‖((a - b : ℝ) : Circ)‖ := by
  rw [add_sub_add_left_eq_sub, AddCircle.coe_sub]

/-- Uniform intervals are connected. -/
theorem isConnected_uIcc' {a b : ℝ} : IsConnected (uIcc a b) :=
  ⟨⟨a, left_mem_uIcc⟩, isPreconnected_uIcc⟩

/-- A point of the ray near a point `σ (u + y)` of the circle with `y` away from `0` and `1`:
the triangle wave at its parameter is close to `y`. -/
theorem abs_tri_sub_lt {n : ℕ} {s y ε : ℝ} (hs : 0 ≤ s) (hy₀ : ε < y) (hy₁ : y < 1 - ε)
    (h : dist (PX n s) (σ (z n + (y : Circ))) < ε) : |tri s - y| < ε ∧ hgt n s < ε := by
  rw [dist_PX_σ n hs, max_lt_iff, norm_add_sub_add] at h
  refine ⟨abs_lt_of_norm_coe_lt h.1 ?_, h.2⟩
  have h0 := tri_nonneg s
  have h1 := tri_le_one s
  rw [abs_lt]; constructor <;> linarith

/-- The monotone branch of the triangle wave through a parameter `s₀ ≥ 0`: an affine map
`u ↦ c + ε' u` (`ε' = ±1`) inverting `tri` on `[0, 1]`, sending `tri s₀` to `s₀`, with values
at least `max 0 (s₀ - 1)`. -/
theorem exists_branch {s₀ : ℝ} (hs₀ : 0 ≤ s₀) :
    ∃ c ε' : ℝ, (ε' = 1 ∨ ε' = -1) ∧ c + ε' * tri s₀ = s₀ ∧
      ∀ u ∈ Icc (0 : ℝ) 1, tri (c + ε' * u) = u ∧ 0 ≤ c + ε' * u ∧ s₀ - 1 ≤ c + ε' * u := by
  set j := ⌊s₀⌋
  have hj0 : 0 ≤ j := Int.floor_nonneg.2 hs₀
  have hf0 := Int.fract_nonneg s₀
  have hf1 := Int.fract_lt_one s₀
  have hs : s₀ = j + Int.fract s₀ := (Int.floor_add_fract s₀).symm
  rcases Int.even_or_odd' j with ⟨k, hk | hk⟩
  · have hk' : (j : ℝ) = 2 * (k : ℝ) := by rw [hk]; push_cast; ring
    have htri : tri s₀ = Int.fract s₀ := by
      have := tri_even k hf0 hf1.le
      rwa [← hk', ← hs] at this
    refine ⟨2 * k, 1, Or.inl rfl, by rw [htri]; linarith, fun u hu => ⟨?_, ?_, ?_⟩⟩
    · rw [one_mul]; exact tri_even k hu.1 hu.2
    · have : (0 : ℝ) ≤ j := by exact_mod_cast hj0
      linarith [hu.1]
    · linarith [hu.1]
  · have hk' : (j : ℝ) = 2 * (k : ℝ) + 1 := by rw [hk]; push_cast; ring
    have htri : tri s₀ = 1 - Int.fract s₀ := by
      have := tri_odd k hf0 hf1.le
      rwa [← hk', ← hs] at this
    refine ⟨2 * k + 2, -1, Or.inr rfl, by rw [htri]; linarith, fun u hu => ⟨?_, ?_, ?_⟩⟩
    · have := tri_odd k (y := 1 - u) (by linarith [hu.2]) (by linarith [hu.1])
      rw [show (2 * (k : ℝ) + 2 + -1 * u) = 2 * k + 1 + (1 - u) by ring, this]; ring
    · have : (0 : ℝ) ≤ j := by exact_mod_cast hj0
      linarith [hu.2]
    · linarith [hu.2]

/-- The height at a parameter not much smaller than `s₀` is at most twice the height at `s₀`. -/
theorem hgt_le_two_mul (n : ℕ) {s s₀ : ℝ} (hs₀ : 0 ≤ s₀) (hs : 0 ≤ s) (h : s₀ - 1 ≤ s) :
    hgt n s ≤ 2 * hgt n s₀ := by
  unfold hgt
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-- A path of the circle at angular distance at least `μ` from `z N`, written in the chart
`y ↦ z N + y`, stays in `[μ, 1 - μ]`. -/
theorem chart_bounds (N : ℕ) (c₀ : Circ) {e : ℝ} {a b : ℝ} (hab : a ≤ b)
    {μ : ℝ} (hμ : 0 < μ) (hz : ∀ t ∈ Icc a b, μ ≤ ‖c₀ + ((e * t : ℝ) : Circ) - z N‖) {y : ℝ}
    (hy0 : 0 ≤ y) (hy1 : y < 1) (hy : z N + (y : Circ) = c₀ + ((e * b : ℝ) : Circ)) :
    ∀ t ∈ Icc a b, μ ≤ y + e * (t - b) ∧ y + e * (t - b) ≤ 1 - μ := by
  set Y : ℝ → ℝ := fun t => y + e * (t - b)
  have hYc : Continuous Y := by fun_prop
  have hYn : ∀ t ∈ Icc a b, μ ≤ ‖((Y t : ℝ) : Circ)‖ := by
    intro t ht
    have : ((Y t : ℝ) : Circ) = c₀ + ((e * t : ℝ) : Circ) - z N := by
      have hy' : (y : Circ) = c₀ + ((e * b : ℝ) : Circ) - z N := eq_sub_of_add_eq' hy
      simp only [Y, mul_sub, AddCircle.coe_add, AddCircle.coe_sub, hy']; abel
    rw [this]; exact hz t ht
  have hb : b ∈ Icc a b := ⟨hab, le_rfl⟩
  have hYb : Y b = y := by simp only [sub_self, mul_zero, add_zero, Y]
  intro t ht
  have hsub : uIcc t b ⊆ Icc a b := uIcc_subset_Icc ht hb
  have hval : ∀ v : ℤ, (v : ℝ) ∈ uIcc (Y t) (Y b) → False := by
    intro v hv
    obtain ⟨t', ht', hYt'⟩ := intermediate_value_uIcc hYc.continuousOn hv
    have := hYn t' (hsub ht')
    rw [hYt', coe_intCast_eq_zero, norm_zero] at this
    linarith
  have hnt := hYn t ht
  constructor
  · by_contra h
    rcases le_or_gt 0 (Y t) with h0 | h0
    · have := norm_coe_le_abs_sub_int (Y t) 0
      rw [Int.cast_zero, sub_zero, abs_of_nonneg h0] at this
      exact h (by simp only [Y] at this hnt ⊢; linarith)
    · exact hval 0 (mem_uIcc.2 (Or.inl ⟨by simp; linarith, by simp [hYb, hy0]⟩))
  · by_contra h
    rcases le_or_gt (Y t) 1 with h1 | h1
    · have := norm_coe_le_abs_sub_int (Y t) 1
      rw [Int.cast_one, abs_of_nonpos (by linarith)] at this
      exact h (by simp only [Y] at this hnt ⊢; linarith)
    · exact hval 1 (mem_uIcc.2 (Or.inr ⟨by simp [hYb, hy1.le], by simp; linarith⟩))

/-- `c₀ + e t` in the chart at `z N`. -/
theorem chart_path {N : ℕ} {c₀ : Circ} {e b y : ℝ}
    (hy : z N + (y : Circ) = c₀ + ((e * b : ℝ) : Circ)) (t : ℝ) :
    c₀ + ((e * t : ℝ) : Circ) = z N + ((y + e * (t - b) : ℝ) : Circ) := by
  rw [mul_sub, AddCircle.coe_add, AddCircle.coe_sub, ← add_assoc, hy]; abel

end Packman

open Packman

/-- Property (h): the circle is a terminal subcontinuum of `X`. -/
theorem terminal {A : Set X} (hA : IsClosed A) (hAc : IsConnected A) (hAS : (A ∩ SX).Nonempty)
    (hAS' : ¬ A ⊆ SX) : SX ⊆ A := by
  obtain ⟨x, hxA, hxS⟩ := not_subset.1 hAS'
  obtain ⟨n, hxn⟩ := (mem_SX_or_RX x).resolve_left hxS
  set s₀ := sOf n x
  have hs₀ : 0 ≤ s₀ := sOf_nonneg n hxn
  have hxP : PX n s₀ = x := PX_sOf n hxn
  have key : ∀ s₁, s₀ ≤ s₁ → PX n s₁ ∈ A := by
    intro s₁ hs₁
    by_contra hnot
    have hlt : s₀ < s₁ := lt_of_le_of_ne hs₁ (by rintro rfl; exact hnot (hxP ▸ hxA))
    set U : Set X := RX n ∩ sOf n ⁻¹' Iio s₁
    set K : Set X := PX n '' Icc 0 s₁
    have hUo : IsOpen U := (continuousOn_sOf n).isOpen_inter_preimage (isOpen_RX n) isOpen_Iio
    have hKc : IsClosed K := (isCompact_Icc.image (continuous_PX n)).isClosed
    have hUK : U ⊆ K := by
      rintro u ⟨hu, hu'⟩
      exact ⟨sOf n u, ⟨sOf_nonneg n hu, le_of_lt hu'⟩, PX_sOf n hu⟩
    have hsub : A ⊆ U ∪ Kᶜ := by
      intro a ha
      by_cases haK : a ∈ K
      · left
        obtain ⟨t, ⟨ht0, ht1⟩, rfl⟩ := haK
        have hts : t ≠ s₁ := by rintro rfl; exact hnot ha
        refine ⟨⟨t, ht0, rfl⟩, ?_⟩
        change sOf n (PX n t) < s₁
        rw [sOf_PX n ht0]; exact lt_of_le_of_ne ht1 hts
      · right; exact haK
    obtain ⟨y, hyA, hyS⟩ := hAS
    have hyK : y ∉ K := by
      rintro ⟨t, ⟨ht0, _⟩, rfl⟩
      exact Set.disjoint_left.1 (disjoint_RX_SX n) ⟨t, ht0, rfl⟩ hyS
    obtain ⟨w, _, hwU, hwK⟩ := hAc.isPreconnected U Kᶜ hUo hKc.isOpen_compl hsub
      ⟨x, hxA, hxn, by change sOf n x < s₁; exact hlt⟩ ⟨y, hyA, hyK⟩
    exact hwK (hUK hwU)
  have : PX n '' Ici s₀ ⊆ A := by
    rintro _ ⟨s, hs, rfl⟩; exact key s hs
  exact (SX_subset_closure_tail n s₀).trans (hA.closure_subset_iff.2 this)

/-- Small connected sets join a point of a ray to nearby points. -/
theorem local_arc_ray {x : X} (hx : x ∉ SX) {δ : ℝ} (hδ : 0 < δ) :
    ∃ δ' > 0, ∀ y : X, dist x y < δ' →
      ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ x ∈ B ∧ y ∈ B ∧ B ⊆ ball x δ := by
  obtain ⟨n, hxn⟩ := (mem_SX_or_RX x).resolve_left hx
  set s := sOf n x
  obtain ⟨η, hη, hP⟩ := Metric.continuous_iff.1 (continuous_PX n) s δ hδ
  have hca : ContinuousAt (sOf n) x :=
    (continuousOn_sOf n).continuousAt ((isOpen_RX n).mem_nhds hxn)
  obtain ⟨δ₁, hδ₁, hs⟩ := Metric.continuousAt_iff.1 hca η hη
  obtain ⟨δ₂, hδ₂, hball⟩ := Metric.isOpen_iff.1 (isOpen_RX n) x hxn
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y hy => ?_⟩
  rw [dist_comm] at hy
  have hyn : y ∈ RX n := hball (lt_of_lt_of_le hy (min_le_right _ _))
  have hys : dist (sOf n y) s < η := hs (lt_of_lt_of_le hy (min_le_left _ _))
  refine ⟨PX n '' uIcc s (sOf n y), isCompact_uIcc.image (continuous_PX n),
    (isConnected_uIcc' (a := s) (b := sOf n y)).image _ (continuous_PX n).continuousOn,
    ⟨s, left_mem_uIcc, PX_sOf n hxn⟩, ⟨sOf n y, right_mem_uIcc, PX_sOf n hyn⟩, ?_⟩
  rintro _ ⟨t, ht, rfl⟩
  rw [mem_ball, ← PX_sOf n hxn]
  apply hP
  rw [Real.dist_eq] at hys ⊢
  exact lt_of_le_of_lt (abs_sub_left_of_mem_uIcc ht) hys

/-- Two points of the circle are joined by an arc of the circle of diameter their distance. -/
theorem local_arc_circle {x y : X} (hx : x ∈ SX) (hy : y ∈ SX) :
    ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ x ∈ B ∧ y ∈ B ∧ B ⊆ closedBall x (dist x y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  obtain ⟨d, hd, had⟩ := exists_short_lift a b
  set f : ℝ → X := fun s => σ (a + ((s * d : ℝ) : Circ))
  have hf : Continuous f :=
    continuous_σ.comp (continuous_const.add
      ((AddCircle.continuous_mk' 1).comp (continuous_id.mul continuous_const)))
  refine ⟨f '' Icc 0 1, isCompact_Icc.image hf, (isConnected_Icc zero_le_one).image _
    hf.continuousOn, ⟨0, ⟨le_refl _, zero_le_one⟩, by simp [f]⟩,
    ⟨1, ⟨zero_le_one, le_refl _⟩, by simp only [one_mul, had, f]⟩, ?_⟩
  rintro _ ⟨s, ⟨hs0, hs1⟩, rfl⟩
  rw [mem_closedBall, dist_σ, dist_σ, add_sub_cancel_left, norm_sub_rev, ← hd]
  refine (norm_coe_le_abs _).trans ?_
  rw [abs_mul, abs_of_nonneg hs0]
  exact mul_le_of_le_one_left (abs_nonneg _) hs1

/-- Property (g): an arc of `S` not containing `z n` in its interior (angles `z n + [y₁, y₂]`)
is a limit of subcontinua of the `n`-th ray. -/
theorem approx (n : ℕ) {y₁ y₂ : ℝ} (h₀ : 0 ≤ y₁) (h₁₂ : y₁ ≤ y₂) (h₂ : y₂ ≤ 1) {ε : ℝ}
    (hε : 0 < ε) :
    ∃ L : Set X, IsCompact L ∧ IsConnected L ∧ L ⊆ RX n ∧
      L ⊆ thickening ε (arcX (z n) y₁ y₂) ∧ arcX (z n) y₁ y₂ ⊆ thickening ε L := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
  have key : ∀ y ∈ Icc y₁ y₂, dist (PX n (2 * k + y)) (σ (z n + (y : Circ))) < ε := by
    intro y ⟨hy₁, hy₂⟩
    have hy0 : 0 ≤ y := h₀.trans hy₁
    have hs : (0 : ℝ) ≤ 2 * k + y := by positivity
    have htri : tri (2 * k + y) = y := by
      have := tri_even (k : ℤ) hy0 (hy₂.trans h₂)
      simpa only [Int.cast_natCast] using this
    rw [dist_PX_σ n hs, htri, sub_self, norm_zero, max_eq_right (hgt_pos n hs).le]
    refine lt_of_le_of_lt (hgt_le n hs) ?_
    rw [div_lt_iff₀ (by positivity)]
    rw [div_lt_iff₀ hε] at hk
    nlinarith
  refine ⟨PX n '' Icc (2 * k + y₁) (2 * k + y₂),
    isCompact_Icc.image (continuous_PX n),
    (isConnected_Icc (by linarith)).image _ (continuous_PX n).continuousOn, ?_, ?_, ?_⟩
  · rintro _ ⟨t, ⟨ht, _⟩, rfl⟩; have := (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
    exact ⟨t, mem_Ici.2 (by linarith), rfl⟩
  · rintro _ ⟨t, ⟨ht₁, ht₂⟩, rfl⟩
    rw [mem_thickening_iff]
    refine ⟨σ (z n + ((t - 2 * k : ℝ) : Circ)), ⟨_, ⟨t - 2 * k, ⟨by linarith, by linarith⟩, rfl⟩,
      rfl⟩, ?_⟩
    have := key (t - 2 * k) ⟨by linarith, by linarith⟩
    simpa only [QuotientAddGroup.mk_sub, gt_iff_lt, add_sub_cancel] using this
  · rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    rw [mem_thickening_iff]
    exact ⟨_, ⟨2 * k + y, ⟨by linarith [hy.1], by linarith [hy.2]⟩, rfl⟩,
      by rw [dist_comm]; exact key y hy⟩

/-- Property (e), path lifting, for the paths `t ↦ c₀ + e t` of the circle (applied with
`e = ±1`) staying at angular distance at least `μ` from the peak `z N`: a point of the `N`-th ray
close enough to the endpoint (closer than `min (μ/2) (δ/2)`, independently of `N`) is the
endpoint of a lift along the ray which stays within `δ` of the path. -/
theorem lift (N : ℕ) (c₀ : Circ) {e : ℝ} {a b : ℝ} (hab : a ≤ b)
    {μ : ℝ} (hμ : 0 < μ) (hz : ∀ t ∈ Icc a b, μ ≤ ‖c₀ + ((e * t : ℝ) : Circ) - z N‖)
    {δ : ℝ} {q : X} (hq : q ∈ RX N)
    (hqd : dist q (σ (c₀ + ((e * b : ℝ) : Circ))) < min (μ / 2) (δ / 2)) :
    ∃ ψ : ℝ → X, ContinuousOn ψ (Icc a b) ∧ ψ b = q ∧
      ∀ t ∈ Icc a b, ψ t ∈ RX N ∧ dist (ψ t) (σ (c₀ + ((e * t : ℝ) : Circ))) < δ := by
  obtain ⟨y, hy0, hy1, hy⟩ := exists_chart (z N) (c₀ + ((e * b : ℝ) : Circ))
  have hY := chart_bounds N c₀ hab hμ hz hy0 hy1 hy
  have hYb := hY b ⟨hab, le_rfl⟩
  simp only [sub_self, mul_zero, add_zero] at hYb
  set s₀ := sOf N q
  have hs₀ : 0 ≤ s₀ := sOf_nonneg N hq
  have hq' : PX N s₀ = q := PX_sOf N hq
  set m := min (μ / 2) (δ / 2)
  have hmμ : m ≤ μ / 2 := min_le_left _ _
  have hmδ : m ≤ δ / 2 := min_le_right _ _
  rw [← hq', dist_PX_σ N hs₀, ← hy, norm_add_sub_add, max_lt_iff] at hqd
  have h0 := tri_nonneg s₀
  have h1 := tri_le_one s₀
  have habs : |tri s₀ - y| < m := abs_lt_of_norm_coe_lt hqd.1 (by
    rw [abs_lt]; constructor <;> linarith)
  have habs' := abs_lt.1 habs
  obtain ⟨c, ε', -, hcb, hbr⟩ := exists_branch hs₀
  refine ⟨fun t => PX N (c + ε' * (tri s₀ + e * (t - b))),
    ((continuous_PX N).comp (by fun_prop)).continuousOn, ?_, fun t ht => ?_⟩
  · simp only [sub_self, mul_zero, add_zero, hcb, hq']
  have hYt := hY t ht
  have hτ : tri s₀ + e * (t - b) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  obtain ⟨htri, hp0, hp1⟩ := hbr _ hτ
  refine ⟨⟨_, hp0, rfl⟩, ?_⟩
  rw [dist_PX_σ N hp0, htri, chart_path hy t, norm_add_sub_add, max_lt_iff]
  constructor
  · refine lt_of_le_of_lt (norm_coe_le_abs _) ?_
    rw [show tri s₀ + e * (t - b) - (y + e * (t - b)) = tri s₀ - y by ring]
    linarith
  · have := hgt_le_two_mul N hs₀ hp0 hp1
    linarith [hqd.2]

/-- Property (f), in the form used for the final step: a closed subset of the circle which is a
limit of connected subsets of the `n`-th ray satisfies the one-side condition at `z n`. -/
theorem oneSide (n : ℕ) {A : Set X} (hA : IsClosed A) (hAS : A ⊆ SX)
    (happrox : ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧ L ⊆ thickening ε A ∧
      A ⊆ thickening ε L) :
    OneSide (θX '' A) (z n) := by
  intro y₁ y y₂ hy₁ hy₁y hyy₂ hy₂ ⟨a₁, ha₁, ha₁θ⟩ ⟨a₂, ha₂, ha₂θ⟩
  by_contra hnot
  set p := σ (z n + (y : Circ))
  have hpA : p ∉ A := fun h => hnot ⟨p, h, rfl⟩
  have hd : 0 < infDist p A := (hA.notMem_iff_infDist_pos ⟨a₁, ha₁⟩).1 hpA
  set ε := min (infDist p A / 2) (min (y₁ / 2) (min ((y - y₁) / 2)
    (min ((y₂ - y) / 2) ((1 - y₂) / 2))))
  have hε : 0 < ε := by
    simp only [ε, lt_min_iff]; refine ⟨by linarith, by linarith, by linarith, by linarith,
      by linarith⟩
  have hεd : ε ≤ infDist p A / 2 := min_le_left _ _
  have hε1 : ε ≤ y₁ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hε2 : ε ≤ (y - y₁) / 2 :=
    (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hε3 : ε ≤ (y₂ - y) / 2 :=
    (min_le_right _ _).trans ((min_le_right _ _).trans ((min_le_right _ _).trans
      (min_le_left _ _)))
  have hε4 : ε ≤ (1 - y₂) / 2 :=
    (min_le_right _ _).trans ((min_le_right _ _).trans ((min_le_right _ _).trans
      (min_le_right _ _)))
  obtain ⟨L, hLc, hLR, hLA, hAL⟩ := happrox ε hε
  -- points of `L` near `a₁` and `a₂`
  have near : ∀ {a : X} {w : ℝ}, a ∈ A → θX a = z n + (w : Circ) → ε < w → w < 1 - ε →
      ∃ l ∈ L, |tri (sOf n l) - w| < ε := by
    intro a w ha haθ hw₀ hw₁
    obtain ⟨l, hl, hal⟩ := mem_thickening_iff.1 (hAL ha)
    have hl0 := sOf_nonneg n (hLR hl)
    have ha' : a = σ (z n + (w : Circ)) := by rw [← haθ, σ_θX (hAS ha)]
    refine ⟨l, hl, (abs_tri_sub_lt (n := n) hl0 hw₀ hw₁ ?_).1⟩
    rw [PX_sOf n (hLR hl), ← ha', dist_comm]; exact hal
  obtain ⟨l₁, hl₁, h₁⟩ := near ha₁ ha₁θ (by linarith) (by linarith)
  obtain ⟨l₂, hl₂, h₂⟩ := near ha₂ ha₂θ (by linarith) (by linarith)
  rw [abs_lt] at h₁ h₂
  -- the intermediate value theorem
  have hsub : uIcc (sOf n l₁) (sOf n l₂) ⊆ sOf n '' L := by
    have hpc := hLc.isPreconnected.image _ ((continuousOn_sOf n).mono hLR)
    rcases le_total (sOf n l₁) (sOf n l₂) with h | h
    · rw [uIcc_of_le h]; exact hpc.Icc_subset ⟨l₁, hl₁, rfl⟩ ⟨l₂, hl₂, rfl⟩
    · rw [uIcc_of_ge h]; exact hpc.Icc_subset ⟨l₂, hl₂, rfl⟩ ⟨l₁, hl₁, rfl⟩
  have hyI : y ∈ uIcc (tri (sOf n l₁)) (tri (sOf n l₂)) :=
    mem_uIcc.2 (Or.inl ⟨by linarith, by linarith⟩)
  obtain ⟨s, hs, hts⟩ := intermediate_value_uIcc continuous_tri.continuousOn hyI
  obtain ⟨l, hl, rfl⟩ := hsub hs
  have hl0 := sOf_nonneg n (hLR hl)
  obtain ⟨a, ha, hla⟩ := mem_thickening_iff.1 (hLA hl)
  have hh : hgt n (sOf n l) < ε := by
    have := hgt_le_dist n hl0 (hAS ha)
    rw [PX_sOf n (hLR hl)] at this
    linarith
  have hlp : dist l p < ε := by
    rw [← PX_sOf n (hLR hl), dist_PX_σ n hl0, hts, sub_self, norm_zero,
      max_eq_right (hgt_pos n hl0).le]
    exact hh
  have := infDist_le_dist_of_mem (x := p) ha
  have := dist_triangle p l a
  rw [dist_comm] at hlp
  linarith

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_005

-- Source: IllanesContinuum/Claims.lean
section _Consolidated_006

/-!
# Illanes's continuum: Claims 1 and 2 of the preprint

This file proves the two claims about a would-be map `g : X → NonemptyCompacts X` (continuous,
connected-valued, onto the connected sets) that drive the argument of A. Illanes, *A continuum
whose hyperspace of subcontinua is not its continuous image*, Proc. Amer. Math. Soc. 135 (2007),
no. 12, 4019–4022. The published version was not read; the argument follows the author's 2005
preprint of the same title, whose numbering of the claims we keep.

* `confine` (Claim 1, in a general form): if `g p₀` is a subset of the circle missing some point
  `c` of it, then `g` maps every small continuum through `p₀` into the circle. The union of the
  images is a continuum close to `g p₀`, hence missing `c`, and meeting the circle, so it lies in
  the circle by the terminal property of the circle. The preprint uses a peak `z_n` for `c`; any
  missing point works.
* `confine_seq`: the two consequences of Claim 1 used in the preprint, for a cluster point of a
  sequence whose images are not inside the circle.
* `claim2` (Claim 2): along an arc of the circle none of whose points is mapped onto the circle,
  the images first stay in the circle (the preprint appeals here to the proof of a theorem in
  Nadler's book; we argue directly with a chain of unions and the terminal property), and then the
  image of the far endpoint is approximated by connected subsets of a ray, obtained by lifting the
  arc to a nearby ray (the preprint uses a retraction onto the circle at this point; we compare
  Hausdorff distances instead).

The statements and proofs are not claimed as new; the general form of Claim 1 and the direct
arguments in Claim 2 are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- The hypotheses on a would-be surjection, transported to `NonemptyCompacts X`: `g` is
continuous, its values are connected, and it takes every connected value. -/
structure IsSurj (g : X → NonemptyCompacts X) : Prop where
  cont : Continuous g
  conn : ∀ x, IsConnected (g x : Set X)
  surj : ∀ L : NonemptyCompacts X, IsConnected (L : Set X) → ∃ x, g x = L

variable {g : X → NonemptyCompacts X}

/-- Claim 1 of the preprint, in a general form ("confinement"): if `g p₀` lies in the circle and
misses some point of it, then `g` maps every small continuum through `p₀` into the circle. -/
theorem confine (hG : IsSurj g) {p₀ : X} (h₁ : (g p₀ : Set X) ⊆ SX) {c : X} (hc : c ∈ SX)
    (hc' : c ∉ (g p₀ : Set X)) :
    ∃ δ > 0, ∀ B : Set X, IsCompact B → IsConnected B → p₀ ∈ B → B ⊆ ball p₀ δ →
      ∀ p ∈ B, (g p : Set X) ⊆ SX := by
  have hρ : 0 < infDist c (g p₀ : Set X) :=
    ((g p₀).isCompact.isClosed.notMem_iff_infDist_pos (g p₀).nonempty).1 hc'
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuous_iff.1 hG.cont p₀ _ hρ
  refine ⟨δ, hδ, fun B hB hBc hp₀ hBδ => ?_⟩
  set C : Set X := ⋃ p ∈ B, (g p : Set X)
  have hCc : IsCompact C := isCompact_biUnion_nc hB hG.cont.continuousOn
  have hCconn : IsConnected C :=
    isConnected_biUnion_nc hBc hG.cont.continuousOn fun p _ => hG.conn p
  have hcC : c ∉ C := by
    intro hcC
    obtain ⟨p, hp, hcp⟩ := mem_iUnion₂.1 hcC
    have hd := hδ' p (hBδ hp)
    have := (mem_thickening_iff_infDist_lt (g p₀).nonempty).1
      (subset_thickening_of_dist_lt hd hcp)
    exact lt_irrefl _ this
  have hCS : C ⊆ SX := by
    by_contra hCS
    obtain ⟨x, hx⟩ := (g p₀).nonempty
    exact hcC (terminal hCc.isClosed hCconn ⟨x, mem_biUnion hp₀ hx, h₁ hx⟩ hCS hc)
  exact fun p hp => (subset_biUnion_of_mem (u := fun p => (g p : Set X)) hp).trans hCS

/-- The two consequences of Claim 1 drawn in the preprint: a cluster point of points whose
images are not inside the circle, at which the image is a proper subset of the circle, lies on
the circle, and the points of the sequence on the circle stay away from it. -/
theorem confine_seq (hG : IsSurj g) {p : ℕ → X} (hp : ∀ m, ¬ (g (p m) : Set X) ⊆ SX) {p₀ : X}
    (hcl : MapClusterPt p₀ atTop p) (h₁ : (g p₀ : Set X) ⊆ SX) {c : X} (hc : c ∈ SX)
    (hc' : c ∉ (g p₀ : Set X)) :
    p₀ ∈ SX ∧ ∃ δ > 0, ∀ m, p m ∈ SX → δ ≤ dist (p m) p₀ := by
  obtain ⟨δ, hδ, hconf⟩ := confine hG h₁ hc hc'
  have hp₀ : p₀ ∈ SX := by
    by_contra hp₀
    obtain ⟨δ', hδ', hB⟩ := local_arc_ray hp₀ hδ
    obtain ⟨m, hm⟩ := (mapClusterPt_iff_frequently.1 hcl _ (ball_mem_nhds p₀ hδ')).exists
    rw [mem_ball, dist_comm] at hm
    obtain ⟨B, hBc, hBconn, hp₀B, hmB, hBδ⟩ := hB (p m) hm
    exact hp m (hconf B hBc hBconn hp₀B hBδ _ hmB)
  refine ⟨hp₀, δ, hδ, fun m hm => ?_⟩
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hBc, hBconn, hp₀B, hmB, hBδ⟩ := local_arc_circle hp₀ hm
  refine hp m (hconf B hBc hBconn hp₀B (hBδ.trans ?_) _ hmB)
  exact closedBall_subset_ball (by rwa [dist_comm])

/-- The Hausdorff extended distance between nonempty compact sets is finite. -/
theorem hausdorffEDist_nc_ne_top (K L : NonemptyCompacts X) :
    hausdorffEDist (K : Set X) (L : Set X) ≠ ⊤ :=
  hausdorffEDist_ne_top_of_nonempty_of_bounded K.nonempty L.nonempty K.isCompact.isBounded
    L.isCompact.isBounded

/-- A chain argument with the terminal property of the circle: if, arbitrarily close to `t₀`,
there are parameters `t` such that the sets `γ u`, `u` between `t₀` and `t`, include one meeting
the circle and one not inside it, then the circle lies in `γ t₀`. -/
theorem SX_subset_of_chain {γ : ℝ → NonemptyCompacts X} {I : Set ℝ} (hγ : ContinuousOn γ I)
    (hconn : ∀ u ∈ I, IsConnected (γ u : Set X)) {t₀ : ℝ} (ht₀ : t₀ ∈ I)
    (h : ∀ η > 0, ∃ t, |t - t₀| < η ∧ uIcc t₀ t ⊆ I ∧
      (∃ u ∈ uIcc t₀ t, ((γ u : Set X) ∩ SX).Nonempty) ∧ ∃ u ∈ uIcc t₀ t, ¬ (γ u : Set X) ⊆ SX) :
    SX ⊆ (γ t₀ : Set X) := by
  refine subset_of_chain hγ ht₀ fun η hη x hx => ?_
  obtain ⟨t, htη, htI, ⟨u₁, hu₁, y, hy⟩, u₂, hu₂, hu₂S⟩ := h η hη
  have hγ' : ContinuousOn γ (uIcc t₀ t) := hγ.mono htI
  have hE := terminal (isCompact_biUnion_nc isCompact_uIcc hγ').isClosed
    (isConnected_biUnion_nc Packman.isConnected_uIcc' hγ' fun u hu => hconn u (htI hu))
    ⟨y, mem_biUnion hu₁ hy.1, hy.2⟩
    (fun hsub => hu₂S ((subset_biUnion_of_mem (u := fun u => (γ u : Set X)) hu₂).trans hsub)) hx
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 hE
  exact ⟨u, htI hu, (abs_sub_left_of_mem_uIcc hu).trans_lt htη, hxu⟩

/-- Claim 2 of the preprint, for the path `t ↦ σ (c₀ + e t)` on `[a, b]` (applied with
`e = ±1`): if no point of the path is mapped to the circle, the endpoint `b` is mapped into the
circle, and points of rays `R_N` (with `z N` uniformly away from the path) arbitrarily close to
the endpoint `b` are mapped into `R_n`, then the other endpoint is mapped into the circle, to a
limit of connected subsets of `R_n`. -/
theorem claim2 (hG : IsSurj g) (n : ℕ) (c₀ : Circ) {e : ℝ} {a b : ℝ}
    (hab : a ≤ b) (hne : ∀ t ∈ Icc a b, g (σ (c₀ + ((e * t : ℝ) : Circ))) ≠ Snc)
    (hb : (g (σ (c₀ + ((e * b : ℝ) : Circ))) : Set X) ⊆ SX)
    (hacc : ∃ μ > 0, ∀ η > 0, ∃ N₀ : ℕ, ∃ p ∈ RX N₀,
      (∀ t ∈ Icc a b, μ ≤ ‖c₀ + ((e * t : ℝ) : Circ) - z N₀‖) ∧
      dist p (σ (c₀ + ((e * b : ℝ) : Circ))) < η ∧ (g p : Set X) ⊆ RX n) :
    (g (σ (c₀ + ((e * a : ℝ) : Circ))) : Set X) ⊆ SX ∧
      ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧
        L ⊆ thickening ε (g (σ (c₀ + ((e * a : ℝ) : Circ))) : Set X) ∧
        (g (σ (c₀ + ((e * a : ℝ) : Circ))) : Set X) ⊆ thickening ε L := by
  set φ : ℝ → X := fun t => σ (c₀ + ((e * t : ℝ) : Circ))
  have hφ : Continuous φ := continuous_σ.comp (continuous_const.add
    ((AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_const.mul continuous_id)))
  have hgφ : Continuous fun t => g (φ t) := hG.cont.comp hφ
  have hab' : a ∈ Icc a b := left_mem_Icc.2 hab
  -- (2a): the whole path is mapped into the circle.
  have hgood : ∀ t ∈ Icc a b, (g (φ t) : Set X) ⊆ SX := by
    by_contra hbad
    push Not at hbad
    set Bad := {t ∈ Icc a b | ¬ (g (φ t) : Set X) ⊆ SX}
    have hBne : Bad.Nonempty := by
      obtain ⟨t, ht, ht'⟩ := hbad; exact ⟨t, ht, ht'⟩
    have hBbdd : BddAbove Bad := ⟨b, fun t ht => ht.1.2⟩
    set t₀ := sSup Bad
    have ht₀ : t₀ ∈ Icc a b := by
      obtain ⟨t, ht⟩ := id hBne
      exact ⟨ht.1.1.trans (le_csSup hBbdd ht), csSup_le hBne fun u hu => hu.1.2⟩
    have hopen : IsOpen {t : ℝ | ¬ (g (φ t) : Set X) ⊆ SX} :=
      ((NonemptyCompacts.isClosed_subsets_of_isClosed isClosed_SX).preimage hgφ).isOpen_compl
    have ht₀good : (g (φ t₀) : Set X) ⊆ SX := by
      by_contra ht₀bad
      have hlt : t₀ < b := lt_of_le_of_ne ht₀.2 (fun h => ht₀bad (by rw [h]; exact hb))
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen t₀ ht₀bad
      set t := min (t₀ + ε / 2) b
      have ht : t ∈ Bad := by
        refine ⟨⟨ht₀.1.trans (le_min (by linarith) hlt.le), min_le_right _ _⟩, hball ?_⟩
        rw [mem_ball, Real.dist_eq, abs_lt]
        constructor
        · have := le_min (show t₀ ≤ t₀ + ε / 2 by linarith) hlt.le; linarith
        · have := min_le_left (t₀ + ε / 2) b; linarith
      have := le_csSup hBbdd ht
      have := lt_min (show t₀ < t₀ + ε / 2 by linarith) hlt
      linarith
    have hS : SX ⊆ (g (φ t₀) : Set X) := by
      refine SX_subset_of_chain (γ := fun t => g (φ t)) hgφ.continuousOn
        (fun u _ => hG.conn _) ht₀ fun η hη => ?_
      obtain ⟨t, ht, htη⟩ := exists_lt_of_lt_csSup hBne (show t₀ - η < t₀ by linarith)
      have htt₀ : t ≤ t₀ := le_csSup hBbdd ht
      refine ⟨t, ?_, uIcc_subset_Icc ht₀ ht.1, ?_, t, right_mem_uIcc, ht.2⟩
      · rw [abs_lt]; constructor <;> linarith
      · obtain ⟨x, hx⟩ := (g (φ t₀)).nonempty
        exact ⟨t₀, left_mem_uIcc, x, hx, ht₀good hx⟩
    exact hne t₀ ht₀ (NonemptyCompacts.ext (subset_antisymm ht₀good hS))
  refine ⟨hgood a hab', ?_⟩
  -- (2b)
  have hf : Continuous fun t => dist (g (φ t)) Snc := hgφ.dist continuous_const
  obtain ⟨t₁, ht₁, ht₁min⟩ :=
    isCompact_Icc.exists_isMinOn (nonempty_Icc.2 hab) hf.continuousOn
  set ε₀ := dist (g (φ t₁)) Snc
  have hε₀ : 0 < ε₀ := dist_pos.2 (hne t₁ ht₁)
  intro ε hε
  obtain ⟨δ', hδ', hunif⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hG.cont) (min ε ε₀) (lt_min hε hε₀)
  obtain ⟨μ, hμ, hacc⟩ := hacc
  obtain ⟨N₀, q, hq, hz, hqd, hqg⟩ := hacc (min (μ / 2) (δ' / 2)) (by positivity)
  obtain ⟨ψ, hψc, hψb, hψ⟩ := lift N₀ c₀ hab hμ hz hq hqd
  have hclose : ∀ t ∈ Icc a b, dist (g (ψ t)) (g (φ t)) < min ε ε₀ :=
    fun t ht => hunif (hψ t ht).2
  have hγ : ContinuousOn (fun t => g (ψ t)) (Icc a b) := hG.cont.comp_continuousOn hψc
  have hRa : (g (ψ a) : Set X) ⊆ RX n := by
    by_contra hbad
    set Bad := Icc a b ∩ (fun t => g (ψ t)) ⁻¹' {K | ¬ (K : Set X) ⊆ RX n}
    have hBcl : IsClosed Bad := hγ.preimage_isClosed_of_isClosed isClosed_Icc
      (NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_RX n)).isClosed_compl
    have hBne : Bad.Nonempty := ⟨a, hab', hbad⟩
    have hBbdd : BddAbove Bad := ⟨b, fun t ht => ht.1.2⟩
    set t₀ := sSup Bad
    have ht₀B : t₀ ∈ Bad := hBcl.csSup_mem hBne hBbdd
    have ht₀ : t₀ ∈ Icc a b := ht₀B.1
    have hlt : t₀ < b := lt_of_le_of_ne ht₀.2 (by
      intro h; apply ht₀B.2; change (g (ψ t₀) : Set X) ⊆ RX n; rw [h, hψb]; exact hqg)
    have hright : ∀ t ∈ Ioc t₀ b, (g (ψ t) : Set X) ⊆ RX n := by
      intro t ht
      by_contra h
      have := le_csSup hBbdd ⟨⟨ht₀.1.trans ht.1.le, ht.2⟩, h⟩
      linarith [ht.1]
    have hcl : (g (ψ t₀) : Set X) ⊆ closure (RX n) := by
      have hF : IsClosed (Icc t₀ b ∩ (fun t => g (ψ t)) ⁻¹' {K | (K : Set X) ⊆ closure (RX n)}) :=
        (hγ.mono (Icc_subset_Icc ht₀.1 le_rfl)).preimage_isClosed_of_isClosed isClosed_Icc
          (NonemptyCompacts.isClosed_subsets_of_isClosed isClosed_closure)
      have hsub : Ioc t₀ b ⊆
          Icc t₀ b ∩ (fun t => g (ψ t)) ⁻¹' {K | (K : Set X) ⊆ closure (RX n)} :=
        fun t ht => ⟨Ioc_subset_Icc_self ht, (hright t ht).trans subset_closure⟩
      have := closure_minimal hsub hF
      rw [closure_Ioc hlt.ne] at this
      exact (this (left_mem_Icc.2 hlt.le)).2
    have hmeet : ((g (ψ t₀) : Set X) ∩ SX).Nonempty := by
      obtain ⟨x, hx, hxR⟩ := not_subset.1 ht₀B.2
      exact ⟨x, hx, ((closure_RX_subset n) (hcl hx)).resolve_left hxR⟩
    have hS : SX ⊆ (g (ψ t₀) : Set X) := by
      refine SX_subset_of_chain hγ (fun u _ => hG.conn _) ht₀ fun η hη => ?_
      set t := min b (t₀ + η / 2)
      have ht : t ∈ Ioc t₀ b := ⟨lt_min hlt (by linarith), min_le_left _ _⟩
      refine ⟨t, ?_, uIcc_subset_Icc ht₀ ⟨ht₀.1.trans ht.1.le, ht.2⟩, ⟨t₀, left_mem_uIcc, hmeet⟩,
        t, right_mem_uIcc, fun hsub => ?_⟩
      · rw [abs_lt]; constructor
        · linarith [ht.1]
        · have := min_le_right b (t₀ + η / 2); linarith
      · obtain ⟨x, hx⟩ := (g (ψ t)).nonempty
        exact Set.disjoint_left.1 (disjoint_RX_SX n) (hright t ht hx) (hsub hx)
    have hle : dist (g (φ t₀)) Snc ≤ dist (g (ψ t₀)) (g (φ t₀)) := by
      rw [TopologicalSpace.NonemptyCompacts.dist_eq, TopologicalSpace.NonemptyCompacts.dist_eq]
      refine hausdorffDist_le_of_infDist hausdorffDist_nonneg (fun x hx => ?_) (fun x hx => ?_)
      · rw [infDist_zero_of_mem (show x ∈ (Snc : Set X) from hgood t₀ ht₀ hx)]
        exact hausdorffDist_nonneg
      · exact infDist_le_hausdorffDist_of_mem (hS hx) (hausdorffEDist_nc_ne_top _ _)
    have h1 := hclose t₀ ht₀
    have h2 : ε₀ ≤ dist (g (φ t₀)) Snc := ht₁min ht₀
    have h3 := min_le_right ε ε₀
    linarith
  refine ⟨g (ψ a), hG.conn _, hRa, subset_thickening_of_dist_lt ((hclose a hab').trans_le
    (min_le_left _ _)), subset_thickening_of_dist_lt ?_⟩
  rw [dist_comm]; exact (hclose a hab').trans_le (min_le_left _ _)

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_006

-- Source: IllanesContinuum/Main.lean
section _Consolidated_007

/-!
# Illanes's continuum admits no continuous surjection onto its hyperspace of subcontinua

This file completes the proof that the continuum `X` of `Defs` is not mapped continuously onto
its hyperspace of subcontinua, following A. Illanes, *A continuum whose hyperspace of subcontinua
is not its continuous image*, Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022. The published
version was not read; the argument follows the author's preprint of the same title (dated
7 April 2005), whose numbering we use. Nothing here is claimed as new.

We work with a map `g : X → NonemptyCompacts X` that is continuous, connected-valued and takes
every connected value (`IsSurj`), and derive a contradiction.

* `exists_mem_SX_eq_Snc`: some point of the circle `S` is mapped to `S`. As in the preprint, arcs
  of `S` are limits of subcontinua of the first ray, so they are images of points, which lie on
  `S` by Claim 1 (`confine_seq`); the arcs converge to `S`.
* `Main.exists_q₀`, `Main.exists_w`: a point `q₀` with `{σ q₀}` not among the countably many
  values of `g` at `0` and at the peaks; for each `n`, a point `w n` of `S` mapped to `{σ q₀}`,
  obtained as a cluster point of preimages of points of the `n`-th ray converging to `σ q₀`,
  with a "peak" `ζ n` (`0` or some `z k`) from which those preimages accumulate
  (property `Main.Acc`, the input to Claim 2).
* `no_surjection`: the circle of angles minus the closed set of angles of points of `S` mapped
  to `S` contains an open arc around a cluster point of the `w n`; three of the `w n` lie in it,
  and two of them, `w n` and `w r`, have their peaks on the same side. Claim 2 (`claim2`) along
  the arc from each of them to a point near an endpoint of the arc gives a subset of `S` near
  `S` that is a limit of connected subsets of both rays `R_n` and `R_r`; the one-side lemma and
  `eq_univ_of_oneSide` force it to be `S` (`Main.eq_Snc_of_two_rays`), a contradiction.

The organisation by the property `Main.Acc`, the explicit pigeonhole on sides, and the final
step through the one-side condition (instead of the preprint's description of the limits of
subcontinua of a packman) are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

namespace Main

/-- A cluster point of a sequence in a closed set lies in the set. -/
theorem mem_of_mapClusterPt {α : Type*} [TopologicalSpace α] {s : Set α} (hs : IsClosed s)
    {u : ℕ → α} {a : α} (ha : MapClusterPt a atTop u) (hu : ∀ n, u n ∈ s) : a ∈ s := by
  have := (mapClusterPt_atTop_iff_forall_mem_closure.1 ha) 0
  exact hs.closure_subset_iff.2 (by rintro _ ⟨n, -, rfl⟩; exact hu n) this

/-- The map `σ` is injective. -/
theorem σ_injective : Function.Injective σ := fun a b h => by
  simpa only [θX_σ] using congrArg θX h

/-- A nonempty compact set inside the circle and containing it is the circle. -/
theorem eq_Snc_of_subset {K : NonemptyCompacts X} (h₁ : (K : Set X) ⊆ SX) (h₂ : SX ⊆ K) :
    K = Snc := NonemptyCompacts.ext (subset_antisymm h₁ h₂)

/-- The arcs `J j` of the circle, of angles `z 0 + [1/(j+3), 1 - 1/(j+3)]`. -/
def J (j : ℕ) : NonemptyCompacts X :=
  ⟨⟨arcX (z 0) (1 / ((j : ℝ) + 3)) (1 - 1 / ((j : ℝ) + 3)),
    (isCompact_Icc.image (continuous_const.add (AddCircle.continuous_mk' 1))).image
      continuous_σ⟩, by
    refine ⟨σ (z 0 + ((1 / ((j : ℝ) + 3) : ℝ) : Circ)), _, ⟨1 / ((j : ℝ) + 3), ⟨le_rfl, ?_⟩,
      rfl⟩, rfl⟩
    have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    rw [le_sub_iff_add_le, ← add_div, div_le_one (by positivity)]
    linarith⟩

/-- The underlying set of `J j`. -/
theorem coe_J (j : ℕ) :
    (J j : Set X) = arcX (z 0) (1 / ((j : ℝ) + 3)) (1 - 1 / ((j : ℝ) + 3)) := rfl

/-- The endpoints of the arcs `J j` lie in `(0, 1)`, in order. -/
theorem J_bounds (j : ℕ) : 0 < 1 / ((j : ℝ) + 3) ∧ 1 / ((j : ℝ) + 3) ≤ 1 - 1 / ((j : ℝ) + 3) ∧
    1 - 1 / ((j : ℝ) + 3) < 1 := by
  have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  refine ⟨by positivity, ?_, by have : 0 < 1 / ((j : ℝ) + 3) := by positivity
                                linarith⟩
  rw [le_sub_iff_add_le, ← add_div, div_le_one (by positivity)]
  linarith

/-- Arcs of the circle lie in the circle. -/
theorem arcX_subset_SX (c : Circ) (y₁ y₂ : ℝ) : arcX c y₁ y₂ ⊆ SX := by
  rintro _ ⟨θ, -, rfl⟩; exact ⟨θ, rfl⟩

/-- Each arc `J j` is the image of a point of the circle. -/
theorem exists_mem_SX_eq_J {g : X → NonemptyCompacts X} (hG : IsSurj g) (j : ℕ) :
    ∃ p ∈ SX, g p = J j := by
  obtain ⟨hy0, hy12, hy2⟩ := J_bounds j
  have hL : ∀ k : ℕ, ∃ L : NonemptyCompacts X, IsConnected (L : Set X) ∧ (L : Set X) ⊆ RX 0 ∧
      dist L (J j) ≤ 1 / ((k : ℝ) + 1) := by
    intro k
    obtain ⟨L, hLc, hLconn, hLR, h1, h2⟩ := approx 0 hy0.le hy12 (by linarith)
      (ε := 1 / ((k : ℝ) + 1)) (by positivity)
    exact ⟨⟨⟨L, hLc⟩, hLconn.nonempty⟩, hLconn, hLR,
      dist_le_of_subset_thickening (by positivity) h1 h2⟩
  choose L hLconn hLR hLd using hL
  have hT : Tendsto L atTop (𝓝 (J j)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    exact squeeze_zero (fun _ => dist_nonneg) hLd tendsto_one_div_add_atTop_nhds_zero_nat
  choose p hp using fun k => hG.surj (L k) (hLconn k)
  obtain ⟨p₀, hcl, hp₀⟩ := exists_mapClusterPt_of_tendsto hG.cont hT hp
  have hc : σ (z 0) ∉ (g p₀ : Set X) := by
    rw [hp₀, coe_J]
    rintro ⟨θ, ⟨t, ht, rfl⟩, h⟩
    exact add_coe_ne_of_mem hy0 hy2 ht (σ_injective h)
  refine ⟨p₀, (confine_seq hG (p := p) (fun m h => ?_) hcl ?_ ⟨z 0, rfl⟩ hc).1, hp₀⟩
  · obtain ⟨x, hx⟩ := (L m).nonempty
    rw [hp m] at h
    exact Set.disjoint_left.1 (disjoint_RX_SX 0) (hLR m hx) (h hx)
  · rw [hp₀, coe_J]; exact arcX_subset_SX _ _ _

/-- The arcs `J j` converge to the circle. -/
theorem tendsto_J : Tendsto J atTop (𝓝 Snc) := by
  rw [tendsto_iff_dist_tendsto_zero]
  have hb : ∀ j : ℕ, dist (J j) Snc ≤ 2 / ((j : ℝ) + 3) := by
    intro j
    obtain ⟨hy0, hy12, hy2⟩ := J_bounds j
    have hpos : (0 : ℝ) < 2 / ((j : ℝ) + 3) := by positivity
    refine dist_le_of_subset_thickening hpos.le ?_ ?_
    · rw [coe_Snc, coe_J]
      exact (arcX_subset_SX _ _ _).trans (self_subset_thickening hpos _)
    · rintro _ ⟨θ, rfl⟩
      obtain ⟨t, ht, hd⟩ := exists_near_arc (z 0) θ hy0.le hy12 (by linarith)
      refine mem_thickening_iff.2 ⟨σ (z 0 + (t : Circ)), ⟨_, ⟨t, ht, rfl⟩, rfl⟩, ?_⟩
      rw [dist_σ]
      refine hd.trans_lt ?_
      rw [max_lt_iff]
      have : 1 / ((j : ℝ) + 3) < 2 / ((j : ℝ) + 3) :=
        div_lt_div_of_pos_right (by norm_num) (by positivity)
      constructor <;> linarith
  refine squeeze_zero (fun _ => dist_nonneg) hb ?_
  have : Tendsto (fun j : ℕ => 2 * (1 / ((j : ℝ) + 3))) atTop (𝓝 (2 * 0)) := by
    refine (tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 2)).const_mul 2
      |>.congr fun j => ?_
    simp only [Function.comp, Nat.cast_add]; norm_num; ring
  simpa only [div_eq_mul_inv, one_mul, mul_zero] using this

end Main

open Main

/-- Some point of the circle is mapped to the circle. -/
theorem exists_mem_SX_eq_Snc {g : X → NonemptyCompacts X} (hG : IsSurj g) :
    ∃ p ∈ SX, g p = Snc := by
  choose p hpS hp using exists_mem_SX_eq_J hG
  obtain ⟨p₀, hcl, hp₀⟩ := exists_mapClusterPt_of_tendsto hG.cont tendsto_J hp
  exact ⟨p₀, mem_of_mapClusterPt isClosed_SX hcl hpS, hp₀⟩


namespace Main

variable {g : X → NonemptyCompacts X}

/-- The point of the circle opposite `θ` is not `σ θ`. -/
theorem σ_add_half_ne (θ : Circ) : σ (θ + ((1 / 2 : ℝ) : Circ)) ≠ σ θ := by
  intro h
  have h1 := congrArg θX h
  simp only [θX_σ, add_eq_left] at h1
  have := congrArg (‖·‖) h1
  simp only [norm_zero] at this
  rw [(AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by norm_num)] at this
  norm_num at this

/-- A point `q₀` of the circle such that `{σ q₀}` is neither `g (σ 0)` nor any `g (σ (z k))`. -/
theorem exists_q₀ (g : X → NonemptyCompacts X) :
    ∃ q₀ : Circ, (g (σ 0) : Set X) ≠ {σ q₀} ∧ ∀ k, (g (σ (z k)) : Set X) ≠ {σ q₀} := by
  set G : Option ℕ → Set X := fun o => (g (σ (o.elim 0 z)) : Set X)
  have hsub : ∀ o, {q : Circ | G o = {σ q}}.Subsingleton := fun o a ha b hb =>
    σ_injective (Set.singleton_eq_singleton_iff.1 ((show G o = _ from ha).symm.trans hb))
  have hc : (⋃ o, {q : Circ | G o = {σ q}}).Countable :=
    countable_iUnion fun o => (hsub o).countable
  have hnc : ¬ (univ : Set Circ).Countable := by
    intro h
    have : Countable Circ := countable_univ_iff.1 h
    have : Countable (Ico (0 : ℝ) (0 + 1)) := (AddCircle.equivIco 1 0).symm.injective.countable
    have h1 := Cardinal.mk_le_aleph0_iff.2 this
    rw [Cardinal.mk_Ico_real (by norm_num)] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  by_contra h
  push Not at h
  refine hnc (hc.mono fun q _ => ?_)
  by_cases h0 : (g (σ 0) : Set X) = {σ q}
  · exact mem_iUnion.2 ⟨none, h0⟩
  · obtain ⟨k, hk⟩ := h q h0
    exact mem_iUnion.2 ⟨some k, hk⟩

/-- Property (Acc) of a point `w` and a "peak" `ζ`, for the ray `R_n`: for every closed set `A`
of angles missing `ζ`, points of rays `R_N` with `z N` uniformly away from `A`, arbitrarily close
to `w`, are mapped into `R_n`. -/
def Acc (g : X → NonemptyCompacts X) (n : ℕ) (w : X) (ζ : Circ) : Prop :=
  ∀ A : Set Circ, IsClosed A → ζ ∉ A → ∃ μ > 0, ∀ η > 0, ∃ N₀ : ℕ, ∃ p ∈ RX N₀,
    (∀ a ∈ A, μ ≤ ‖a - z N₀‖) ∧ dist p w < η ∧ (g p : Set X) ⊆ RX n

/-- Step 4 of the argument: for each `n`, a point `w` of the circle mapped to `{σ q₀}`, with a
peak `ζ ∈ {0} ∪ range z` for which property (Acc) holds. -/
theorem exists_w (hG : IsSurj g) (q₀ : Circ) (n : ℕ) :
    ∃ w ∈ SX, (g w : Set X) = {σ q₀} ∧ ∃ ζ : Circ, (ζ = 0 ∨ ∃ k, ζ = z k) ∧ Acc g n w ζ := by
  obtain ⟨y, hy0, hy1, hy⟩ := exists_chart (z n) q₀
  set q : ℕ → X := fun m => PX n (2 * (m : ℝ) + y) with hqdef
  have hq : Tendsto q atTop (𝓝 (σ q₀)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun _ => dist_nonneg) (fun m => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have hs : 0 ≤ 2 * (m : ℝ) + y := by positivity
    rw [hqdef, dist_PX_σ n hs]
    have : tri (2 * (m : ℝ) + y) = y := by simpa using tri_even (m : ℤ) hy0 hy1.le
    rw [this, hy, sub_self, norm_zero, max_eq_right (hgt_pos n hs).le]
    refine (hgt_le n hs).trans ?_
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hT : Tendsto (fun m => ({q m} : NonemptyCompacts X)) atTop
      (𝓝 ({σ q₀} : NonemptyCompacts X)) :=
    (NonemptyCompacts.isometry_singleton.continuous.tendsto _).comp hq
  choose p hp using fun m => hG.surj ({q m} : NonemptyCompacts X)
    (by simpa only [NonemptyCompacts.coe_singleton] using isConnected_singleton)
  obtain ⟨w, hcl, hw⟩ := exists_mapClusterPt_of_tendsto hG.cont hT hp
  have hqR : ∀ m, q m ∈ RX n := fun m =>
    ⟨_, by simp only [mem_Ici]; positivity, rfl⟩
  have hgR : ∀ m, (g (p m) : Set X) ⊆ RX n := fun m => by
    rw [hp m]; simpa only [NonemptyCompacts.coe_singleton, singleton_subset_iff] using hqR m
  have hpS : ∀ m, ¬ (g (p m) : Set X) ⊆ SX := fun m h => by
    rw [hp m] at h
    exact Set.disjoint_left.1 (disjoint_RX_SX n) (hqR m) (h (by simp))
  have hgw : (g w : Set X) = {σ q₀} := by rw [hw]; simp only [NonemptyCompacts.coe_singleton]
  have hc : σ (q₀ + ((1 / 2 : ℝ) : Circ)) ∉ (g w : Set X) := by
    rw [hgw]; exact σ_add_half_ne q₀
  obtain ⟨hwS, δ, hδ, hδ'⟩ :=
    confine_seq hG hpS hcl (by rw [hgw]; simp [SX]) ⟨_, rfl⟩ hc
  refine ⟨w, hwS, hgw, ?_⟩
  set F : Filter ℕ := atTop ⊓ comap p (𝓝 w) with hF
  have hFne : F.NeBot := by
    have : (map p F).NeBot := by
      rw [hF, Filter.push_pull, inf_comm]; exact hcl
    exact this.of_map
  have hdist : ∀ ε > 0, ∀ᶠ m in F, dist (p m) w < ε := fun ε hε =>
    (tendsto_comap.mono_left inf_le_right).eventually (ball_mem_nhds w hε)
  by_cases hk : ∃ k, ∃ᶠ m in F, p m ∈ RX k
  · obtain ⟨k, hk⟩ := hk
    refine ⟨z k, Or.inr ⟨k, rfl⟩, fun A hA hzA => ?_⟩
    obtain ⟨μ, hμ, hball⟩ := Metric.isOpen_iff.1 hA.isOpen_compl (z k) hzA
    refine ⟨μ, hμ, fun η hη => ?_⟩
    obtain ⟨m, hm1, hm2⟩ := (hk.and_eventually (hdist η hη)).exists
    refine ⟨k, p m, hm1, fun a ha => ?_, hm2, hgR m⟩
    by_contra h
    push Not at h
    exact hball (mem_ball.2 (by rwa [dist_eq_norm])) ha
  · push Not at hk
    refine ⟨0, Or.inl rfl, fun A hA h0A => ?_⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hA.isOpen_compl 0 h0A
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1
      (tendsto_z.eventually (ball_mem_nhds (0 : Circ) (half_pos hε)))
    refine ⟨ε / 2, half_pos hε, fun η hη => ?_⟩
    have hev : ∀ᶠ m in F, (∀ k ∈ Finset.range N₁, p m ∉ RX k) ∧ dist (p m) w < min η δ :=
      ((Filter.eventually_all_finset _).2 fun k _ => hk k).and
        (hdist _ (lt_min hη hδ))
    obtain ⟨m, hm1, hm2⟩ := hev.exists
    rcases mem_SX_or_RX (p m) with hS | ⟨N₀, hN₀⟩
    · exact absurd (hδ' m hS) (not_le.2 (hm2.trans_le (min_le_right _ _)))
    have hN : N₁ ≤ N₀ := by
      by_contra h
      exact hm1 N₀ (Finset.mem_range.2 (not_le.1 h)) hN₀
    refine ⟨N₀, p m, hN₀, fun a ha => ?_, hm2.trans_le (min_le_left _ _), hgR m⟩
    have h1 : ε ≤ ‖a‖ := by
      by_contra h
      exact hball (mem_ball.2 (by rw [dist_zero_right]; exact not_le.1 h)) ha
    have h2 : ‖z N₀‖ < ε / 2 := by simpa only [dist_zero_right] using hN₁ N₀ hN
    have := norm_sub_norm_le a (z N₀)
    linarith


/-- Step 8 of the argument: a closed subset of the circle that is a limit of connected subsets
of two distinct rays `R_n`, `R_r`, and is within a third of `‖z n - z r‖` of the circle, is the
circle. -/
theorem eq_Snc_of_two_rays {x₀ : X} {n r : ℕ} (hnr : n ≠ r) (h₁ : (g x₀ : Set X) ⊆ SX)
    (hn : ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧ L ⊆ thickening ε (g x₀ : Set X) ∧
      (g x₀ : Set X) ⊆ thickening ε L)
    (hr : ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX r ∧ L ⊆ thickening ε (g x₀ : Set X) ∧
      (g x₀ : Set X) ⊆ thickening ε L)
    (hd : dist (g x₀) Snc < ‖z n - z r‖ / 3) : g x₀ = Snc := by
  have hA : IsClosed (g x₀ : Set X) := (g x₀).isCompact.isClosed
  have huniv : θX '' (g x₀ : Set X) = univ := by
    refine eq_univ_of_oneSide (z_injective.ne hnr) (oneSide n hA h₁ hn) (oneSide r hA h₁ hr)
      fun x => ?_
    have := subset_thickening_of_dist_lt (by rwa [dist_comm] : dist Snc (g x₀) < _)
      (show σ x ∈ (Snc : Set X) from ⟨x, rfl⟩)
    obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 this
    exact ⟨θX y, ⟨y, hy, rfl⟩, (norm_sub_θX_le_dist x y).trans_lt hxy⟩
  refine eq_Snc_of_subset h₁ ?_
  rintro _ ⟨θ, rfl⟩
  obtain ⟨y, hy, hyθ⟩ : θ ∈ θX '' (g x₀ : Set X) := huniv ▸ mem_univ θ
  rw [← hyθ, σ_θX (h₁ hy)]
  exact hy

/-- The arc `κ + [a, t]` is closed. -/
theorem isClosed_arc (κ : Circ) (a t : ℝ) :
    IsClosed ((fun u : ℝ => κ + (u : Circ)) '' Icc a t) :=
  (isCompact_Icc.image (continuous_const.add (AddCircle.continuous_mk' 1))).isClosed

/-- Claim 2 applied on the left of `t`: along `σ (κ + u)`, `u ∈ [a, t]`. -/
theorem claim2_left (hG : IsSurj g) (n : ℕ) {κ ζ : Circ} {α β a t : ℝ} (hαa : α < a)
    (hat : a ≤ t) (htβ : t < β) (hne : ∀ u ∈ Ioo α β, g (σ (κ + (u : Circ))) ≠ Snc)
    (hb : (g (σ (κ + (t : Circ))) : Set X) ⊆ SX) (hacc : Acc g n (σ (κ + (t : Circ))) ζ)
    (hside : ∀ u ∈ Ioc α t, κ + (u : Circ) ≠ ζ) :
    (g (σ (κ + (a : Circ))) : Set X) ⊆ SX ∧
      ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧
        L ⊆ thickening ε (g (σ (κ + (a : Circ))) : Set X) ∧
        (g (σ (κ + (a : Circ))) : Set X) ⊆ thickening ε L := by
  have hζA : ζ ∉ (fun u : ℝ => κ + (u : Circ)) '' Icc a t := by
    rintro ⟨u, hu, hu'⟩
    exact hside u ⟨by linarith [hu.1], hu.2⟩ hu'
  obtain ⟨μ, hμ, hacc'⟩ := hacc _ (isClosed_arc κ a t) hζA
  have h := claim2 hG n κ (e := 1) hat
    (fun u hu => by rw [one_mul]; exact hne u ⟨by linarith [hu.1], by linarith [hu.2]⟩)
    (by rw [one_mul]; exact hb) ⟨μ, hμ, fun η hη => ?_⟩
  · simpa only [one_mul] using h
  · obtain ⟨N₀, p, hp, hμ', hd, hgp⟩ := hacc' η hη
    exact ⟨N₀, p, hp, fun u hu => by rw [one_mul]; exact hμ' _ ⟨u, hu, rfl⟩,
      by rw [one_mul]; exact hd, hgp⟩

/-- Claim 2 applied on the right of `t`: along `σ (κ + u)`, `u ∈ [t, a]`, traversed backwards. -/
theorem claim2_right (hG : IsSurj g) (n : ℕ) {κ ζ : Circ} {α β a t : ℝ} (hαt : α < t)
    (hta : t ≤ a) (haβ : a < β) (hne : ∀ u ∈ Ioo α β, g (σ (κ + (u : Circ))) ≠ Snc)
    (hb : (g (σ (κ + (t : Circ))) : Set X) ⊆ SX) (hacc : Acc g n (σ (κ + (t : Circ))) ζ)
    (hside : ∀ u ∈ Ico t β, κ + (u : Circ) ≠ ζ) :
    (g (σ (κ + (a : Circ))) : Set X) ⊆ SX ∧
      ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧
        L ⊆ thickening ε (g (σ (κ + (a : Circ))) : Set X) ∧
        (g (σ (κ + (a : Circ))) : Set X) ⊆ thickening ε L := by
  have hζA : ζ ∉ (fun u : ℝ => κ + (u : Circ)) '' Icc t a := by
    rintro ⟨u, hu, hu'⟩
    exact hside u ⟨hu.1, by linarith [hu.2]⟩ hu'
  obtain ⟨μ, hμ, hacc'⟩ := hacc _ (isClosed_arc κ t a) hζA
  have h := claim2 hG n κ (e := -1) (a := -a) (b := -t) (by linarith)
    (fun u hu => by
      rw [neg_one_mul]; exact hne (-u) ⟨by linarith [hu.2], by linarith [hu.1]⟩)
    (by rw [neg_one_mul, neg_neg]; exact hb) ⟨μ, hμ, fun η hη => ?_⟩
  · simpa only [neg_one_mul, neg_neg] using h
  · obtain ⟨N₀, p, hp, hμ', hd, hgp⟩ := hacc' η hη
    exact ⟨N₀, p, hp, fun u hu => by
      rw [neg_one_mul]; exact hμ' _ ⟨-u, ⟨by linarith [hu.2], by linarith [hu.1]⟩, rfl⟩,
      by rw [neg_one_mul, neg_neg]; exact hd, hgp⟩

/-- Near a parameter where `u ↦ g (σ (κ + u))` takes the value `S`, it stays close to `S`. -/
theorem exists_near_Snc (hG : IsSurj g) {κ : Circ} {α : ℝ}
    (hα : g (σ (κ + (α : Circ))) = Snc) {ε : ℝ} (hε : 0 < ε) :
    ∃ ρ > 0, ∀ u : ℝ, |u - α| < ρ → dist (g (σ (κ + (u : Circ)))) Snc < ε := by
  have hc : Continuous fun u : ℝ => g (σ (κ + (u : Circ))) :=
    hG.cont.comp (continuous_σ.comp (continuous_const.add (AddCircle.continuous_mk' 1)))
  obtain ⟨ρ, hρ, h⟩ := Metric.continuous_iff.1 hc α ε hε
  exact ⟨ρ, hρ, fun u hu => by
    have := h u (by rwa [Real.dist_eq]); rwa [hα] at this⟩

/-- Pigeonhole: of three indices, each on one of two sides, two share a side. -/
theorem pigeon {γ : Type*} {P Q : γ → Prop} {x₁ x₂ x₃ : γ} (h₁ : P x₁ ∨ Q x₁)
    (h₂ : P x₂ ∨ Q x₂) (h₃ : P x₃ ∨ Q x₃) :
    ((P x₁ ∧ P x₂) ∨ (Q x₁ ∧ Q x₂)) ∨ ((P x₁ ∧ P x₃) ∨ (Q x₁ ∧ Q x₃)) ∨
      ((P x₂ ∧ P x₃) ∨ (Q x₂ ∧ Q x₃)) := by
  rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂ <;> rcases h₃ with h₃ | h₃ <;> tauto

end Main

/-- No map from `X` to its nonempty compact subsets is continuous, connected-valued and onto the
connected ones. -/
theorem no_surjection : ¬ ∃ g : X → NonemptyCompacts X, IsSurj g := by
  rintro ⟨g, hG⟩
  obtain ⟨q₀, hq0, hqz⟩ := exists_q₀ g
  choose w hwS hw ζ hζ hacc using exists_w hG q₀
  have hwζ : ∀ n, θX (w n) ≠ ζ n := by
    intro n h
    have hwn : w n = σ (ζ n) := by rw [← h, σ_θX (hwS n)]
    rcases hζ n with h0 | ⟨k, hk⟩
    · exact hq0 (by rw [← hw n, hwn, h0])
    · exact hqz k (by rw [← hw n, hwn, hk])
  set K' : Set Circ := θX '' ({x | g x = Snc} ∩ SX) with hK'def
  have hK'c : IsClosed K' :=
    (((isClosed_eq hG.cont continuous_const).inter isClosed_SX).isCompact.image
      continuous_θX).isClosed
  have hK'ne : K'.Nonempty := by
    obtain ⟨p, hpS, hp⟩ := exists_mem_SX_eq_Snc hG
    exact ⟨θX p, p, ⟨hp, hpS⟩, rfl⟩
  have hK' : ∀ θ, θ ∉ K' → g (σ θ) ≠ Snc := fun θ hθ h => hθ ⟨σ θ, ⟨h, θ, rfl⟩, rfl⟩
  have hK'S : ∀ θ, θ ∈ K' → g (σ θ) = Snc := by
    rintro θ ⟨x, ⟨hx, hxS⟩, rfl⟩
    rw [σ_θX hxS]; exact hx
  obtain ⟨w₀, -, hw₀⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := w) (by simp)
  have hw₀S : w₀ ∈ SX := mem_of_mapClusterPt isClosed_SX hw₀ hwS
  have hgw₀ : (g w₀ : Set X) = {σ q₀} := by
    have : g w₀ = g (w 0) := mem_of_mapClusterPt (isClosed_eq hG.cont continuous_const) hw₀
      (fun n => NonemptyCompacts.ext ((hw n).trans (hw 0).symm))
    rw [this, hw 0]
  have hθw₀ : θX w₀ ∉ K' := by
    intro h
    have h1 := hK'S _ h
    rw [σ_θX hw₀S] at h1
    have h2 : σ (q₀ + ((1 / 2 : ℝ) : Circ)) ∈ (g w₀ : Set X) := by rw [h1]; exact ⟨_, rfl⟩
    rw [hgw₀] at h2
    exact σ_add_half_ne q₀ h2
  obtain ⟨κ, -, α, u₀, β, hα0, hαu, huβ, hβ1, hKα, hKβ, hκu, harc⟩ :=
    exists_arc hK'c hK'ne hθw₀
  have hne : ∀ u ∈ Ioo α β, g (σ (κ + (u : Circ))) ≠ Snc := fun u hu => hK' _ (harc u hu)
  have hfreq : ∃ᶠ n in atTop, ∃ t ∈ Ioo α β, κ + (t : Circ) = θX (w n) := by
    refine (mapClusterPt_iff_frequently.1 hw₀ _
      (ball_mem_nhds w₀ (lt_min (sub_pos.2 hαu) (sub_pos.2 huβ)))).mono fun n hn => ?_
    refine exists_mem_arc_of_norm_lt κ (u₀ := u₀) _ ?_
    rw [hκu, norm_sub_rev]
    refine (norm_sub_θX_le_dist _ _).trans_lt ?_
    rw [σ_θX hw₀S, dist_comm]
    exact hn
  -- the key: two distinct indices on the same side give a contradiction
  have key : ∀ n r : ℕ, ∀ tn tr : ℝ, n ≠ r → tn ∈ Ioo α β → κ + (tn : Circ) = θX (w n) →
      tr ∈ Ioo α β → κ + (tr : Circ) = θX (w r) →
      ((∀ u ∈ Ioc α tn, κ + (u : Circ) ≠ ζ n) ∧ (∀ u ∈ Ioc α tr, κ + (u : Circ) ≠ ζ r)) ∨
      ((∀ u ∈ Ico tn β, κ + (u : Circ) ≠ ζ n) ∧ (∀ u ∈ Ico tr β, κ + (u : Circ) ≠ ζ r)) →
      False := by
    intro n r tn tr hnr htn htn' htr htr' hside
    have hδ : 0 < ‖z n - z r‖ := norm_pos_iff.2 (sub_ne_zero.2 (z_injective.ne hnr))
    have hσn : σ (κ + (tn : Circ)) = w n := by rw [htn', σ_θX (hwS n)]
    have hσr : σ (κ + (tr : Circ)) = w r := by rw [htr', σ_θX (hwS r)]
    have hbn : (g (σ (κ + (tn : Circ))) : Set X) ⊆ SX := by
      rw [hσn, hw n]; simp only [SX, singleton_subset_iff, mem_range, exists_apply_eq_apply]
    have hbr : (g (σ (κ + (tr : Circ))) : Set X) ⊆ SX := by
      rw [hσr, hw r]; simp only [SX, singleton_subset_iff, mem_range, exists_apply_eq_apply]
    have han : Acc g n (σ (κ + (tn : Circ))) (ζ n) := by rw [hσn]; exact hacc n
    have har : Acc g r (σ (κ + (tr : Circ))) (ζ r) := by rw [hσr]; exact hacc r
    rcases hside with ⟨hsn, hsr⟩ | ⟨hsn, hsr⟩
    · obtain ⟨ρ, hρ, hρ'⟩ := exists_near_Snc hG (hK'S _ hKα) (by positivity : 0 < ‖z n - z r‖ / 3)
      set m := min tn tr
      have hαm : α < m := lt_min htn.1 htr.1
      set a := α + min (ρ / 2) (m - α)
      have hαa : α < a := by have := lt_min (half_pos hρ) (sub_pos.2 hαm); linarith
      have ham : a ≤ m := by have := min_le_right (ρ / 2) (m - α); linarith
      have haρ : |a - α| < ρ := by
        rw [abs_of_pos (by linarith)]
        have := min_le_left (ρ / 2) (m - α); linarith
      have h1 := claim2_left hG n hαa (ham.trans (min_le_left _ _)) htn.2 hne hbn han hsn
      have h2 := claim2_left hG r hαa (ham.trans (min_le_right _ _)) htr.2 hne hbr har hsr
      exact hne a ⟨hαa, by linarith [htn.2, min_le_left tn tr]⟩
        (eq_Snc_of_two_rays hnr h1.1 h1.2 h2.2 (hρ' a haρ))
    · obtain ⟨ρ, hρ, hρ'⟩ := exists_near_Snc hG (hK'S _ hKβ) (by positivity : 0 < ‖z n - z r‖ / 3)
      set m := max tn tr
      have hmβ : m < β := max_lt htn.2 htr.2
      set a := β - min (ρ / 2) (β - m)
      have haβ : a < β := by have := lt_min (half_pos hρ) (sub_pos.2 hmβ); linarith
      have hma : m ≤ a := by have := min_le_right (ρ / 2) (β - m); linarith
      have haρ : |a - β| < ρ := by
        rw [abs_of_neg (by linarith)]
        have := min_le_left (ρ / 2) (β - m); linarith
      have h1 := claim2_right hG n htn.1 ((le_max_left _ _).trans hma) haβ hne hbn han hsn
      have h2 := claim2_right hG r htr.1 ((le_max_right _ _).trans hma) haβ hne hbr har hsr
      exact hne a ⟨by linarith [htn.1, le_max_left tn tr], haβ⟩
        (eq_Snc_of_two_rays hnr h1.1 h1.2 h2.2 (hρ' a haρ))
  -- three distinct indices
  have hside : ∀ n t, t ∈ Ioo α β → κ + (t : Circ) = θX (w n) →
      (∀ u ∈ Ioc α t, κ + (u : Circ) ≠ ζ n) ∨ (∀ u ∈ Ico t β, κ + (u : Circ) ≠ ζ n) :=
    fun n t ht ht' => side_of_ne (by linarith) ht (by rw [ht']; exact hwζ n)
  obtain ⟨n₁, -, t₁, ht₁, ht₁'⟩ := frequently_atTop.1 hfreq 0
  obtain ⟨n₂, h₂, t₂, ht₂, ht₂'⟩ := frequently_atTop.1 hfreq (n₁ + 1)
  obtain ⟨n₃, h₃, t₃, ht₃, ht₃'⟩ := frequently_atTop.1 hfreq (n₂ + 1)
  rcases pigeon (P := fun x : ℕ × ℝ => ∀ u ∈ Ioc α x.2, κ + (u : Circ) ≠ ζ x.1)
    (Q := fun x : ℕ × ℝ => ∀ u ∈ Ico x.2 β, κ + (u : Circ) ≠ ζ x.1)
    (x₁ := (n₁, t₁)) (x₂ := (n₂, t₂)) (x₃ := (n₃, t₃)) (hside n₁ t₁ ht₁ ht₁')
    (hside n₂ t₂ ht₂ ht₂') (hside n₃ t₃ ht₃ ht₃') with h | h | h
  · exact key n₁ n₂ t₁ t₂ (by omega) ht₁ ht₁' ht₂ ht₂' h
  · exact key n₁ n₃ t₁ t₃ (by omega) ht₁ ht₁' ht₃ ht₃' h
  · exact key n₂ n₃ t₂ t₃ (by omega) ht₂ ht₂' ht₃ ht₃' h

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum

end
end _Consolidated_007
