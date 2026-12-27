/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionPrefixes

/-!
# The first uncountable sequence of initial segments

Before the first uncountable ordinal each coordinate either stays
zero throughout or is eventually equal to the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open _root_.OnePoint

/-- Indices below the first uncountable ordinal. -/
def first (α : Ordinal.{0}) := {i : Index α | (Iic i).Countable}

variable {α : Ordinal.{0}}

/-- If the domain is uncountable, these indices form an uncountable set. -/
theorem first_uncountable (h : 0 < α) : Uncountable (first α) := by
  have := uncountable_index h
  constructor
  intro hc
  have hc' : (first α).Countable := hc
  have hn : (first α)ᶜ.Nonempty := by
    exact Set.nonempty_compl.mpr (fun he ↦
      not_countable (α := Index α) (countable_univ_iff.mp (he ▸ hc')))
  obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min _ hn
  apply hi
  change (Iic i).Countable
  refine (hc'.insert i).mono ?_
  intro j hj
  rcases (show j ≤ i from hj).eq_or_lt with he | hl
  · exact Or.inl he
  exact Or.inr (Classical.byContradiction fun hh ↦ hmin _ hh hl)

variable {G : Type} [TopologicalSpace G] [Zero G]

/-- The limiting tuple need not itself be continuous. -/
theorem first_constant (α : Ordinal.{0}) (y : G) :
    ∃ v : Domain α → G, ∀ x, {i : first α | (initial y i.val).toFun x ≠ v x}.Countable := by
  classical
  let v := (OnePoint.some '' first α).indicator (fun _ ↦ y)
  refine ⟨v, ?_⟩
  intro x
  by_cases hx : x ∈ OnePoint.some '' first α
  · obtain ⟨a, ha, rfl⟩ := hx
    have hc : (Iic a).Countable := ha
    refine (hc.preimage (f := Subtype.val (p := (· ∈ first α))) Subtype.val_injective).mono ?_
    intro i hi
    by_contra hn
    have hl : a ≤ i.val := le_of_not_ge hn
    apply hi
    exact (indicator_of_mem (mem_cut.mpr hl) (fun _ ↦ y)).trans
      (indicator_of_mem (mem_image_of_mem OnePoint.some ha) (fun _ ↦ y)).symm
  refine countable_empty.mono ?_
  intro i hi
  have hn : x ∉ cut i.val := by
    rintro ⟨a, ha, rfl⟩
    have hc : (Iic i.val).Countable := i.property
    exact hx ⟨a, hc.mono (Iic_subset_Iic.mpr ha), rfl⟩
  exact (hi ((indicator_of_notMem hn (fun _ ↦ y)).trans
    (indicator_of_notMem hx (fun _ ↦ y)).symm)).elim

end TopologyByExample.OrdinalFunction
