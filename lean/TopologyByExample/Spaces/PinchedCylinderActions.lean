/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedCylinders
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# Changing height in a pinched cylinder

Any change of height fixing all the pinch levels descends to the quotient.
Stretching below a nonpositive level gives uncountably many homeomorphisms,
including two that do not commute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal

namespace TopologyByExample.PinchedCylinder

variable {X : Type*} [TopologicalSpace X] (d : ℕ → X)

/-- Moving one unit higher on the first marked line has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty (Space d) := by
  intro h
  obtain ⟨y, hy⟩ := h.out (fun y ↦ mk d (d 0, height d y + 1))
    ((continuous_line d (d 0)).comp ((continuous_height d).add continuous_const))
  have he := congrArg (height d) hy
  rw [height_mk] at he
  exact one_ne_zero (add_eq_left.mp he)

/-- A function fixing each natural height descends to the pinched cylinder. -/
def mapHeight (f : ℝ → ℝ) (hf : ∀ n : ℕ, f n = n) : Space d → Space d :=
  Quotient.lift (fun p : X × ℝ ↦ mk d (p.1, f p.2)) (by
    intro a b h
    change a = b ∨ ∃ n, a ∈ pair d n ∧ b ∈ pair d n at h
    rcases h with rfl | ⟨n, ha, hb⟩
    · rfl
    have hp (x : X × ℝ) (hx : x ∈ pair d n) : (x.1, f x.2) = x := by
      rcases hx with rfl | he
      · exact Prod.ext rfl (hf n)
      have h' : x = (d (n + 1), (n : ℝ)) := he
      rw [h']
      exact Prod.ext rfl (hf n)
    change mk d (a.1, f a.2) = mk d (b.1, f b.2)
    rw [hp a ha, hp b hb]
    exact (mk_eq_mk d).mpr (.inr ⟨n, ha, hb⟩))

/-- A continuous change of height induces a continuous map on the quotient. -/
theorem continuous_mapHeight (f : ℝ → ℝ) (hf : ∀ n : ℕ, f n = n) (hc : Continuous f) :
    Continuous (mapHeight d f hf) :=
  (isQuotientMap_mk d).continuous_iff.mpr
    ((continuous_mk d).comp (continuous_fst.prodMk (hc.comp continuous_snd)))

/-- Reparametrise every vertical line by the same homeomorphism fixing all pinch levels. -/
def reparametrize (g : ℝ ≃ₜ ℝ) (hg : ∀ n : ℕ, g n = n) : Space d ≃ₜ Space d :=
  let hi (n : ℕ) : g.symm n = n := g.symm_apply_eq.mpr (hg n).symm
  { toFun := mapHeight d g hg
    invFun := mapHeight d g.symm hi
    left_inv := by
      intro y
      obtain ⟨⟨x, t⟩, rfl⟩ := surjective_mk d y
      change mk d (x, g.symm (g t)) = mk d (x, t)
      rw [g.symm_apply_apply]
    right_inv := by
      intro y
      obtain ⟨⟨x, t⟩, rfl⟩ := surjective_mk d y
      change mk d (x, g (g.symm t)) = mk d (x, t)
      rw [g.apply_symm_apply]
    continuous_toFun := continuous_mapHeight d g hg g.continuous
    continuous_invFun := continuous_mapHeight d g.symm hi g.symm.continuous }

/-- The change of height passes to representatives. -/
theorem reparametrize_mk (g : ℝ ≃ₜ ℝ) (hg : ∀ n : ℕ, g n = n) (x : X) (t : ℝ) :
    reparametrize d g hg (mk d (x, t)) = mk d (x, g t) := rfl

private def stretch (a : ℝ) : ℝ ≃ₜ ℝ where
  toFun t := min t (2 * t - a)
  invFun t := max t ((t + a) / 2)
  left_inv t := by
    change max (min t (2 * t - a)) ((min t (2 * t - a) + a) / 2) = t
    rcases le_total t a with h | h
    · rw [min_eq_right (by linarith), max_eq_right (by linarith)]
      ring
    rw [min_eq_left (by linarith), max_eq_left (by linarith)]
  right_inv t := by
    change min (max t ((t + a) / 2)) (2 * max t ((t + a) / 2) - a) = t
    rcases le_total t a with h | h
    · rw [max_eq_right (by linarith), min_eq_right (by linarith)]
      ring
    rw [max_eq_left (by linarith), min_eq_left (by linarith)]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private def lower (a : Iic (0 : ℝ)) : Space d ≃ₜ Space d :=
  reparametrize d (stretch a) fun n ↦ min_eq_left (by
    have h := a.property
    change (a : ℝ) ≤ 0 at h
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    linarith)

private theorem lower_mk (a : Iic (0 : ℝ)) (x : X) (t : ℝ) :
    lower d a (mk d (x, t)) = mk d (x, min t (2 * t - a.val)) := rfl

private theorem fixes (a : Iic (0 : ℝ)) (y : Space d) :
    lower d a y = y ↔ a.val ≤ height d y := by
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_mk d y
  rw [lower_mk, height_mk]
  constructor
  · intro h
    have e := congrArg (height d) h
    rw [height_mk, height_mk] at e
    linarith [min_le_right t (2 * t - a.val)]
  intro h
  rw [min_eq_left (by linarith)]

/-- All nonpositive thresholds give distinct homeomorphisms. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup (Space d) := by
  intro h
  have := h.out
  have hi : Injective (lower d) := by
    intro a b e
    have aux (s t : Iic (0 : ℝ)) (he : lower d s = lower d t) : t.val ≤ s.val := by
      obtain ⟨x, hx⟩ := surjective_height d s
      rw [← hx, ← fixes, ← he, fixes, hx]
    exact Subtype.ext (le_antisymm (aux b a e.symm) (aux a b e))
  have hc := mk_le_aleph0_iff.mpr hi.countable
  rw [mk_Iic_real] at hc
  exact aleph0_lt_continuum.not_ge hc

/-- Stretching below zero and below minus one gives a noncommuting pair. -/
theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup (Space d) := by
  intro h
  let a : Iic (0 : ℝ) := ⟨0, le_rfl⟩
  let b : Iic (0 : ℝ) := ⟨-1, by norm_num⟩
  let x := mk d (d 0, -2)
  have he := congrArg (fun e : Space d ≃ₜ Space d ↦ height d (e x))
    (h.out (lower d a) (lower d b))
  change height d (lower d b (lower d a x)) = height d (lower d a (lower d b x)) at he
  unfold x at he
  rw [lower_mk, lower_mk, lower_mk, lower_mk, height_mk, height_mk] at he
  norm_num [a, b, min_def] at he

/-- On a point of negative height the stretch below zero has strictly decreasing orbit. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup (Space d) := by
  intro h
  let a : Iic (0 : ℝ) := ⟨0, le_rfl⟩
  let f : Space d → Space d := lower d a
  let x := mk d (d 0, -1)
  have step (y : Space d) (hy : height d y < 0) : height d (f y) < height d y := by
    obtain ⟨⟨z, t⟩, rfl⟩ := surjective_mk d y
    rw [height_mk] at hy
    change min t (2 * t - 0) < t
    exact lt_of_le_of_lt (min_le_right _ _) (by linarith)
  have ht (n : ℕ) : height d (f^[n] x) < 0 := by
    induction n with
    | zero => exact (show (-1 : ℝ) < 0 by norm_num)
    | succ n ih =>
      rw [iterate_succ_apply']
      exact (step _ ih).trans ih
  have hm : StrictAnti fun n : ℕ ↦ height d (f^[n] x) :=
    strictAnti_nat_of_succ_lt fun n ↦ by
      rw [iterate_succ_apply']
      exact step _ (ht n)
  obtain ⟨n, hn, he⟩ := h.out (lower d a)
  exact hn.ne (hm.injective (congrArg (height d) (congrFun he x).symm))

/-- Each point is fixed by a nonidentity homeomorphism. -/
theorem nontrivial_stabilizers (x : Space d) :
    ∃ e : Space d ≃ₜ Space d, e x = x ∧ e ≠ Homeomorph.refl _ := by
  let a : Iic (0 : ℝ) := ⟨min (height d x) 0, min_le_right _ _⟩
  refine ⟨lower d a, (fixes d a x).mpr (min_le_left _ _), fun h ↦ ?_⟩
  obtain ⟨y, hy⟩ := surjective_height d (a.val - 1)
  have he := (fixes d a y).mp (by rw [h]; rfl)
  rw [hy] at he
  linarith

end TopologyByExample.PinchedCylinder
