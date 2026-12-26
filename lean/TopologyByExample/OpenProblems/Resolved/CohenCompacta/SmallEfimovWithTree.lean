/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.SouslinTree
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.WeissCountablyCompact
import TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# A small Efimov compactum together with a binary Souslin tree

Deklan Webster's compactum from `CohenCompacta.Profiles` exists whenever the hypothesis of
`CohenCompacta.SouslinTree` holds, and that hypothesis also supplies the tree and the equality
2^ℵ₁ = 𝔠. Hence all the requirements of TBE-OP-11589 hold in one model, certified by
`Forcing.SmallSplitting.consistentWithTree`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.Forcing.SmallSplitting

open OpenProblems.FrontierMined

/-- **TBE-OP-11589**: the Cohen hypothesis with a binary Souslin tree gives the tree, the equality
2^ℵ₁ = 𝔠 and a small hereditarily separable Efimov compactum. -/
public theorem op11589 (h : CohenTreeHypothesis) : SmallEfimovWithSouslinTree := by
  obtain ⟨h, ht, -⟩ := h
  have hp : 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 := (realHypothesis h).1
  obtain ⟨X, t, hc, h2, hx, hn, hs, -, hh, hz⟩ := op5935 h
  refine ⟨ht, hp, X, t, hc, h2, ?_, ?_, hz, ?_,
    CompactHausdorff.hereditarilySeparable_countablyTight, hs, hh⟩
  · by_contra hf
    have := not_infinite_iff_finite.mp hf
    exact hn inferInstance
  · rw [← Cardinal.le_def]
    refine hx.trans ?_
    rw [← hp]
    simp [OmegaOne.mk_eq_aleph_one]
  · exact CompactHausdorff.hereditarilySeparable_separable

end TopologyByExample.Forcing.SmallSplitting
