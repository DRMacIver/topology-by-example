/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CantorCompact
public import TopologyByExample.Forcing.Logic.CantorSeparable
public import TopologyByExample.Forcing.Logic.CantorChoice
public import TopologyByExample.Forcing.Logic.CountableCube
public import TopologyByExample.Forcing.Logic.Laws

/-!
# What J implies about choice

The antecedent of J is true of Cantor space in any model of the
six named axioms. Its conclusion there is precisely countable
choice for sets of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- The common test space, with the positivity assertions used separately. -/
def CantorFacts : Prop := OnCantor M fun w X τ =>
  IsTopology M X τ ∧ Compact M w X τ ∧ Hausdorff M X τ ∧ Separable M w X τ ∧
  CompletelyNormal M X τ ∧ PerfectlyNormal M w X τ ∧ FirstCountable M w X τ ∧
  SeqCompact M w X τ

derive_membership CantorFacts unfolding OnCantor

variable {M} {w : M.Domain}

section

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem cantor_facts (hw : M.Naturals w) : CantorFacts M := by
  have hi := BoundedBy.of_subset (subset_refl w)
  exact ⟨w, hw, _, _, Cube.presents w w, Cube.isTopology hw w, Cube.cantor_compact hw,
    Cube.hausdorff hw w, Cube.cantor_separable hw, Cube.completelyNormal hw hi,
    Cube.perfectlyNormal hw hi, Cube.firstCountable hw hi, Cube.cantor_seqCompact hw⟩

theorem J.realChoice (h : J M) : M.Holds countableRealChoice := by
  obtain ⟨w, hw, j⟩ := h
  obtain ⟨n, hn, X, τ, hX, ht, hc, hh, hs, hcn, _⟩ := cantor_facts hw
  obtain rfl := hn.unique hw
  exact (Cube.tight_iff hn).mp ⟨n, hn, X, τ, hX, j X τ ht hc hh hs hcn⟩

end

open AxiomSystem

theorem CantorFacts.proof : Provable zermeloWithoutFoundation.theory CantorFacts.formula := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (CantorFacts.holds V).mpr (cantor_facts hw)

derive_law J.realChoice

theorem J.implies_realChoice :
    Provable zermeloWithoutFoundation.theory (J.formula.imp countableRealChoice) :=
  J.realChoice.proof.over zermeloWithoutFoundation

end TopologyByExample.Forcing.MembershipModel.Topology
