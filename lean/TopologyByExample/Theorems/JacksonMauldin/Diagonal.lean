/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Tree

/-!
# A nonanalytic set of well-founded tree codes

A code for the diagonal of an analytic tree tests precisely its own
fiber. If the set of good codes were analytic, its diagonal code would
be good exactly when its tree has an infinite branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

open MeasureTheory

theorem has_branch {z : Cantor} : z ∉ good ↔
    ∃ g : ℕ → ℕ, ∀ n, accepted z (initial g n) := by
  classical
  rw [good, mem_ofPred_eq, wellFounded_childRel_iff tree_prefix, not_not]
  constructor
  · rintro ⟨g, hg⟩
    refine ⟨fun k ↦ g (k + 1), fun n ↦ ?_⟩
    have h : tree z (initial g (n + 1)) := hg (n + 1)
    rw [initial_cons] at h
    exact h
  · rintro ⟨g, hg⟩
    let f : ℕ → ℕ := fun k ↦ Nat.casesOn k 0 g
    refine ⟨f, fun n ↦ ?_⟩
    change tree z (initial f n)
    cases n with
    | zero => simpa [tree] using hg 0
    | succ n =>
      rw [initial_cons]
      exact hg n

/-- On a bad code one can start a branch at an arbitrarily high index. -/
theorem branch_start {z : Cantor} (h : z ∉ good) (i : ℕ) :
    ∃ g : ℕ → ℕ, g 0 = i ∧ ∀ n, tree z (initial g (n + 1)) := by
  obtain ⟨g, hg⟩ := has_branch.mp h
  let f : ℕ → ℕ := fun k ↦ Nat.casesOn k i g
  refine ⟨f, rfl, fun n ↦ ?_⟩
  rw [initial_cons]
  exact hg n

variable {A : Set (Cantor × Cantor)}

/-- A Cantor point coding all the diagonal tests of a given analytic tree. -/
def diagonal (T : AnalyticTree A) : Cantor :=
  {n | ∃ (u : Word) (x : Cantor), T.mem x x u ∧
    Encodable.encode (u, initial x u.length) = n}.boolIndicator

theorem test_diagonal (T : AnalyticTree A) (u : Word) :
    test (diagonal T) u ↔ T.mem (diagonal T) (diagonal T) u := by
  change {n | ∃ (v : Word) (x : Cantor), T.mem x x v ∧
    Encodable.encode (v, initial x v.length) = n}.boolIndicator _ = true ↔ _
  rw [← Set.mem_iff_boolIndicator]
  constructor
  · rintro ⟨v, x, hm, hi⟩
    obtain ⟨rfl, he⟩ := Prod.mk.inj (Encodable.encode_injective hi)
    refine T.prefix_det (x := x) (y := x) ?_ |>.mp hm
    intro i hi
    have h := congrArg (fun l : List Bool ↦ l[i]?) he
    have h' : x i = diagonal T i := by simpa [initial, hi] using h
    exact ⟨h', h'⟩
  · exact fun hm ↦ ⟨u, diagonal T, hm, rfl⟩

theorem accepted_diagonal (T : AnalyticTree A) (u : Word) :
    accepted (diagonal T) u ↔ T.mem (diagonal T) (diagonal T) u := by
  constructor
  · intro h
    apply (test_diagonal T u).mp
    simpa only [List.take_length] using h u.length le_rfl
  · intro h k _
    exact (test_diagonal T _).mpr (T.prefix_closed _ _ (List.take_prefix _ _) h)

/-- The well-founded codes form a nonanalytic subset of Cantor space. -/
theorem good_not_analytic : ¬ AnalyticSet good := by
  intro ha
  have : PolishSpace Cantor := {}
  have : PolishSpace (Cantor × Cantor) := {}
  obtain ⟨T⟩ := exists_analyticTree (analyticSet_preimage_of_continuous
    (show Continuous (Prod.fst : Cantor × Cantor → Cantor) from continuous_fst) ha)
  have he : diagonal T ∉ good ↔ diagonal T ∈ good := by
    rw [has_branch]
    simp only [accepted_diagonal]
    exact (T.mem_iff (diagonal T) (diagonal T)).symm
  exact not_iff_self he

end TopologyByExample.JacksonMauldin
