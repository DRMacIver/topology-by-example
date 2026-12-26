/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.LindelofCones.Sentences
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LadderRows.General
import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.JointProfiles.Localize
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Ladder uniformisation in the models of Miller, Laver, Mathias and Hechler

Models of `𝔠 = ℵ₂` without Souslin trees in which ladder uniformisation holds, with their profiles
and with both values of `2^ℵ₁ > 𝔠`:

* `exists_miller_ladder`: Miller forcing, `non(ℳ) = cov(ℳ) = ℵ₁ < 𝔡`;
* `exists_laver_ladder`: Laver forcing, `𝔰 = ℵ₁ < 𝔟`, with Borel's conjecture;
* `exists_mathias_ladder`: Mathias forcing, `ℵ₁ < 𝔰, 𝔟`, with Borel's conjecture;
* `exists_hechler_ladder`: Hechler forcing, `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`;
* `exists_narrow_ladder`: `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile LadderPoset

/-- **Miller forcing with ladder uniformisation**, without Souslin trees. -/
theorem exists_miller_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree.{u}
    millerIterSpec (fun M ↦ supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
    (fun M ↦ supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
    (fun M E L S hCH hAll G hG ↦ .of_miller
      (csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG)
      (AllLaver.meagreCoveringEqAleph1In (fun γ hγ K hK ↦ S.mixed_stage
        (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_miller_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll.proper hCH hG)
      (hAll.not_dominating hG supplies_miller_addsUnbounded.cofinally_limit)) power
  exact ⟨N, h⟩

/-- **Laver forcing with ladder uniformisation**, without Souslin trees. -/
theorem exists_laver_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree.{u}
    laverIterSpec (fun M ↦ supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun M ↦ supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _)
    (fun M E L S hCH hAll G hG ↦ .of_laver
      (csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage
          (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
          supplies_laver_rowPreservingFor (fun _ _ h ↦ h.rowPreserving _) hγ hK)
        (ZFSet.mem_insert _ _) hG)
      (hAll.not_bounding hG supplies_laver_addsDominating.cofinally_limit)
      (AllLaver.borelIn_of_chStages (fun γ hγ K hK ↦ S.mixed_stage
        (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_laver_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll
        supplies_laver_addsAvoiding.cofinally_limit hG)) power
  exact ⟨N, h⟩

/-- **Mathias forcing with ladder uniformisation**, without Souslin trees. -/
theorem exists_mathias_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree.{u}
    mathiasIterSpec (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun M E L S hCH hAll G hG ↦ .of_mathias
      (hAll.not_splitting hG supplies_mathias_addsUnsplit.cofinally_limit)
      (hAll.not_bounding hG supplies_mathias_addsDominating.cofinally_limit)
      (AllLaver.borelIn_of_chStages (fun γ hγ K hK ↦ S.mixed_stage
        (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_mathias_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll
        supplies_mathias_addsAvoiding.cofinally_limit hG)) power
  exact ⟨N, h⟩

/-- **Hechler forcing with ladder uniformisation**, without Souslin trees. -/
theorem exists_hechler_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree.{u}
    (fun M ↦ hechlerSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_hechler_isPicIn M _ _) (fun M ↦ supplies_hechler_addsReal M _ _)
    (fun M E L S hCH hAll G hG ↦ by
      have hcov := hAll.not_meagreCovering hG (supplies_hechler_addsCohen M _ _).cofinally_limit
      have hb := hAll.not_bounding hG (supplies_hechler_addsDominating M _ _).cofinally_limit
      have hs := csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage
          (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
          (supplies_hechler_rowPreservingFor _ _) (fun _ _ h ↦ h.rowPreserving _) hγ hK)
        (ZFSet.mem_insert _ _) hG
      exact .of_large (iff_of_true rfl hs) (iff_of_true rfl hb) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power
  exact ⟨N, h⟩

/-- **The model for `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` with ladder uniformisation**, without Souslin
trees. -/
theorem exists_narrow_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree.{u}
    (fun M ↦ narrowSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_narrow_isPicIn M _ _) (fun M ↦ supplies_narrow_addsReal M _ _)
    (fun M E L S hCH hAll G hG ↦ by
      have hcov := hAll.not_meagreCovering hG (supplies_narrow_addsCohen M _ _).cofinally_limit
      have hn := hAll.not_meagreUniformity hG (supplies_narrow_makesMeagre M _ _).cofinally_limit
      obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
      obtain ⟨hb, hs⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        hpM hp (fun γ hγ K hK ↦ S.mixed_stage
          (Φ := fun N Q ↦ RowPreservingOn N.carrier Q (intervalRows p) (shrinking p))
          (supplies_narrow_rowPreservingOn M _ _ hpM hp)
          (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _)) hγ hK)
        (ZFSet.mem_insert _ _) hG
      exact .of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
        (iff_of_true rfl hcov) (iff_of_true rfl hn)
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power
  exact ⟨N, h⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_miller_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_laver_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_mathias_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_hechler_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_narrow_ladder
