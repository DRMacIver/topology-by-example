/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.OpenProblems.Resolved.CrookedLoops
import TopologyByExample.OpenProblems.Resolved.CircleTowers
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import Mathlib.Tactic

/-!
# A sequence of circles with crooked bonding maps

There is a sequence of maps `g 0, g 1, …` of the circle of degree one such that in each limit of the
inverse sequence of circles with these bonding maps any two subcontinua which meet are nested. For
this we choose `g n` such that all functions `V i ∘ G` with `i ≤ n` become crooked after composition
with `g n`, where `V 0, V 1, …` is a dense sequence of real functions on the circle and `G` runs
through the compositions of the earlier maps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CrookedTowers

open CircleLogs CircleTowers CrookedLoops GoodMaps

/-- Crooked functions remain crooked after composition with a map. -/
theorem _root_.TopologyByExample.OpenProblems.Resolved.CrookedLoops.Crooked.comp {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {v : X → ℝ} (h : Crooked v) {f : Y → X}
    (hf : Continuous f) : Crooked (v ∘ f) := by
  obtain ⟨A, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  exact ⟨fun i ↦ f ⁻¹' A i, fun i ↦ (h1 i).preimage hf, fun y ↦ h2 (f y), fun y ↦ h3 (f y),
    fun y ↦ h4 (f y), fun y ↦ h5 (f y), fun y ↦ h6 (f y), fun y ↦ h7 (f y), fun y ↦ h8 (f y)⟩

/-- Finitely many functions become crooked after composition with the same map. -/
theorem exists_crooked_list (l : List C(Circle, ℝ)) :
    ∃ h : C(Circle, Circle), DegOne h ∧ ∀ V ∈ l, Crooked (V ∘ h) := by
  induction l with
  | nil => exact ⟨.id _, ⟨fun _ ↦ 0, continuous_const, fun z ↦ by simp⟩, by simp⟩
  | cons V l ih =>
    obtain ⟨h, hh, h1⟩ := ih
    obtain ⟨k, hk, h2⟩ := exists_crooked (V.continuous.comp h.continuous)
    refine ⟨h.comp ⟨k, hk.continuous⟩, hh.comp hk, fun W hW ↦ ?_⟩
    rcases List.mem_cons.1 hW with rfl | hW
    · exact h2
    · exact (h1 W hW).comp hk.continuous

/-- In the limits of a suitable sequence of circles, subcontinua which meet are nested. -/
public theorem exists_sequence : ∃ g : ℕ → C(Circle, Circle), (∀ n, DegOne (g n)) ∧
    ∀ (P : Type) [MetricSpace P] [CompactSpace P] (π : ℕ → C(P, Circle)),
      (∀ n x, π n x = g n (π (n + 1) x)) → (∀ x y, (∀ n, π n x = π n y) → x = y) →
      HasNestedSubcontinua P := by
  let V : ℕ → C(Circle, ℝ) := TopologicalSpace.denseSeq _
  let tasks : ℕ → List C(Circle, Circle) → List C(Circle, ℝ) := fun n l ↦
    (List.range (n + 1)).flatMap fun i ↦ l.map fun G ↦ (V i).comp G
  choose H hH1 hH2 using exists_crooked_list
  let S : ℕ → List C(Circle, Circle) := fun n ↦
    Nat.rec [.id _] (fun n l ↦ .id _ :: l.map fun G ↦ G.comp (H (tasks n l))) n
  let g : ℕ → C(Circle, Circle) := fun n ↦ H (tasks n (S n))
  have hS : ∀ n, S (n + 1) = .id _ :: (S n).map fun G ↦ G.comp (g n) := fun n ↦ rfl
  refine ⟨g, fun n ↦ hH1 _, fun P _ _ π hπ hinj ↦ ?_⟩
  have key : ∀ n k, ∃ G ∈ S (n + k), ∀ x, π n x = G (π (n + k) x) := fun n k ↦ by
    induction k with
    | zero =>
      refine ⟨.id _, ?_, fun x ↦ rfl⟩
      cases n with
      | zero => exact List.mem_singleton.2 rfl
      | succ n => exact List.mem_cons_self
    | succ k ih =>
      obtain ⟨G, hG, h1⟩ := ih
      refine ⟨G.comp (g (n + k)), ?_, fun x ↦ ?_⟩
      · rw [← add_assoc, hS]
        exact List.mem_cons_of_mem _ (List.mem_map_of_mem hG)
      · rw [h1, hπ (n + k)]
        rfl
  have hcr : ∀ i n, Crooked (V i ∘ π n) := fun i n ↦ by
    obtain ⟨G, hG, h1⟩ := key n i
    have h2 : Crooked (((V i).comp G) ∘ g (n + i)) := hH2 _ _
      (List.mem_flatMap.2 ⟨i, List.mem_range.2 (by omega), List.mem_map_of_mem hG⟩)
    have h3 : V i ∘ π n = (((V i).comp G) ∘ g (n + i)) ∘ π (n + i + 1) := by
      funext x
      change V i (π n x) = V i (G (g (n + i) (π (n + i + 1) x)))
      rw [h1, hπ (n + i)]
    rw [h3]
    exact h2.comp (π _).continuous
  intro K L hK hKc hL hLc ⟨c, hcK, hcL⟩
  by_contra! hcon
  obtain ⟨⟨a, haK, haL⟩, ⟨b, hbL, hbK⟩⟩ := hcon.imp not_subset.1 not_subset.1
  obtain ⟨f₁, h1a, h1L, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := a))
    hL.isClosed (disjoint_singleton_left.2 haL)
  obtain ⟨f₂, h2K, h2b, -⟩ := exists_continuous_zero_one_of_isClosed hK.isClosed
    (isClosed_singleton (x := b)) (disjoint_singleton_right.2 hbK)
  obtain ⟨f₁', h01, h11⟩ : ∃ f : C(P, ℝ), (∀ x, f x = max 0 (min 1 (f₁ x))) ∧
      ∀ x, 0 ≤ f x ∧ f x ≤ 1 :=
    ⟨⟨fun x ↦ max 0 (min 1 (f₁ x)), by fun_prop⟩, fun x ↦ rfl, fun x ↦
      ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩⟩
  obtain ⟨f₂', h02, h12⟩ : ∃ f : C(P, ℝ), (∀ x, f x = max 0 (min 1 (f₂ x))) ∧
      ∀ x, 0 ≤ f x ∧ f x ≤ 1 :=
    ⟨⟨fun x ↦ max 0 (min 1 (f₂ x)), by fun_prop⟩, fun x ↦ rfl, fun x ↦
      ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩⟩
  have e1 : f₁' a = 0 := by
    rw [h01, h1a rfl]
    simp
  have e2 : ∀ x ∈ L, f₁' x = 1 := fun x hx ↦ by
    rw [h01, h1L hx]
    simp
  have e3 : f₂' b = 1 := by
    rw [h02, h2b rfl]
    simp
  have e4 : ∀ x ∈ K, f₂' x = 0 := fun x hx ↦ by
    rw [h02, h2K hx]
    simp
  let w : P → ℝ := fun x ↦ f₁' x + f₂' x - 1 / 2
  obtain ⟨ε, hε, h3⟩ := exists_factor_vec (φ := w) (by fun_prop) (by norm_num : (0 : ℝ) < 1 / 12)
  obtain ⟨n, hn⟩ := exists_fibre (g := fun n ↦ g n) hπ hinj hε
  obtain ⟨T, hT⟩ := h3 (π n) (π n).continuous hn
  obtain ⟨i, hi⟩ := (TopologicalSpace.denseRange_denseSeq C(Circle, ℝ)).exists_dist_lt T
    (by norm_num : (0 : ℝ) < 1 / 12)
  have hw : ∀ x, |V i (π n x) - w x| < 1 / 6 := fun x ↦ by
    have h4 := (ContinuousMap.dist_apply_le_dist (f := T) (g := V i) (π n x)).trans_lt hi
    rw [Real.dist_eq, abs_lt] at h4
    have h5 := hT x
    rw [Real.norm_eq_abs, abs_lt] at h5
    exact abs_lt.2 ⟨by linarith [h4.2, h5.1], by linarith [h4.1, h5.2]⟩
  obtain ⟨A, hA, hcov, hA0, hA1, hA2, hA01, hA12, hA02⟩ := hcr i n
  have hva : V i (π n a) ≤ 0 := by
    have h4 := (abs_lt.1 (hw a)).2
    have h5 : w a = 0 + 0 - 1 / 2 := by simp only [w, e1, e4 a haK]
    linarith
  have hvb : 1 ≤ V i (π n b) := by
    have h4 := (abs_lt.1 (hw b)).1
    have h5 : w b = 1 + 1 - 1 / 2 := by simp only [w, e3, e2 b hbL]
    linarith
  have hvK : ∀ x ∈ K, V i (π n x) ≤ 2 / 3 := fun x hx ↦ by
    have h4 := (abs_lt.1 (hw x)).2
    have h5 : w x = f₁' x + 0 - 1 / 2 := by simp only [w, e4 x hx]
    linarith [(h11 x).2]
  have hvL : ∀ x ∈ L, 1 / 3 ≤ V i (π n x) := fun x hx ↦ by
    have h4 := (abs_lt.1 (hw x)).1
    have h5 : w x = 1 + f₂' x - 1 / 2 := by simp only [w, e2 x hx]
    linarith [(h12 x).1]
  have ha0 : a ∈ A 0 := by
    obtain ⟨j, hj⟩ := hcov a
    fin_cases j
    · exact hj
    · exact absurd (hA1 a hj).1 (not_lt.2 hva)
    · exact absurd (hA2 a hj) (not_lt.2 hva)
  have hb2 : b ∈ A 2 := by
    obtain ⟨j, hj⟩ := hcov b
    fin_cases j
    · exact absurd (hA0 b hj) (not_lt.2 hvb)
    · exact absurd (hA1 b hj).2 (not_lt.2 hvb)
    · exact hj
  have hK0 : c ∈ A 0 := by
    by_contra hc
    obtain ⟨x, hxK, hx0, hx⟩ := isPreconnected_closed_iff.1 hKc (A 0) (A 1 ∪ A 2) (hA 0)
      ((hA 1).union (hA 2)) (fun x _ ↦ by
        obtain ⟨j, hj⟩ := hcov x
        fin_cases j
        exacts [.inl hj, .inr (.inl hj), .inr (.inr hj)]) ⟨a, haK, ha0⟩ ⟨c, hcK, by
        obtain ⟨j, hj⟩ := hcov c
        fin_cases j
        exacts [absurd hj hc, .inl hj, .inr hj]⟩
    rcases hx with hx | hx
    · exact absurd (hA01 x hx0 hx) (not_lt.2 (hvK x hxK))
    · exact hA02 x hx0 hx
  have hL2 : c ∈ A 2 := by
    by_contra hc
    obtain ⟨x, hxL, hx, hx2⟩ := isPreconnected_closed_iff.1 hLc (A 0 ∪ A 1) (A 2)
      ((hA 0).union (hA 1)) (hA 2) (fun x _ ↦ by
        obtain ⟨j, hj⟩ := hcov x
        fin_cases j
        exacts [.inl (.inl hj), .inl (.inr hj), .inr hj]) ⟨c, hcL, by
        obtain ⟨j, hj⟩ := hcov c
        fin_cases j
        exacts [.inl hj, .inr hj, absurd hj hc]⟩ ⟨b, hbL, hb2⟩
    rcases hx with hx | hx
    · exact hA02 x hx hx2
    · exact absurd (hA12 x hx hx2) (not_lt.2 (hvL x hxL))
  exact hA02 c hK0 hL2

end TopologyByExample.OpenProblems.Resolved.CrookedTowers
