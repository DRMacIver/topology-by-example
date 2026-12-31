/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.Theorems.AnnularExtension.Conjugate
import Mathlib.Order.Iterate
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms supported in an open copy of the real line

Move a point to the right by a piecewise linear map, fixing both
endpoints. Varying the centre and displacement gives restrictions on the
homeomorphism group of the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.OpenLine

private noncomputable def move (c t x : ℝ) : ℝ :=
  max x (min (x + t * (1 + x - c)) (x + t * (1 - x + c)))

private theorem increasing (c : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    StrictMono (move c t) := by
  intro x y h
  refine max_lt (lt_max_of_lt_left h) (lt_max_of_lt_right ?_)
  refine lt_min ((min_le_left _ _).trans_lt ?_) ((min_le_right _ _).trans_lt ?_)
  · nlinarith [mul_pos ht.1 (sub_pos.mpr h)]
  · nlinarith [mul_pos (sub_pos.mpr ht.2) (sub_pos.mpr h)]

private theorem fixed (c : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) (x : ℝ)
    (hx : x ≤ c - 1 ∨ c + 1 ≤ x) : move c t x = x := by
  apply max_eq_left
  rcases hx with h | h
  · exact (min_le_left _ _).trans (add_le_of_nonpos_right
      (mul_nonpos_of_nonneg_of_nonpos ht.1.le (by linarith)))
  exact (min_le_right _ _).trans (add_le_of_nonpos_right
    (mul_nonpos_of_nonneg_of_nonpos ht.1.le (by linarith)))

private theorem centre (c : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    move c t c = c + t := by
  unfold move
  rw [add_sub_cancel_right, sub_add_cancel, mul_one, min_self,
    max_eq_right (le_add_of_nonneg_right ht.1.le)]

private theorem onto (c : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    Surjective (move c t) := by
  have hc : Continuous (move c t) := by unfold move; fun_prop
  intro y
  rcases le_or_gt y (c - 1) with h | h
  · exact ⟨y, fixed c ht y (.inl h)⟩
  rcases le_or_gt (c + 1) y with h' | h'
  · exact ⟨y, fixed c ht y (.inr h')⟩
  obtain ⟨x, -, hx⟩ := intermediate_value_Icc (h.trans h').le hc.continuousOn
    (show y ∈ Icc (move c t (c - 1)) (move c t (c + 1)) by
      rw [fixed c ht _ (.inl le_rfl), fixed c ht _ (.inr le_rfl)]
      exact ⟨h.le, h'.le⟩)
  exact ⟨x, hx⟩

variable {X : Type*} [TopologicalSpace X] [T2Space X] {j : ℝ → X}

private theorem motion (hj : IsOpenEmbedding j) (c : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    ∃ F : X ≃ₜ X, (∀ x, F (j x) = j (move c t x)) ∧
      ∀ y, y ∉ j '' Icc (c - 1) (c + 1) → F y = y := by
  let f := (StrictMono.orderIsoOfSurjective _ (increasing c ht) (onto c ht)).toHomeomorph
  have hf (x : ℝ) (hx : x ∉ Icc (c - 1) (c + 1)) : f x = x := by
    exact fixed c ht x (or_iff_not_imp_left.mpr fun h ↦ le_of_not_gt fun h' ↦
      hx ⟨(lt_of_not_ge h).le, h'.le⟩)
  obtain ⟨F, he, hs⟩ := FixedPointIndex.CollarFill.exists_conjugate
    (h := hj.toOpenPartialHomeomorph j) isCompact_Icc (subset_univ _) hf
  exact ⟨F, fun x ↦ he x (mem_univ _), hs⟩

private theorem half : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := by norm_num

/-- There are uncountably many possible images of a point on an open line. -/
theorem not_countable (hj : IsOpenEmbedding j) : ¬ CountableHomeomorphismGroup X := by
  intro h
  have := h.out
  choose F hF _ using fun t : Ioo (0 : ℝ) 1 ↦ motion hj 0 t.property
  have inj : Injective F := by
    intro a b hab
    have hv := congrArg (fun e : X ≃ₜ X ↦ e (j 0)) hab
    change F a (j 0) = F b (j 0) at hv
    rw [hF, hF, centre _ a.property, centre _ b.property] at hv
    exact Subtype.ext (add_left_cancel (hj.injective hv))
  have hc := Cardinal.mk_le_aleph0_iff.mpr inj.countable
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- The successive images of the centre advance strictly. -/
theorem not_torsion (hj : IsOpenEmbedding j) : ¬ TorsionHomeomorphismGroup X := by
  intro h
  obtain ⟨F, hF, -⟩ := motion hj 0 half
  obtain ⟨n, hn, he⟩ := h.out F
  have hm : 0 < move 0 (1 / 2) 0 := by rw [centre _ half]; norm_num
  have hl := (increasing 0 half).strictMono_iterate_of_lt_map hm hn
  have eq := (show Semiconj j (move 0 (1 / 2)) F from fun x ↦ (hF x).symm).iterate_right n 0
  rw [he] at eq
  exact hl.ne (hj.injective eq.symm)

/-- Motions supported on overlapping intervals need not commute. -/
theorem not_abelian (hj : IsOpenEmbedding j) : ¬ AbelianHomeomorphismGroup X := by
  intro h
  obtain ⟨F, hF, -⟩ := motion hj 0 half
  obtain ⟨G, hG, -⟩ := motion hj 1 half
  have eq := congrArg (fun e : X ≃ₜ X ↦ e (j 0)) (h.out F G)
  change G (F (j 0)) = F (G (j 0)) at eq
  rw [hF, hG, hG, hF] at eq
  have := hj.injective eq
  norm_num [move, max_def, min_def] at this

/-- Two disjoint supports suffice to find a nontrivial homeomorphism fixing any point. -/
theorem stabilizers (hj : IsOpenEmbedding j) (x : X) :
    ∃ F : X ≃ₜ X, F x = x ∧ F ≠ Homeomorph.refl X := by
  have aux (c : ℝ) (hx : x ∉ j '' Icc (c - 1) (c + 1)) :
      ∃ F : X ≃ₜ X, F x = x ∧ F ≠ Homeomorph.refl X := by
    obtain ⟨F, hF, hs⟩ := motion hj c half
    refine ⟨F, hs x hx, ?_⟩
    intro he
    have hv := hF c
    rw [he, Homeomorph.refl_apply, centre _ half] at hv
    exact (lt_add_of_pos_right c half.1).ne (hj.injective hv)
  by_cases hx : x ∈ j '' Icc ((-2 : ℝ) - 1) (-2 + 1)
  · apply aux 2
    obtain ⟨y, hy, rfl⟩ := hx
    rintro ⟨z, hz, he⟩
    linarith [hj.injective he, hy.2, hz.1]
  exact aux (-2) hx

end TopologyByExample.OpenLine
