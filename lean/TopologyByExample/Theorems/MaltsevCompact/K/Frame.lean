/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.ProperFamily
public import TopologyByExample.Theorems.MaltsevCompact.K.Thom

/-!
# Equivariant families of split linear maps

A frame consists of an equivariant family of linear injections together
with a continuous family of left inverses. Compactification commutes
with introducing a second scalar action on both vector spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

/-- A continuously split family of linear injections, transforming by a character. -/
structure Frame (X : Base G) (χ : G →* Circle) (j n : ℕ) where
  /-- Frame map. -/
  i : X → Vec j →ₗ[ℂ] Vec n
  /-- Projection onto the frame coordinates. -/
  p : X → Vec n →ₗ[ℂ] Vec j
  cont_i : Continuous (fun t : X × Vec j ↦ i t.1 t.2)
  cont_p : Continuous (fun t : X × Vec n ↦ p t.1 t.2)
  split : ∀ x w, p x (i x w) = w
  equiv_i : ∀ g x w, i (X.act g x) w = (χ g : ℂ) • i x w
  equiv_p : ∀ g x v, p (X.act g x) ((χ g : ℂ) • v) = p x v

namespace Frame

variable {χ ψ ξ : G →* Circle} {j n : ℕ} (F : Frame X χ j n)

/-- Pull a frame back along an equivariant map. -/
def pullback (f : Base.Map Y X) : Frame Y χ j n where
  i y := F.i (f y)
  p y := F.p (f y)
  cont_i := F.cont_i.comp (f.cont.prodMap continuous_id)
  cont_p := F.cont_p.comp (f.cont.prodMap continuous_id)
  split y := F.split (f y)
  equiv_i g y w := by rw [f.equiv, F.equiv_i]
  equiv_p g y v := by rw [f.equiv, F.equiv_p]

/-- The compactified inclusion, allowing a common scalar factor on both sides. -/
def incl (h : ξ = χ * ψ) : Base.Map (susp X ψ j) (susp X ξ n) where
  toFun t := (t.1, compactify (fun t : X × Vec j ↦ F.i t.1 t.2) t)
  cont := continuous_fst.prodMk (compactify_split F.cont_i F.cont_p F.split)
  equiv := by
    rintro g ⟨x,w⟩
    refine Prod.ext rfl ?_
    induction (show OnePoint (Vec j) from w) using OnePoint.rec with
    | infty => rfl
    | coe w =>
      apply congrArg OnePoint.some
      change F.i (X.act g x) ((ψ g : ℂ) • w) = (ξ g : ℂ) • F.i x w
      rw [F.equiv_i, map_smul, h, MonoidHom.mul_apply, Circle.coe_mul, mul_smul]

theorem incl_infinity (h : ξ = χ * ψ) :
    (F.incl h).comp (infinity X ψ (Vec j)) = infinity X ξ (Vec n) := rfl

theorem incl_origin (h : ξ = χ * ψ) :
    (F.incl h).comp (origin X ψ (Vec j)) = origin X ξ (Vec n) :=
  Base.Map.ext fun x ↦ Prod.ext rfl (congrArg OnePoint.some (map_zero (F.i x)))

theorem incl_pullback (h : ξ = χ * ψ) (f : Base.Map Y X) :
    (F.incl h).comp (f.across (cap ψ (Vec j))) =
      (f.across (cap ξ (Vec n))).comp ((F.pullback f).incl h) := rfl

end Frame

end TopologyByExample.MaltsevCompact.K
