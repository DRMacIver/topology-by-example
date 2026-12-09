/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# No small family of unary factors at a singular cardinal

Ball and Yokura asked whether the small-cardinal restriction in their factorization
result for a one-point compactified discrete space can be dropped. Take the disjoint
union of sets of cardinalities ℵₙ, for n a natural number. Every continuous real function
is constant off a countable set. Diagonalizing against the supports of proposed factors
gives an injective sequence no single support contains. A null sequence of nonzero values
on these points extends by zero to a continuous function.

This obstruction also follows from Proposition 14 of Ziqin Feng and Paul Gartside,
*Minimal Size of Basic Families* (arXiv:0909.4563), which permits even finite sums
of unary compositions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4385

open Set Function Cardinal Filter Topology OnePoint
open scoped Cardinal

private theorem support_countable {K : Type} [TopologicalSpace K] [DiscreteTopology K]
    (f : C(OnePoint K, ℝ)) : {x : K | f x ≠ f ∞}.Countable := by
  have ht := (continuous_iff_from_discrete _).mp f.continuous
  let B (n : ℕ) := {x : K | ¬ dist (f x) (f ∞) < 1 / (n + 1 : ℝ)}
  have hb (n : ℕ) : (B n).Finite :=
    eventually_cofinite.mp ((Metric.tendsto_nhds.mp ht) _ Nat.one_div_pos_of_nat)
  apply (countable_iUnion fun n => (hb n).countable).mono
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
  exact mem_iUnion.mpr ⟨n, hn.not_gt⟩

private theorem exists_spikes {K : Type} [TopologicalSpace K] [DiscreteTopology K]
    (s : ℕ → K) (hs : Injective s) :
    ∃ g : C(OnePoint K, ℝ), ∀ n, g (s n) ≠ g ∞ := by
  classical
  let p (x : K) : ℝ := if h : x ∈ range s then 1 / (↑h.choose + 1) else 0
  have hp (n : ℕ) : p (s n) = 1 / (n + 1 : ℝ) := by
    dsimp only [p]
    rw [dite_eq_left (mem_range_self n), hs (mem_range_self (f := s) n).choose_spec]
  have ht : Tendsto p cofinite (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) ε hε)
    filter_upwards [((finite_lt_nat N).image s).eventually_cofinite_notMem] with x hx
    by_cases h : x ∈ range s
    · obtain ⟨n, rfl⟩ := h
      rw [hp]
      exact hN n (le_of_not_gt fun hlt => hx (mem_image_of_mem s hlt))
    · simpa only [p, dite_eq_right h, dist_self] using hε
  exact ⟨continuousMapMkDiscrete p 0 ht, fun n =>
    show p (s n) ≠ 0 from hp n ▸ Nat.one_div_pos_of_nat.ne'⟩

private abbrev Layer (n : ℕ) := (Cardinal.aleph.{0} n).out
private abbrev D := (n : ℕ) × Layer n

private instance (n : ℕ) : Infinite (Layer n) :=
  Cardinal.infinite_iff.mpr (by simpa only [Layer, Cardinal.mk_out] using aleph0_le_aleph n)

private theorem escape (B : D → ℕ → D) :
    ∃ s : ℕ → D, Injective s ∧ ∀ n (a : Layer n), s n ∉ range (B ⟨n, a⟩) := by
  classical
  have hlt (n : ℕ) : #(Layer n × ℕ) < #(Layer (n + 1)) := by
    simp only [Layer, mk_prod, lift_id, mk_nat, mk_out, mul_eq_max (aleph0_le_aleph _) le_rfl,
      max_eq_left (aleph0_le_aleph _), aleph_lt_aleph]
    exact_mod_cast Nat.lt_succ_self n
  let q n := invFun (Sigma.mk (β := Layer) (n + 1))
  have hr (n : ℕ) (x : Layer (n + 1)) : q n ⟨n + 1, x⟩ = x :=
    leftInverse_invFun (fun _ _ h => eq_of_heq (Sigma.mk.inj_iff.mp h).2) _
  have he (n : ℕ) : ∃ x : Layer (n + 1),
      x ∉ range (fun p : Layer n × ℕ => q n (B ⟨n, p.1⟩ p.2)) := by
    by_contra! h
    exact (hlt n).not_ge (mk_le_of_surjective h)
  choose x hx using he
  refine ⟨fun n => ⟨n + 1, x n⟩, fun i j h => Nat.succ.inj (congrArg Sigma.fst h), ?_⟩
  intro n a ⟨k, hk⟩
  exact hx n ⟨(a, k), (congrArg (q n) hk).trans (hr _ _)⟩

/-- At the supremum of the finite-index alephs, a family of size at most the size of
the discrete space cannot generate all continuous real functions by unary composition. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlH08OnePointCompactDiscreteFunctionFactor := by
  classical
  intro H
  let : TopologicalSpace D := ⊥
  let : DiscreteTopology D := ⟨rfl⟩
  let : Infinite D := Infinite.of_injective (Sigma.mk (β := Layer) 0)
    (fun _ _ h => eq_of_heq (Sigma.mk.inj_iff.mp h).2)
  obtain ⟨F, hF, hfactor⟩ := H D inferInstance inferInstance
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hF
  choose b hb using fun f : F => countable_iff_exists_subset_range.mp (support_countable f.val)
  let B (d : D) := if h : d ∈ range e then b h.choose else fun _ => d
  have hB (f : F) : B (e f) = b f := by
    dsimp only [B]
    rw [dite_eq_left (mem_range_self f), e.injective (mem_range_self (f := e) f).choose_spec]
  obtain ⟨s, hs, hmiss⟩ := escape B
  obtain ⟨g, hg⟩ := exists_spikes s hs
  obtain ⟨f, hf, h, hh⟩ := hfactor g
  let f' : F := ⟨f, hf⟩
  obtain ⟨n, a, he⟩ : ∃ n a, e f' = ⟨n, a⟩ := ⟨_, _, rfl⟩
  apply hmiss n a
  rw [← he, hB]
  apply hb f'
  intro hconst
  apply hg n
  exact (hh _).trans ((congrArg h hconst).trans (hh _).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp4385
