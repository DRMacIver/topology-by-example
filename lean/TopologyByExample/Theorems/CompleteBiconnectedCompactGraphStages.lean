/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCompactGraphPerturbations

/-!
# Finite stages for avoidance of countably many compact obstacles

An obstacle receives finitely many exceptional pins when it is registered.
Later pins avoid the full obstacle. At each stage a shrinking neighborhood
of the exceptional bases is omitted from the protected avoidance condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [MetricSpace X]

/-- The part of an obstacle separated from the bases of finitely many exceptional pins. -/
def protectedObstacle (E : Set (X × ℝ)) (F : Finset (X × ℝ)) (n : ℕ) : Set (X × ℝ) :=
  E ∩ {p | ∀ q ∈ F, 1 / ((n : ℝ) + 1) ≤ dist p.1 q.1}

/-- Restricted obstacles are closed. -/
theorem isClosed_protectedObstacle {E : Set (X × ℝ)} (hE : IsClosed E)
    (F : Finset (X × ℝ)) (n : ℕ) : IsClosed (protectedObstacle E F n) := by
  unfold protectedObstacle
  simp only [ofPred_forall]
  exact hE.inter (isClosed_iInter fun q ↦ isClosed_iInter fun _ ↦
    isClosed_le continuous_const (continuous_fst.dist continuous_const))

/-- Restriction preserves thin vertical sections. -/
theorem nowhereDense_protectedObstacle {E : Set (X × ℝ)}
    (hE : ∀ x : X, IsNowhereDense {y : ℝ | (x, y) ∈ E})
    (F : Finset (X × ℝ)) (n : ℕ) (x : X) :
    IsNowhereDense {y : ℝ | (x, y) ∈ protectedObstacle E F n} :=
  (hE x).mono fun _ h ↦ h.1

/-- An exceptional pin is absent from its restricted obstacle. -/
theorem notMem_protectedObstacle_of_mem {E : Set (X × ℝ)} {F : Finset (X × ℝ)}
    {p : X × ℝ} (hp : p ∈ F) (n : ℕ) : p ∉ protectedObstacle E F n := by
  intro h
  have hn : 0 < 1 / ((n : ℝ) + 1) := by positivity
  have hh := h.2 p hp
  simp only [dist_self] at hh
  exact (not_le_of_gt hn) hh

/-- A finite prefix of a family of obstacles. -/
def obstacleUnion (E : ℕ → Set (X × ℝ)) (n : ℕ) : Set (X × ℝ) :=
  ⋃ j : Fin (n + 1), E j

/-- Finite unions of closed obstacles are closed. -/
theorem isClosed_obstacleUnion {E : ℕ → Set (X × ℝ)} (hE : ∀ j, IsClosed (E j))
    (n : ℕ) : IsClosed (obstacleUnion E n) :=
  isClosed_iUnion_of_finite fun j ↦ hE j

omit [MetricSpace X] in
/-- Finite unions of obstacles with thin sections still have thin sections. -/
theorem nowhereDense_obstacleUnion {E : ℕ → Set (X × ℝ)}
    (hE : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j}) (n : ℕ) (x : X) :
    IsNowhereDense {y : ℝ | (x, y) ∈ obstacleUnion E n} := by
  simpa only [obstacleUnion, mem_iUnion, ofPred_exists] using
    IsNowhereDense.iUnion (fun j : Fin (n + 1) ↦ hE j x)

variable [CompactSpace X]

/-- A graph stage retains exact pins, finite exception lists, and a stable protected region. -/
structure CompactStage (T : Set (X × ℝ)) (E : ℕ → Set (X × ℝ)) (n : ℕ) where
  /-- The continuous graph function. -/
  map : C(X, ℝ)
  /-- Exact graph points retained forever. -/
  pins : Finset (X × ℝ)
  /-- All pins belong to the dense interpolation set. -/
  pins_mem : ∀ p ∈ pins, p ∈ T
  /-- The graph passes through every pin. -/
  pins_eq : ∀ p ∈ pins, map p.1 = p.2
  /-- Finite lists of pins exempted when an obstacle is registered. -/
  exceptions : ℕ → Finset (X × ℝ)
  /-- Every registered exception is retained as a pin. -/
  exceptions_subset : ∀ j, j ≤ n → exceptions j ⊆ pins
  /-- All pins added after registration avoid the full obstacle. -/
  pins_safe : ∀ j, j ≤ n → ∀ p ∈ pins, p ∈ exceptions j ∨ p ∉ E j
  /-- Retained positive uniform tail radii. -/
  radius : ℕ → ℝ
  /-- Every tail radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- A ball about the current graph avoids the finitely many protected obstacles. -/
  avoids : ∀ g : C(X, ℝ), dist g map ≤ 2 * radius n → ∀ j, j ≤ n →
    ∀ x, (x, g x) ∉ protectedObstacle (E j) (exceptions j) n

variable [ZeroDimensionalSpace X]

