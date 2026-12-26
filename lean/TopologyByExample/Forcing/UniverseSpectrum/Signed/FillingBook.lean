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

/-- Over every model of GCH one strict forcing gives Martin's axiom for filling posets, without
Souslin trees and with failure of `MA(ℵ₁)`. -/
theorem next_filling (M : CTM.{u}) (hg : GCHIn M.carrier) : M.Next FillingResult := by
  have hCH := gchIn_implies_chIn hg
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn hCH
  obtain ⟨book, hb, hbf, hbs, hhit⟩ :=
    FilteredBook.exists_book hg (Filling.definable_stageFills hf)
  let B : Book M := ⟨book, hb, hbf⟩
  have hs := Filling.fillsRel_fsIter hb hbf (isFunction_of_isFunc hff) hfill hbs
  refine CTM.Next.of_change M (B.poset B.index_top) (fun h ↦ h.not_ch hCH) fun _ hG ↦ ?_
  exact filling_values B hg hf hff hrec hs hhit hG

theorem builds_filling : CTM.Builds Ground.{u} FillingResult :=
  .single fun M hg ↦ next_filling M hg.1

theorem builds_fillingMartinAxiom :
    CTM.Builds Ground.{u} fun N ↦ FillingMartinAxiomIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier :=
  builds_filling.mono fun _ h ↦
    ⟨h.filling, h.sigma, h.noTree, h.not_martin, h.not_ch, h.continuum, h.power⟩

/-- There is a model with Martin's axiom for filling posets and for `σ`-centred posets and
continuum `ℵ₂`, without Souslin trees, in which Martin's axiom fails at `ℵ₁`. -/
theorem _root_.TopologyByExample.Forcing.exists_ctm_fillingMartinAxiom :
    ∃ N : CTM.{u}, FillingMartinAxiomIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier :=
  (byRecipe builds_fillingMartinAxiom).exists_model

theorem builds_fillingMartinAxiom_largeTowerNumber :
    CTM.Builds Ground.{u} fun N ↦ FillingMartinAxiomIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ (UniverseProfile.largeTowerNumber true).Holds N.carrier :=
  builds_filling.mono fun _ h ↦ ⟨h.filling, h.tower, h.profile⟩

/-- Martin's axiom for filling posets holds in some model with `𝔱 > ℵ₁` and without Souslin trees
in which `MA(ℵ₁)` fails. -/
theorem _root_.TopologyByExample.Forcing.exists_ctm_fillingMartinAxiom_largeTowerNumber :
    ∃ N : CTM.{u}, FillingMartinAxiomIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ (UniverseProfile.largeTowerNumber true).Holds N.carrier :=
  (byRecipe builds_fillingMartinAxiom_largeTowerNumber).exists_model

end TopologyByExample.Forcing.Signed
