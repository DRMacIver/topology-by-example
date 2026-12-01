/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LadderSystemSpace
public import Mathlib.Order.Filter.Cocardinal

/-!
# A scattered space with no countably metacompact refinement property

Attach one point for every natural-valued function on an uncountable discrete set,
along the cocountable filter restricted to an uncountable fibre of that function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.CocountableFibre

variable (B : Type*) [Uncountable B]

/-- Some fibre of every natural-valued function on an uncountable set is uncountable. -/
theorem exists_uncountable_fibre (f : B → ℕ) : ∃ n, ¬ ({b | f b = n} : Set B).Countable := by
  by_contra h
  push Not at h
  have hc := Set.countable_iUnion h
  have he : (⋃ n, {b | f b = n}) = (univ : Set B) := by ext b; simp
  rw [he] at hc
  exact Set.not_countable_univ hc

/-- A selected value with an uncountable fibre. -/
noncomputable def label (f : B → ℕ) : ℕ := (exists_uncountable_fibre B f).choose

/-- The attaching filter at a function is concentrated on its selected fibre. -/
noncomputable def attaching (f : B → ℕ) : Filter B :=
  cocountable ⊓ 𝓟 {b | f b = label B f}

/-- The selected fibre cannot be discarded by the cocountable filter. -/
theorem fibre_uncountable (f : B → ℕ) : ¬ ({b | f b = label B f} : Set B).Countable :=
  (exists_uncountable_fibre B f).choose_spec

/-- Every countable set is closed in the fibre attachment. -/
theorem isClosed_of_countable {s : Set (FilterAttachment.Space (attaching B))}
    (hs : s.Countable) : IsClosed s := by
  rw [← isOpen_compl_iff]
  intro i _
  apply Filter.mem_of_superset (Filter.mem_inf_of_left (Filter.mem_cocountable.mpr
    (show (((FilterAttachment.Space.lower ⁻¹' s)ᶜ)ᶜ).Countable from by
      rw [compl_compl]
      exact hs.preimage (fun _ _ h ↦ FilterAttachment.Space.lower.inj h))))
  intro b hb
  exact hb

/-- In particular, the fibre attachment is T₁. -/
instance : T1Space (FilterAttachment.Space (attaching B)) where
  t1 x := isClosed_of_countable B (countable_singleton x)

/-- Diagonalizing against the lower-layer bound rules out countable metacompactness. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace (FilterAttachment.Space (attaching B)) := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := FilterAttachment.exists_eventual_domination (attaching B) (label B)
  have hh := hf f
  rw [attaching, Filter.mem_inf_principal, Filter.mem_cocountable] at hh
  apply fibre_uncountable B f
  apply hh.mono
  intro b hb
  simp only [mem_compl_iff, mem_ofPred_eq, not_imp]
  change f b = label B f at hb
  exact ⟨hb, by omega⟩

end TopologyByExample.CocountableFibre
