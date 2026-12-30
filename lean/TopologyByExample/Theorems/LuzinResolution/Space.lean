/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Signals
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith

/-!
# Resolving points of a triangular prism into intervals

Use coordinates (t,u,v) with |t| ≤ 1 and |u| ≤ v ≤ 1. For each
site x a closed equation prescribes a coordinate, except over (x,0,0)
where the whole interval is available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

/-- Ambient coordinates of the prism, in the order t, u, v. -/
abbrev Box := ℝ × ℝ × ℝ

/-- The triangular cross-section keeps every ratio in the fibre interval. -/
def Good (b : Box) : Prop := |b.1| ≤ 1 ∧ |b.2.1| ≤ b.2.2 ∧ b.2.2 ≤ 1

/-- The closed equations defining the resolution. -/
def carrier (E : Set ℝ) : Set (Box × (E → ℝ)) :=
  {p | Good p.1 ∧ ∀ x : E, |p.2 x| ≤ 1 ∧
    (p.1.2.2 + |p.1.1 - x|) * p.2 x = p.1.2.1 + signal x p.1.1}

/-- The resolution of the prism at E. -/
abbrev Space (E : Set ℝ) := ↥(carrier E)

variable {E : Set ℝ}

/-- Projection to the prism. -/
abbrev base (p : Space E) : Box := p.val.1

/-- Position along the axis. -/
abbrev t (p : Space E) : ℝ := (base p).1

/-- Signed displacement within a triangular cross-section. -/
abbrev u (p : Space E) : ℝ := (base p).2.1

/-- Height above the axis. -/
abbrev v (p : Space E) : ℝ := (base p).2.2

/-- Value of the coordinate attached at x. -/
abbrev z (x : E) (p : Space E) : ℝ := p.val.2 x

@[fun_prop] theorem continuous_base : Continuous (base (E := E)) :=
  continuous_subtypeVal.fst

@[fun_prop] theorem continuous_t : Continuous (t (E := E)) := continuous_base.fst
@[fun_prop] theorem continuous_u : Continuous (u (E := E)) := continuous_base.snd.fst
@[fun_prop] theorem continuous_v : Continuous (v (E := E)) := continuous_base.snd.snd

@[fun_prop] theorem continuous_z (x : E) : Continuous (z x) :=
  (continuous_apply x).comp continuous_subtypeVal.snd

theorem good (p : Space E) : Good (base p) := p.property.1
theorem abs_t (p : Space E) : |t p| ≤ 1 := (good p).1
theorem abs_u (p : Space E) : |u p| ≤ v p := (good p).2.1
theorem nonneg_v (p : Space E) : 0 ≤ v p := (abs_nonneg _).trans (abs_u p)
theorem le_v (p : Space E) : v p ≤ 1 := (good p).2.2
theorem abs_z (x : E) (p : Space E) : |z x p| ≤ 1 := (p.property.2 x).1

/-- The equation governing a single coordinate. -/
theorem law (x : E) (p : Space E) :
    (v p + |t p - x|) * z x p = u p + signal x (t p) :=
  (p.property.2 x).2

private theorem closed_carrier (E : Set ℝ) : IsClosed (carrier E) := by
  have h (x : E) : IsClosed {p : Box × (E → ℝ) | |p.2 x| ≤ 1 ∧
      (p.1.2.2 + |p.1.1 - x|) * p.2 x = p.1.2.1 + signal x p.1.1} := by
    rw [ofPred_and]
    apply IsClosed.inter
    · apply isClosed_le <;> fun_prop
    · apply isClosed_eq <;> fun_prop
  have hg : IsClosed {p : Box × (E → ℝ) | Good p.1} := by
    unfold Good
    simp only [ofPred_and]
    refine IsClosed.inter ?_ (IsClosed.inter ?_ ?_) <;> apply isClosed_le <;> fun_prop
  rw [carrier, ofPred_and, ofPred_forall]
  exact hg.inter (isClosed_iInter h)

