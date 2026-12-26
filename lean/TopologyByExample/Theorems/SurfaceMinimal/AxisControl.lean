/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Chart
public import TopologyByExample.Theorems.SurfaceMinimal.Moves
public import TopologyByExample.Theorems.SurfaceMinimal.Straighten
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Control of horizontal segments and bands

Given controlled thin crossings, straighten the segments of a fine
subdivision simultaneously. The resulting control of horizontal lines
allows the support of a push to be compressed into a narrow band.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Turning controlled crossings into controlled straight segments

Bend a sloped chord into the open crossing. A uniformly small vertical
shear corrects the slope, with room to keep the conjugated motion in
an arbitrarily narrow prescribed rectangle.
-/

section

variable {B : Set (Set Motion)} {V : Set Motion} {s t r : ℝ}

theorem Scale.ribbon (h : Scale B) (k : Through B) (hV : V ∈ B)
    (hs : 1 / 4 ≤ s) (hst : s < t) (ht : t ≤ 3 / 4) (hr : 0 < r) :
    ∃ f : Motion, Supported f (box s t (-r) r) ∧ Calm V (f '' axis s t 0) := by
  obtain ⟨W, hW, hw⟩ := h.shrink hV
  obtain ⟨ε, hε, he⟩ := h.tiny hW
  obtain ⟨η, hη, hh⟩ := exists_between
    (lt_min (half_pos hr) (lt_min hε (show (0 : ℝ) < 1 by norm_num)))
  obtain ⟨h₁, h₂, h₃⟩ := show η < r/2 ∧ η < ε ∧ η < 1 from
    (lt_min_iff.mp hh).imp_right lt_min_iff.mp
  obtain ⟨O, hO, ho, a, b, hab, γ, hc, ha, hb, hy, hγ⟩ := k W hW η hη
  obtain ⟨g, hg, y, hys, z, hzs, hgo⟩ := straighten hO hab γ hc
    (ha.trans hs) hst (ht.trans hb) hy hγ
  obtain ⟨f, hv, hf, hsh, hm⟩ := tilt (by linarith) hst (by linarith) hys hzs h₃.le
  have hf' := he f hf (fun p ↦ (hsh p).trans h₂)
  have hsub : f ⁻¹' box s t (-η) η ⊆ box s t (-r) r := by
    intro p hp
    have he' := (le_max_right _ _).trans_lt (show max (dist (f p).1 p.1)
      (dist (f p).2 p.2) < η by rw [← Prod.dist_eq]; exact hsh p)
    rw [Real.dist_eq, abs_lt] at he'
    exact ⟨by rw [← hv p]; exact hp.1,
      by linarith [hp.2.1, he'.2], by linarith [hp.2.2, he'.1]⟩
  refine ⟨_, (hg.conj_inv f).mono hsub, f ⁻¹' O, hO.preimage f.continuous, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    simpa only [mem_preimage, Homeomorph.mul_apply, Homeomorph.inv_apply,
      Homeomorph.apply_symm_apply] using hgo (hm hp)
  rw [← f.image_symm]
  exact hw.translate (hw.inv hf') ho

end

/-!
## Straightening several adjacent segments simultaneously

As the supports are disjoint, the product agrees with each motion
on its own segment, and inherits the same uniform displacement bound.
-/

section

variable {B : Set (Set Motion)} {V : Set Motion} {ε r : ℝ}

theorem Scale.assemble (h : Scale B) (k : Through B) (hV : V ∈ B)
    (g : Grid (1 / 4) (3 / 4) ε) (hr : 0 < r) (hr' : r + r ≤ ε) :
    ∃ f : Motion, Supported f (box (1 / 4) (3 / 4) (-r) r) ∧ Short f ε ∧
      ∀ i < g.n, Calm V (f '' axis (g.x i) (g.x (i + 1)) 0) := by
  have he := g.pos.trans g.small
  suffices ∀ n ≤ g.n, ∃ f : Motion, Supported f (box (1 / 4) (g.x n) (-r) r) ∧
      Short f ε ∧ ∀ i < n, Calm V (f '' axis (g.x i) (g.x (i + 1)) 0) by
    simpa only [g.finish] using this g.n le_rfl
  intro n
  induction n with
  | zero => exact fun _ ↦ ⟨1, supported_one _, short_one he, by simp⟩
  | succ n ih =>
    intro hn
    obtain ⟨f, hf, hs, hc⟩ := ih (Nat.le_of_succ_le hn)
    have hst := g.mono (Nat.lt_succ_self n)
    obtain ⟨q, hq, hq'⟩ := h.ribbon k hV (g.left _) hst (g.right _ hn) hr
    have hqs := short_box hq he (by rw [g.next]; linarith [g.small]) (by linarith)
    have hd : Disjoint (box (1 / 4) (g.x n) (-r) r) (box (g.x n) (g.x (n+1)) (-r) r) :=
      disjoint_left.mpr fun _ ha hb ↦ ha.1.2.not_gt hb.1.1
    refine ⟨f * q,
      (hf.mono (prod_mono (Ioo_subset_Ioo le_rfl hst.le) Subset.rfl)).mul
        (hq.mono (prod_mono (Ioo_subset_Ioo (g.left _) le_rfl) Subset.rfl)),
      hs.mul hqs hf hq hd, ?_⟩
    intro i hi
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hi'
    · have e : EqOn (f * q : Motion) q (axis (g.x i) (g.x (i+1)) 0) := by
        intro p hp
        rw [Homeomorph.mul_apply]
        apply hf
        by_cases hm : p ∈ box (g.x i) (g.x (i+1)) (-r) r
        · exact disjoint_left.mp hd.symm (hq.mapsTo hm)
        rw [hq _ hm]
        exact fun hn' ↦ hp.1.1.not_gt hn'.1.2
      rw [image_congr e]
      exact hq'
    have e : EqOn (f * q : Motion) f (axis (g.x i) (g.x (i+1)) 0) := by
      intro p hp
      exact congrArg f (hq p (fun hp' ↦
        (hp.1.2.trans (g.mono.monotone hi')).not_gt hp'.1.1))
    rw [image_congr e]
    exact hc i hi'

end

/-!
## Control along an entire horizontal segment

After simultaneous straightening, successive stretches cover the
segment. Control of their conjugates costs only one factor chosen at
the outset, since the number of stretches is fixed before they are
chosen.
-/

section

variable {B : Set (Set Motion)} {V : Set Motion} {ε : ℝ}

private theorem grow (g : Grid (1 / 4) (3 / 4) ε) {D : Set Plane} (hD : IsOpen D)
    (hd : ((1 / 4, 0) : Plane) ∈ D) (F : Motion)
    (hf : ∀ i < g.n, Calm V (F '' axis (g.x i) (g.x (i + 1)) 0)) :
    ∃ f : Motion, axis (1 / 4) (3 / 4) 0 ⊆ f '' D ∧ Steps V g.n (F * f * F⁻¹) := by
  suffices ∀ n ≤ g.n, ∃ f : Motion, axis (1 / 4) (g.x n) 0 ⊆ f '' D ∧
      Steps V n (F * f * F⁻¹) by simpa only [g.finish] using this g.n le_rfl
  intro n
  induction n with
  | zero =>
    intro _
    refine ⟨1, axis_subset ?_, by simpa using Steps.nil (U := V)⟩
    intro x hx
    rw [g.start, Icc_self] at hx
    exact ⟨_, hd, by rw [show x = _ from hx]; rfl⟩
  | succ n ih =>
    intro hn
    obtain ⟨f, h₁, h₂⟩ := ih (Nat.le_of_succ_le hn)
    obtain ⟨O, hO, hc, ho⟩ := hf n hn
    obtain ⟨q, hq, hq'⟩ := stretch (g.left n) (g.mono (Nat.lt_succ_self n))
      (f.isOpenMap D hD) (hO.preimage F.continuous) h₁ (image_subset_iff.mp hc)
    refine ⟨q * f, by rw [← image_comp] at hq'; exact hq', ?_⟩
    have he := hq.conj F
    rw [image_preimage_eq O F.surjective] at he
    simpa [mul_assoc] using Steps.cons (ho _ he) h₂

theorem Scale.point (h : Scale B) (hV : V ∈ B) {p : Plane} (hp : p ∈ canvas) :
    ∃ D : Set Plane, IsOpen D ∧ p ∈ D ∧ Controls V D := by
  obtain ⟨ε, hε, he⟩ := h.tiny hV
  refine ⟨canvas ∩ Metric.ball p (ε/2), open_box.inter Metric.isOpen_ball,
    ⟨hp, Metric.mem_ball_self (half_pos hε)⟩, ?_⟩
  intro f hf
  apply he _ (hf.mono inter_subset_left)
  intro x
  by_cases hx : x ∈ canvas ∩ Metric.ball p (ε/2)
  · have h₁ := Metric.mem_ball.mp hx.2
    have h₂ := Metric.mem_ball.mp (hf.mapsTo hx).2
    linarith [dist_triangle_right (f x) x p]
  simpa [hf _ hx] using hε

theorem Scale.horizontal (h : Scale B) (k : Through B) (hV : V ∈ B) :
    Calm V (axis (1 / 4) (3 / 4) 0) := by
  obtain ⟨W, hW, hw⟩ := h.shrink hV
  obtain ⟨D, hD, hd, h'⟩ := h.point hW (p := (1/4, 0)) (by norm_num [canvas, box])
  obtain ⟨U, hU, hu⟩ := h.shrink hW
  obtain ⟨ε, hε, he⟩ := h.tiny hU
  obtain ⟨g⟩ := Grid.exists_grid (show (1:ℝ)/4 < 3/4 by norm_num) hε
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min (half_pos hε) (show (0:ℝ) < 1 by norm_num))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hr'
  obtain ⟨Z, hZ, _, hz⟩ := h.steps hU g.n
  obtain ⟨F, hF, hs, hc⟩ := h.assemble k hZ g hr (by linarith)
  obtain ⟨f, hf, hh⟩ := grow g hD hd F hc
  have hFc : Supported F canvas := hF.mono
    (prod_mono (Ioo_subset_Ioo (by norm_num) (by norm_num))
      (Ioo_subset_Ioo (by linarith) (by linarith)))
  exact ⟨_, f.isOpenMap _ hD, hf, hw.translate (hu.undo (he _ hFc hs) (hz _ hh)) h'⟩

theorem Scale.level (h : Scale B) (k : Through B) (hV : V ∈ B) {y : ℝ} (hy : |y| < 1) :
    Calm V (axis (1 / 4) (3 / 4) y) := by
  obtain ⟨f, hf, hm⟩ := lift_axis (s := 1/4) (t := 3/4)
    (by norm_num) (by norm_num) (by norm_num) hy
  obtain ⟨U, hU, hu⟩ := h.conjugate hV f hf
  obtain ⟨O, hO, ho, h'⟩ := h.horizontal k hU
  refine ⟨_, f.isOpenMap O hO, hm.trans (image_mono ho), ?_⟩
  intro g hg
  have ht := hg.conj_inv f
  rw [Set.preimage_image_eq _ f.injective] at ht
  simpa [mul_assoc] using hu _ (h' _ ht)

end

/-!
## Compressing a horizontal motion

Within a thin band a horizontal motion can push every point of a
fixed interval past its right endpoint. A short vertical motion
compresses its support into an arbitrarily small neighbourhood of
the middle horizontal segment.
-/

section

/-- A motion preserving height and moving only to the right. -/
def Forward (f : Motion) : Prop := ∀ p, (f p).2 = p.2 ∧ p.1 ≤ (f p).1

/-- The horizontal displacement needed on one line. -/
def Push (f : Motion) (y : ℝ) : Prop := ∀ p : Plane, p.2 = y → 3 / 8 ≤ p.1 → 1 / 2 ≤ (f p).1

theorem Forward.mul {f g : Motion} (hf : Forward f) (hg : Forward g) :
    Forward (f * g) := fun p ↦ ⟨(hf _).1.trans (hg p).1, (hg p).2.trans (hf _).2⟩

theorem Push.mul_left {f g : Motion} {y : ℝ} (h : Push f y) (k : Forward g) :
    Push (g * f) y := fun p hp hx ↦ (h p hp hx).trans (k _).2

theorem Push.mul_right {f g : Motion} {y : ℝ} (h : Push f y) (k : Forward g) :
    Push (f * g) y := fun p hp hx ↦ h (g p) ((k p).1.trans hp) (hx.trans (k p).2)

private theorem push_band {r : ℝ} (y : ℝ) (hr : 0 < r) :
    ∃ g : Motion, Forward g ∧ Supported g (box (1/4) (3/4) (y - 3*r/2) (y + 3*r/2)) ∧
      ∀ z, |z - y| ≤ r → Push g z := by
  let e := slide (1/4) (3/8) (3/4) y r (3*r/2) (1/4)
    (by norm_num) (by norm_num) (by norm_num)
  have he : Forward e.horizontal := fun p ↦ ⟨rfl, slide_advance _ _ _ p⟩
  refine ⟨_, he, slide_supported _ _ _ (by linarith), ?_⟩
  intro z hz p hp hx
  by_cases hh : 1/2 ≤ p.1
  · exact hh.trans (he p).2
  rw [Shear.horizontal_apply]
  dsimp only [e, slide]
  rw [hp, plateau_one (by linarith) hz, mul_one]
  have ht : 1/2 ≤ tent (3/8 - 1/4) (3/4 - 3/8) 1 (p.1 - 3/8) := by
    apply le_max_of_le_right
    apply le_min <;> field_simp <;> linarith
  linarith

theorem Scale.band {B : Set (Set Motion)} {V : Set Motion} {r y : ℝ}
    (h : Scale B) (k : Through B) (hV : V ∈ B) (hy : |y| < 1) (hr : 0 < r) :
    ∃ f g : Motion, Supported f (box (-2) 2 (y - 2*r) (y + 2*r)) ∧ Vertical f ∧
      Supported g (box (-2) 2 (y - 2*r) (y + 2*r)) ∧ Forward g ∧
      (∀ z, |z - y| ≤ r → Push g z) ∧ f * g * f⁻¹ ∈ V := by
  obtain ⟨O, hO, ho, hc⟩ := h.level k hV hy
  obtain ⟨δ, hδ, _, hd⟩ := axis_box (by norm_num) hO ho
  obtain ⟨f, hv, hf, hm⟩ := squeeze (a := 3*r/2) (b := 2*r)
    (by linarith) (by linarith) hδ y
  obtain ⟨g, hg, hs, hpush⟩ := push_band y hr
  refine ⟨f, g, hf, hv, hs.mono (prod_mono
    (Ioo_subset_Ioo (by norm_num) (by norm_num)) (Ioo_subset_Ioo (by linarith) (by linarith))),
    hg, hpush, hc _ ((hs.conj f).mono ?_)⟩
  rintro _ ⟨p, hp, rfl⟩
  apply hd
  have hx := hp.1
  have hz := abs_lt.mp (hm p (abs_le.mpr ⟨by linarith [hx.1], by linarith [hx.2]⟩)
    (abs_le.mpr ⟨by linarith [hp.2.1], by linarith [hp.2.2]⟩))
  exact ⟨by rw [hv]; exact Ioo_subset_Icc_self hx,
    by linarith [hz.1], by linarith [hz.2]⟩

end

end
end TopologyByExample.SurfaceMinimal
