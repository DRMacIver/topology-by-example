/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Slide

/-!
# Drawing a pointed chain inside the plane

Reparametrize the horizontal axis separately on each side of the origin
and shear it into two downward diagonals. The horizontal shifts on each
level give the desired drawing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- Signed time on the two arms. -/
def tempo (L R : Track) (x : ℝ) := if x ≤ 0 then -L.rate (-x) else R.rate x

theorem tempo_left (L R : Track) {x : ℝ} (hx : 0 ≤ x) :
    tempo L R (-x) = -L.rate x := by simp [tempo, hx]

theorem tempo_right (L R : Track) {x : ℝ} (hx : 0 ≤ x) : tempo L R x = R.rate x := by
  rcases hx.eq_or_lt with rfl | h
  · simp [tempo, L.rate_zero, R.rate_zero]
  simp [tempo, not_le.mpr h]

theorem tempo_strict (L R : Track) : StrictMono (tempo L R) := by
  intro x y h
  unfold tempo
  split_ifs with hx hy hy
  · exact neg_lt_neg (L.strict (neg_lt_neg h))
  · have h' : 0 < R.rate y := by simpa [R.rate_zero] using R.strict (lt_of_not_ge hy)
    exact lt_of_le_of_lt (neg_nonpos.mpr (L.rate_nonneg (neg_nonneg.mpr hx))) h'
  · exact (hx (h.le.trans hy)).elim
  exact R.strict h

theorem tempo_continuous (L R : Track) : Continuous (tempo L R) := by
  exact (L.rate_cont.comp continuous_id.neg).neg.if_le R.rate_cont continuous_id
    continuous_const (fun x hx ↦ by simp [show x = 0 from hx, L.rate_zero, R.rate_zero])

/-- Strictly increasing horizontal reparametrization, followed by a vertical shear. -/
def crease (L R : Track) (η : ℝ) (hη : 0 < η) : Chart where
  fn z := (η * tempo L R z.1, z.2 - |η * tempo L R z.1|)
  cont := by
    have h : Continuous fun z : Plane ↦ η * tempo L R z.1 :=
      continuous_const.mul ((tempo_continuous L R).comp continuous_fst)
    exact h.prodMk (continuous_snd.sub h.abs)
  inj := by
    rintro ⟨x, y⟩ ⟨x', y'⟩ he
    change (η * tempo L R x, y - |η * tempo L R x|) =
      (η * tempo L R x', y' - |η * tempo L R x'|) at he
    obtain ⟨hx, hy⟩ := Prod.mk.inj he
    have heq := (tempo_strict L R).injective (mul_left_cancel₀ hη.ne' hx)
    subst x'
    exact Prod.ext rfl (sub_left_inj.mp hy)
  fix y _ := by simp [tempo_right _ _ le_rfl, R.rate_zero]

/-- Draw a pointed chain along ordered tracks. -/
def draw (L R : Track) (η : ℝ) (ho : ∀ t, L.pos t ≤ R.pos t) (hη : 0 < η) : Chart :=
  (openGap L R η ho hη).comp (crease L R η hη)

theorem draw_left {L R : Track} {η x : ℝ} (ho : ∀ t, L.pos t ≤ R.pos t) (hη : 0 < η)
    (hx : 0 ≤ x) : (draw L R η ho hη).fn (-x, 0) =
      (L.pos (L.rate x) - η * L.rate x, -(η * L.rate x)) := by
  simp only [draw, Chart.comp, comp_apply, crease, tempo_left L R hx, mul_neg, abs_neg,
    abs_of_nonneg (mul_nonneg hη.le (L.rate_nonneg hx)), zero_sub]
  exact openGap_left ho hη (L.rate_nonneg hx)

theorem draw_right {L R : Track} {η x : ℝ} (ho : ∀ t, L.pos t ≤ R.pos t) (hη : 0 < η)
    (hx : 0 ≤ x) : (draw L R η ho hη).fn (x, 0) =
      (R.pos (R.rate x) + η * R.rate x, -(η * R.rate x)) := by
  simp only [draw, Chart.comp, comp_apply, crease, tempo_right L R hx,
    abs_of_nonneg (mul_nonneg hη.le (R.rate_nonneg hx)), zero_sub]
  exact openGap_right ho hη (R.rate_nonneg hx)

end TopologyByExample.Accessible
