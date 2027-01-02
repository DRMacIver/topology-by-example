/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.RowProofs
public import TopologyByExample.Forcing.Logic.RowWitnesses

/-!
# Witnesses in an ordinary or symmetric name domain

Use the row statement of the transitive model library. Each witness
is an admitted name. All names are obtained at one strengthening,
so the evidence for different questions can be used together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Internal MembershipModel

namespace IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} (D : IsNameDomain P H)
  {p : ZFSet.{u}} {l : Row}

theorem forces_row_iff_witnesses (hp : p ∈ P.P) (l : Row) :
    D.Forces p l.statement ↔ P.order.DenseBelow ⟨p, hp⟩ fun q =>
      ∃ w, Naturals.forcing D.semantics q w ∧ D.semantics.ShowsRow q w l := by
  have hz := (D.forces_zf ⟨p, hp⟩).implies AxiomSystem.zf_implies_withCollection
  exact (D.forces_statement ⟨p, hp⟩ l.statement).symm.trans
    ((hz.implies (AxiomSystem.zfWithoutFoundation.add_extends .collection).implies).row_iff l)

variable {D}

/-- Extract admitted names for every requested counterexample. -/
theorem Forces.showRow (h : D.Forces p l.statement) :
    ∃ q : P.order.Condition, P.Le q.val p ∧
      ∃ w, Naturals.forcing D.semantics q w ∧ D.semantics.ShowsRow q w l :=
  ((D.forces_row_iff_witnesses h.mem l).mp h).exists

/-- Keep an existing name for ω throughout. -/
theorem Forces.showRowAt (h : D.Forces p l.statement) {w : D.semantics.Name}
    (hw : Naturals.forcing D.semantics ⟨p, h.mem⟩ w) :
    P.order.DenseBelow ⟨p, h.mem⟩ fun q => D.semantics.ShowsRow q w l := by
  have hz := (D.forces_zf ⟨p, h.mem⟩).implies AxiomSystem.zf_implies_withCollection
  have hf : D.semantics.Forces ⟨p, h.mem⟩ (Row.formula l) :=
    (D.forces_statement ⟨p, h.mem⟩ l.statement).mpr h
  exact hf.showRowAt hw
    (hz.implies (AxiomSystem.zfWithoutFoundation.add_extends .collection).implies).canFind

end IsNameDomain

end TopologyByExample.Forcing
