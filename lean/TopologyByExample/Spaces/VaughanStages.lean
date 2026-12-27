/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VaughanColumns
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Theorems.TwoPointExtension.Extension

/-!
# The two-point compactifications in Vaughan's construction

At each limit rank the compact initial part is a two-point compactification
of the stage with just the ordinary points at the last rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.VaughanSpace

open Set Topology Order TwoPointExtension

/-- The initial part through the column over `μ`. -/
def stage (μ : OmegaOne) : Set VaughanSpace := {x | rank x ≤ μ}

variable {μ : OmegaOne}

/-- The extra point of colour `b` in the last column. -/
def endpoint (h : IsSuccLimit μ) (b : Bool) : stage μ := ⟨top μ h b, show μ ≤ μ from le_rfl⟩

/-- The stage before the two extra points of the limit column are added. -/
def before (h : IsSuccLimit μ) : Set (stage μ) := {endpoint h true, endpoint h false}ᶜ

/-- The two prescribed closed subsets of the earlier stage. -/
def prescribed (h : IsSuccLimit μ) (b : Bool) : Set (before h) :=
  {x | IsExtra b x.val.val}

theorem isOpen_before (h : IsSuccLimit μ) : IsOpen (before h) :=
  (Set.Finite.insert _ (Set.finite_singleton _)).isClosed.isOpen_compl

theorem dense_before (h : IsSuccLimit μ) : Dense (before h) := by
  have hd : Dense (range columns) := denseRange_columns
  apply Dense.mono _ (hd.preimage (isOpen_setOf_rank_le μ).isOpenMap_subtypeVal)
  rintro x ⟨⟨α, i⟩, he⟩ (hx | hx)
  · rw [hx] at he
    cases he
  · rw [mem_singleton_iff.mp hx] at he
    cases he

theorem isClosed_prescribed (h : IsSuccLimit μ) (b : Bool) : IsClosed (prescribed h b) :=
  (isClosed_setOf_isExtra b).preimage (continuous_subtypeVal.comp continuous_subtypeVal)

theorem disjoint_prescribed (h : IsSuccLimit μ) :
    Disjoint (prescribed h true) (prescribed h false) :=
  Set.disjoint_left.2 fun _ h₁ h₂ ↦ Set.disjoint_left.1 disjoint_setOf_isExtra h₁ h₂

theorem insert_prescribed (h : IsSuccLimit μ) (b : Bool) :
    insert (endpoint h b) (Subtype.val '' prescribed h b) =
      {x : stage μ | IsExtra b x.val} := by
  ext x
  constructor
  · rintro (rfl | ⟨y, hy, rfl⟩)
    · exact (rfl : b = b)
    · exact hy
  intro hx
  by_cases he : x = endpoint h b
  · exact Or.inl he
  have hx' : x ∈ before h := by
    rintro (h' | h')
    · subst x
      exact he (congrArg (endpoint h) (show true = b from hx))
    · have e := mem_singleton_iff.mp h'
      subst x
      exact he (congrArg (endpoint h) (show false = b from hx))
  exact Or.inr ⟨⟨x, hx'⟩, hx, rfl⟩

theorem compact_stage (μ : OmegaOne) : CompactSpace (stage μ) :=
  isCompact_iff_compactSpace.mp (isCompact_setOf_rank_le μ)

theorem base_stage (μ : OmegaOne) : HasBase (stage μ) := by
  have := compact_stage μ
  have : Countable (stage μ) := (countable_setOf_rank_le μ).to_subtype
  exact hasBase _

theorem base_before (h : IsSuccLimit μ) : HasBase (before h) := by
  have := compact_stage μ
  have := (base_stage μ).second
  have := (isOpen_before h).locallyCompactSpace
  exact hasBase _

/-- The two points appear as a genuine compactification at every limit stage. -/
theorem two_point_stage (h : IsSuccLimit μ) :
    Adjoins (prescribed h true) (prescribed h false) Subtype.val (endpoint h true)
      (endpoint h false) ∧ DenseRange ((↑) : before h → stage μ) := by
  refine ⟨⟨compact_stage μ, inferInstance, base_stage μ,
    (isOpen_before h).isOpenEmbedding_subtypeVal, ?_, ?_, ?_, ?_⟩,
    (dense_before h).denseRange_subtypeVal⟩
  · intro e
    have he := congrArg Subtype.val e
    cases he
  · exact Subtype.range_val
  · rw [insert_prescribed]
    exact (isClosed_setOf_isExtra true).preimage continuous_subtypeVal
  · rw [insert_prescribed]
    exact (isClosed_setOf_isExtra false).preimage continuous_subtypeVal

end TopologyByExample.VaughanSpace
