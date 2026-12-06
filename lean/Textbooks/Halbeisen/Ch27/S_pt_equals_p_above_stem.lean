/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.S.pt_equals_p_above_stem: the restriction of a Laver condition below its stem

Halbeisen 27.S.pt_equals_p_above_stem is a remark in the proof section on the properness of Laver forcing. It says
that when a node `t` of a Laver condition `p` is an initial segment of the stem of `p`, the restriction `p_t` of `p`
to `t` is `p` itself. We state it twice: once for the set of nodes `p_t` (`LaverCondition.pt`), and once for the
restriction as an `𝕃`-condition (`LaverCondition.ptCond`), where the book's identity `p_t = p` is read as equality of
conditions. Both statements take `t ∈ p` as a hypothesis, following the glossary's restoration condition for `p_t`.
That hypothesis is redundant, since the stem of `p` is a node of `p` and nodes are closed under initial segments.
The proofs are not yet written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.S.pt_equals_p_above_stem. If a node `t` of a Laver condition `p` is an initial segment of the
stem of `p`, then the set of nodes `p_t` of `p` is the whole tree of `p`. -/
theorem pt_eq_tree_of_initSeg_stem (p : LaverCondition) (t : List ℕ) (ht : t ∈ p)
    (hts : InitSeg t p.stem) : p.pt t = p.tree := by
  sorry

/-- Halbeisen 27.S.pt_equals_p_above_stem. If a node `t` of a Laver condition `p` is an initial segment of the
stem of `p`, then the restriction of `p` to `t`, as a Laver condition, is `p`. -/
theorem ptCond_eq_self_of_initSeg_stem (p : LaverCondition) (t : List ℕ) (ht : t ∈ p)
    (hts : InitSeg t p.stem) : p.ptCond t = p := by
  sorry

end Halbeisen
