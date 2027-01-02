/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CountableCube
public import TopologyByExample.Forcing.Logic.Cantor
public import TopologyByExample.Forcing.Logic.Zermelo

/-!
# Derivations of the binary cube theorems

The results here are formal derivations in the existing Hilbert
calculus. The proof of completeness is used in the metatheory to
turn the model arguments into proofs from the six named axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- A first-order form of the splitting criterion. -/
def CubeSplitting : Prop :=
  ∃ w, M.Naturals w ∧ ∀ I, ∃ X τ, Cube.Presents M w I X τ ∧ IsTopology M X τ ∧
    Hausdorff M X τ ∧ (SeqCompact M w X τ ↔ ¬ HasSplitting M w I)

derive_membership CubeSplitting

/-- All countably indexed binary cubes are sequentially compact. -/
def CountableCubes : Prop :=
  ∃ w, M.Naturals w ∧ ∀ I, M.BoundedBy I w →
    ∃ X τ, Cube.Presents M w I X τ ∧ SeqCompact M w X τ

derive_membership CountableCubes

open AxiomSystem

theorem CubeSplitting.proof : Provable zermeloWithoutFoundation.theory CubeSplitting.formula := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (CubeSplitting.holds V).mpr ⟨w, hw, fun I => ⟨_, _, Cube.presents w I,
    Cube.isTopology hw I, Cube.hausdorff hw I, Cube.seqCompact_iff hw I⟩⟩

theorem CountableCubes.proof : Provable zermeloWithoutFoundation.theory CountableCubes.formula := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (CountableCubes.holds V).mpr ⟨w, hw, fun I hi =>
    ⟨_, _, Cube.presents w I, Cube.seqCompact_of_countable hw hi⟩⟩

theorem CantorSeqCompact.proof :
    Provable zermeloWithoutFoundation.theory CantorSeqCompact.formula := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (CantorSeqCompact.holds V).mpr
    ((onCantor_iff hw _).mpr (Cube.cantor_seqCompact hw))

/-- Only finitely many instances, including instances of Separation,
occur in a proof of the splitting criterion. -/
theorem CubeSplitting.finite_proof :
    ∃ Γ : List ZFFormula, (∀ φ ∈ Γ, zermeloWithoutFoundation.theory φ) ∧
      Provable (fun φ => φ ∈ Γ) CubeSplitting.formula :=
  CubeSplitting.proof.finite

end TopologyByExample.Forcing.MembershipModel.Topology
