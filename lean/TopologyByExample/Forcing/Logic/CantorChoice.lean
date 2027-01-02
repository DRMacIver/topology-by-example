/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ExtractRealChoice
public import TopologyByExample.Forcing.Logic.Frechet
public import TopologyByExample.Forcing.Logic.Zermelo
public import TopologyByExample.Forcing.Logic.SentenceRules

/-!
# The precise choice principle for tightness of Cantor space

Countable choice for sets of reals suffices to approximate an
adherent point with a sequence of increasingly long agreements.
Conversely, countable tightness extracts a selector from the coded
finite lists. Both implications hold over the six elementary axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w : M.Domain}

theorem frechet_of_realChoice (hw : M.Naturals w) (h : M.profile .realChoice) :
    FrechetUrysohn M w (M.power w) (opens w w) := by
  intro A ha y hy had
  have hsel := hw.profile_real.mp h A fun x hx => mem_power.mp (ha _ hx)
  have total (i) (hi : i ∈ w) : ∃ x ∈ A, Agrees M i x y := by
    have hp : FinitePart M w w i := ⟨hw.down hi, Finite.of_mem hi⟩
    obtain ⟨x, hx, he⟩ := had _ (cylinder_open hp y) (self_mem_cylinder _ hy)
    exact ⟨x, hx, (mem_cylinder.mp he).2⟩
  obtain ⟨f, hf, he⟩ := hsel.graph (P := fun i x => Agrees M i x y) total
  refine ⟨f, hf, ?_⟩
  intro U hu hyu
  obtain ⟨F, ⟨hs, hfin⟩, e⟩ := (mem_opens.mp hu).2 y hyu
  obtain ⟨k, hk, hF⟩ := hfin.bounded hw hs
  refine ⟨k, hk, fun i hi hki => ?_⟩
  obtain ⟨x, hx, hex⟩ := hf.total hi
  have hFi := subset_trans hF (hw.transitive hi hki)
  exact ⟨x, e x (ha _ hx) ((he _ hi x hex).restrict hFi), hex⟩

theorem tight_iff (hw : M.Naturals w) : CantorTight M ↔ M.Holds countableRealChoice := by
  refine (onCantor_iff hw _).trans (Iff.trans ?_ M.profile_realChoice)
  exact ⟨Coding.realChoice_of_tight hw,
    fun h => (frechet_of_realChoice hw h).countablyTight hw⟩

theorem frechet_iff (hw : M.Naturals w) : CantorFrechet M ↔ M.Holds countableRealChoice := by
  refine (onCantor_iff hw _).trans (Iff.trans ?_ M.profile_realChoice)
  exact ⟨fun h => Coding.realChoice_of_tight hw (h.countablyTight hw),
    frechet_of_realChoice hw⟩

theorem sequential_of_realChoice (hw : M.Naturals w) (h : M.profile .realChoice) :
    CantorSequential M :=
  (onCantor_iff hw _).mpr ((frechet_of_realChoice hw h).sequential (isTopology hw w))

end Topology.Cube

namespace Topology

open AxiomSystem

theorem CantorTight.equivalence :
    Provable zermeloWithoutFoundation.theory (CantorTight.formula.iff countableRealChoice) := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (V.holds_equiv _ _).mpr ((CantorTight.holds V).trans (Cube.tight_iff hw))

theorem CantorFrechet.equivalence :
    Provable zermeloWithoutFoundation.theory (CantorFrechet.formula.iff countableRealChoice) := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (V.holds_equiv _ _).mpr ((CantorFrechet.holds V).trans (Cube.frechet_iff hw))

theorem CantorSequential.of_choice :
    Provable zermeloWithoutFoundation.theory
      (countableRealChoice.imp CantorSequential.formula) := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  apply (V.holds_imp _ _).mpr
  intro h
  exact (CantorSequential.holds V).mpr
    (Cube.sequential_of_realChoice hw (V.profile_realChoice.mpr h))

end Topology

end TopologyByExample.Forcing.MembershipModel
