/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Graph
public import TopologyByExample.Forcing.Forces.Statement
public import TopologyByExample.Forcing.Logic.ForcingSoundness

/-!
# A single name semantics for ordinary and symmetric forcing

This compares every open formula under every ground assignment.
The proof uses neither countability nor the existence of a generic
filter. Existing definability and truth lemmas for `ForcesOver`
therefore apply unchanged to the portable semantics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} (D : IsNameDomain P H)

include D in
/-- Forget the closure hypotheses specific to set theory. -/
theorem nameClass : NameClass P H :=
  ⟨⟨_, check_mem P.one_mem (empty_mem M), D.ground (empty_mem M)⟩, D.definable, D.name⟩

/-- The forcing structure on exactly the admitted ground names. -/
abbrev semantics : NameModel P.order := D.nameClass.semantics

include D in
theorem hereditary : P.graph.Hereditary (fun x ↦ x ∈ M ∧ H x) := by
  intro x a s hx he
  have ha : a ∈ dom x := mem_dom.mpr ⟨s.val, he⟩
  exact ⟨trans (dom_mem hx.1) ha, D.child hx.1 hx.2 ha⟩

theorem forces_statement {Q : ZFProperty.{u}} (p : P.order.Condition) (s : Statement Q) :
    D.semantics.Forces p s.sentence ↔ D.Forces p.val s := by
  obtain ⟨x⟩ := D.semantics.nonempty
  exact (NameModel.forces_iff s.closed (fun _ ↦ x)).trans
    ((D.nameClass.force_iff p _ _).trans (D.forces_iff s _).symm)

/-- Use a Hilbert derivation to prove a forcing claim directly. -/
theorem of_derivation {Q : ZFProperty.{u}} {p : ZFSet.{u}} {s : Statement Q}
    {T : ZFFormula → Prop} (hp : p ∈ P.P) (ht : D.semantics.ForcesTheory ⟨p, hp⟩ T)
    (h : Provable T s.sentence) : D.Forces p s :=
  (D.forces_statement ⟨p, hp⟩ s).mp (ht.sound h)

end IsNameDomain

end TopologyByExample.Forcing
