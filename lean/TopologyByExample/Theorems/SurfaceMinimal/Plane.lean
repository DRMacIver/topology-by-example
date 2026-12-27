/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Planar geometry and local motions

We work in real coordinates throughout, recording straight segments,
edge tests, open constraints on motions and piecewise affine functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Oriented areas in the plane

The elementary geometry used below only needs the determinant of a triangle
and affine interpolation on a segment.
-/

section

/-- Plane coordinates. -/
abbrev Plane := ℝ × ℝ

/-- Affine interpolation on the line through two points. -/
def mix (a b : Plane) (s : ℝ) : Plane :=
  ((1 - s) * a.1 + s * b.1, (1 - s) * a.2 + s * b.2)

@[simp]
theorem mix_zero (a b : Plane) : mix a b 0 = a := by simp [mix]

@[simp]
theorem mix_one (a b : Plane) : mix a b 1 = b := by simp [mix]

theorem mix_rev (a b : Plane) (s : ℝ) : mix b a s = mix a b (1 - s) := by
  ext <;> simp [mix] <;> ring

theorem continuous_mix (a b : Plane) : Continuous (mix a b) := by unfold mix; fun_prop

/-- The closed segment. -/
def stroke (a b : Plane) : Set Plane := mix a b '' Icc 0 1

theorem left_mem (a b : Plane) : a ∈ stroke a b := ⟨0, left_mem_Icc.mpr zero_le_one, mix_zero _ _⟩

theorem right_mem (a b : Plane) : b ∈ stroke a b := ⟨1, right_mem_Icc.mpr zero_le_one, mix_one _ _⟩

theorem compact_stroke (a b : Plane) : IsCompact (stroke a b) :=
  isCompact_Icc.image (continuous_mix _ _)

