/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWOrderedChains
public import TopologyByExample.Theorems.CWLocalFilling

/-!
# Controlled realization of tuples

Successively fill the boundaries of tuples, choosing local fillings whenever
all vertices are close. In each degree one uniform radius suffices for all
choices of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X : Type*} [MetricSpace X] {A : Type} {d : ℕ}

private abbrev Maps (A : Type) (X : Type*) [MetricSpace X] :=
  ∀ n, K A (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n

private def Compatible (b : A → X) (α : Maps A X) (d : ℕ) :=
  (∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1) ∧
    ∀ n < d, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c)

private def Small (b : A → X) (α : Maps A X) (d : ℕ) (δ ε : ℝ) :=
  ∀ n ≤ d, ∀ w x, (∀ i, dist (b (w i)) x < δ) → Near x ε (α n (Finsupp.single w 1))

private theorem cycle_faces {b : A → X} {α : Maps A X} (h : Compatible b α d)
    (w : Fin (d + 2) → A) : IsCycle d (α d (del (d + 1) (Finsupp.single w 1))) := by
  cases d with
  | zero =>
    rw [IsCycle, del_single, Fin.sum_univ_two]
    simp only [map_add, map_smul, h.1, Finsupp.lsum_single, LinearMap.id_apply]
    simp
  | succ n =>
    rw [IsCycle, h.2 n (by omega), del_del, map_zero]

private theorem near_faces {b : A → X} {α : Maps A X} {δ ε : ℝ}
    (h : Small b α d δ ε) (w : Fin (d + 2) → A) (x : X) (hw : ∀ i, dist (b (w i)) x < δ) :
    Near x ε (α d (del (d + 1) (Finsupp.single w 1))) := by
  let S : Set (Simplex X d) := {s | ∀ t, dist (s t) x < ε}
  apply (Finsupp.mem_supported ℚ _ (s := S)).mp
  rw [del_single, map_sum]
  refine Submodule.sum_mem _ fun i _ ↦ ?_
  rw [map_smul]
  exact Submodule.smul_mem _ _ ((Finsupp.mem_supported ℚ _).mpr
    (fun _ hs ↦ h d le_rfl (w ∘ i.succAbove) x (fun j ↦ hw _) _ hs))

private theorem compatible_update {b : A → X} {α : Maps A X} (h : Compatible b α d)
    (g : (Fin (d + 2) → A) → ConcreteChain ℚ X (d + 1))
    (hg : ∀ w, concreteBoundary ℚ X d (g w) = α d (del (d + 1) (Finsupp.single w 1))) :
    Compatible b (Function.update α (d + 1) (extend g)) (d + 1) := by
  constructor
  · simpa only [Function.update_of_ne (Nat.zero_ne_add_one d)] using h.1
  intro n hn c
  rw [Function.update_of_ne hn.ne]
  by_cases he : n = d
  · subst n
    rw [Function.update_self]
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | single w r =>
      rw [extend_single, map_smul, hg, ← map_smul, ← map_smul, Finsupp.smul_single,
        smul_eq_mul, mul_one]
  rw [Function.update_of_ne (show n + 1 ≠ d + 1 by omega)]
  exact h.2 n (by omega) c


private theorem build_maps
    (localFill : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ (x : X) (z : ConcreteChain ℚ X n), IsCycle n z → Near x δ z →
        ∃ w, concreteBoundary ℚ X n w = z ∧ Near x ε w)
    (globalFill : ∀ n : ℕ, ∀ z : ConcreteChain ℚ X n, IsCycle n z →
      ∃ w, concreteBoundary ℚ X n w = z) (d : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (A : Type) (b : A → X),
      ∃ α : Maps A X, Compatible b α d ∧ Small b α d δ ε := by
  classical
  induction d generalizing ε with
  | zero =>
    refine ⟨ε, hε, fun A b ↦ ?_⟩
    let α : Maps A X := fun n ↦
      extend fun w ↦ Finsupp.single (ContinuousMap.const _ (b (w 0))) 1
    refine ⟨α, ⟨fun w ↦ by simp [α], fun n hn ↦ by omega⟩, ?_⟩
    intro n _ w x hw
    simp only [α, extend_single, one_smul]
    intro s hs t
    simp only [Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at hs
    subst s
    exact hw 0
  | succ d ih =>
    obtain ⟨η, hη, fill⟩ := localFill d (ε / 2) (by positivity)
    obtain ⟨δ, hδ, prev⟩ := ih (ε := min η ε) (by positivity)
    refine ⟨min δ (ε / 4), by positivity, fun A b ↦ ?_⟩
    obtain ⟨α, ha, hs⟩ := prev A b
    have step (w : Fin (d + 2) → A) :
        ∃ c, concreteBoundary ℚ X d c = α d (del (d + 1) (Finsupp.single w 1)) ∧
          ∀ x, (∀ i, dist (b (w i)) x < min δ (ε / 4)) → Near x ε c := by
      by_cases h : ∃ y, ∀ i, dist (b (w i)) y < min δ (ε / 4)
      · obtain ⟨y, hy⟩ := h
        have hy' := near_faces hs w y fun i ↦ (lt_min_iff.mp (hy i)).1
        obtain ⟨c, hc, hc'⟩ := fill y _ (cycle_faces ha w)
          fun s h t ↦ (lt_min_iff.mp (hy' s h t)).1
        refine ⟨c, hc, fun x hx s h t ↦ ?_⟩
        have h1 := (lt_min_iff.mp (hy 0)).2
        rw [dist_comm] at h1
        linarith [dist_triangle (s t) y x, dist_triangle y (b (w 0)) x,
          (lt_min_iff.mp (hx 0)).2, hc' s h t]
      obtain ⟨c, hc⟩ := globalFill _ _ (cycle_faces ha w)
      exact ⟨c, hc, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
    choose g hg hnear using step
    refine ⟨_, compatible_update ha g hg, ?_⟩
    intro n hn w x hx
    rcases hn.eq_or_lt with rfl | hlt
    · rw [Function.update_self, extend_single, one_smul]
      exact hnear w x hx
    rw [Function.update_of_ne hlt.ne]
    exact fun s h t ↦ (lt_min_iff.mp
      (hs n (by omega) w x (fun i ↦ (lt_min_iff.mp (hx i)).1) s h t)).2

/-- Realize all tuples through a fixed degree by a chain map with uniform local control. -/
theorem realization [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X]
    (d : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (A : Type) (b : A → X),
      ∃ α : ∀ n, K A (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n,
      (∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1) ∧
      (∀ n < d, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c)) ∧
      ∀ n ≤ d, ∀ w x, (∀ i, dist (b (w i)) x < δ) → Near x ε (α n (Finsupp.single w 1)) := by
  obtain ⟨δ, hδ, h⟩ := build_maps (X := X) (fun n _ he ↦ local_fill n he) global_fill d hε
  refine ⟨δ, hδ, fun A b ↦ ?_⟩
  obtain ⟨α, ⟨h₀, hc⟩, hs⟩ := h A b
  exact ⟨α, h₀, hc, hs⟩

end TopologyByExample.CWComplexes.Lefschetz
