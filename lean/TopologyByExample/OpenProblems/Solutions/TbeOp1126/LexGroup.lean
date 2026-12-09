/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.Finsupp.Lex
public import Mathlib.Algebra.Order.Group.Synonym
public import Mathlib.Topology.Algebra.Order.Group
public import Mathlib.Topology.Metrizable.Basic

/-!
# A non-metrizable linearly ordered group

`LexGroup` is the group of finitely supported functions `ω₁ → ℤ` under addition, ordered
lexicographically (compare at the least index where two functions differ), with the order
topology. It is a linearly ordered abelian group, hence a Hausdorff topological group.

It is densely ordered: below a positive element whose least nonzero coordinate sits at `i` lies
the indicator of any `β > i` (`denselyOrdered`). It is not metrizable
(`not_metrizableSpace`): given countably many positive elements, the indicator of an index above
all their leading indices is positive and smaller than all of them, so no countable family of
neighbourhoods of `0` is a neighbourhood base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The lexicographically ordered group of finitely supported functions `ω₁ → ℤ`. -/
abbrev LexGroup : Type := Lex (OmegaOne →₀ ℤ)

namespace LexGroup

/-- The order topology on `LexGroup`. -/
noncomputable instance : TopologicalSpace LexGroup := Preorder.topology _

instance : OrderTopology LexGroup := ⟨rfl⟩

/-- `LexGroup` is a topological additive group. -/
example : IsTopologicalAddGroup LexGroup := inferInstance

/-- The indicator of the index `β`, as an element of `LexGroup`. -/
noncomputable def unit (β : OmegaOne) : LexGroup := toLex (Finsupp.single β 1)

/-- `unit β` vanishes below `β`. -/
theorem unit_apply_of_lt {β k : OmegaOne} (h : k < β) : ofLex (unit β) k = 0 :=
  Finsupp.single_eq_of_ne h.ne

/-- Each `unit β` is positive. -/
theorem unit_pos (β : OmegaOne) : 0 < unit β :=
  Finsupp.Lex.lt_iff.2 ⟨β, fun k hk ↦ (unit_apply_of_lt hk).symm, by simp [unit]⟩

/-- A positive element has a leading index, where it is positive and below which it vanishes. -/
theorem exists_leading_of_pos {p : LexGroup} (hp : 0 < p) :
    ∃ i, (∀ j < i, ofLex p j = 0) ∧ 0 < ofLex p i := by
  obtain ⟨i, hi, hpi⟩ := Finsupp.Lex.lt_iff.1 hp
  exact ⟨i, fun j hj ↦ (hi j hj).symm, hpi⟩

/-- If `β` lies beyond the leading index of a positive `p`, then `unit β < p`. -/
theorem unit_lt_of_lt {p : LexGroup} {i β : OmegaOne} (hi : ∀ j < i, ofLex p j = 0)
    (hpi : 0 < ofLex p i) (hβ : i < β) : unit β < p := by
  refine Finsupp.Lex.lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩
  · rw [unit_apply_of_lt (hj.trans hβ), hi j hj]
  · rwa [unit_apply_of_lt hβ]

/-- Every positive element of `LexGroup` lies above a positive element. -/
theorem exists_pos_lt {p : LexGroup} (hp : 0 < p) : ∃ d, 0 < d ∧ d < p := by
  obtain ⟨i, hi, hpi⟩ := exists_leading_of_pos hp
  obtain ⟨β, hβ⟩ := exists_gt i
  exact ⟨unit β, unit_pos β, unit_lt_of_lt hi hpi hβ⟩

/-- `LexGroup` is densely ordered. -/
instance denselyOrdered : DenselyOrdered LexGroup := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨d, hd, hdy⟩ := exists_pos_lt (sub_pos.2 hxy)
  refine ⟨x + d, lt_add_of_pos_right x hd, ?_⟩
  calc x + d < x + (y - x) := by gcongr
    _ = y := add_sub_cancel x y

/-- The neighbourhood filter of `0` in `LexGroup` is not countably generated. -/
theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 (0 : LexGroup)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hU⟩ := (𝓝 (0 : LexGroup)).exists_antitone_basis
  have hu : ∀ n, ∃ u : LexGroup, 0 < u ∧ Ioo (-u) u ⊆ U n := by
    intro n
    obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hU.mem n)
    have hl' : (0 : LexGroup) < -l := neg_pos.2 hl
    refine ⟨min (-l) u, lt_min hl' hu, fun z hz ↦ hsub ⟨?_, ?_⟩⟩
    · exact (le_neg.2 (min_le_left (-l) u)).trans_lt hz.1
    · exact hz.2.trans_le (min_le_right _ _)
  choose u hu0 hus using hu
  choose i hi hpi using fun n ↦ exists_leading_of_pos (hu0 n)
  obtain ⟨β, -, hβ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ i
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1
    (Ioo_mem_nhds (neg_neg_iff_pos.2 (unit_pos β)) (unit_pos β))
  have hmem : unit β ∈ Ioo (-u n) (u n) :=
    ⟨(neg_neg_iff_pos.2 (hu0 n)).trans (unit_pos β), unit_lt_of_lt (hi n) (hpi n) (hβ n)⟩
  exact lt_irrefl _ (hn (hus n hmem)).2

/-- **`LexGroup` is not metrizable.** -/
theorem not_metrizableSpace : ¬ TopologicalSpace.MetrizableSpace LexGroup := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric LexGroup
  exact not_isCountablyGenerated_nhds_zero inferInstance

end LexGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp1126
