/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.Minc.Cut
public import TopologyByExample.Spaces.Minc.Local
public import TopologyByExample.Spaces.Minc.Localization
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A locally connected separator of three-space with the fixed-point property

Expanding a double square around the truncated inner channel would
produce a map into the separator of odd parity, which is impossible.
The construction is inspired by Minc's solution of Borsuk's problem
in Fundamenta Mathematicae 107 (1980), 1–20.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## Parity of large enclosing surfaces

The vertical coordinate in the straightening map increases strictly.
On the central horizontal plane the difference from the image of the
centre is a positive scalar multiple. Thus the large surface around
that centre has the parity of the standard shell.
-/

section

open Set Function Filter Topology

/-- Odd parity of a map on the standard enclosing surface. -/
def OddOn (g : Point → Point) :=
  Parity (fun b p ↦ g (Shell.shell.val b p)) 1

theorem OddOn.move {f g : Point → Point} (h : OddOn f) (H : unitInterval × Point → Point)
    (hc : Continuous H) (he : ∀ t w, ‖w‖ = 1 → H (t, w) ≠ 0)
    (h₀ : ∀ w, H (0, w) = f w) (h₁ : ∀ w, H (1, w) = g w) : OddOn g :=
  Parity.homotopy h (fun b x ↦ H (x.1, Shell.shell.val b x.2))
    (fun b ↦ hc.comp (continuous_fst.prodMk ((Shell.shell.cont b).comp continuous_snd)))
    (fun _ p hp ↦ by rw [Shell.shell.glue p hp])
    (fun b x ↦ he _ _ (Shell.norm_shell b x.2))
    (fun _ _ ↦ h₀ _) (fun _ _ ↦ h₁ _)

theorem sphere_scale {w : Point} (hw : ‖w‖ = 1) {k : ℝ} (hk : 0 ≤ k) : ‖k • w‖ = k := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hk, hw, mul_one]

theorem slope_pos (t : unitInterval) {k : ℝ} (hk : 0 < k) : 0 < 1 - (t : ℝ) + (t : ℝ) * k := by
  rcases t.property.1.eq_or_lt with h | h
  · rw [← h]
    norm_num
  exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr t.property.2) (mul_pos h hk)

namespace Tube

variable (T : Tube) {R : ℝ} {w : Point}

theorem horizontal (R : ℝ) (h : ht w = 0) :
    T.send (R • w) - T.send 0 = (rad T.mid * R) • w := by
  have e : T.z (R • w) = T.mid := by
    change T.mid + T.span * (R * ht w) = _
    rw [h, mul_zero, mul_zero, add_zero]
  have v : T.levelAt (T.z (R • w)) = T.mid := by
    rw [e, levelAt, max_eq_right T.mid_mem.1.le]
  rw [T.send_zero, send, v, e]
  have k : xy (R • w) = R • xy w := rfl
  rw [k, ← mul_smul]
  apply Prod.ext
  · change (T.c.center T.mid).1 + _ - (T.c.center T.mid).1 = _
    exact add_sub_cancel_left _ _
  apply Prod.ext
  · change (T.c.center T.mid).2 + _ - (T.c.center T.mid).2 = _
    exact add_sub_cancel_left _ _
  change T.mid - T.mid = (rad T.mid * R) * ht w
  rw [h, sub_self, mul_zero]

theorem interpolate (hR : 0 < R) (t : unitInterval) (hw : ‖w‖ = 1) :
    mix t w (T.send (R • w) - T.send 0) ≠ 0 := by
  intro he
  have e : ht w = 0 := by
    have hz := congrArg ht he
    change (1 - (t : ℝ)) * ht w + (t : ℝ) *
      ((T.mid + T.span * (R * ht w)) - (T.mid + T.span * 0)) = 0 at hz
    apply (mul_eq_zero.mp (show (1 - (t : ℝ) + (t : ℝ) * (T.span * R)) * ht w = 0
      from ?_)).resolve_left (slope_pos t (mul_pos T.span_pos hR)).ne'
    linarith
  rw [T.horizontal R e, mix, smul_smul, ← add_smul] at he
  have hmid := T.pos.trans T.mid_mem.1
  have h := slope_pos t (mul_pos (rad_pos hmid) hR)
  exact (ne_of_gt h) ((sphere_scale hw h.le).symm.trans (by rw [he, norm_zero]))

