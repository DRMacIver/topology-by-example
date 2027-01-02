/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductSentence

/-!
# Consistency of a small open splitting number (TBE-OP-11791)

Relative to a supercompact cardinal, it is consistent that the open splitting number is smaller
than the least weight of an infinite compact Hausdorff space without nontrivial convergent
sequences. This is Question 6.2 of Brian and Dow in the form recorded in the catalogue.

The hypothesis `ProductModel.AmbientFinal` says that the universe has a regular uncountable cardinal
`ν`, countably many smaller regular cardinals with a bounded product, a tower of length `ν` without
separated cuts and a splitting family of size `ν`. It is expressed by a closed sentence which holds
in some countable transitive model as soon as some countable transitive model has a supercompact
cardinal. In ZFC it implies the comparison.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.CondensedTopology

open Forcing

/-- The hypothesis on the universe implies the comparison of the two cardinals. -/
theorem tbeOp11791 : ProductModel.AmbientFinal → OpenSplittingLtMinNoConvSeqWeight :=
  ProductModel.openSplitting_lt_of_ambientFinal

/-- The hypothesis is consistent relative to a supercompact cardinal. -/
def tbeOp11791Consistent : ConsistentRelativeToSupercompact ProductModel.AmbientFinal :=
  ProductModel.ambientFinalConsistent

assert_standard_axioms tbeOp11791
assert_standard_axioms tbeOp11791Consistent
assert_standard_axioms ProductModel.exists_model

end TopologyByExample.OpenProblems.CondensedTopology
