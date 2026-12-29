/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.ChooseCrossing
public import TopologyByExample.Theorems.CWFixedPoints.Graph.Graph
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Pairs

/-!
# Reserving space near the end of each edge

Only finitely many pairs of cells can have common accessible intervals.
Choose a common cutoff such that every pair can still be accommodated
before it. Arbitrarily many repetitions of those pairs then fit in
disjoint subintervals before the final crossing of each edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] {n : ℕ} (T : Tower X n)
  (G : EdgeSpace (T.stage 0).carrier)

/-- Parametrization of the edge in the ambient space. -/
def edge (e : G.E) : C(ℝ, X) := (T.stage 0).incl.comp (G.edge e)

/-- Two cells have a common accessible interval on some edge. -/
def shared (i j : Fin n) : Prop :=
  ∃ e, (reach (T.edge G e) (T.wall i) ∩ reach (T.edge G e) (T.wall j)).Nonempty

theorem shared_symm (i j : Fin n) : T.shared G i j → T.shared G j i := by
  rintro ⟨e, x, hi, hj⟩
  exact ⟨e, x, hj, hi⟩

/-- All possible pairs still have an interval of access before r. -/
def reserved (r : ℝ) : Prop :=
  ∀ i j, T.shared G i j → ∃ e, ∃ x, x ∈ reach (T.edge G e) (T.wall i) ∧
    x ∈ reach (T.edge G e) (T.wall j) ∧ x < r

theorem reserve : ∃ r < 1, T.reserved G r := by
  have h : ∀ᶠ r in 𝓝[<] (1 : ℝ), T.reserved G r := by
    unfold reserved
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases hs : T.shared G i j
    · obtain ⟨e, x, hi, hj⟩ := hs
      filter_upwards [mem_nhdsWithin_of_mem_nhds (lt_mem_nhds hi.1.2)] with r hr _
      exact ⟨e, x, hi, hj, hr⟩
    exact Eventually.of_forall fun _ h ↦ (hs h).elim
  exact (eventually_mem_nhdsWithin.and h).exists

variable [T2Space X]

theorem choose_pairs {r : ℝ} (hr : T.reserved G r) (P : Pairs (T.shared G)) :
    ∃ (f : P.Key → G.E) (B : P.Key → Crossing),
      (∀ a, (B a).zone ⊆ Iio r) ∧ (∀ a, (B a).q < 1) ∧
      (∀ a, T.accepts (P.loss a) ((T.edge G (f a)).comp (B a).path)) ∧
      (∀ a, T.accepts (P.gain a) (ContinuousMap.const I (T.edge G (f a) (B a).q))) ∧
      Pairwise fun a b ↦ Disjoint (B a).zone (B b).zone := by
  choose f y h₁ h₂ h₃ using fun a ↦ hr _ _ (P.allowed a)
  let U (a : P.Key) := reach (T.edge G (f a)) (T.wall (P.gain a)) ∩
    (reach (T.edge G (f a)) (T.wall (P.loss a)) ∩ Iio r)
  have hu (a : P.Key) : (U a).Infinite := infinite_of_mem_nhds (y a)
    (inter_mem ((open_reach _ _).mem_nhds (h₁ a))
      (inter_mem ((open_reach _ _).mem_nhds (h₂ a)) (gt_mem_nhds (h₃ a))))
  obtain ⟨x, W, hx, hw⟩ := separate_choices hu
  choose B hb hq hd hg using fun a ↦ crossing_in (hx a).1.1 (hx a).1.2.1
    (inter_mem (hx a).2 (gt_mem_nhds (hx a).1.2.2))
  exact ⟨f, B, fun a ↦ (hb a).trans inter_subset_right, hq, hd, hg, fun a b hab ↦
    (hw hab).mono ((hb a).trans inter_subset_left) ((hb b).trans inter_subset_left)⟩

end TopologyByExample.FixedPointIndex.Tower
