/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.SetTheory
public import TopologyByExample.Forcing.Forces.Connectives
public import TopologyByExample.Forcing.Logic.Decisions

/-!
# Using first-order derivations in a forcing proof

Transport statements and their negations by proofs in any named
theory implied by ZF. One may also use an additional assumption
at the current condition without requiring it globally.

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

variable {Q R : ZFProperty.{u}} {s : Statement Q} {t : Statement R}
  {p : ZFSet.{u}} {T : AxiomSystem}

/-- Rewrite positive forcing goals with a provable equivalence. -/
theorem forcing_congr (hp : p ∈ P.P) (hT : AxiomSystem.zf.Implies T)
    (d : Provable T.theory (s.sentence.iff t.sentence)) :
    D.Forces p s ↔ D.Forces p t :=
  (D.forces_statement ⟨p, hp⟩ s).symm.trans
    ((((D.forces_zf ⟨p, hp⟩).implies hT).equivalent d).trans
      (D.forces_statement ⟨p, hp⟩ t))

/-- Rewrite forced negations with a provable equivalence. -/
theorem forcing_congr_not (hp : p ∈ P.P) (hT : AxiomSystem.zf.Implies T)
    (d : Provable T.theory (s.sentence.iff t.sentence)) :
    D.Forces p s.not ↔ D.Forces p t.not :=
  (D.forces_statement ⟨p, hp⟩ s.not).symm.trans
    ((((D.forces_zf ⟨p, hp⟩).implies hT).equivalent_not d s.closed t.closed).trans
      (D.forces_statement ⟨p, hp⟩ t.not))

variable {D}

theorem Forces.map (h : D.Forces p s) (hT : AxiomSystem.zf.Implies T)
    (d : Provable T.theory (s.sentence.imp t.sentence)) : D.Forces p t :=
  (D.force_from (s := s.imp t) h.mem hT d).mp h

/-- Contraposition under forcing uses the very same implication proof. -/
theorem Forces.contra (h : D.Forces p t.not) (hT : AxiomSystem.zf.Implies T)
    (d : Provable T.theory (s.sentence.imp t.sentence)) : D.Forces p s.not := by
  refine forces_not.mpr ⟨h.mem, fun q _ hq hs ↦ ?_⟩
  exact (hs.map (t := t) hT d).conflict (h.mono hq)

/-- The hypothesis is only required at the current condition. -/
theorem Forces.assuming (h : D.Forces p s) (hT : AxiomSystem.zf.Implies T)
    (d : Provable (T.assuming s.sentence s.closed).theory t.sentence) : D.Forces p t :=
  D.of_derivation h.mem ((NameModel.forces_assuming s.closed).mpr
    ⟨(D.forces_zf _).implies hT, (D.forces_statement ⟨p, h.mem⟩ s).mpr h⟩) d

/-- A proof about a forced statement supplies an actual countable model.
The result is a membership model with its first-order theory, with no
well-foundedness or transitivity requirement. -/
theorem Forces.witness (h : D.Forces p s) :
    ∃ V : MembershipModel.{0}, V.Enumerated ∧ V.Models AxiomSystem.zf.theory ∧
      V.Holds s.sentence :=
  (D.forces_zf ⟨p, h.mem⟩).witness s.closed ((D.forces_statement ⟨p, h.mem⟩ s).mpr h)

end IsNameDomain

end TopologyByExample.Forcing
