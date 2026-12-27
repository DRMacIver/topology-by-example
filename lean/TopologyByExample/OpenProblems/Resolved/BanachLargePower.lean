/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BanachAdFamilies
import TopologyByExample.Theorems.BanachCK.PsiFamilies

/-!
# The cardinality obstruction for equal-size families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set _root_.OnePoint RecentProgress3Part2 BanachCK
open Cardinal hiding univ

/-- TBE-OP-3418 fails if some power below the continuum exceeds the continuum. -/
public theorem not_isomorphic_of_large_power
    (h : ∃ κ : Cardinal.{0}, κ < 𝔠 ∧ 𝔠 < 2 ^ κ) :
    ¬ KoszmiderMaSmallEqualCardAdIsomorphicCf := by
  obtain ⟨κ, hc, hh⟩ := h
  have hκ : ℵ₀ ≤ κ := le_of_not_ge fun h' ↦
    hh.not_ge ((power_le_power_left two_ne_zero h').trans_eq two_power_aleph0)
  intro he
  apply hh.not_ge
  refine (PsiSpace.power_eq_of_all_isomorphic hκ hc.le ?_).le
  intro A B ha hb hA hB
  have : T2Space (PsiSpace A) := PsiSpace.t2Space ha.2
  have : T2Space (PsiSpace B) := PsiSpace.t2Space hb.2
  exact nonempty_equiv_of_isomorphic (he A B (OnePoint (PsiSpace A)) (OnePoint (PsiSpace B))
    ∞ ∞ ha hb (hA.trans hB.symm) (hA.trans_lt hc) inferInstance inferInstance
    inferInstance inferInstance (punctured A) (punctured B))

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
