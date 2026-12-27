/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.LuzinSets

/-!
# Listing the closed sets and dense pairs

A countable basis bounds the number of closed sets. Each nonempty
countable dense set can be listed by a sequence of ambient points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

/-- The ambient countable dense sets whose relative positions are prescribed. -/
abbrev Test (V : Type) [TopologicalSpace V] := {D : Set V // D.Countable ∧ Dense D}

/-- An arbitrary closed set, for use in enumerating Bernstein requirements. -/
abbrev Closed (V : Type) [TopologicalSpace V] := {F : Set V // IsClosed F}

open Cardinal BernsteinRecursion

/-- List any nonempty type having cardinality at most continuum. -/
theorem listing {A : Type} [Nonempty A] (h : #A ≤ 𝔠) : ∃ f : Index → A, Surjective f := by
  obtain ⟨e⟩ := (le_def _ _).mp (h.trans_eq cardinal_index.symm)
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

variable {V : Type} [TopologicalSpace V] [SecondCountableTopology V]

/-- The closed subsets can all be listed. -/
theorem list_closed : ∃ f : Index → Closed V, Surjective f := by
  let code : Closed V → LuzinGeneric.OpenSequences V :=
    fun F _ _ ↦ ⟨F.valᶜ, F.property.isOpen_compl⟩
  have hi : Injective code := by
    intro F K he
    exact Subtype.ext (compl_injective
      (congrArg (fun z : Opens V ↦ (z : Set V)) (congrFun (congrFun he 0) 0)))
  have : Nonempty (Closed V) := ⟨∅, isClosed_empty⟩
  exact listing ((mk_le_of_injective hi).trans LuzinGeneric.cardinal_openSequences)

variable [T0Space V] [Nonempty V]

/-- List all ordered pairs of countable dense sets. -/
theorem list_tests : ∃ f : Index → Test V × Test V, Surjective f := by
  have seq (D : Test V) : ∃ g : ℕ → V, D.val = range g :=
    D.property.1.exists_eq_range D.property.2.nonempty
  choose g hg using seq
  have hi : Injective g := fun D E h ↦ Subtype.ext
    ((hg D).trans ((congrArg range h).trans (hg E).symm))
  have hc : #(Test V) ≤ 𝔠 := by
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right
      cardinal_mk_le_continuum_of_secondCountable_t0).trans_eq continuum_power_aleph0
  obtain ⟨D, hD⟩ := exists_countable_dense V
  have : Nonempty (Test V) := ⟨D, hD⟩
  apply listing
  rw [mk_prod, lift_id]
  exact (mul_le_mul' hc hc).trans_eq continuum_mul_self

end TopologyByExample.CDHBernstein
