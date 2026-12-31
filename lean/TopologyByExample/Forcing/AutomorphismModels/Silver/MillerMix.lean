/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Iterand
public import TopologyByExample.Forcing.TrivialMiller.Values
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.Meagre

/-!
# Miller and Silver forcing with a third iterand preserving point systems

The third iterand supplies the catching argument for trivial automorphisms. For small
covering number it suffices to preserve random points over the countable models.
The uniformity number then depends on the third iterand. Row preservation keeps it
small, while making the old reals meagre at cofinally many stages gives large
uniformity. In the latter case preservation of intervals controls the splitting
and bounding numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise PartitionForcing.Different
open Silver CreatureModel RowHitting TrivialMiller TrivialGluing TreePoset

/-- The one-step point hypothesis, for arbitrary grounds and systems of tests. -/
@[expose] def KeepsPoints (A : Iterands.{u}) : Prop :=
  ∀ (M : CTM.{u}) {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ},
    RandomGuess.IsGround M.carrier ι r U → (∀ T ∈ pointSystems M.carrier U, T.Merges O J) →
      Supplies (A M) (PointSteps M.carrier U O J)

/-- The two ways to compute the uniformity number in the mixed iteration. -/
inductive MillerCategory (A : Iterands.{u}) : Bool → Prop where
  /-- Old reals become meagre and the sets of intervals are preserved. -/
  | large (makes : ∀ M, Supplies (A M) MakesMeagre)
      (intervals : ∀ M, Supplies (A M) (PreservesIntervals M)) : MillerCategory A true
  /-- Row preservation suffices for small uniformity. -/
  | small (rows : ∀ M, Supplies (A M) fun N Q ↦ RowPreserving N.carrier Q) :
      MillerCategory A false

variable {A : Iterands.{u}} {n : Bool}

private theorem givesValues_miller (hP : KeepsPoints A) (hC : MillerCategory A n) (tree : Bool) :
    GivesValues A (fun M ↦ millerIterSpec M) (if tree then A else treePosets)
      true false true false n false false := by
  intro M T hT hCH h1 hAll G hG
  have hc := meagreCovering_of_pointSteps hCH hAll
    (fun h hm _ hγ _ hK ↦ silverMix_stage hT (hP M h hm) (supplies_silver_pointSteps h hm)
      (supplies_miller_pointSteps h hm)
      (by
        split
        · exact hP M h hm
        · exact supplies_treePoset_pointSteps h _ _) hγ hK) hG
  cases hC with
  | large hm hi =>
    exact invariantValues_of_intervals hCH hAll
      (fun _ hγ _ hK ↦ silverMix_stage hT (hi M) supplies_silver_intervals
        supplies_miller_intervals
        (by
          split
          · exact hi M
          · exact supplies_treePoset_intervals _ _) hγ hK)
      (cofinally_silverMix_left hT h1 (hm M)) supplies_miller_addsUnbounded.cofinally_nonlimit hG hc
  | small hr =>
    have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
      csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun _ hγ _ hK ↦ silverMix_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          hT (hr M) supplies_silver_rowPreserving
          (supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller)
          (by
            split
            · exact hr M
            · exact supplies_treePoset_rowPreserving _ _) hγ hK)
        (ZFSet.mem_insert _ _) hG
    exact .of_miller hn hc
      (hAll.not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_nonlimit)

/-- A mixed iteration with either value of the uniformity, tree and power parameters. -/
theorem exists_miller_mix (ha : IsCatcher A) (hp : KeepsPoints A) (hc : MillerCategory A n)
    (power tree : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutQSet power tree true false true false n false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  have hpic (M : CTM.{u}) : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  have he (M : CTM.{u}) : Supplies (millerIterSpec M) fun N Q ↦ KeepsEscape N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller.keepsEscape
  cases tree
  · exact exists_noTree_of_iterand ha (givesValues_miller hp hc false) hpic he
      (fun _ ↦ supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N) power
  · exact exists_tree_of_iterand ha (givesValues_miller hp hc true) hpic he
      (fun _ ↦ supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) power

end TopologyByExample.Forcing.TrivialInPowerRows
