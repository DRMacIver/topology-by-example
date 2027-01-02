/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Advance
public import TopologyByExample.Theorems.AlphaTree.Scheme
import all TopologyByExample.Theorems.AlphaTests
import Mathlib.Topology.MetricSpace.Cauchy

/-!
# Building the obstruction tree

Iterate the refinement at every node, making the parameter diameters
tend to zero. Completeness is used once, to obtain a single test covering
all the labels along a branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Obstruction

open Games

variable {X P : Type*} [TopologicalSpace X] [MetricSpace P] [CompleteSpace P]

private theorem common_parameter {K : ℕ → Set P} (hn : ∀ n, (K n).Nonempty)
    (hk : ∀ n, IsClosed (K n)) (hd : Antitone K)
    (he : ∀ n : ℕ, ∀ p ∈ K (n + 1), ∀ q ∈ K (n + 1), dist p q < 1 / (n + 1 : ℝ)) :
    ∃ p, ∀ n, p ∈ K n := by
  choose u hu using hn
  have hc : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨n, h⟩ := ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds hε)).exists
    exact ⟨n + 1, fun i hi j hj ↦
      (he n _ (hd hi (hu i)) _ (hd hj (hu j))).trans h⟩
  obtain ⟨p, hp⟩ := cauchySeq_tendsto_of_complete hc
  exact ⟨p, fun n ↦ (hk n).mem_of_tendsto hp
    ((eventually_ge_atTop n).mono fun i hi ↦ hd hi (hu i))⟩

variable [SecondCountableTopology P] {x : X} {B : P → Set X} {f : ℕ → X}

/-- A non-countably controlled α₄ selection problem with completely
metrizable test parameters produces a tree of labels. -/
theorem construct (h : SelectsOn .four x (range f)) (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (hn : ¬ CountablyTested x (range f)) :
    ∃ T : Scheme f B, ∀ v n, T.label (v, n) ∉ f '' Iic n := by
  have hl : ¬ Covered x (range f) B (range f) univ := fun h ↦ hn (h.countablyTested hb)
  have hp : (univ : Set P).Nonempty := by
    by_contra he
    exact hl (covered_iff.mpr ⟨fun _ ↦ ∅, fun _ _ _ _ ↦ finite_empty.subset inter_subset_right,
      fun p hp ↦ (he ⟨p, hp⟩).elim⟩)
  let R : Region x (range f) B := ⟨range f, univ, Subset.rfl, isClosed_univ, hp, hl⟩
  choose t k ht he using fun (v : List ℕ) (S : Region x (range f) B) ↦
    advance h hb ho S id (show 0 < 1 / (v.length + 1 : ℝ) by positivity)
  let U : List ℕ → Region x (range f) B := List.rec R fun n v S ↦ t v S n
  let r (e : Edge) := k e.1 (U e.1) e.2
  have hs (v : List ℕ) (n : ℕ) :
      Step f (U v) (U (n :: v)) n (r (v, n)) (1 / (v.length + 1 : ℝ)) :=
    ht _ _ _
  have cover (a : ℕ → ℕ) : ∃ p, ∀ n, f (r (past a n, a n)) ∈ B p := by
    let K (n : ℕ) := (U (past a n)).parameters
    have hd : Antitone K := antitone_nat_of_succ_le fun n ↦
      (hs (past a n) (a n)).parameters
    have he' (n) : ∀ p ∈ K (n + 1), ∀ q ∈ K (n + 1), dist p q < 1 / (n + 1 : ℝ) := by
      simpa only [past_length, K, past] using (hs (past a n) (a n)).dist_lt
    obtain ⟨p, hp⟩ := common_parameter (K := K) (fun n ↦ (U (past a n)).nonempty)
      (fun n ↦ (U (past a n)).closed) hd he'
    exact ⟨p, fun n ↦ (hs _ _).hit _ (hp (n + 1))⟩
  exact ⟨⟨fun v ↦ (U v).points, r, fun v n ↦ (hs v n).points, fun v n ↦ (hs v n).mem,
    fun v ↦ he v (U v), cover⟩, fun v n ↦ (hs v n).fresh⟩

end TopologyByExample.Alpha.Obstruction
