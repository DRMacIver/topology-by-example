/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Cube
public import TopologyByExample.Forcing.Logic.CubeLaws
public import TopologyByExample.Forcing.Logic.CantorChoice
public import TopologyByExample.Forcing.Logic.ChoiceStatements
public import TopologyByExample.Forcing.Logic.ZFC

/-!
# Applying membership derivations to a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem zermelo (M : Set ZFSet.{u}) [TransitiveZF M] :
    (view M).Models AxiomSystem.zermeloWithoutFoundation.theory := by
  have h := ((view M).models_iff _).mp (TransitiveZF.models M)
  refine ((view M).models_iff _).mpr ⟨?_, fun _ hn ↦ hn.elim⟩
  intro a ha
  cases a with
  | infinity =>
    exact MembershipModel.profile_infinity.mpr
      ⟨omega M, (naturals.mpr rfl).toInductive⟩
  | extensionality | pairing | union | powerset | separation => exact h.1 _ trivial
  | _ => exact False.elim ha

theorem countable_cube {I : Obj M} (hi : IsCountableIn M I.val) :
    Internal.SeqCompact M (powersetIn M I.val) (InternalCube.opens M I.val) := by
  have h := (CountableCubes.holds (view M)).mp ((zermelo M).sound CountableCubes.proof)
  obtain ⟨w, hw, hall⟩ := h
  have ew : w = omega M := Subtype.ext (naturals.mp hw)
  subst w
  obtain ⟨X, τ, ht, hs⟩ := hall I ((countable (a := I)).mpr hi)
  obtain ⟨rfl, rfl⟩ := cube_iff.mp ht
  exact (seqCompact (X := power I) (τ := cubeOpens I)).mp hs

theorem cantor_tight_choice :
    Internal.CountablyTight M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) ↔
      RealChoiceIn M := by
  have h := ((view M).holds_equiv _ _).mp ((zermelo M).sound CantorTight.equivalence)
  exact cantorTight.symm.trans ((CantorTight.holds _).symm.trans
    (h.trans (RealChoiceIn.statement.holds_ofClass M)))

theorem cantor_frechet_choice :
    Internal.FrechetUrysohn M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) ↔
      RealChoiceIn M := by
  have h := ((view M).holds_equiv _ _).mp ((zermelo M).sound CantorFrechet.equivalence)
  exact cantorFrechet.symm.trans ((CantorFrechet.holds _).symm.trans
    (h.trans (RealChoiceIn.statement.holds_ofClass M)))

end TopologyByExample.Forcing.Language
