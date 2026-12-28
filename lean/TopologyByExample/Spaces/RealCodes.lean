/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedLeftRay
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A subspace of the real line of cardinality aleph one

Take the range of the real codes used in the left-ray example
with its ordinary subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.RealCodes

/-- A set of reals indexed by the countable ordinals. -/
abbrev Space := ↥(range CodedLeftRay.code)

theorem cardinality : #Space = aleph 1 :=
  (mk_range_eq CodedLeftRay.code CodedLeftRay.code.injective).trans CodedLeftRay.cardinality

theorem uncountable : Uncountable Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq cardinality.symm)

theorem embeddable : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

end TopologyByExample.RealCodes
