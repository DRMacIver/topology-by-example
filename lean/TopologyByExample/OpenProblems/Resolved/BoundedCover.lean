/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.UniformSpace.CompactConvergence
import TopologyByExample.OpenProblems.Resolved.UniformSupport

/-!
# A countable cover from a uniformly continuous surjection of function spaces

Let `Y` be a space such that the space of continuous functions on `Y` with the compact-open topology
is a second countable Baire space, and suppose that there is a surjection of this space onto the set
of continuous functions on `X` which is uniformly continuous for the topology of pointwise
convergence. Then there are countably many subsets of `X` such that every compact subset of `X` is
contained in one of them, and every continuous function on `X` is bounded on each of them by a
multiple of a fixed function.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BoundedCover

/-- The countable cover. -/
theorem exists_cover {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [BaireSpace C(Y, ℝ)] [SecondCountableTopology C(Y, ℝ)] {S : C(Y, ℝ) → C(X, ℝ)}
    (hS : ∀ x, ∀ ε > 0, ∃ (K : Finset Y) (δ : ℝ), 0 < δ ∧ ∀ u v : C(Y, ℝ),
      (∀ y ∈ K, |u y - v y| < δ) → |S u x - S v x| < ε) (hsurj : Surjective S) :
    ∃ (M : X → ℝ) (B : ℕ → Set X), (∀ x, 1 ≤ M x) ∧
      (∀ K, IsCompact K → ∃ n, K ⊆ B n) ∧
        ∀ n, ∀ f : C(X, ℝ), ∃ c : ℕ, ∀ x ∈ B n, |f x| ≤ c * M x := by
  choose K δ hδ hK using fun x ↦ hS x 1 one_pos
  let M (x : X) : ℝ := 1 / δ x + 1
  have hM1 (x) : 1 ≤ M x := by linarith [one_div_pos.2 (hδ x)]
  have hM (x : X) (u v : C(Y, ℝ)) {C : ℝ} (hC : 0 ≤ C) (h : ∀ y, |u y - v y| ≤ C) :
      |S u x - S v x| ≤ (C + 1) * M x := by
    have h1 : C / δ x < (⌊C / δ x⌋₊ + 1 : ℕ) := by exact_mod_cast Nat.lt_floor_add_one _
    have h2 := UniformSupport.chain (l := fun u ↦ S u x) (F := (K x : Set Y)) (d := δ x) (m := 1)
      (fun f g h ↦ (hK x f g h).le) (Nat.succ_pos ⌊C / δ x⌋₊) (f := u) (g := v) fun y _ ↦
        (h y).trans_lt ((div_lt_iff₀ (hδ x)).1 h1)
    refine h2.trans ?_
    have h3 : (⌊C / δ x⌋₊ : ℝ) ≤ C / δ x := Nat.floor_le (div_nonneg hC (hδ x).le)
    have h4 : (C + 1) * M x = C / δ x + 1 + (C + 1 / δ x) := by simp only [M]; ring
    have h5 := one_div_pos.2 (hδ x)
    rw [h4]
    push_cast
    linarith
  have hc (x : X) : Continuous fun u ↦ S u x := by
    rw [continuous_iff_continuousAt]
    intro u₀
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨F, η, hη, hF⟩ := hS x ε hε
    have h1 : ∀ᶠ u : C(Y, ℝ) in 𝓝 u₀, ∀ y ∈ F, dist (u y) (u₀ y) < η :=
      (Filter.eventually_all_finset F).2 fun y _ ↦
        Metric.tendsto_nhds.1 (continuous_eval_const y).continuousAt η hη
    filter_upwards [h1] with u hu
    exact hF _ _ hu
  let b := countableBasis C(Y, ℝ)
  have hb := isBasis_countableBasis C(Y, ℝ)
  have hbc : Countable b := (countable_countableBasis C(Y, ℝ)).to_subtype
  have hbn : Nonempty b := by
    obtain ⟨O, hO, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : C(Y, ℝ))) isOpen_univ
    exact ⟨⟨O, hO⟩⟩
  obtain ⟨q, hq⟩ := exists_surjective_nat (ℕ × b)
  refine ⟨M, fun n ↦ {x | ∀ u ∈ (q n).2.val, |S u x| ≤ (q n).1}, hM1, fun L hL ↦ ?_,
    fun n f ↦ ?_⟩
  · obtain ⟨n, u, hu⟩ := nonempty_interior_of_iUnion_of_closed
      (f := fun n : ℕ ↦ {u : C(Y, ℝ) | ∀ x ∈ L, |S u x| ≤ n}) (fun n ↦ by
        simp only [ofPred_forall]
        exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
          isClosed_le (hc x).abs continuous_const) (eq_univ_of_forall fun u ↦ by
        obtain ⟨C, hC⟩ := hL.exists_bound_of_continuousOn (S u).continuous.continuousOn
        obtain ⟨n, hn⟩ := exists_nat_ge C
        exact mem_iUnion.2 ⟨n, fun x hx ↦ (hC x hx).trans hn⟩)
    obtain ⟨O, hO, -, hOn⟩ := hb.exists_subset_of_mem_open hu isOpen_interior
    obtain ⟨m, hm⟩ := hq (n, ⟨O, hO⟩)
    refine ⟨m, fun x hx u hu ↦ ?_⟩
    simp only [hm] at hu ⊢
    exact interior_subset (hOn hu) x hx
  · obtain ⟨u, rfl⟩ := hsurj f
    have hO := (q n).2.property
    obtain ⟨u₀, hu₀⟩ := nonempty_of_mem_countableBasis hO
    obtain ⟨V, hV, hVO⟩ := UniformSpace.mem_nhds_iff.1
      ((isOpen_of_mem_countableBasis hO).mem_nhds hu₀)
    obtain ⟨L, W, hL, hW, hLW⟩ := (ContinuousMap.mem_compactConvergence_entourage_iff V).1 hV
    obtain ⟨C', hC'⟩ := hL.exists_bound_of_continuousOn (u₀ - u).continuous.continuousOn
    let C := max C' 0
    have hC : 0 ≤ C := le_max_right _ _
    let v : C(Y, ℝ) := ⟨fun y ↦ u y + max (-C) (min C (u₀ y - u y)), by fun_prop⟩
    have hv (y) : v y = u y + max (-C) (min C (u₀ y - u y)) := rfl
    have hvO : v ∈ (q n).2.val := by
      refine hVO (hLW fun y hy ↦ ?_)
      have h1 : |u₀ y - u y| ≤ C := (hC' y hy).trans (le_max_left _ _)
      have h2 : v y = u₀ y := by
        rw [hv, min_eq_right (abs_le.1 h1).2, max_eq_right (abs_le.1 h1).1]
        ring
      change (v y, u₀ y) ∈ W
      rw [h2]
      exact refl_mem_uniformity hW
    obtain ⟨c, hcn⟩ := exists_nat_ge ((q n).1 + (C + 1))
    refine ⟨c, fun x hx ↦ ?_⟩
    have h1 : |S v x| ≤ (q n).1 := hx v hvO
    have h2 := hM x u v hC fun y ↦ by
      rw [hv, sub_add_cancel_left, abs_neg]
      exact abs_le.2 ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
    have h3 : |S u x| ≤ |S v x| + |S u x - S v x| := by
      have := abs_sub_abs_le_abs_sub (S u x) (S v x)
      linarith
    have h4 : (0 : ℝ) ≤ (q n).1 := Nat.cast_nonneg _
    have h5 : ((q n).1 : ℝ) ≤ (q n).1 * M x := le_mul_of_one_le_right h4 (hM1 x)
    have h6 : ((q n).1 + (C + 1)) * M x ≤ c * M x :=
      mul_le_mul_of_nonneg_right hcn (zero_le_one.trans (hM1 x))
    linarith

end TopologyByExample.OpenProblems.Resolved.BoundedCover
