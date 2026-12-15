/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Separation.Basic

/-!
# Open sets in Baire spaces without isolated points are uncountable

In a Baire `T₁` space without isolated points every nonempty open set is uncountable:
the complements of the points of a countable open set are dense open sets, and their
intersection misses it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- In a Baire `T₁` space without isolated points, every nonempty open set is uncountable. -/
theorem notCountableOfIsOpen {X : Type*} [TopologicalSpace X] [BaireSpace X] [T1Space X]
    (hiso : ∀ x : X, ¬ IsOpen ({x} : Set X)) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  intro hc
  have hd : Dense (⋂ x ∈ U, ({x}ᶜ : Set X)) :=
    dense_biInter_of_isOpen (fun x _ ↦ isOpen_compl_singleton) hc
      (fun x _ ↦ dense_compl_singleton_iff_not_open.2 (hiso x))
  obtain ⟨y, hyU, hy⟩ := hd.inter_open_nonempty U hU hne
  exact (mem_iInter₂.1 hy y hyU) rfl

end TopologyByExample
