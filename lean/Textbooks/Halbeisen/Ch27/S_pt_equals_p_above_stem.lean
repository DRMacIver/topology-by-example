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
The proofs compare the nodes of `p` with the stem: every node of `p` is comparable with the stem, and `t` is an
initial segment of the stem, so every node of `p` is comparable with `t`. The second statement follows from the
first, since the stem of `p_t` then agrees with the stem of `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Two lists that are initial segments of each other are equal. -/
private theorem initSeg_antisymm' {s t : List ℕ} (h₁ : InitSeg s t) (h₂ : InitSeg t s) : s = t := by
  have h₁' := (initSeg_iff_isPrefix _ _).mp h₁
  have h₂' := (initSeg_iff_isPrefix _ _).mp h₂
  exact h₁'.eq_of_length (le_antisymm h₁'.length_le h₂'.length_le)

/-- Two Laver conditions with equal stems and equal trees are equal. -/
private theorem laverCondition_ext' {p q : LaverCondition} (hs : p.stem = q.stem) (ht : p.tree = q.tree) :
    p = q := by
  cases p
  cases q
  cases hs
  cases ht
  rfl

/-- Halbeisen 27.S.pt_equals_p_above_stem. If a node `t` of a Laver condition `p` is an initial segment of the
stem of `p`, then the set of nodes `p_t` of `p` is the whole tree of `p`. -/
theorem pt_eq_tree_of_initSeg_stem (p : LaverCondition) (t : List ℕ) (ht : t ∈ p)
    (hts : InitSeg t p.stem) : p.pt t = p.tree := by
  have _ht' : t ∈ p := ht
  ext u
  constructor
  · intro hu
    exact hu.1
  · intro hu
    refine ⟨hu, ?_⟩
    rcases p.isStem.2.1 u hu with h | h
    · have h₁ := (initSeg_iff_isPrefix _ _).mp h
      have h₂ := (initSeg_iff_isPrefix _ _).mp hts
      rcases List.prefix_or_prefix_of_prefix h₁ h₂ with h₃ | h₃
      · exact Or.inl ((initSeg_iff_isPrefix _ _).mpr h₃)
      · exact Or.inr ((initSeg_iff_isPrefix _ _).mpr h₃)
    · exact Or.inr (initSeg_trans hts h)

/-- Halbeisen 27.S.pt_equals_p_above_stem. If a node `t` of a Laver condition `p` is an initial segment of the
stem of `p`, then the restriction of `p` to `t`, as a Laver condition, is `p`. -/
theorem ptCond_eq_self_of_initSeg_stem (p : LaverCondition) (t : List ℕ) (ht : t ∈ p)
    (hts : InitSeg t p.stem) : p.ptCond t = p := by
  have hpt := pt_eq_tree_of_initSeg_stem p t ht hts
  unfold LaverCondition.ptCond
  split_ifs with hc
  · exact laverCondition_ext' (initSeg_antisymm' hts hc.2) hpt
  · rfl

end Halbeisen
