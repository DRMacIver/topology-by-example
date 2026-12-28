/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.CompletionCone
public import TopologyByExample.Forcing.Boolean.Algebra.SmallCompletion
public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Boolean.Subalgebra
public import TopologyByExample.Forcing.Cichon.Ambient.Dense

/-!
# Equivalent ambient forcing orders

An isomorphism of regular open completions suffices for agreement on
the chain condition and all statements with ground parameters. This
works also when the original preorders have distinct equivalent conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open BooleanForcing

variable {P Q : ForcingPoset (Set.univ : Set ZFSet.{u})}

/-- Use either presentation when evaluating the forcing relation at a condition. -/
theorem BooleanForcing.presentation_forces_iff {B : Type u} [CompleteBooleanAlgebra B]
    [Nontrivial B] (e : P.Values ≃o B) (p : P.P) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ p.val (check P.one ∘ ρ) ↔
      Forces (poset B) φ (coneCode (presented e p)) (check (poset B).one ∘ ρ) := by
  rw [← presentationMap_apply]
  exact (presentationMap_dense e).ambient_iff φ p.property ρ

/-- Countability of antichains passes to the full regular open completion. -/
theorem HasCCC.values (h : HasCCC Set.univ P) : BooleanCCC P.Values := by
  refine RO.ccc_iff.mpr fun A hA => ?_
  exact ForcingPoset.countable_of_hasCCC_univ h A fun _ hp _ hq hn => hA hp hq hn

/-- In the ambient universe both presentations have the same chain condition. -/
theorem ForcingPoset.hasCCC_iff_smallValues (P : ForcingPoset (Set.univ : Set ZFSet.{u})) :
    HasCCC Set.univ P ↔ BooleanCCC P.SmallValues := by
  let := P.nontrivial_smallValues
  let f : CompleteLatticeHom P.SmallValues P.Values := P.smallValuesIso
  exact ⟨fun h => h.values.of_embedding f P.smallValuesIso.injective,
    fun h => (presentationMap P.smallValuesIso.symm).hasCCC (hasCCC h)⟩

/-- Chain condition for the presentation in the small universe. -/
theorem HasCCC.smallValues (h : HasCCC Set.univ P) : BooleanCCC P.SmallValues :=
  P.hasCCC_iff_smallValues.mp h

/-- Equal forcing on ground parameters follows from an isomorphism of the
full completions, without choosing a map between the given orders. -/
theorem ForcingPoset.forces_iff_of_valuesIso (e : P.Values ≃o Q.Values)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ P.one (check P.one ∘ ρ) ↔ Forces Q φ Q.one (check Q.one ∘ ρ) := by
  let := Q.nontrivial_smallValues
  exact ((presentationMap_dense (e.trans Q.smallValuesIso.symm)).ambient_top_iff φ ρ).trans
    ((presentationMap_dense Q.smallValuesIso.symm).ambient_top_iff φ ρ).symm

/-- Equal forcing on ground parameters from an isomorphism in the small universe. -/
theorem ForcingPoset.forces_iff_of_smallValuesIso (e : P.SmallValues ≃o Q.SmallValues)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ P.one (check P.one ∘ ρ) ↔ Forces Q φ Q.one (check Q.one ∘ ρ) :=
  ForcingPoset.forces_iff_of_valuesIso
    (P.smallValuesIso.symm.trans (e.trans Q.smallValuesIso)) φ ρ

/-- Change of presentation preserves and reflects the chain condition. -/
theorem ForcingPoset.hasCCC_iff_of_smallValuesIso (e : P.SmallValues ≃o Q.SmallValues) :
    HasCCC Set.univ P ↔ HasCCC Set.univ Q := by
  rw [P.hasCCC_iff_smallValues, Q.hasCCC_iff_smallValues]
  let f : CompleteLatticeHom P.SmallValues Q.SmallValues := e
  let g : CompleteLatticeHom Q.SmallValues P.SmallValues := e.symm
  exact ⟨fun h => h.of_embedding g e.symm.injective, fun h => h.of_embedding f e.injective⟩

end TopologyByExample.Forcing
