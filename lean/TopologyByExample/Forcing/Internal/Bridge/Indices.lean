/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Sets

/-!
# Quantifying over arbitrary index types

The set of indices of a cover or of a separating family is itself
quantified over the model. In the full universe this is equivalent
to quantification over small types.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set TransitiveModel

/-- A universal quantifier over sets can present a universal quantifier over types. -/
theorem forall_types_iff {P : ZFSet.{0} → Prop} {Q : Type → Prop}
    (h : ∀ {ι : Type} {I : ZFSet.{0}}, UniverseCode ι I → (P I ↔ Q ι)) :
    (∀ I ∈ (univ : Set ZFSet.{0}), P I) ↔ ∀ ι, Q ι := by
  constructor
  · intro hp ι
    obtain ⟨I, ⟨d⟩⟩ := exists_code ι
    exact (h d).mp (hp I (mem_univ I))
  · intro hq I _
    obtain ⟨ι, ⟨d⟩⟩ := exists_type I
    exact (h d).mpr (hq ι)

/-- An existential quantifier over sets can present an existential quantifier over types. -/
theorem exists_type_iff {P : ZFSet.{0} → Prop} {Q : Type → Prop}
    (h : ∀ {ι : Type} {I : ZFSet.{0}}, UniverseCode ι I → (P I ↔ Q ι)) :
    (∃ I ∈ (univ : Set ZFSet.{0}), P I) ↔ ∃ ι, Q ι := by
  apply not_iff_not.mp
  simp only [not_exists, not_and]
  exact forall_types_iff fun d ↦ not_congr (h d)

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X)
  {P : ZFSet.{0} → Prop}

/-- Quantifying over finite sets of indices. -/
theorem ex_finSubsets :
    (∃ z ∈ finSubsetsIn univ X, P z) ↔ ∃ b, b.Finite ∧ P (c.subsetCode b) := by
  have he := c.ex_pow (P := fun z ↦ IsFiniteIn univ z ∧ P z)
  simpa only [mem_finSubsetsIn (mem_univ _), mem_univ, true_and, and_assoc, mem_powersetIn_univ,
    c.isFinite_iff] using he

/-- Countable support is equivalent to containment in an internal countable set. -/
theorem countable_support_iff {p : α → Prop} :
    (∃ b : Set α, b.Countable ∧ ∀ i, p i → i ∈ b) ↔ {i | p i}.Countable :=
  ⟨fun ⟨_, hc, h⟩ ↦ hc.mono (fun i ↦ h i), fun h ↦ ⟨_, h, fun _ hp ↦ hp⟩⟩

end TopologyByExample.Forcing.UniverseCode
