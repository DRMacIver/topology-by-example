/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceExpansionCover
public import TopologyByExample.Spaces.ColumnSequenceSigma
public import TopologyByExample.Spaces.ColumnSequenceDevelopment
public import TopologyByExample.Spaces.ColumnSequenceCompactFamily
public import TopologyByExample.Spaces.ColumnSequenceObstructions
public import TopologyByExample.Theorems.Paracompactness

/-!
# Metrization of column sequence spaces

The only piece of the closed discrete cover needing attention is the set of
tips. Its expansion becomes discrete on cutting it down to the complement
of a neighbourhood of the bottom.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Topology TopologicalSpace Space

variable {I : Type} {A : Data I}

/-- Isolated terms at a given column and height expand by singletons. -/
theorem expanded_level (A : Data I) (n k : ℕ) : LocallyExpanded (A.level n k) := by
  let F (p : A.level n k) := ({p.val} : Set A.Space)
  refine ⟨F, fun p ↦ ⟨?_, rfl⟩, IsDiscreteFamily.locallyFinite ?_⟩
  · obtain ⟨x, i, _, rfl⟩ := p
    exact A.isOpen_term i n
  refine isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
    (fun _ _ h ↦ disjoint_singleton.mpr (Subtype.val_injective.ne h)) ?_
  intro J
  obtain ⟨hc, hd⟩ := A.level_profile n k
  apply isClosed_of_subset_discrete_closed _ hd hc
  exact iUnion₂_subset fun i _ ↦ singleton_subset_iff.mpr i.property

/-- The tip expansions may be chosen locally finite when the heights are bounded. -/
theorem Bounded.expanded_tips (h : A.Bounded) : LocallyExpanded A.tips := by
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ := A.bottom_separated_iff.mpr h
  choose f hf using fun p : A.tips ↦ (show ∃ i, tip i = p.val from p.property)
  let W (p : A.tips) := A.tail (f p) 0 ∩ V
  refine ⟨W, fun p ↦ ⟨(A.isOpen_tail _ _).inter hv, ?_, ht p.property⟩,
    IsDiscreteFamily.locallyFinite ?_⟩
  · rw [← hf p]
    exact tip_mem_tail.mpr rfl
  have hh (i : I) (p : A.tips) (hp : (A.tail i 0 ∩ W p).Nonempty) : i = f p := by
    by_contra hn
    obtain ⟨x, hx, hx', _⟩ := hp
    exact disjoint_left.mp (A.disjoint_tail hn 0 0) hx hx'
  have htail (i : I) (p q : A.tips)
      (hp : (A.tail i 0 ∩ W p).Nonempty) (hq : (A.tail i 0 ∩ W q).Nonempty) : p = q := by
    apply Subtype.ext
    rw [← hf p, ← hf q, ← hh i p hp, ← hh i q hq]
  intro x
  cases x with
  | base n x =>
    refine ⟨U, hu, hs base_mem_bottom, ?_⟩
    rintro p q ⟨_, hx, _, hx'⟩
    exact (disjoint_left.mp hd hx hx').elim
  | tip i => exact ⟨_, A.isOpen_tail i 0, tip_mem_tail.mpr rfl, htail i⟩
  | term i n => exact ⟨_, A.isOpen_tail i 0, term_mem_tail.mpr ⟨rfl, Nat.zero_le n⟩, htail i⟩

/-- Bounded heights give a countable cover by sets with locally finite expansions. -/
theorem Bounded.metrizable (h : A.Bounded) : MetrizableSpace A.Space := by
  have := A.firstCountable
  apply metrizable_of_expansion_cover A.piece A.mem_piece
  rintro (u | p | p)
  · exact h.expanded_tips
  · change LocallyExpanded ({base p.1 p.2} : Set A.Space)
    exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, mem_univ _⟩, locallyFinite_of_finite _⟩
  exact A.expanded_level p.1 p.2

variable (A)

/-- The metrizability criterion. -/
theorem metrizable_iff : MetrizableSpace A.Space ↔ A.Bounded :=
  ⟨fun _ ↦ bounded_of_pseudonormal PseudonormalSpace.of_normal, Bounded.metrizable⟩

/-- The normality criterion. -/
theorem normal_iff : NormalSpace A.Space ↔ A.Bounded :=
  ⟨fun _ ↦ bounded_of_pseudonormal PseudonormalSpace.of_normal,
    fun h ↦ by have := h.metrizable; infer_instance⟩

/-- The pseudonormality criterion. -/
theorem pseudonormal_iff : PseudonormalSpace A.Space ↔ A.Bounded :=
  ⟨bounded_of_pseudonormal, fun h ↦ by
    have := A.normal_iff.mpr h
    exact PseudonormalSpace.of_normal⟩

/-- The countable paracompactness criterion. -/
theorem countablyParacompact_iff : CountablyParacompactSpace A.Space ↔ A.Bounded :=
  ⟨bounded_of_countablyParacompact, fun h ↦ by have := h.metrizable; infer_instance⟩

end TopologyByExample.ColumnSequences.Data
