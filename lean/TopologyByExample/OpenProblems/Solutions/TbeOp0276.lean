/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0276.Tensor
public import TopologyByExample.OpenProblems.Solutions.TbeOp0276.Antichain

/-!
# TBE-OP-0276: every finite partial order embeds in the Rudin–Keisler order

Hart and van Mill (Open problems on `βω`, Problem 61) ask whether every finite partially ordered
set embeds in the Rudin–Keisler order on the free ultrafilters on `ℕ`. N. L. Poliakov and
D. I. Saveliev, *On embedding of partially ordered sets in (βω, ≤RK)*, arXiv:2511.19354 (an
unrefereed preprint; version 4 was read), answer yes in ZFC (Theorem 3 with Lemma 4); they recall
that the answer was known under the continuum hypothesis, from work of Blass, even for countable
partial orders. If `u₀, …, uₙ₋₁` are weak P-points that are pairwise Rudin–Keisler incomparable,
the Fubini products over the lower sets of an `n`-element partial order give an embedding,
because a weak P-point below a Fubini product lies below one of its factors (their Theorem 2).

The paper takes the incomparable weak P-points from a theorem of Simon (not read). We prove the
finite case needed here ourselves (`Antichain`, `Incomparable`): a simultaneous version of
Kunen's linked-family construction of OK ultrafilters (`MultiRecursion`), reusing the library's
formalisation of that construction, yields `n` OK ultrafilters none of which is an image of
another, and OK ultrafilters are weak P-points. The product argument is in `Tensor`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

/-- Every finite partial order embeds in the Rudin–Keisler order on the free ultrafilters on `ℕ`
(Poliakov–Saveliev, answering Hart–van Mill, Problem 61). -/
theorem proved : BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder :=
  everyFinitePosetEmbeds_of_antichains exists_weakP_rk_antichain

end TopologyByExample.OpenProblems.Solutions.TbeOp0276
