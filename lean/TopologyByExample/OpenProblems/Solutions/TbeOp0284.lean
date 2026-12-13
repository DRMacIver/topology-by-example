/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0284.Null
public import TopologyByExample.OpenProblems.Solutions.TbeOp0284.Symmetries

/-!
# An invariant ccc Borel-generated ideal answering Kunen's problem

TBE-OP-0284 has a negative answer. See A. Rosłanowski and S. Shelah, *Norms on
possibilities II: More ccc ideals on 2^ω*, J. Appl. Anal. 3 (1997), arXiv:math/9703222,
Problem 0.1, Definition 0.2, Conclusion 3.2 and §§3–4.

We use a direct construction for the permutation and translation version in the
statement. Conditions forbid one word on each of a family of disjoint finite blocks.
Hall's theorem gives a countable union of linked families. Countably many cofinal
requirements on refining sequences define the ideal, and one condition is both
nowhere dense and covered by cylinders of arbitrarily small total cost.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- TBE-OP-0284. The block ideal differs from the meagre ideal, the null ideal
and their intersection. -/
theorem disproved : ¬ KunenInvariantCccBorelIdealClassification := by
  intro h
  let S := Pattern.system
  obtain ⟨p, hm, hn⟩ := witness
  apply S.body_positive p
  rcases h S.small S.empty_small S.univ_positive S.singleton_small S.small_mono
      S.small_iUnion S.small_hull Pattern.permute Pattern.translate S.quotient_ccc with
    he | ⟨N, hN, he | he⟩
  · rw [he]
    exact hm
  · rw [he]
    exact (hN _).2 hn
  · rw [he]
    exact ⟨hm, (hN _).2 hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0284
