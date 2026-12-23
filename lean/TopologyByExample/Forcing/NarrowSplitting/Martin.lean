/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Columns
public import TopologyByExample.Forcing.NarrowSplitting.Family
public import TopologyByExample.Forcing.Tall.Nsv
public import TopologyByExample.Forcing.SmallSplitting.Reaping
import TopologyByExample.Forcing.NarrowColumns.Tree
import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Splitting columns with Martin's axiom and maximal reaping number

Run the iteration of small orders over either the constructible ground
or the ground with a σ-centred NSV tower. The latter tower survives the
ccc iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel _root_.TopologyByExample.Forcing.SplittingColumns

/-- The two initial power bounds suffice for the same joint conclusion. -/
theorem exists_martin_extension (M : CTM.{u})
    (h1 : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (h2 : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier)) :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧
      (ExistsSigmaCentredNSVTowerIn M.carrier → ExistsSigmaCentredNSVTowerIn N.carrier) := by
  let I := narrow M.carrier
  obtain ⟨book, hb, hbf, raw, h, hhit⟩ := exists_narrow M h2
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hma, ht, hc, hp, hs⟩ := narrow_values h2 h hhit hG
  have hcc (α) (hα : α ∈ insert I.L I.L) :
      HasCCC M.carrier (I.poset book hb hbf α hα) := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
    · exact h.ccc
    · exact h.policy.before_ccc _ hα
  have htest := I.boundedTestsIn hb hbf hG rfl rfl h1 hcc ht
  exact ⟨M.extend P hG, UniverseProfile.holds_martinAxiom hma, fun h ↦ hs.large h.2, hp,
    I.small_splitting hb hbf hG rfl rfl h1 hcc hs,
    htest.splittingColumnsIn aleph2In_mem hc.1 hc.2 hp, hs.reaping hc,
    fun hn ↦ hn.extend M P h.ccc hG⟩

/-- Martin's axiom and splitting columns with a small splitting family. -/
theorem exists_martin_columns : ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
    ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
    SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
    ReapingNumberEqContinuumIn N.carrier := by
  obtain ⟨M, -, hg, -, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨N, hm, hc, hp, hs, hv, hr, -⟩ := exists_martin_extension M
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    (hg _ aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  exact ⟨N, hm, hc, hp, hs, hv, hr⟩

/-- The same conclusions together with a σ-centred NSV tower. -/
theorem exists_martin_columns_nsv : ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
    ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
    SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
    ReapingNumberEqContinuumIn N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier := by
  obtain ⟨M, h1, h2, -, hn⟩ := exists_nsv_ground.{u}
  obtain ⟨N, hm, hc, hp, hs, hv, hr, h⟩ := exists_martin_extension M h1 h2
  exact ⟨N, hm, hc, hp, hs, hv, hr, h hn⟩

end TopologyByExample.Forcing.Tall

assert_standard_axioms TopologyByExample.Forcing.Tall.exists_martin_columns
assert_standard_axioms TopologyByExample.Forcing.Tall.exists_martin_columns_nsv
