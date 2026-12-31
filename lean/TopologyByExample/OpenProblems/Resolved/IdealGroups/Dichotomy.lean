/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Assembly
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Diag
public import Mathlib.Basic.Denumerable

/-!
# Ideal dichotomy for a countable Hausdorff sequential group

Unless positive sets refine the neighborhoods modulo the ideal,
a neighborhood complement preserves positivity for an entire countable
family. Together with failure of capture this contradicts the
set-theoretic dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {J : Set G → Prop}

open AnalyticGroups FrechetGroups

omit [IsTopologicalGroup G] [T2Space G] in
/-- Failing to split a family of positive sets supplies a network modulo the ideal. -/
theorem splits (hj : Suitable J) (hn : ¬ AlmostNetwork J) : Splits J := by
  intro X
  classical
  let A (i : ℕ) := if J (X i) then (univ : Set G) else X i
  have ha (i) : ¬ J (A i) := by
    unfold A
    split
    · exact hj.proper
    · assumption
  have hex : ∃ U ∈ 𝓝 (1 : G), ∀ i, ¬ J (A i \ U) := by
    by_contra! h
    exact hn ⟨A, ha, h⟩
  obtain ⟨U, hu, h⟩ := hex
  refine ⟨Uᶜ, by simpa using hu, fun i hi ↦ ?_⟩
  simpa only [A, ite_eq_right hi, Set.sdiff_eq] using h i

/-- For a suitable ideal, either a countable subfamily captures convergent
tails or a countable family of positive sets refines neighborhoods modulo it. -/
theorem dichotomy [Countable G] [SequentialSpace G] (h : StrongDichotomy) (hj : Suitable J) :
    Captures (1 : G) J ∨ AlmostNetwork J := by
  by_contra! hn
  have : Infinite G := infinite_univ_iff.mp fun hf ↦ hj.proper (hj.small _ hf)
  obtain ⟨e⟩ : Nonempty (ℕ ≃ G) := inferInstance
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  exact h _ _ _ _ (obstruction IsEmbedding.id hj (splits hj hn.2) (avoid hj hn.1) e hg)

end TopologyByExample.OpenProblems.Resolved.IdealGroups
