/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Independent changes of coordinates on attached lines

Every collection of pointed homeomorphisms of the real line acts on the
space of attached lines. The reflections alone give as many distinct
homeomorphisms as subsets of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem continuous_reparam (e : X → ℝ ≃ₜ ℝ) (he : ∀ x, e x 0 = 0) :
    Continuous (fun p : AttachedLines X ↦ line p.base (e p.base p.height)) := by
  refine continuous_iff.mpr ⟨?_, fun x ↦ (continuous_line x).comp (e x).continuous⟩
  change Continuous (fun x ↦ line x (e x 0))
  simp only [he]
  exact continuous_zeroSection

/-- Change line coordinates independently, keeping each origin fixed. -/
def reparam (e : X → ℝ ≃ₜ ℝ) (he : ∀ x, e x 0 = 0) : AttachedLines X ≃ₜ AttachedLines X where
  toFun p := line p.base (e p.base p.height)
  invFun p := line p.base ((e p.base).symm p.height)
  left_inv := by rintro ⟨x, t⟩; simp [line]
  right_inv := by rintro ⟨x, t⟩; simp [line]
  continuous_toFun := continuous_reparam e he
  continuous_invFun := continuous_reparam (fun x ↦ (e x).symm) fun x ↦
    (e x).symm_apply_eq.mpr (he x).symm

private def reversal : ℝ ≃ₜ ℝ where
  toFun t := -t
  invFun t := -t
  left_inv := neg_neg
  right_inv := neg_neg
  continuous_toFun := continuous_neg
  continuous_invFun := continuous_neg

open Classical in
/-- Reverse the orientation of exactly the lines indexed by a given set. -/
def reflect (S : Set X) : AttachedLines X ≃ₜ AttachedLines X :=
  reparam (fun x ↦ if x ∈ S then reversal else Homeomorph.refl ℝ) fun x ↦ by
    split <;> simp [reversal]

private theorem reflect_mem {S : Set X} {x : X} (h : x ∈ S) (t : ℝ) :
    reflect S (line x t) = line x (-t) := by
  simp [reflect, reparam, line, h, reversal]

private theorem reflect_notMem {S : Set X} {x : X} (h : x ∉ S) (t : ℝ) :
    reflect S (line x t) = line x t := by
  simp [reflect, reparam, line, h]

private theorem mem_iff_reflect (S : Set X) (x : X) :
    x ∈ S ↔ (reflect S (line x 1)).height = -1 := by
  by_cases h : x ∈ S
  · rw [reflect_mem h]
    exact iff_of_true h rfl
  rw [reflect_notMem h]
  norm_num [line, h]

/-- There are at least as many symmetries as subsets of the base. -/
theorem reflections_injective : Function.Injective (reflect (X := X)) := by
  intro S T h
  ext x
  rw [mem_iff_reflect, mem_iff_reflect T, h]

/-- A line away from a given point can be reversed. -/
theorem nontrivial_stabilizers [Nontrivial X] (p : AttachedLines X) :
    ∃ e : AttachedLines X ≃ₜ AttachedLines X, e p = p ∧ e ≠ Homeomorph.refl _ := by
  obtain ⟨x, hx⟩ := exists_ne p.base
  refine ⟨reflect {x}, reflect_notMem (show p.base ∉ ({x} : Set X) from hx.symm) p.height, ?_⟩
  intro he
  have h := (mem_iff_reflect ({x} : Set X) x).mp rfl
  rw [he] at h
  norm_num [line] at h

/-- Stretch just the positive half of the line. -/
private def stretch : ℝ ≃ₜ ℝ where
  toFun t := max t (2 * t)
  invFun t := min t (t / 2)
  left_inv t := by
    change min (max t (2 * t)) (max t (2 * t) / 2) = t
    cases le_total 0 t with
    | inl h => rw [max_eq_right (by linarith), min_eq_right (by linarith)]; ring
    | inr h => rw [max_eq_left (by linarith), min_eq_left (by linarith)]
  right_inv t := by
    change max (min t (t / 2)) (2 * min t (t / 2)) = t
    cases le_total 0 t with
    | inl h => rw [min_eq_right (by linarith), max_eq_right (by linarith)]; ring
    | inr h => rw [min_eq_left (by linarith), max_eq_left (by linarith)]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private def expand : AttachedLines X ≃ₜ AttachedLines X :=
  reparam (fun _ ↦ stretch) fun _ ↦ by simp [stretch]

/-- Stretching only the positive half does not commute with reflection. -/
theorem not_abelian [Nonempty X] : ¬AbelianHomeomorphismGroup (AttachedLines X) := by
  intro h
  let x := Classical.arbitrary X
  have he := congrArg (fun e : AttachedLines X ≃ₜ AttachedLines X ↦ (e (line x 1)).height)
    (h.out expand (reflect univ))
  change (reflect univ (line x (stretch 1))).height = stretch (reflect univ (line x 1)).height at he
  rw [reflect_mem (mem_univ x), reflect_mem (mem_univ x)] at he
  norm_num [line, stretch] at he

private theorem iterate_expand (x : X) (n : ℕ) :
    (expand : AttachedLines X → AttachedLines X)^[n] (line x 1) = line x (2 ^ n) := by
  induction n with
  | zero => rw [Function.iterate_zero_apply, pow_zero]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, pow_succ']
    change line x (max (2 ^ n) (2 * 2 ^ n)) = _
    rw [max_eq_right (by linarith [show (0 : ℝ) ≤ 2 ^ n by positivity])]

/-- Repeated stretching gives a homeomorphism of infinite order. -/
theorem not_torsion [Nonempty X] : ¬TorsionHomeomorphismGroup (AttachedLines X) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out expand
  have hp := iterate_expand (Classical.arbitrary X) n
  rw [he] at hp
  exact (one_lt_pow₀ (by norm_num : (1 : ℝ) < 2) hn.ne').ne (congrArg height hp)

/-- Simultaneous dilation of all lines by any positive factor is a symmetry. -/
theorem uncountable_group [Nonempty X] : ¬CountableHomeomorphismGroup (AttachedLines X) := by
  intro h
  have : Countable (AttachedLines X ≃ₜ AttachedLines X) := h.out
  let f (t : ℝ) : AttachedLines X ≃ₜ AttachedLines X :=
    reparam (fun _ ↦ Homeomorph.mulLeft₀ (Real.exp t) (Real.exp_pos t).ne') fun _ ↦
      mul_zero _
  have hf : Function.Injective f := by
    intro s t he
    have hst := congrArg (fun e : AttachedLines X ≃ₜ AttachedLines X ↦
      (e (line (Classical.arbitrary X) 1)).height) he
    change Real.exp s * 1 = Real.exp t * 1 at hst
    exact Real.exp_injective (by simpa only [mul_one] using hst)
  exact not_countable (α := ℝ) hf.countable

end TopologyByExample.AttachedLines
