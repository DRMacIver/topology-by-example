/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.CountablyParacompactSeparation

/-!
# Fleissner: under `CH`, separable countably paracompact spaces are collectionwise Hausdorff

By Fleissner's lemma a closed discrete subset of a separable countably paracompact space has
cardinality less than `𝔠`, so under the continuum hypothesis it is countable, and a countable
closed discrete set in a Hausdorff countably paracompact space is separated by pairwise disjoint
open sets (`CountablyParacompactSpace.exists_pairwise_disjoint_of_separableSpace_of_ch`).
This proves the statement of TBE-OP-1700 under `CH`, certified by
`TopologyByExample.Forcing.chIndependentOfZFC`; first countability is not needed. Together with
the Niemytzki plane over a `Q`-set of size `ℵ₁` (`NiemytzkiQSet.not_op1700`), the statement is
independent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FleissnerSeparableCountablyParacompact

/-- TBE-OP-1700: under `CH`, separable first-countable countably paracompact Hausdorff spaces are
collectionwise Hausdorff. -/
theorem op1700 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit1SetTheoretic.TallSeparableCountablyParacompactCwn := by
  intro X _ _ _ _ _ D hDc hDd
  have := hDd.to_subtype
  exact CountablyParacompactSpace.exists_pairwise_disjoint_of_separableSpace_of_ch hCH hDc

end TopologyByExample.OpenProblems.Solutions.FleissnerSeparableCountablyParacompact