/-- Twice the signed area of a triangle. -/
def turn (a b c : Plane) : ℝ := (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

theorem turn_cont (a b : Plane) : Continuous (turn a b) := by unfold turn; fun_prop

@[simp]
theorem turn_fst (a b : Plane) : turn a b a = 0 := by simp [turn]

@[simp]
theorem turn_snd (a b : Plane) : turn a b b = 0 := by unfold turn; ring

@[simp]
theorem turn_same (a b : Plane) : turn a a b = 0 := by simp [turn]

theorem turn_swap (a b c : Plane) : turn b a c = -turn a b c := by unfold turn; ring

theorem turn_rot (a b c : Plane) : turn b c a = turn a b c := by unfold turn; ring

theorem turn_rev (a b c : Plane) : turn a c b = -turn a b c := by unfold turn; ring

theorem turn_mix (a b c d : Plane) (s : ℝ) :
    turn a b (mix c d s) = (1 - s) * turn a b c + s * turn a b d := by
  unfold mix turn
  dsimp
  ring

theorem turn_add (a b c p : Plane) :
    turn a b p + turn b c p + turn c a p = turn a b c := by unfold turn; ring

theorem turn_identity (a b c p q : Plane) :
    turn a b p * turn p q c + turn b c p * turn p q a + turn c a p * turn p q b = 0 := by
  unfold turn
  ring

theorem turn_height (a b c w p q : Plane) :
    turn a b w * (turn p q a - turn p q c) + turn a w c * (turn p q a - turn p q b) =
      turn a b c * (turn p q a - turn p q w) := by
  unfold turn
  ring

end

/-!
## Signs of edge and triangle tests

A strict crossing excludes touching endpoints. Interior membership is
expressed using the three cyclically ordered determinants.
-/

section

theorem same_sign {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    0 < x * y ↔ (0 < x ↔ 0 < y) := by
  rcases lt_or_gt_of_ne hx with h | h <;> rcases lt_or_gt_of_ne hy with k | k
  · exact iff_of_true (mul_pos_of_neg_of_neg h k) (iff_of_false h.not_gt k.not_gt)
  · exact iff_of_false (mul_neg_of_neg_of_pos h k).not_gt fun e ↦ h.not_gt (e.mpr k)
  · exact iff_of_false (mul_neg_of_pos_of_neg h k).not_gt fun e ↦ k.not_gt (e.mp h)
  · exact iff_of_true (mul_pos h k) (iff_of_true h k)

theorem diff_sign {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    x * y < 0 ↔ ¬(0 < x ↔ 0 < y) := by
  rw [← same_sign hx hy, not_lt]
  exact ⟨le_of_lt, fun h ↦ lt_of_le_of_ne h (mul_ne_zero hx hy)⟩

theorem same_trans {x y z : ℝ} (h : 0 < x * y) (k : 0 < y * z) : 0 < x * z := by
  obtain ⟨hx, hy⟩ := mul_ne_zero_iff.mp h.ne'
  have hz := (mul_ne_zero_iff.mp k.ne').2
  exact (same_sign hx hz).mpr (((same_sign hx hy).mp h).trans ((same_sign hy hz).mp k))

/-- Strict separation by the line through the first two points. -/
def Split (a b p q : Plane) : Prop := turn a b p * turn a b q < 0

/-- A crossing in the relative interiors of two segments. -/
def Cross (a b p q : Plane) : Prop := Split a b p q ∧ Split p q a b

/-- The three sides see a point on the same side, in cyclic order. -/
def Inside (a b c p : Plane) : Prop :=
  0 < turn a b p * turn b c p ∧ 0 < turn b c p * turn c a p

variable {a b c p q : Plane}

theorem Split.swap (h : Split a b p q) : Split b a p q := by
  rw [Split, turn_swap a b p, turn_swap a b q, neg_mul_neg]
  exact h

theorem Split.flip (h : Split a b p q) : Split a b q p := by
  rwa [Split, mul_comm]

theorem Cross.symm (h : Cross a b p q) : Cross p q a b := ⟨h.2, h.1⟩

theorem Cross.swap (h : Cross a b p q) : Cross b a p q := ⟨h.1.swap, h.2.flip⟩

theorem Cross.flip (h : Cross a b p q) : Cross a b q p := ⟨h.1.flip, h.2.swap⟩

theorem Inside.rot (h : Inside a b c p) : Inside b c a p := by
  refine ⟨h.2, ?_⟩
  rw [mul_comm]
  exact same_trans h.1 h.2

theorem Inside.start (h : Inside a b c p) : 0 < turn a b p * turn a b c := by
  rw [← turn_add a b c p, mul_add, mul_add]
  exact add_pos (add_pos_of_nonneg_of_pos (mul_self_nonneg _) h.1) (same_trans h.1 h.2)

theorem Inside.finish (h : Inside a b c p) : 0 < turn c a p * turn a b c := by
  have e := h.rot.rot.start
  rwa [turn_rot b c a, turn_rot a b c] at e

theorem Inside.mid (h : Inside a b c p) : 0 < turn b c p * turn a b c := by
  have e := h.rot.start
  rwa [turn_rot a b c] at e

theorem inside_of_same (ha : 0 < turn a b p * turn a b c)
    (hb : 0 < turn b c p * turn a b c) (hc : 0 < turn c a p * turn a b c) :
    Inside a b c p := by
  exact ⟨same_trans ha (by rw [mul_comm]; exact hb), same_trans hb (by rw [mul_comm]; exact hc)⟩

theorem Inside.sw (h : Inside a b c p) : Inside a c b p := by
  rw [Inside, turn_swap c a p, turn_swap b c p, turn_swap a b p, neg_mul_neg, neg_mul_neg]
  exact ⟨by rw [mul_comm]; exact h.2, by rw [mul_comm]; exact h.1⟩

end

/-!
## Supported homeomorphisms

Fixing every point outside a set implies that the set maps to itself.
This description is stable under inverse and is convenient for
conjugations between regions of support.
-/

section

variable {X : Type*} [TopologicalSpace X]

/-- A map fixes every point outside the given set. -/
def Supported (f : X ≃ₜ X) (U : Set X) : Prop := ∀ x ∉ U, f x = x

theorem supported_refl (U : Set X) : Supported (Homeomorph.refl X) U := fun _ _ ↦ rfl

namespace Supported

variable {f g : X ≃ₜ X} {U V : Set X}

theorem mono (h : Supported f U) (e : U ⊆ V) : Supported f V :=
  fun x hx ↦ h x (mt (@e x) hx)

theorem symm (h : Supported f U) : Supported f.symm U := by
  intro x hx
  apply f.injective
  rw [f.apply_symm_apply, h x hx]

theorem trans (h : Supported f U) (k : Supported g U) : Supported (f.trans g) U := by
  intro x hx
  rw [Homeomorph.trans_apply, h x hx, k x hx]

theorem mapsTo (h : Supported f U) : MapsTo f U U := by
  intro x hx
  by_contra he
  have e : f x = x := f.injective (h _ he)
  exact he (e.symm ▸ hx)

theorem conjugate (h : Supported f U) (g : X ≃ₜ X) :
    Supported ((g.symm.trans f).trans g) (g '' U) := by
  intro x hx
  have hh : g.symm x ∉ U := fun h' ↦ hx ⟨_, h', g.apply_symm_apply x⟩
  simp only [Homeomorph.trans_apply, h _ hh, g.apply_symm_apply]

end Supported

/-- The open rectangle between two vertical and two horizontal lines. -/
def box (s t d u : ℝ) : Set Plane := Ioo s t ×ˢ Ioo d u

/-- The same rectangle with its two vertical sides. -/
def slab (s t d u : ℝ) : Set Plane := Icc s t ×ˢ Ioo d u

theorem open_box {s t d u : ℝ} : IsOpen (box s t d u) := isOpen_Ioo.prod isOpen_Ioo

theorem box_subset_slab {s t d u : ℝ} : box s t d u ⊆ slab s t d u :=
  prod_mono Ioo_subset_Icc_self Subset.rfl

end

/-!
## Stability of open constraints

The tube lemma allows the two endpoints of a segment to move while
it stays in an open set.
-/

section

theorem compact_tube {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {K : Set Y} (hK : IsCompact K) {a : X} {W : Set (X × Y)}
    (hW : IsOpen W) (h : ∀ y ∈ K, (a, y) ∈ W) :
    ∀ᶠ b in 𝓝 a, ∀ y ∈ K, (b, y) ∈ W := by
  obtain ⟨u, v, hu, _, hau, hKv, huv⟩ := generalized_tube_lemma
    (isCompact_singleton (x := a)) hK hW (by rintro ⟨_, y⟩ ⟨rfl, hy⟩; exact h y hy)
  exact (hu.eventually_mem (hau rfl)).mono fun _ hb y hy ↦ huv ⟨hb, hKv hy⟩


theorem stable_stroke {O : Set Plane} (hO : IsOpen O) {a b : Plane} (h : stroke a b ⊆ O) :
    ∀ᶠ p : Plane × Plane in 𝓝 (a, b), stroke p.1 p.2 ⊆ O := by
  let W : Set ((Plane × Plane) × ℝ) := {z | mix z.1.1 z.1.2 z.2 ∈ O}
  have hw : IsOpen W := hO.preimage (show Continuous
    (fun z : (Plane × Plane) × ℝ ↦ mix z.1.1 z.1.2 z.2) by unfold mix; fun_prop)
  have h₀ : ∀ z ∈ Icc (0 : ℝ) 1, ((a, b), z) ∈ W := fun z hz ↦ h ⟨z, hz, rfl⟩
  filter_upwards [compact_tube isCompact_Icc hw h₀] with p hp
  rintro _ ⟨z, hz, rfl⟩
  exact hp z hz

theorem small_strokes {O : Set Plane} (hO : IsOpen O) (x : Plane) (hx : x ∈ O) :
    ∃ V : Set Plane, IsOpen V ∧ x ∈ V ∧ ∀ a ∈ V, ∀ b ∈ V, stroke a b ⊆ O := by
  have h : stroke x x ⊆ O := by
    rintro _ ⟨z, _, rfl⟩
    have e : mix x x z = x := by ext <;> simp only [mix] <;> ring
    exact e.symm ▸ hx
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (stable_stroke hO h)
  obtain ⟨A, hA, ha, hxA⟩ := mem_nhds_iff.mp hu
  obtain ⟨B, hB, hb, hxB⟩ := mem_nhds_iff.mp hv
  exact ⟨_, ha.inter hb, ⟨hxA, hxB⟩, fun a h₁ b h₂ ↦ @huv (a, b) ⟨hA h₁.1, hB h₂.2⟩⟩

end

/-!
## The algebra of local motions

Conjugation moves the set of support. Two homeomorphisms supported
in disjoint sets commute, and bounds on their displacements pass
unchanged to their composition.
-/

section

variable {X : Type*} [TopologicalSpace X] {f g : X ≃ₜ X} {U V : Set X}

theorem supported_one (U : Set X) : Supported 1 U := supported_refl _

theorem Supported.inv (h : Supported f U) : Supported f⁻¹ U := h.symm

theorem Supported.mul (h : Supported f U) (k : Supported g U) : Supported (f * g) U :=
  k.trans h

theorem Supported.conj (h : Supported f U) (g : X ≃ₜ X) :
    Supported (g * f * g⁻¹) (g '' U) := h.conjugate g

theorem Supported.conj_inv (h : Supported f U) (g : X ≃ₜ X) :
    Supported (g⁻¹ * f * g) (g ⁻¹' U) := by
  intro x hx
  rw [Homeomorph.mul_apply, Homeomorph.mul_apply, h _ hx, Homeomorph.inv_apply,
    Homeomorph.symm_apply_apply]

theorem Supported.commute (h : Supported f U) (k : Supported g V) (e : Disjoint U V) :
    Commute f g := by
  ext x
  simp only [Homeomorph.mul_apply]
  by_cases hx : x ∈ V
  · rw [h _ (disjoint_left.mp e.symm (k.mapsTo hx)), h _ (disjoint_left.mp e.symm hx)]
  rw [k _ hx, k _ (show f x ∉ V from fun hv ↦ hx (by
    have he := h.inv _ (fun hu ↦ disjoint_left.mp e hu hv)
    rw [Homeomorph.inv_apply, Homeomorph.symm_apply_apply] at he
    exact he.symm ▸ hv))]

/-- The group of plane motions. -/
abbrev Motion := Plane ≃ₜ Plane

/-- A uniform displacement bound. -/
def Short (f : Motion) (ε : ℝ) : Prop := ∀ p, dist (f p) p < ε

theorem short_one {ε : ℝ} (h : 0 < ε) : Short 1 ε := by
  intro p
  simpa using h

theorem Short.inv {ε : ℝ} {f : Motion} (h : Short f ε) : Short f⁻¹ ε := by
  intro p
  simpa [dist_comm] using h (f.symm p)

theorem Short.mul {ε : ℝ} {f g : Motion} {U V : Set Plane}
    (hf : Short f ε) (hg : Short g ε)
    (hs : Supported f U) (ht : Supported g V) (e : Disjoint U V) :
    Short (f * g) ε := by
  intro p
  rw [Homeomorph.mul_apply]
  by_cases hp : p ∈ V
  · rw [hs _ (fun hu ↦ disjoint_left.mp e hu (ht.mapsTo hp))]
    exact hg p
  rw [ht p hp]
  exact hf p

/-- All homeomorphisms supported in A belong to V. -/
def Controls (V : Set Motion) (A : Set Plane) : Prop := ∀ f, Supported f A → f ∈ V

/-- Canvas on which the local motions are performed. -/
def canvas : Set Plane := box (-4) 4 (-4) 4

end

/-!
## Polygonal crossings

Crossings are recorded by their vertices and by open constraints on their
edges. The weak inequalities on the two walls allow repeated vertices.
-/

section

variable {s t d u r : ℝ} {a b : Plane}

theorem mix_icc {a b : ℝ} (ha : a ∈ Icc s t) (hb : b ∈ Icc s t) (hr : r ∈ Icc 0 1) :
    (1 - r) * a + r * b ∈ Icc s t := by
  constructor
  · linarith only [mul_le_mul_of_nonneg_left ha.1 (sub_nonneg.mpr hr.2),
      mul_le_mul_of_nonneg_left hb.1 hr.1]
  linarith only [mul_le_mul_of_nonneg_left ha.2 (sub_nonneg.mpr hr.2),
    mul_le_mul_of_nonneg_left hb.2 hr.1]

theorem mix_ioo {a b : ℝ} (ha : a ∈ Ioo s t) (hb : b ∈ Ioo s t) (hr : r ∈ Icc 0 1) :
    (1 - r) * a + r * b ∈ Ioo s t := by
  rcases hr.1.eq_or_lt with h | h
  · simpa [← h] using ha
  constructor
  · linarith only [mul_le_mul_of_nonneg_left ha.1.le (sub_nonneg.mpr hr.2),
      mul_lt_mul_of_pos_left hb.1 h]
  linarith only [mul_le_mul_of_nonneg_left ha.2.le (sub_nonneg.mpr hr.2),
    mul_lt_mul_of_pos_left hb.2 h]

theorem mix_slab (ha : a ∈ slab s t d u) (hb : b ∈ slab s t d u) (hr : r ∈ Icc 0 1) :
    mix a b r ∈ slab s t d u := ⟨mix_icc ha.1 hb.1 hr, mix_ioo ha.2 hb.2 hr⟩

theorem mix_box (ha : a ∈ box s t d u) (hb : b ∈ box s t d u) (hr : r ∈ Icc 0 1) :
    mix a b r ∈ box s t d u := ⟨mix_ioo ha.1 hb.1 hr, mix_ioo ha.2 hb.2 hr⟩

theorem prefix_stroke (hr : r ∈ Icc 0 1) : stroke a (mix a b r) ⊆ stroke a b := by
  rintro x ⟨z, hz, rfl⟩
  refine ⟨z * r, ⟨mul_nonneg hz.1 hr.1, (mul_le_of_le_one_left hr.1 hz.2).trans hr.2⟩, ?_⟩
  ext <;> simp only [mix] <;> ring

theorem suffix_stroke (hr : r ∈ Icc 0 1) : stroke (mix a b r) b ⊆ stroke a b := by
  rintro x ⟨z, hz, rfl⟩
  refine ⟨(1 - z) * r + z * 1, mix_icc hr (right_mem_Icc.mpr zero_le_one) hz, ?_⟩
  ext <;> simp only [mix] <;> ring

/-- A polygonal route joining the two walls and staying in an open set. -/
structure Route (s t d u : ℝ) (O : Set Plane) (P : ℕ → Plane) (N : ℕ) : Prop where
  /-- The first vertex is on the left wall. -/
  start : (P 0).1 = s
  /-- The last vertex is on the right wall. -/
  finish : (P N).1 = t
  /-- Every vertex lies in the slab. -/
  slab : ∀ i ≤ N, P i ∈ SurfaceMinimal.slab s t d u
  /-- Every edge lies in the prescribed set. -/
  edge : ∀ i < N, stroke (P i) (P (i + 1)) ⊆ O

end

/-!
## Piecewise affine motions of an interval

The peak of a tent function can be moved without changing the heights
of corresponding points. This identity gives a continuous inverse even
when the width changes continuously and collapses to zero.
-/

section

/-- A tent of height v at zero with slopes 1/l and −1/r, cut off at zero. -/
def tent (l r v t : ℝ) : ℝ := max 0 (min (v + t / l) (v - t / r))

theorem tent_nonneg (l r v t) : 0 ≤ tent l r v t := le_max_left _ _

theorem tent_pos {l r v t : ℝ} : 0 < tent l r v t ↔ 0 < v + t / l ∧ 0 < v - t / r := by
  simp [tent]

theorem tent_top {l r v t : ℝ} (hl : 0 < l) (hr : 0 < r) (hv : 0 ≤ v) :
    tent l r v t ≤ v := by
  apply max_le hv
  rcases le_total t 0 with ht | ht
  · exact min_le_of_left_le (add_le_of_nonpos_right (div_nonpos_of_nonpos_of_nonneg ht hl.le))
  exact min_le_of_right_le (sub_le_self _ (div_nonneg ht hr.le))

private theorem same_tent {a b u v y : ℝ} (h : y = max 0 (min a b))
    (h₁ : 0 < u) (h₂ : 0 < v) :
    max 0 (min (y + u * (a - y)) (y + v * (b - y))) = y := by
  have hy : 0 ≤ y := h ▸ le_max_left _ _
  rcases le_or_gt (min a b) 0 with he | he
  · rw [max_eq_left he] at h
    rw [h, max_eq_left]
    rcases min_le_iff.mp he with ha | hb
    · exact min_le_of_left_le (by simpa using mul_nonpos_of_nonneg_of_nonpos h₁.le ha)
    exact min_le_of_right_le (by simpa using mul_nonpos_of_nonneg_of_nonpos h₂.le hb)
  rw [max_eq_right he.le] at h
  rcases le_total a b with ha | hb
  · rw [min_eq_left ha] at h
    rw [h, sub_self, mul_zero, add_zero, min_eq_left (le_add_of_nonneg_right
      (mul_nonneg h₂.le (sub_nonneg.mpr ha))), max_eq_right (h ▸ hy)]
  rw [min_eq_right hb] at h
  rw [h, sub_self, mul_zero, add_zero, min_eq_right (le_add_of_nonneg_right
    (mul_nonneg h₁.le (sub_nonneg.mpr hb))), max_eq_right (h ▸ hy)]

theorem tent_slide {l r d : ℝ} (hl : 0 < l) (hr : 0 < r) (hd : 0 < l + d) (he : 0 < r - d)
    (v t : ℝ) :
    tent (l + d) (r - d) v (t + d * tent l r v t - d * v) = tent l r v t := by
  let y := tent l r v t
  have h₁ : v + (t + d * y - d * v) / (l + d) =
      y + l / (l + d) * (v + t / l - y) := by field_simp; ring
  have h₂ : v - (t + d * y - d * v) / (r - d) =
      y + r / (r - d) * (v - t / r - y) := by field_simp; ring
  rw [tent, h₁, h₂]
  exact same_tent (a := v + t/l) (b := v - t/r) rfl (div_pos hl hd) (div_pos hr he)

theorem tent_unSlide {l r d : ℝ} (hl : 0 < l) (hr : 0 < r) (hd : 0 < l + d)
    (he : 0 < r - d) (v t : ℝ) :
    tent l r v (t - d * tent (l + d) (r - d) v (t - d * v)) =
      tent (l + d) (r - d) v (t - d * v) := by
  have h := tent_slide hd he (d := -d) (by simpa using hl) (by simpa using hr) v (t - d * v)
  rw [add_neg_cancel_right, sub_neg_eq_add, sub_add_cancel, neg_mul, neg_mul] at h
  convert h using 2
  ring

end

end
end TopologyByExample.SurfaceMinimal
