/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenFinite
public import TopologyByExample.Forcing.Logic.CohenChoice
public import TopologyByExample.Forcing.Logic.ForcedAccumulation

/-!
# Sequential compactness without sequentiality

Apply the internal T₁ argument at a condition. The names
for the reals and their set supply every hypothesis. The
Dedekind finiteness argument forbids the resulting injection.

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

open NameModel MembershipModel.Topology

theorem not_sequential (p : Condition) : system.model.Forces p CantorSequential.formula.not := by
  apply (forces_not CantorSequential.closed).mpr
  intro q _ h
  have hs := (CantorSequential.forced _ _).mp h
  exact dedekind_finite (hs.injection (A := reals) (ground.omega (system.extensional q))
    (fun _ _ _ => subset) (fun _ _ _ => nonempty_real) (fun _ _ _ => every_least)
    (system.forces_zf q).named)

theorem witness :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models AxiomSystem.zf.theory ∧
      M.Holds CantorSeqCompact.formula ∧ ¬M.Holds CantorSequential.formula ∧
      ¬M.Holds CantorTight.formula ∧ ¬M.Holds CantorFrechet.formula ∧
      ¬M.Holds countableRealChoice := by
  obtain ⟨M, he, hm, hn⟩ := system.countable_model (φ := CantorSequential.formula.not)
    (by exact CantorSequential.closed) (not_sequential blank)
  have hz := AxiomSystem.zf_implies_zermelo.models hm
  have hs := (M.holds_not CantorSequential.closed).mp hn
  have hc : ¬ M.Holds countableRealChoice := fun h =>
    hs ((M.holds_imp _ _).mp (hz.sound CantorSequential.of_choice) h)
  exact ⟨M, he, hm, hz.sound CantorSeqCompact.proof, hs,
    mt (CantorTight.equivalence.models_iff hz).mp hc,
    mt (CantorFrechet.equivalence.models_iff hz).mp hc, hc⟩

end

end BinaryCohen

end TopologyByExample.Forcing
