/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenSupport
public import TopologyByExample.Forcing.Logic.ForcedCantor

/-!
# Failure of countable choice for sets of reals

The least-one fibres of the unordered Cohen set are all
nonempty. A selector would only take values among a fixed finite
list of columns. A single fresh set bit on that finite list
prevents all of them from representing the next fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

open MembershipModel ForcingOrder

noncomputable section

open NameModel AxiomSystem MembershipModel.Topology

theorem no_selector {p : Condition} : ¬SelectLeast.forcing system.model p := by
  intro h
  have hw : Naturals.forcing system.model p omega := ground.omega (system.extensional p)
  have hd := h omega p (order.refl p) hw reals p (order.refl p) (fun _ _ _ => subset)
    p (order.refl p) (fun _ _ _ => every_least)
  obtain ⟨q, _, f, hf, hs⟩ := hd.exists
  obtain ⟨m, hm⟩ := supported f
  obtain ⟨r, hr, k, hbit⟩ := Condition.row q m (fun _ => true)
  obtain ⟨s, hsr, i, hi, he⟩ := (hm.read (hf.mono hr) (k+1)).exists
  have hleast := hs _ s (order.trans hsr hr) (num_mem s _) _ s (order.refl s) he
  exact hleast.2 (num k) s (order.refl s) (num_lt s (Nat.lt_succ_self k))
    s (order.refl s) ((bit_one (hbit i hi)).mono hsr)

theorem not_realChoice (p : Condition) :
    system.model.Forces p countableRealChoice.not := by
  apply (forces_not (φ := countableRealChoice) rfl).mpr
  intro q _ hc
  have h := (system.closed.zermelo q).sound SelectLeast.of_realChoice
  exact no_selector ((SelectLeast.forced _ q).mp (h.mp hc))

theorem cantor (p : Condition) :
    system.model.Forces p CantorSeqCompact.formula ∧
    system.model.Forces p CantorTight.formula.not ∧
    system.model.Forces p CantorFrechet.formula.not := by
  have h := system.closed.zermelo p
  exact ⟨h.cantor_seqCompact,
    (h.equivalent_not CantorTight.equivalence CantorTight.closed).mpr (not_realChoice p),
    (h.equivalent_not CantorFrechet.equivalence CantorFrechet.closed).mpr (not_realChoice p)⟩

theorem model :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models zf.theory ∧
      M.Holds countableRealChoice.not :=
  system.countable_model rfl (not_realChoice blank)

end

end BinaryCohen

end TopologyByExample.Forcing