/-- An initial stage starts close to a prescribed graph and has no exceptional pins. -/
theorem exists_initial_compactStage (T : Set (X × ℝ)) (E : ℕ → Set (X × ℝ))
    (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ P : CompactStage T E 0, dist P.map f + P.radius 0 < ε := by
  classical
  obtain ⟨g, hgf, hgE, _⟩ := exists_pinned_avoid_closed f ∅ (by simp) (E 0)
    (hE 0) (hthin 0) (by simp) (half_pos hε)
  obtain ⟨δ, hδ, hgδ⟩ := exists_avoidance_radius g (E 0) (hE 0) hgE
  let r := min δ (ε / 4)
  have hr : 0 < r := lt_min hδ (by positivity)
  refine ⟨{ map := g
            pins := ∅
            pins_mem := by simp
            pins_eq := by simp
            exceptions := fun _ ↦ ∅
            exceptions_subset := by simp
            pins_safe := by simp
            radius := fun _ ↦ r
            radius_pos := fun _ ↦ hr
            avoids := ?_ }, ?_⟩
  · intro h hh j hj x hx
    have hj0 : j = 0 := by omega
    subst j
    exact hgδ h (hh.trans (mul_le_mul_of_nonneg_left (min_le_left _ _) (by norm_num))) x hx.1
  · change dist g f + r < ε
    have := min_le_right δ (ε / 4)
    dsimp [r]
    linarith

/-- A stage extension registers one obstacle, inserts one hit, and protects all current annuli. -/
theorem exists_next_compactStage (T : Set (X × ℝ)) (hT : Dense T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (n : ℕ) (P : CompactStage T E n) {U : Set X}
    (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ Q : CompactStage T E (n + 1),
      (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      (∀ i, i ≤ n → Q.exceptions i = P.exceptions i) ∧ P.pins ⊆ Q.pins ∧
      (∀ i, i ≤ n → dist P.map Q.map ≤ P.radius i / 2 / 2 ^ n) ∧
      ∃ p ∈ Q.pins, p.1 ∈ U := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  let T' := T \ obstacleUnion E (n + 1)
  have hT' : Dense T' := dense_sdiff_of_thin_closed hT
    (isClosed_obstacleUnion hE (n + 1)) (nowhereDense_obstacleUnion hthin (n + 1))
  obtain ⟨u, p, hp, hpU, hup, huP, huF⟩ := exists_pinned_hit_or_old T' hT'
    P.map P.pins P.pins_eq hU hUne (half_pos hη)
  let G := insert p P.pins
  let A := Function.update P.exceptions (n + 1) P.pins
  have hGT : ∀ q ∈ G, q ∈ T := by
    intro q hq
    rcases Finset.mem_insert.mp hq with rfl | hq
    · exact hp.elim (P.pins_mem q) (fun h ↦ h.1)
    · exact P.pins_mem q hq
  have huG : ∀ q ∈ G, u q.1 = q.2 := by
    intro q hq
    exact (Finset.mem_insert.mp hq).elim (fun h ↦ h ▸ hup) (huF q)
  have hOldSafe (j : ℕ) (hj : j ≤ n + 1) (q : X × ℝ) (hq : q ∈ P.pins) :
      q ∈ A j ∨ q ∉ E j := by
    by_cases he : j = n + 1
    · left
      simpa only [A, he, Function.update_self] using hq
    · simpa only [A, Function.update_of_ne he] using P.pins_safe j (by omega) q hq
  have hSafe (j : ℕ) (hj : j ≤ n + 1) (q : X × ℝ) (hq : q ∈ G) :
      q ∈ A j ∨ q ∉ E j := by
    rcases Finset.mem_insert.mp hq with rfl | hq
    · rcases hp with hp | hp
      · exact hOldSafe j hj q hp
      · right
        intro hpe
        exact hp.2 (mem_iUnion.mpr ⟨⟨j, by omega⟩, hpe⟩)
    · exact hOldSafe j hj q hq
  let B := obstacleUnion (fun j ↦ protectedObstacle (E j) (A j) (n + 1)) (n + 1)
  have hBc : IsClosed B := isClosed_obstacleUnion
    (fun j ↦ isClosed_protectedObstacle (hE j) (A j) (n + 1)) (n + 1)
  have hBt (x : X) : IsNowhereDense {y : ℝ | (x, y) ∈ B} :=
    nowhereDense_obstacleUnion
      (fun j ↦ nowhereDense_protectedObstacle (hthin j) (A j) (n + 1)) (n + 1) x
  have hGB : ∀ q ∈ G, q ∉ B := by
    intro q hq hqB
    obtain ⟨j, hj⟩ := mem_iUnion.mp hqB
    rcases hSafe j (by omega) q hq with hqA | hqE
    · exact notMem_protectedObstacle_of_mem hqA (n + 1) hj
    · exact hqE hj.1
  obtain ⟨g, hgu, hgB, hgG⟩ := exists_pinned_avoid_closed u G huG B hBc hBt hGB
    (half_pos hη)
  have hgP : dist g P.map < η := (dist_triangle g u P.map).trans_lt (by linarith)
  obtain ⟨r, hr, hrg⟩ := exists_avoidance_radius g B hBc hgB
  let Q : CompactStage T E (n + 1) :=
    { map := g
      pins := G
      pins_mem := hGT
      pins_eq := hgG
      exceptions := A
      exceptions_subset := by
        intro j hj
        by_cases he : j = n + 1
        · simpa only [A, he, Function.update_self] using Finset.subset_insert p P.pins
        · simpa only [A, Function.update_of_ne he] using
            (P.exceptions_subset j (by omega)).trans (Finset.subset_insert p P.pins)
      pins_safe := hSafe
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simpa only [hi, Function.update_self] using hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      avoids := by
        intro h hh j hj x hx
        apply hrg h (by simpa only [Function.update_self] using hh) x
        exact mem_iUnion.mpr ⟨⟨j, by omega⟩, hx⟩ }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _),
    (fun i hi ↦ Function.update_of_ne (by omega) _ _), Finset.subset_insert _ _, ?_, ?_⟩
  · intro i hi
    rw [dist_comm]
    exact hgP.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))
  · exact ⟨p, Finset.mem_insert_self _ _, hpU⟩

end TopologyByExample.MillerGraphs