theorem odd_large (hR : 0 < R) : OddOn (fun w ↦ T.send (R • w) - T.send 0) := by
  have h : OddOn id := Shell.parity
  apply h.move (fun x ↦ mix x.1 x.2 (T.send (R • x.2) - T.send 0))
  · have hc := T.send_cont
    unfold mix
    fun_prop
  · exact fun t _ hw ↦ T.interpolate hR t hw
  · exact fun _ ↦ mix_zero _ _
  exact fun _ ↦ mix_one _ _

theorem far : ∃ R : ℝ, 1 < R ∧ ∀ w, ‖w‖ = 1 → T.send (R • w) ∉ box := by
  obtain ⟨M, hm⟩ := (box_compact.image T.read_cont).isBounded.exists_norm_le
  refine ⟨max 1 M + 1, by linarith [le_max_left (1 : ℝ) M], ?_⟩
  intro w hw hp
  have h := hm _ (mem_image_of_mem T.read hp)
  rw [T.read_send, sphere_scale hw (by linarith [le_max_left (1 : ℝ) M])] at h
  linarith [le_max_right (1 : ℝ) M]

end Tube

end

/-! ## The fixed-point property of the separator

A map with no fixed points on the separator could be extended with
all fixed points inside a truncated tube. Expand its boundary until
it surrounds the entire box to compute the parity of the resulting
surface. This contradicts the obstruction from the crossing grids.
-/

section

open Set Function Filter Topology

open Channel

namespace Enclosed

variable {T : Tube} {G : Point → Point} (h : Enclosed T G)

include h in
theorem outside (hb : T.send 0 ∈ box) {R : ℝ} (hR : 1 < R)
    (hf : ∀ w, ‖w‖ = 1 → T.send (R • w) ∉ box) :
    OddOn (fun w ↦ T.send (R • w) - G (T.send (R • w))) := by
  apply (T.odd_large (one_pos.trans hR)).move
    (fun x ↦ T.send (R • x.2) - mix x.1 (T.send 0) (G (T.send (R • x.2))))
  · have hc := T.send_cont
    have hg := h.cont
    unfold mix
    fun_prop
  · intro t w hw
    apply sub_ne_zero.mpr
    intro he
    apply hf _ hw
    rw [he]
    exact box_convex hb (h.bounded _) (sub_nonneg.mpr t.property.2) t.property.1
      (sub_add_cancel _ _)
  · intro w
    rw [mix_zero]
  intro w
  rw [mix_one]

include h in
theorem boundary_parity (hb : T.send 0 ∈ box) : OddOn (fun w ↦ T.send w - G (T.send w)) := by
  obtain ⟨R, hR, hf⟩ := T.far
  let y (x : unitInterval × Point) := mix x.1 R 1 • x.2
  have hy : Continuous y := by unfold y mix; fun_prop
  apply (h.outside hb hR hf).move (fun x ↦ T.send (y x) - G (T.send (y x)))
  · exact (T.send_cont.comp hy).sub (h.cont.comp (T.send_cont.comp hy))
  · intro t w hw
    apply sub_ne_zero.mpr
    apply Ne.symm
    apply h.avoids
    change 1 ≤ ‖mix t R 1 • w‖
    have he : 1 ≤ mix t R 1 := by
      simp only [mix, smul_eq_mul, mul_one]
      linarith [mul_le_mul_of_nonneg_left hR.le (sub_nonneg.mpr t.property.2)]
    rw [sphere_scale hw (zero_le_one.trans he)]
    exact he
  · intro w
    simp only [y, mix_zero]
  intro w
  simp only [y, mix_one, one_smul]

include h in
theorem around_center (hb : T.send 0 ∈ box) :
    OddOn (fun w ↦ T.send 0 - G (T.send w)) := by
  apply (h.boundary_parity hb).move
    (fun x ↦ T.send ((1 - (x.1 : ℝ)) • x.2) - G (T.send x.2))
  · have hc := T.send_cont
    have hg := h.cont
    fun_prop
  · intro t w hw
    apply sub_ne_zero.mpr
    rcases t.property.1.eq_or_lt with he | he
    · rw [← he, sub_zero, one_smul]
      exact (h.avoids _ hw.ge).symm
    have hl : ‖(1 - (t : ℝ)) • w‖ < 1 := by
      rw [sphere_scale hw (sub_nonneg.mpr t.property.2)]
      linarith
    intro e
    exact (h.wall _ hw).2 T.c (e ▸ ((T.send_inside _).mp hl).2)
  · intro w
    simp
  intro w
  simp

