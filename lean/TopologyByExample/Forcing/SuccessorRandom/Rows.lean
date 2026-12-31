/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.RandomTrees.NoTree
public import TopologyByExample.Forcing.SuccessorRandom.Principles
public import TopologyByExample.Forcing.SuccessorRandom.Readings
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.OmegaOneRandom.Separation
import TopologyByExample.Forcing.RandomBorel.RandomBorel
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.RandomSouslin.QSet
import TopologyByExample.Forcing.RandomTrees.LaverNoTree

/-!
# Random readings without Souslin trees

The ground for the random extension satisfies the principle for directed ideals.
We use it to exclude Souslin trees, then transfer this conclusion and the cardinal
invariants to the model with random readings. The Laver ground gives Borel's
conjecture. The Sacks and promise grounds give both values of the partition statement
with dominating number ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RandomTrees UniverseProfile

variable {s b d c n B P : Bool}

/-- The seven invariants are absolute between models with the same ω₁-sequences. -/
theorem NoNewAleph1Sequences.invariantValues {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (h : NoNewAleph1Sequences V W)
    (hv : InvariantValues V s b d c n B P) : InvariantValues W s b d c n B P :=
  ⟨hv.splitting.trans h.splittingNumberEqAleph1In_iff.symm,
   hv.bounding.trans (not_congr h.boundingNumberEqAleph1In_iff.symm),
   hv.dominating.trans (not_congr h.dominatingNumberEqAleph1In_iff.symm),
   hv.covering.trans (not_congr h.meagreCoveringEqAleph1In_iff.symm),
   hv.uniformity.trans (not_congr h.meagreUniformityEqAleph1In_iff.symm),
   hv.borel.trans h.borelIn_iff.symm, hv.partition.trans h.closedPartitionIn_iff.symm⟩

/-- A calculation of the invariants in the random extension of the original model
gives the full profile of a model with random readings and no Souslin trees. -/
theorem randomAleph3_noTree_principles (W : CTM.{u}) (hc : ContinuumEqAleph2In W.carrier)
    (hI : IdealPrincipleIn W.carrier)
    (hv : ∀ G (hG : IsGeneric (randomAleph3 W) G),
      InvariantValues (W.extend _ hG).carrier s b d c n B P) :
    ∃ N : CTM.{u}, (withoutTree false s b d c n B P).Holds N.carrier ∧
      RandomAleph3PropertiesIn N.carrier := by
  obtain ⟨U, G, hW, hU, h, hN⟩ := exists_randomAleph3_readings W hc
  have ht := randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn W _ _ hI hW
  have h1 := alephNatIn_mem_of_lt (M := U.carrier) (m := 1) (n := 3) (by decide)
  exact ⟨_, (h.invariantValues (hv G hW)).holds_withoutTree hN.not_chIn
    (iff_of_false Bool.false_ne_true (not_not_intro hN.powerAleph1))
    (mt h.existsBinarySouslinTreeIn_iff.mp ht)
    (randomPoset_not_existsQSetIn U _ _ (isOrdinal_aleph3In.isTransitive _ h1) hU),
    hN.randomAleph3 hU⟩

namespace UniverseProfile

/-- Both values of the partition statement with random readings and 𝔡 = ℵ₁ < non(ℳ). -/
theorem exists_randomAleph3_dominating_principles (P : Bool) :
    ∃ N : CTM.{u}, (withoutTree false true false false false true false P).Holds N.carrier ∧
      RandomAleph3PropertiesIn N.carrier := by
  obtain ⟨W, hW, hd, -, hP⟩ := dominatingGround.{u} P
  refine randomAleph3_noTree_principles W hW.continuum hW.principle fun _ hG ↦
    .of_dominating ((randomPoset_dominatingNumberEqAleph1In_iff W _ _ hG).mpr hd)
      (iff_of_true rfl ?_) (hP _ _ _ _ hG)
  exact randomPoset_not_meagreUniformityEqAleph1In W _ _ (aleph2In_subset_aleph3In W.carrier)
    (hasInjectionIn_infinite_ord_prod_omega aleph3In_mem isOrdinal_aleph3In
      (omega_subset_alephNatIn 3)) hG

/-- Borel's conjecture with random readings and 𝔰 = cov(ℳ) = ℵ₁ < 𝔟. -/
theorem exists_randomAleph3_laver_principles :
    ∃ N : CTM.{u}, (withoutTree false true true true false true true false).Holds N.carrier ∧
      RandomAleph3PropertiesIn N.carrier := by
  obtain ⟨W, hA, hI, hc, hb, -⟩ := exists_hitAvoidance_idealPrinciple.{u}
  refine randomAleph3_noTree_principles W hc hI fun _ hG ↦
    .of_laver ?_ (mt (randomPoset_boundingNumberEqAleph1In_iff W _ _ hG).mp hb)
      (RandomTable.borelIn_randomPoset hA hb hG)
  have h1 := alephNatIn_mem_of_lt (M := W.carrier) (m := 1) (n := 3) (by decide)
  exact existsSierpinskiSetIn_implies_splittingNumberEqAleph1In
    (randomPoset_existsSierpinskiSetIn W _ _ (isOrdinal_aleph3In.isTransitive _ h1)
      (hasInjectionIn_infinite_ord_prod_omega aleph3In_mem isOrdinal_aleph3In
        (omega_subset_alephNatIn 3)) hG)

assert_standard_axioms exists_randomAleph3_dominating_principles
assert_standard_axioms exists_randomAleph3_laver_principles

end UniverseProfile

end TopologyByExample.Forcing
