/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BanachAdFamilies
public import TopologyByExample.Theorems.BanachCK.Pairs
import TopologyByExample.Theorems.BanachCK.PsiPowers

/-!
# The Luzin family obstruction to a square isomorphism

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set _root_.OnePoint RecentProgress3Part2 BanachCK
open Cardinal hiding univ

/-- TBE-OP-3417 fails in the presence of a small set of Cantor reals
with the Luzin property on pairs. -/
public theorem not_square_of_luzinOnPairs (h : ExistsSmallLuzinOnPairs) :
    ¬ KoszmiderMaSmallAdCfIsomorphicSquare := by
  obtain ⟨A, ha, -, hc, -, hn⟩ := PsiSpace.exists_small_distinct_powers h
  have : T2Space (PsiSpace A) := PsiSpace.t2Space ha.2
  intro he
  obtain ⟨e⟩ := nonempty_equiv_of_isomorphic
    (he A _ ∞ ha hc inferInstance inferInstance (punctured A))
  let f := e.trans sumEquivProd
  exact hn f.toContinuousLinearMap f.surjective

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