include h in
theorem impossible (hi : T.c = inner) : False := by
  have hb : T.send 0 ∈ box := by
    apply T.wall_box (by rw [norm_zero]; exact zero_le_one)
    rw [T.send_zero]
    change T.mid ≤ 3
    exact T.mid_mem.2.le.trans (by rw [hi]; norm_num [top])
  let S : Surface Point :=
    ⟨fun b p ↦ G (T.send (Shell.shell.val b p)),
      fun b ↦ h.cont.comp (T.send_cont.comp (Shell.shell.cont b)),
      fun p hp ↦ by rw [Shell.shell.glue p hp]⟩
  have hS : Carried S := fun b p ↦ h.wall _ (Shell.norm_shell b p)
  have e : AtPoint S (T.send 0) 1 := h.around_center hb
  rw [T.send_zero, hi] at e
  exact hS.no_odd (z := T.mid) ⟨T.pos.trans T.mid_mem.1, hi ▸ T.mid_mem.2⟩ e

end Enclosed

/-- Every continuous self-map of the two-channel separator has a fixed point. -/
theorem space_fixed (f : K → K) (hf : Continuous f) : ∃ x, f x = x := by
  by_contra! hn
  obtain ⟨g, h⟩ := free_of_map hf hn
  obtain ⟨G, a, hg⟩ := h.choose_cutoff
  exact hg.enclosed.impossible rfl

end

/-! ## A locally connected separator with the fixed-point property

Minc proved the existence of such a continuum in Fundamenta
Mathematicae 107 (1980), Theorem 5.2. Here the two open channels
are described by moving square cross-sections and we use grid
parities to prove the fixed-point property.
-/

section

open Set Function Filter Topology

/-- Change from triples to the three indexed coordinates. -/
def coordinates : Point ≃ₜ (Fin 3 → ℝ) where
  toFun p i := if i = 0 then p.1 else if i = 1 then p.2.1 else p.2.2
  invFun x := (x 0, x 1, x 2)
  left_inv _ := rfl
  right_inv x := by
    funext i
    fin_cases i <;> rfl
  continuous_toFun := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_fst
    · exact continuous_snd.fst
    exact continuous_snd.snd
  continuous_invFun := (continuous_apply 0).prodMk
    ((continuous_apply 1).prodMk (continuous_apply 2))

/-- The two-channel construction in indexed coordinates. -/
def separator := coordinates '' K

theorem separator_fixed : FixedPointProperty separator := by
  let : FixedPointProperty K := ⟨space_fixed⟩
  exact Homeomorph.fixedPointProperty_of_homeomorph (coordinates.image K)

theorem separator_connected : IsConnected separator := by
  have h : K.Nonempty := ⟨(0, 0, 0), segment_sub ⟨by norm_num, rfl, rfl⟩⟩
  let : FixedPointProperty K := ⟨space_fixed⟩
  exact coordinates.isConnected_image.mpr ⟨h,
    isPreconnected_iff_preconnectedSpace.mpr PolishSpaces.fixedPointProperty_preconnected⟩

theorem separator_nontrivial : Nontrivial separator := by
  let a : K := ⟨(0, 0, 0), segment_sub ⟨by norm_num, rfl, rfl⟩⟩
  let b : K := ⟨(1, 0, 0), segment_sub ⟨by norm_num, rfl, rfl⟩⟩
  let e := coordinates.image K
  exact ⟨e a, e b, fun h ↦ zero_ne_one (congrArg (fun x : K ↦ x.val.1) (e.injective h))⟩

theorem separator_separates : ¬ IsConnected separatorᶜ := by
  rw [← coordinates.isConnected_preimage, preimage_compl, separator,
    preimage_image_eq _ coordinates.injective]
  exact space_separates

/-- Minc's theorem. There is a compact locally connected separator of three-space
with the fixed-point property. -/
theorem exists_separator :
    ∃ A : Set (Fin 3 → ℝ), IsCompact A ∧ LocallyConnectedSpace A ∧
      ¬ IsConnected Aᶜ ∧ FixedPointProperty A := by
  let : LocallyConnectedSpace K := space_locallyConnected
  exact ⟨separator, space_compact.image coordinates.continuous,
    (coordinates.image K).symm.isOpenEmbedding.locallyConnectedSpace,
    separator_separates, separator_fixed⟩

end

end TopologyByExample.Minc
