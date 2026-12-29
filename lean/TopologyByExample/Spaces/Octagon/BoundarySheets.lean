/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.TwoSheets
public import TopologyByExample.Spaces.Octagon.Boundary

/-!
# The two sheets over the spine away from its core circles

Outside the core circles the boundary has two lifts. The lower and
upper thirds of an annulus give the two sections along its spoke.
Their heights lie on opposite sides of the middle third.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Spine

open Bridge Thirds

variable (p : Fin 3 → ℕ) (q : Fin 3 → ℤ)

/-- The two radial parametrizations of a spoke on the surface. -/
def radial (b : Bool) : C(I, I) := if b then upper else lower

/-- A section over the complement of the cores, arbitrarily extended to the cores. -/
def sectionMap (b : Bool) : Spine p → Surface
  | left x => if b then right x else left x
  | right _ => left (left ())
  | mid t a => line attach attach (radial b t) a

theorem section_spoke (b : Bool) (a : Cuffs) (t : I) (ht : t < 1) :
    sectionMap p b (line attach (powers p) t a) = line attach attach (radial b t) a := by
  rcases eq_or_lt_of_le (show 0 ≤ t from unitInterval.nonneg') with h | h
  · subst t
    cases b <;> simp [radial, sectionMap]
  rw [show line attach (powers p) t a = mid ⟨t, h, ht⟩ a from line_mid _ _ ⟨t, h, ht⟩ a]
  rfl

/-- A continuous section on the open side containing the graph. -/
def sectionOn (b : Bool) : C(U attach (powers p), Surface) where
  toFun z := sectionMap p b z.val
  continuous_toFun := by
    apply (onU_quotient attach (powers p)).continuous_iff.mpr
    rw [continuous_sum_dom]
    constructor
    · cases b
      · exact (first attach attach).continuous
      exact (last attach attach).continuous
    apply Continuous.congr ((tube attach attach).continuous.comp
      (((radial b).continuous.comp continuous_fst.subtypeVal).prodMk continuous_snd))
    exact fun a ↦ (section_spoke p b a.2 a.1 a.1.property).symm

theorem section_proj (b : Bool) (z : U attach (powers p)) :
    boundary p q (sectionOn p b z) = z.val := by
  rcases z with ⟨x, hx⟩
  cases x with
  | left => cases b <;> rfl
  | right => exact (lt_irrefl (1 : I) hx).elim
  | mid t a =>
    rcases a with ⟨i, x⟩
    change boundary p q (line attach attach (radial b t) ⟨i, x⟩) =
      mid (f := attach) (g := powers p) t ⟨i, x⟩
    cases b
    · exact (boundary_lower _ _ _ _ _).trans (line_mid _ _ _ _)
    exact (boundary_upper _ _ _ _ _).trans (line_mid _ _ _ _)

theorem section_apart (z : U attach (powers p)) :
    sectionOn p false z ≠ sectionOn p true z := by
  rcases z with ⟨x, hx⟩
  cases x with
  | left x => exact fun h ↦ nomatch (show left (f := attach) (g := attach) x = right x from h)
  | right => exact (lt_irrefl (1 : I) hx).elim
  | mid t a =>
    intro he
    have h : lower t.val = upper t.val := by
      exact (height_line _ _).symm.trans ((congrArg height he).trans (height_line _ _))
    have hv := congrArg Subtype.val h
    rw [lower_val, upper_val] at hv
    linarith [t.val.property.2]

theorem section_full (z : U attach (powers p)) (a : Surface) (he : boundary p q a = z.val) :
    ∃ b, sectionOn p b z = a := by
  change ∃ b, sectionMap p b z.val = a
  have hz : height (boundary p q a) < 1 := by rw [he]; exact z.property
  rw [← he]
  cases a with
  | left => exact ⟨false, rfl⟩
  | right => exact ⟨true, rfl⟩
  | mid t a =>
    rcases a with ⟨i, x⟩
    rw [← line_mid] at hz ⊢
    rcases cases_time t.val with ⟨s, hs⟩ | ⟨s, hs⟩ | ⟨s, hs⟩
    · rw [hs, boundary_lower, spoke_apply, height_line] at hz
      rw [hs, boundary_lower, spoke_apply]
      exact ⟨false, section_spoke p _ _ _ hz⟩
    · rw [hs, boundary_central, core_apply, height_right] at hz
      exact (lt_irrefl _ hz).elim
    rw [hs, boundary_upper, spoke_apply, height_line] at hz
    rw [hs, boundary_upper, spoke_apply]
    exact ⟨true, section_spoke p _ _ _ hz⟩

/-- Over the graph and open spokes the attaching map has exactly two sheets. -/
def sheets : TwoSheets (boundary p q) (U attach (powers p)) :=
  ⟨sectionOn p, section_proj p q, section_apart p, section_full p q⟩

end TopologyByExample.CWOctagon.Spine
