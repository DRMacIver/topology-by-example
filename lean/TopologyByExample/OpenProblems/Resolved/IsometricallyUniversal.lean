/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.EvadeBridge
public import TopologyByExample.OpenProblems.Resolved.UniversalMetric

/-!
# Przymusiński's question on isometrically universal metric spaces

The question asks whether for every infinite cardinal `κ` there is a metric space of weight `κ`
into which all metric spaces of weight `κ` embed isometrically. The answer is independent of ZFC.

Under GCH there is such a space for every `κ`, which is classical (Jónsson, Morley and Vaught for
universal structures, Katětov for metric spaces). In the model obtained by adding `ℵ₂` Cohen reals
there is none for `κ = ℵ₁`. In fact, let `D` be a dense set with `ℵ₁` points in a metric space, and
consider the relation "the distance exceeds `3/2`" on `D`. By the evasion principle there is a
bipartite graph on a countable set and a set with `ℵ₁` elements which is not induced by this
relation. The metric space whose distances are 2 for adjacent and 1 for other distinct points does
not embed isometrically. This is the metric version of Shelah's theorem that there may be no
universal graph with `ℵ₁` vertices.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IsometricallyUniversal

open Forcing.CohenEvade PearlTopologyProceedings1

/-- The metric space given by a symmetric function with values in `[1, 2]`. -/
@[instance_reducible] private noncomputable def coarse {X : Type} [DecidableEq X] (c : X → X → ℝ)
    (h1 : ∀ x y, 1 ≤ c x y) (h2 : ∀ x y, c x y ≤ 2) (hs : ∀ x y, c x y = c y x) :
    MetricSpace X where
  dist x y := if x = y then 0 else c x y
  dist_self x := ite_eq_left rfl
  dist_comm x y := by simp only [eq_comm (a := x), hs x]
  dist_triangle x y z := by
    have := h1 x y
    have := h1 y z
    have := h1 x z
    have := h2 x z
    by_cases h : x = y
    · subst h; simp
    by_cases h' : y = z
    · subst h'; simp
    simp only [h, h', ite_false]
    split_ifs <;> linarith
  eq_of_dist_eq_zero {x y} h := by
    by_contra hne
    have := h1 x y
    have h' : (if x = y then 0 else c x y) = 0 := h
    rw [ite_eq_right hne] at h'
    linarith

/-- The distances of the bipartite space. -/
private noncomputable def cost {A : Type} (g : A → ℕ → ℕ) : (ℕ × ℕ) ⊕ A → (ℕ × ℕ) ⊕ A → ℝ
  | .inl q, .inr a => if q.2 < g a q.1 then 2 else 1
  | .inr a, .inl q => if q.2 < g a q.1 then 2 else 1
  | _, _ => 1

/-- If no relation on `ℵ₁` points represents all families of `ℵ₁` functions, there is no
isometrically universal metric space of weight `ℵ₁`. -/
theorem not_universal (h : NoRepresentation) : ¬ UniversalMetric.Universal ℵ₁ := by
  classical
  rintro ⟨U, _, hU, hu⟩
  have hω : ℵ₀ ≤ ℵ₁ := Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨S, hS, hc⟩ := UniversalMetric.exists_dense U
  obtain ⟨A, g, hA, hg⟩ := h S (fun u v ↦ 3 / 2 < dist (u : U) v) (hc.trans hU)
  let X : Type := (ℕ × ℕ) ⊕ A
  let : MetricSpace X := coarse (cost g)
    (by rintro (q | a) (q' | b) <;> dsimp only [cost] <;> (try split_ifs) <;> norm_num)
    (by rintro (q | a) (q' | b) <;> dsimp only [cost] <;> (try split_ifs) <;> norm_num)
    (by rintro (q | a) (q' | b) <;> rfl)
  have hd : ∀ q a, dist (.inl q : X) (.inr a) = if q.2 < g a q.1 then 2 else 1 := fun q a ↦
    ite_eq_right Sum.inl_ne_inr
  have hX : #X ≤ ℵ₁ := by
    simp only [X, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.mk_nat,
      Cardinal.aleph0_mul_aleph0]
    exact Cardinal.add_le_of_le hω hω hA
  obtain ⟨f, hf⟩ := hu X
    (UniversalMetric.topWeight_le hω (d := id) Function.surjective_id.denseRange hX)
  have hn : ∀ x : X, ∃ u : S, dist (f x) u < 1 / 8 := fun x ↦ by
    obtain ⟨u, hu, hlt⟩ := hS.exists_dist_lt (f x) (show (0 : ℝ) < 1 / 8 by norm_num)
    exact ⟨⟨u, hu⟩, hlt⟩
  choose p hp using hn
  refine hg (fun q ↦ p (.inl q)) (fun a ↦ p (.inr a)) fun n m a ↦ ?_
  have h1 := hp (.inl (n, m))
  have h2 := hp (.inr a)
  have h3 : dist (f (.inl (n, m))) (f (.inr a)) = if m < g a n then 2 else 1 :=
    (hf.dist_eq _ _).trans (hd _ _)
  have h4 := dist_triangle4 (p (.inl (n, m)) : U) (f (.inl (n, m))) (f (.inr a)) (p (.inr a))
  have h5 := dist_triangle4 (f (.inl (n, m))) (p (.inl (n, m)) : U) (p (.inr a)) (f (.inr a))
  rw [dist_comm (p (.inl (n, m)) : U) (f _)] at h4
  rw [dist_comm (p (.inr a) : U) (f _)] at h5
  split_ifs at h3 with hlt
  · exact iff_of_true (by linarith) hlt
  · exact iff_of_false (by linarith) hlt

/-- TBE-OP-4067: under GCH there is an isometrically universal metric space of every infinite
weight. -/
theorem op4067_of_gch (h : Cardinals.GCH.{0}) :
    PearlA07IsometricallyUniversalMetricSpaceWeight := by
  intro κ hκ
  refine UniversalMetric.universal_of_two_pow_le hκ fun c hc ↦ ?_
  rcases lt_or_ge c ℵ₀ with h1 | h1
  · exact (Cardinal.power_lt_aleph0 (Cardinal.natCast_lt_aleph0 (n := 2)) h1).le.trans hκ
  · rw [h c h1]
    exact Order.succ_le_of_lt hc

/-- TBE-OP-4067: the evasion principle, which holds after adding `ℵ₂` Cohen reals, implies that
there is no isometrically universal metric space of weight `ℵ₁`. -/
theorem not_op4067 (h : Hypothesis) : ¬ PearlA07IsometricallyUniversalMetricSpaceWeight :=
  fun h' ↦ not_universal (noRepresentation h) (h' ℵ₁ Cardinal.aleph0_lt_aleph_one.le)

/-- TBE-OP-4067: the existence of isometrically universal metric spaces of all infinite weights is
independent of ZFC. -/
@[expose] noncomputable def op4067 :
    Forcing.SplitByConsistentHypotheses PearlA07IsometricallyUniversalMetricSpaceWeight where
  pos := Cardinals.GCH.{0}
  neg := Hypothesis
  posConsistent := Cardinals.gchConsistentWithZFC
  negConsistent := consistent
  of_pos := op4067_of_gch
  not_of_neg := not_op4067

end TopologyByExample.OpenProblems.Resolved.IsometricallyUniversal
