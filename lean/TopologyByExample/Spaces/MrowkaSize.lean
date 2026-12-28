/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MrowkaDevelop
import TopologyByExample.Theorems.OrderedOrbitCounts

/-!
# Size and height of the compactified Cantor tree

The nodes are countable and the tips are indexed by a set of size ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.MrowkaDevelop

open MrowkaQSetConstruction

/-- The tree with ℵ₁ tips has size ℵ₁. -/
theorem cardinality : #(MrowkaQSet cantorQ) = aleph 1 := by
  rw [mk_congr MrowkaQSet.equivSum, mk_sum, lift_id, lift_id, cantorQ_card]
  exact add_eq_right aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)

/-- One extra point leaves the cardinality unchanged. -/
theorem compact_cardinality : #(OnePoint (MrowkaQSet cantorQ)) = aleph 1 := by
  change #(Option (MrowkaQSet cantorQ)) = _
  rw [mk_option, cardinality, add_one_eq aleph0_lt_aleph_one.le]

/-- The compactified tree has finite Cantor–Bendixson rank. -/
theorem compact_rank : FiniteCantorBendixsonRankSpace (OnePoint (MrowkaQSet cantorQ)) :=
  onePoint_finiteRank_iff.mpr finite_rank

end TopologyByExample.MrowkaDevelop
