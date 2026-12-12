/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateBasic
public import Mathlib.Algebra.Module.Projective
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# A homogeneous partial inverse to the boundary

Split the linear boundary on a patch, then retain only the degree-one part of
the splitting. This works even when the chain groups have infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} (C : Complex I)


/-- A transformation taking generators to finitely supported chains. -/
abbrev Op (I : Type) := I → I →₀ F

/-- Linear extension of the transformation. -/
abbrev lin (a : Op I) := Finsupp.linearCombination F a

/-- A generator as a chain. -/
abbrev e (i : I) : I →₀ F := Finsupp.single i 1

theorem lin_coord (a : Op I) (x : I →₀ F) (j : I) :
    lin a x j = ev (fun i ↦ a i j) x := by
  simp only [lin, ev, Finsupp.linearCombination_apply, Finsupp.sum_apply, Finsupp.smul_apply]

theorem lin_support {a : Op I} {x : I →₀ F} {j : I} (h : lin a x j ≠ 0) :
    ∃ i, x i ≠ 0 ∧ a i j ≠ 0 := by
  by_contra! hn
  exact h ((lin_coord a x j).trans (ev_zero hn))

theorem lin_e (a : Op I) (i : I) : lin a (e i) = a i := by
  simp [lin, e]

private theorem split_linear (D : (I →₀ F) →ₗ[F] (I →₀ F)) :
    ∃ H : (I →₀ F) →ₗ[F] (I →₀ F), ∀ x, D (H (D x)) = D x := by
  let : Module.Free F D.range := Module.Free.of_basis (Module.Basis.ofVectorSpace F D.range)
  obtain ⟨g, hg⟩ := D.rangeRestrict.exists_rightInverse_of_surjective D.range_rangeRestrict
  obtain ⟨H, hH⟩ := g.exists_extend
  refine ⟨H, fun x ↦ ?_⟩
  have hx : H (D x) = g (D.rangeRestrict x) := LinearMap.congr_fun hH (D.rangeRestrict x)
  rw [hx]
  exact congrArg Subtype.val (LinearMap.congr_fun hg (D.rangeRestrict x))

private theorem exists_raw (s : Set I) :
    ∃ a : Op I, ∀ i ∈ s, lin (s.indicator C.bd) (lin a (C.bd i)) = C.bd i := by
  let D := lin (s.indicator C.bd)
  obtain ⟨H, hH⟩ := split_linear D
  have hlin : lin (fun i ↦ H (e i)) = H := by
    ext i
    simp [lin, e]
  refine ⟨fun i ↦ H (e i), fun i hi ↦ ?_⟩
  rw [hlin]
  simpa only [D, lin_e, Set.indicator_of_mem hi] using hH (e i)

/-- A partial inverse to the boundary, homogeneous of degree one. -/
structure Lift (s : Set I) where
  /-- Chain chosen for each generator. -/
  h : Op I
  /-- The choice respects the patch and raises degree. -/
  higher : ∀ i j, h i j ≠ 0 → j ∈ s ∧ C.deg j = C.deg i + 1
  /-- Boundaries lift. -/
  lift : ∀ i ∈ s, lin C.bd (lin h (C.bd i)) = C.bd i

theorem exists_lift (s : Set I) : Nonempty (C.Lift s) := by
  classical
  obtain ⟨a, ha⟩ := C.exists_raw s
  let h : Op I := fun i ↦ (a i).filter fun j ↦ j ∈ s ∧ C.deg j = C.deg i + 1
  have hh (i j : I) (hj : h i j ≠ 0) : j ∈ s ∧ C.deg j = C.deg i + 1 := by
    by_contra hn
    exact hj (Finsupp.filter_apply_neg _ _ hn)
  refine ⟨⟨h, hh, fun i hi ↦ ?_⟩⟩
  ext j
  by_cases hj : C.deg j + 1 = C.deg i
  · have he : lin C.bd (lin h (C.bd i)) j = lin (s.indicator C.bd) (lin a (C.bd i)) j := by
      rw [Finsupp.linearCombination_linearCombination, Finsupp.linearCombination_linearCombination,
        lin_coord, lin_coord]
      apply ev_congr
      intro l hl
      rw [lin_coord, lin_coord]
      simp only [ev, Finsupp.linearCombination_apply, Finsupp.sum]
      have hl' := C.lower i l hl
      let p := fun k ↦ k ∈ s ∧ C.deg k = C.deg l + 1
      change ∑ k ∈ (Finsupp.filter p (a l)).support, _ = _
      rw [Finsupp.support_filter, Finset.sum_filter]
      refine Finset.sum_congr rfl fun k _ ↦ ?_
      by_cases hk : k ∈ s
      · rw [Set.indicator_of_mem hk]
        by_cases hkj : C.bd k j = 0
        · simp [hkj]
        have hp : p k := ⟨hk, (C.lower k j hkj).symm.trans (hj.trans hl'.symm)⟩
        rw [ite_eq_left hp]
        exact congrArg (fun c ↦ c • C.bd k j) (Finsupp.filter_apply_pos p _ hp)
      · have hn : ¬p k := fun hmem ↦ hk hmem.1
        rw [ite_eq_right hn, Set.indicator_of_notMem hk]
        simp
    rw [he, ha i hi]
  · have hz : C.bd i j = 0 := by by_contra hne; exact hj (C.lower i j hne)
    rw [hz]
    by_contra hn
    obtain ⟨k, hk, hkj⟩ := lin_support hn
    obtain ⟨l, hl, hlk⟩ := lin_support hk
    exact hj ((C.lower k j hkj).trans ((hh l k hlk).2.trans (C.lower i l hl)))

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
