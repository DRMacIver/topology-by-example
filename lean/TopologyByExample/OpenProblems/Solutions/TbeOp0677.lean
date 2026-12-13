/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0677.Matching
public import TopologyByExample.OpenProblems.Solutions.TbeOp0677.Square

/-!
# Tightness can increase on squaring an ω-bounded group

We answer the general tightness questions of Shakhmatov (L8) and Arhangel'skii
(Problem 24) in Pearl, ed., *Problems from Topology Proceedings* (2003).
We do not answer the separate question in L8 about countable tightness.

Put `M = 𝔠⁺⁺`. The matrix theorem of `TbeOp0838` gives a Boolean group in which
every subset has a relatively dense subset of size at most `M`. Otherwise a
recursion of length `M⁺` would contradict `match_points`. The family of row
pairs witnesses the lower bound `M⁺` for tightness in the square. The number of
finite tests gives the same upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

variable {c : Index → Index → unitInterval}

/-- Every subset admits a dense subset of size at most the second successor
of the continuum. -/
public theorem small_dense_set (hc : Patterns c) (A : Set (G c)) :
    ∃ B ⊆ A, #B ≤ M ∧ A ⊆ closure B := by
  by_contra h
  have step (i : Index) (g : Iio i → A) :
      ∃ x : A, x.val ∉ closure (range fun j ↦ (g j).val) := by
    by_contra! hall
    refine h ⟨_, ?_, mk_range_le.trans (mk_Iio_succ_le i), fun a ha ↦ hall ⟨a, ha⟩⟩
    rintro _ ⟨j, rfl⟩
    exact (g j).property
  let next (i : Index) (g : ∀ j : Index, j < i → A) :=
    (step i fun j ↦ g j.val j.property).choose
  let x : Index → A := wellFounded_lt.fix next
  have sep (i : Index) : (x i).val ∉ closure (range fun j : Iio i ↦ (x j).val) := by
    have hx : x i = next i (fun j _ ↦ x j) := wellFounded_lt.fix_eq next i
    rw [hx]
    exact (step i (fun j ↦ x j)).choose_spec
  choose F hF using fun i ↦
    finite_test c isClosed_closure.isOpen_compl (show (x i).val ∈ _ from sep i)
  obtain ⟨i, j, hij, he⟩ := match_points hc (fun i ↦ (x i).val) (fun i ↦ F i)
    (fun i ↦ (F i).countable_toSet)
  exact hF j _ he (subset_closure (mem_range_self (⟨i, hij⟩ : Iio j)))

/-- A relatively dense subset of the given set suffices to test closure. -/
public theorem tightness_le (hc : Patterns c) : topTightness (G c) ≤ M := by
  refine TbeOp0434.topTightness_le_iff.mpr fun A x hx ↦ ?_
  obtain ⟨B, hB, hb, ha⟩ := small_dense_set hc A
  exact ⟨B, hB, hb, closure_minimal ha isClosed_closure hx⟩

/-- TBE-OP-0677. Tightness need not be preserved by squaring a countably compact
Hausdorff topological group. -/
public theorem not_group_tightness_square :
    ¬ PearlTopologyProceedings1.PearlL08CountablyCompactGroupTightnessSquare := by
  obtain ⟨c, hc⟩ := exists_patterns
  intro h
  have he : topTightness (G c × G c) = topTightness (G c) :=
    h (Multiplicative (G c)) inferInstance inferInstance (countablyCompact c)
  exact (square_large c).not_ge (he.trans_le (tightness_le hc))

/-- TBE-OP-2104. The same counterexample is a countably compact Tychonoff space. -/
public theorem not_tychonoff_tightness_square :
    ¬ PearlTopologyProceedings2.ArhangelskiiP24CountablyCompactSquareTightnessEqual := by
  obtain ⟨c, hc⟩ := exists_patterns
  intro h
  have he := h (G c) inferInstance (countablyCompact c)
  exact (square_large c).not_ge (he.trans_le (tightness_le hc))

end TopologyByExample.OpenProblems.Solutions.TbeOp0677
