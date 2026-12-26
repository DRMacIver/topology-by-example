/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingValues
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.MixedIteration.Posets

/-!
# The filtered iteration for Martin's axiom for filling posets

Choose a filling family in the ground by CH. Use the ordinary listing
of all names which pass the filling test at late stages. Failure of CH
in each generic extension proves strictness.

This adapts `FillingAxiom.Model` by Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

theorem builds_filling : CTM.Builds Ground.{u} FillingResult := by
  refine CTM.Builds.single fun M hg ↦ ?_
  have hCH := gchIn_implies_chIn hg.1
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn hCH
  obtain ⟨book, hb, hbf, hbs, hhit⟩ :=
    FilteredBook.exists_book hg.1 (Filling.definable_stageFills hf)
  let B : Book M := ⟨book, hb, hbf⟩
  have hs := Filling.fillsRel_fsIter hb hbf (isFunction_of_isFunc hff) hfill hbs
  refine CTM.Next.of_change M (B.poset B.index_top) (fun h ↦ h.not_ch hCH) fun _ hG ↦ ?_
  exact filling_values B hg.1 hf hff hrec hs hhit hG

theorem builds_fillingMartinAxiom :
    CTM.Builds Ground.{u} fun N ↦ FillingMartinAxiomIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier :=
  builds_filling.mono fun _ h ↦
    ⟨h.filling, h.sigma, h.noTree, h.not_martin, h.not_ch, h.continuum, h.power⟩

theorem exists_ctm_fillingMartinAxiom :
    CTM.ByRecipe fun N : CTM.{u} ↦ FillingMartinAxiomIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier :=
  byRecipe builds_fillingMartinAxiom

theorem builds_fillingMartinAxiom_largeTowerNumber :
    CTM.Builds Ground.{u} fun N ↦ FillingMartinAxiomIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ (UniverseProfile.largeTowerNumber true).Holds N.carrier :=
  builds_filling.mono fun _ h ↦ ⟨h.filling, h.tower, h.profile⟩

theorem exists_ctm_fillingMartinAxiom_largeTowerNumber :
    CTM.ByRecipe fun N : CTM.{u} ↦ FillingMartinAxiomIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ (UniverseProfile.largeTowerNumber true).Holds N.carrier :=
  byRecipe builds_fillingMartinAxiom_largeTowerNumber

end TopologyByExample.Forcing.Signed
