/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountableProducts
public import TopologyByExample.Theorems.OmegaLindelofPowers
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Lindelöf products and functional countability

In a Lindelöf product a countable set of points in the second factor suffices
to distinguish the sections of any given continuous real function. The set
may depend on the function. No separation hypothesis is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Metric TopologicalSpace

namespace TopologyByExample.FunctionallyCountable

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem rectangles [LindelofSpace (X × Y)] [Nonempty X] [Nonempty Y]
    {f : X × Y → ℝ} (hf : Continuous f) {r : ℝ} (hr : 0 < r) :
    ∃ (U : ℕ → Set X) (V : ℕ → Set Y), (∀ x y, ∃ n, x ∈ U n ∧ y ∈ V n) ∧
      ∀ n, ∀ x ∈ U n, ∀ y ∈ V n, ∀ z ∈ V n, dist (f (x, y)) (f (x, z)) < r := by
  choose A B ha hb hu hv hs using fun p : X × Y ↦
    isOpen_prod_iff.mp ((isOpen_ball (x := f p) (ε := r / 2)).preimage hf) p.1 p.2
      (mem_ball_self (half_pos hr))
  obtain ⟨a, he⟩ := isLindelof_univ.indexed_countable_subcover (fun i ↦ A i ×ˢ B i)
    (fun i ↦ (ha i).prod (hb i)) (fun p _ ↦ mem_iUnion.mpr ⟨p, hu p, hv p⟩)
  refine ⟨fun i ↦ A (a i), fun i ↦ B (a i), fun x y ↦ mem_iUnion.mp (he (mem_univ (x, y))), ?_⟩
  intro n x hx y hy z hz
  have h₁ := mem_ball.mp (hs (a n) (a := (x, y)) ⟨hx, hy⟩)
  have h₂ := mem_ball'.mp (hs (a n) (a := (x, z)) ⟨hx, hz⟩)
  exact (dist_triangle _ _ _).trans_lt ((add_lt_add h₁ h₂).trans_eq (add_halves r))

/-- A countable subset of the second factor distinguishes all sections of a continuous
real function on a Lindelöf product. -/
theorem distinguish_sections [LindelofSpace (X × Y)] {f : X × Y → ℝ} (hf : Continuous f) :
    ∃ D : Set Y, D.Countable ∧
      ∀ x x', (∀ d ∈ D, f (x, d) = f (x', d)) → ∀ y, f (x, y) = f (x', y) := by
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨∅, countable_empty, fun x ↦ isEmptyElim x⟩
  rcases isEmpty_or_nonempty Y with h' | h'
  · exact ⟨∅, countable_empty, fun _ _ _ y ↦ isEmptyElim y⟩
  let r (n : ℕ) := (1 / ((n : ℝ) + 1)) / 2
  choose U V hc hs using fun n ↦ rectangles hf (show 0 < r n by unfold r; positivity)
  choose! d hd using fun n i j (hij : (V n i ∩ V n j).Nonempty) ↦ hij
  let D := range (fun p : ℕ × ℕ × ℕ ↦ d p.1 p.2.1 p.2.2)
  refine ⟨D, countable_range _, fun x x' he y ↦ ?_⟩
  by_contra hn
  obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
  obtain ⟨i, hi, hy⟩ := hc n x y
  obtain ⟨j, hj, hy'⟩ := hc n x' y
  obtain ⟨h₁, h₂⟩ := hd n i j ⟨y, hy, hy'⟩
  have h₃ := hs n i x hi y hy _ h₁
  rw [he (d n i j) ⟨(n, i, j), rfl⟩] at h₃
  have h₄ := (dist_triangle _ _ _).trans_lt (add_lt_add h₃ (hs n j x' hj _ h₂ y hy'))
  exact hn'.not_ge (h₄.le.trans_eq (add_halves _))

/-- A Lindelöf product of functionally countable spaces is functionally countable. -/
theorem prod_lindelof (hx : FunctionallyCountable X) (hy : FunctionallyCountable Y)
    [LindelofSpace (X × Y)] : FunctionallyCountable (X × Y) := by
  intro f hf
  obtain ⟨D, hc, he⟩ := distinguish_sections hf
  have := hc.to_subtype
  refine hx.of_sections hy hf (p := fun x (d : D) ↦ f (x, d))
    (continuous_pi fun _ ↦ hf.comp (continuous_id.prodMk continuous_const)) ?_
  exact fun x x' heq ↦ he x x' fun d hd ↦ congrFun heq ⟨d, hd⟩

/-- Every finite power of a functionally countable ω-Lindelöf space is functionally countable. -/
theorem finite_power (h : FunctionallyCountable X) (hl : CountableSubcover .omega X) (n : ℕ) :
    FunctionallyCountable (Fin n → X) := by
  induction n with
  | zero => exact of_countable
  | succ n ih =>
    let e := Fin.appendHomeomorph (X := X) n 1
    have h₁ : FunctionallyCountable (Fin 1 → X) := by
      refine h.image (p := fun x (_ : Fin 1) ↦ x) (continuous_pi fun _ ↦ continuous_id) fun g ↦ ?_
      exact ⟨g 0, funext fun i ↦ congrArg g (Subsingleton.elim _ _)⟩
    have := hl.lindelof_pi (Fin (n + 1))
    have : LindelofSpace ((Fin n → X) × (Fin 1 → X)) := by
      apply isLindelof_univ_iff.mp
      rw [← e.symm.surjective.range_eq]
      exact isLindelof_range e.symm.continuous
    exact (invariant e).mp (ih.prod_lindelof h₁)

end TopologyByExample.FunctionallyCountable
