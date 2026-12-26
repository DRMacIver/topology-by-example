/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.TinyBundle016
public import TopologyByExample.Theorems.SurfaceMinimal.Atlas
import Mathlib.Tactic.Linarith

/-!
# The Klein bottle as a surface

The plane quotient has plane charts. We identify the unit square
quotient model with it by checking the fibres including all four corners.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Comparing the two Klein bottle presentations

Swap the coordinates of the unit square and rescale both to
the interval from −1 to 1. The projection to the plane quotient
then has exactly the desired edge identifications.
-/

section

open scoped unitInterval
open CWKleinBottle

/-- Edge gluings for the Klein bottle, including the common corner class. -/
def glued (p r : I × I) : Prop :=
  p = r ∨
    (p.1 = 0 ∧ r.1 = 1 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
    (p.1 = 1 ∧ r.1 = 0 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
    (p.1 = r.1 ∧ ((p.2 = 0 ∧ r.2 = 1) ∨ (p.2 = 1 ∧ r.2 = 0))) ∨
    ((p.1 = 0 ∨ p.1 = 1) ∧ (r.1 = 0 ∨ r.1 = 1) ∧
     (p.2 = 0 ∨ p.2 = 1) ∧ (r.2 = 0 ∨ r.2 = 1))

/-- The fundamental square in plane coordinates. -/
def tile (p : I × I) : Plane := (2 * (p.2 : ℝ) - 1, 2 * (p.1 : ℝ) - 1)

theorem tile_quotient : IsQuotientMap (q ∘ tile) := by
  apply IsQuotientMap.of_surjective_continuous
  · intro z
    obtain ⟨⟨x,y⟩, ⟨⟨hx, hx'⟩, ⟨hy, hy'⟩⟩, hz⟩ := square_surj z
    dsimp only at hx hx' hy hy'
    let a : I := ⟨(y+1)/2, by constructor <;> linarith⟩
    let b : I := ⟨(x+1)/2, by constructor <;> linarith⟩
    refine ⟨(a,b), ?_⟩
    have he : tile (a,b) = (x,y) := by
      ext <;> simp only [tile, a, b] <;> ring
    rw [Function.comp_apply, he, hz]
  exact q_cont.comp (by unfold tile; fun_prop)

theorem klein_surface : Surface CWKleinBottle :=
  Surface.of_plane_cover q cover.isLocalHomeomorph cover.surjective

private theorem corner_value {p : I × I} (ha : p.1 = 0 ∨ p.1 = 1) (hb : p.2 = 0 ∨ p.2 = 1) :
    q (tile p) = q (-1, -1) := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> norm_num [tile, ha, hb]
  · exact q_horizontal _
  · rw [q_vertical, neg_neg, q_horizontal]
  rw [q_vertical]

private theorem twist {p r : I × I} (ha : p.1 = 1) (hb : r.1 = 0)
    (hx : (p.2 : ℝ) + (r.2 : ℝ) = 1) : q (tile p) = q (tile r) := by
  norm_num [tile, ha, hb]
  rw [q_vertical, show -(2 * (p.2 : ℝ) - 1) = 2 * (r.2 : ℝ) - 1 by linarith]

theorem glued.eq {p r : I × I} (h : glued p r) : q (tile p) = q (tile r) := by
  rcases h with rfl | ⟨ha,hb,hx⟩ | ⟨ha,hb,hx⟩ | ⟨h, ⟨ha,hb⟩ | ⟨ha,hb⟩⟩ | ⟨a,b,c,d⟩
  · rfl
  · exact (twist hb ha (by linarith)).symm
  · exact twist ha hb hx
  · norm_num [tile, h, ha, hb]
    exact (q_horizontal _).symm
  · norm_num [tile, h, ha, hb]
    exact q_horizontal _
  exact (corner_value a c).trans (corner_value b d).symm

end

/-!
## The fibres of the fundamental square

For endpoints in a closed unit interval an integer shift is either
zero or exchanges the ends. Apply this first vertically in the plane,
then horizontally, taking account of the reflection in the latter case.
-/

section

open scoped unitInterval
open CWKleinBottle

private theorem offset {a b : I} {n : ℤ} (h : n + (b : ℝ) = a) :
    (n = 0 ∧ a = b) ∨ (n = -1 ∧ a = 0 ∧ b = 1) ∨ (n = 1 ∧ a = 1 ∧ b = 0) := by
  have ha := unitInterval.nonneg a
  have hb := unitInterval.nonneg b
  have ha' := unitInterval.le_one a
  have hb' := unitInterval.le_one b
  have h₁ : (-1 : ℝ) ≤ n := by linarith
  have h₂ : (n : ℝ) ≤ 1 := by linarith
  norm_cast at h₁ h₂
  rcases show n = 0 ∨ n = -1 ∨ n = 1 by omega with rfl | rfl | rfl
  · exact .inl ⟨rfl, Subtype.ext (by simpa using h.symm)⟩
  · norm_num at h
    exact .inr (.inl ⟨rfl, Subtype.ext (show (a:ℝ) = 0 by linarith),
      Subtype.ext (show (b:ℝ) = 1 by linarith)⟩)
  norm_num at h
  exact .inr (.inr ⟨rfl, Subtype.ext (show (a:ℝ) = 1 by linarith),
    Subtype.ext (show (b:ℝ) = 0 by linarith)⟩)

private theorem reflected {p r : I × I} {n : ℤ}
    (he : (p.1 = 0 ∧ r.1 = 1) ∨ (p.1 = 1 ∧ r.1 = 0))
    (h : (n : ℝ) + (1 - (r.2 : ℝ)) = p.2) : glued p r := by
  have ha : p.1 = 0 ∨ p.1 = 1 := he.imp And.left And.left
  have hb : r.1 = 0 ∨ r.1 = 1 := he.symm.imp And.right And.right
  rcases offset (a := p.2) (b := unitInterval.symm r.2) h with
    ⟨_, h'⟩ | ⟨_, h₁, h₂⟩ | ⟨_, h₁, h₂⟩
  · have h'₁ : (p.2 : ℝ) + (r.2 : ℝ) = 1 := by
      rw [h', unitInterval.coe_symm_eq]
      ring
    rcases he with he | he
    · exact .inr (.inl ⟨he.1, he.2, h'₁⟩)
    exact .inr (.inr (.inl ⟨he.1, he.2, h'₁⟩))
  · exact .inr (.inr (.inr (.inr
      ⟨ha, hb, .inl h₁, .inl (unitInterval.symm_eq_one.mp h₂)⟩)))
  exact .inr (.inr (.inr (.inr
    ⟨ha, hb, .inr h₁, .inr (unitInterval.symm_eq_zero.mp h₂)⟩)))

theorem tile_glued (p r : I × I) : q (tile p) = q (tile r) ↔ glued p r := by
  refine ⟨?_, glued.eq⟩
  intro h
  obtain ⟨g, hg⟩ := cover.apply_eq_iff_mem_orbit.mp h
  simp only [action, tile, Prod.mk.injEq] at hg
  obtain ⟨hx, hy⟩ := hg
  have hv : (g.y : ℝ) + (r.1 : ℝ) = p.1 := by linarith
  rcases offset (a := p.1) (b := r.1) hv with ⟨h₀, he⟩ | ⟨h₀, he⟩ | ⟨h₀, he⟩
  · simp [h₀] at hx
    have hu : (g.x : ℝ) + (r.2 : ℝ) = p.2 := by linarith
    rcases offset (a := p.2) (b := r.2) hu with ⟨_, h'⟩ | ⟨_, h'⟩ | ⟨_, h'⟩
    · exact .inl (Prod.ext he h')
    · exact .inr (.inr (.inr (.inl ⟨he, .inl h'⟩)))
    exact .inr (.inr (.inr (.inl ⟨he, .inr h'⟩)))
  · rw [h₀, show CWKleinBottle.σ (-1) = -1 by decide] at hx
    push_cast at hx
    exact reflected (n := g.x) (.inl he) (by linarith)
  simp [h₀] at hx
  exact reflected (n := g.x) (.inr he) (by linarith)

theorem klein_model {X : Type*} [TopologicalSpace X] (f : I × I → X)
    (hf : IsQuotientMap f) (hg : ∀ p r, f p = f r ↔ glued p r) :
    Nonempty (CWKleinBottle ≃ₜ X) := by
  let a : C(I × I, CWKleinBottle) := ⟨q ∘ tile, tile_quotient.continuous⟩
  let b : C(I × I, X) := ⟨f, hf.continuous⟩
  have he : Setoid.ker a = Setoid.ker b :=
    Setoid.ext fun p r ↦ (tile_glued p r).trans (hg p r).symm
  have ho : Nonempty (Quotient (Setoid.ker a) ≃ₜ X) := by
    rw [he]
    exact ⟨IsQuotientMap.homeomorph (f := b) hf⟩
  exact ho.map ((IsQuotientMap.homeomorph (f := a) tile_quotient).symm.trans ·)

end

end
end TopologyByExample.SurfaceMinimal