/-- All coordinates are bounded and their defining equations are closed. -/
instance : CompactSpace (Space E) := by
  let lo : Box × (E → ℝ) := ((-1, -1, 0), fun _ ↦ -1)
  let hi : Box × (E → ℝ) := ((1, 1, 1), fun _ ↦ 1)
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_Icc (a := lo) (b := hi)).of_isClosed_subset (closed_carrier E) ?_
  intro p hp
  let q : Space E := ⟨p, hp⟩
  obtain ⟨ht, ht'⟩ := abs_le.mp (abs_t q)
  obtain ⟨hu, hu'⟩ := abs_le.mp ((abs_u q).trans (le_v q))
  exact ⟨⟨⟨ht, hu, nonneg_v q⟩, fun x ↦ (abs_le.mp (abs_z x q)).1⟩,
    ⟨⟨ht', hu', le_v q⟩, fun x ↦ (abs_le.mp (abs_z x q)).2⟩⟩

/-- An exceptional fibre lies over the point (x,0,0) of the axis. -/
def Over (p : Space E) (x : E) : Prop := t p = x ∧ v p = 0

/-- The set of exceptional sites hit by K. -/
def sites (K : Set (Space E)) : Set E := {x | ∃ p ∈ K, Over p x}

theorem Over.u_zero {p : Space E} {x : E} (h : Over p x) : u p = 0 :=
  abs_eq_zero.mp (le_antisymm ((abs_u p).trans_eq h.2) (abs_nonneg _))

theorem Over.base_eq {p q : Space E} {x : E} (hp : Over p x) (hq : Over q x) :
    base p = base q :=
  Prod.ext (hp.1.trans hq.1.symm) (Prod.ext (hp.u_zero.trans hq.u_zero.symm)
    (hp.2.trans hq.2.symm))

theorem Over.unique {p : Space E} {x y : E} (hx : Over p x) (hy : Over p y) : x = y :=
  Subtype.ext (hx.1.symm.trans hy.1)

theorem denominator_pos {p : Space E} {x : E} (h : ¬Over p x) :
    0 < v p + |t p - x| := by
  rcases (nonneg_v p).eq_or_lt with hv | hv
  · exact add_pos_of_nonneg_of_pos (nonneg_v p) (abs_pos.mpr (sub_ne_zero.mpr
      fun he ↦ h ⟨he, hv.symm⟩))
  exact add_pos_of_pos_of_nonneg hv (abs_nonneg _)

/-- Coordinates are determined by the prism away from their own fibres. -/
theorem determined {p q : Space E} {x : E} (he : base p = base q) (hp : ¬Over p x) :
    z x p = z x q := by
  apply mul_left_cancel₀ (denominator_pos hp).ne'
  rw [law]
  unfold v u t
  rw [he]
  exact (law _ _).symm

/-- A point on another fibre has the prescribed oscillatory value. -/
theorem Over.wave_eq {p : Space E} {y : E} (hy : Over p y) {x : E} (hne : y ≠ x) :
    z x p = wave x y := by
  have hl := law x p
  rw [hy.1, hy.2, hy.u_zero, zero_add, zero_add, signal] at hl
  exact mul_left_cancel₀ (abs_ne_zero.mpr (sub_ne_zero.mpr
    (show (y : ℝ) ≠ x from fun he ↦ hne (Subtype.ext he)))) hl

/-- Base and fibre coordinates determine a point. -/
theorem point_eq {p q : Space E} (he : base p = base q) (hz : ∀ x, z x p = z x q) :
    p = q := Subtype.ext (Prod.ext he (funext hz))

/-- A map to the resolution is continuous exactly when its coordinates are. -/
theorem continuous_iff {M : Type*} [TopologicalSpace M] {f : M → Space E} :
    Continuous f ↔ Continuous (base ∘ f) ∧ ∀ x, Continuous (z x ∘ f) := by
  constructor
  · exact fun h ↦ ⟨continuous_base.comp h, fun x ↦ (continuous_z x).comp h⟩
  · rintro ⟨h, hz⟩
    exact IsEmbedding.subtypeVal.continuous_iff.mpr
      (h.prodMk (continuous_pi fun x ↦ hz x))

end TopologyByExample.LuzinResolution
