/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanDiagonal
public import TopologyByExample.Spaces.TransversalFanCutoffs

/-!
# Large intersections obstruct small refinements

Apply the diagonal construction to the cutoff obtained from
a point-finite or point-countable refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Space

variable {K : Type} (M : Data K)

/-- Every infinite transversal meets a selected member infinitely often. -/
def CapturesInfinite : Prop :=
  ∀ n B, Transversal n B → B.Infinite → ∃ A ∈ M.level n, (B ∩ A).Infinite

/-- Every uncountable transversal meets a selected member uncountably often. -/
def CapturesUncountable : Prop :=
  ∀ n B, Transversal n B → ¬ B.Countable → ∃ A ∈ M.level n, ¬ (B ∩ A).Countable

/-- Each pair of distinct tips has at least one incident node in common. -/
def Full : Prop := ∀ x y : ℕ → K, x ≠ y → ∃ u : M.Node, x ∈ u.points ∧ y ∈ u.points

variable {M}

theorem CapturesInfinite.no_cuts [Infinite K] (h : M.CapturesInfinite) : ¬M.FiniteCuts := by
  rintro ⟨f, hf⟩
  obtain ⟨n, g, hg, ht, hl⟩ := low_transversal f
  obtain ⟨A, ha, hi⟩ := h n _ ht (infinite_range_of_injective hg)
  exact hi ((hf ⟨n, A, ha⟩).subset fun x hx ↦ ⟨hl x hx.1, hx.2⟩)

theorem CapturesUncountable.no_cuts [Uncountable K] (h : M.CapturesUncountable) :
    ¬M.CountableCuts := by
  rintro ⟨f, hf⟩
  obtain ⟨n, g, hg, ht, hl⟩ := low_transversal f
  have hn : ¬ (range g).Countable := by
    intro hc
    refine not_countable_univ (α := K) (Set.Countable.mono ?_ (hc.preimage hg))
    exact fun x _ ↦ mem_range_self (f := g) x
  obtain ⟨A, ha, hi⟩ := h n _ ht hn
  refine hi (Set.Countable.mono ?_ (hf ⟨n, A, ha⟩))
  exact fun x hx ↦ ⟨hl x hx.1, hx.2⟩

theorem CapturesInfinite.not_metacompact [Infinite K] (h : M.CapturesInfinite) :
    ¬ MetacompactSpace M.Space :=
  fun h' ↦ h.no_cuts (M.finiteCuts_of_metacompact h')

theorem CapturesUncountable.not_metaLindelof [Uncountable K] (h : M.CapturesUncountable) :
    ¬ MetaLindelofSpace M.Space :=
  fun h' ↦ h.no_cuts (M.countableCuts_of_metaLindelof h')

theorem CapturesUncountable.not_pointCountable [Uncountable K] (h : M.CapturesUncountable) :
    ¬ M.PointCountable :=
  fun h' ↦ h.no_cuts (M.countableCuts_of_pointCountable h')

end TopologyByExample.TransversalFans.Data
