/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SimonTironiMooreExtension
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Resolution of TBE-OP-3677 (Reed's Problem 5.2 on pseudocompact Moore extensions)

Applies Theorem 2.4 of P. Simon and G. Tironi, *First countable extensions of regular spaces*,
Proc. Amer. Math. Soc. 132 (2004), no. 9, 2783–2792 (formalized in
`TopologyByExample.Theorems.SimonTironiMooreExtension`) to prove
`ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore`: every locally compact, separable
Moore space embeds densely in a pseudocompact Moore space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit1SetTheoretic
open TopologyByExample.SimonTironiMoore

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3677

/-- Every locally compact, separable Moore space embeds densely into a pseudocompact Moore space
(Simon–Tironi 2004, Theorem 2.4; resolves Reed's Problem 5.2, `TBE-OP-3677`). -/
theorem proved : ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore := by
  intro X _ ⟨hreg, ht1, 𝒢, hcov, hdev⟩ hlc hsep
  obtain ⟨Y, instY, e, hregY, ht1Y, ⟨ℋ, hcovY, hdevY⟩, hpseudoY, hemb, hdense⟩ :=
    exists_pseudocompact_moore_extension X 𝒢 hcov hdev
  exact ⟨Y, instY, e, ⟨hregY, ht1Y, ℋ, hcovY, hdevY⟩, hpseudoY, hemb, hdense⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3677
