/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointMad
public import TopologyByExample.Theorems.FilterWords.FirstLevel
public import TopologyByExample.Theorems.FilterWords.Involution
public import TopologyByExample.Theorems.FilterWords.FiniteChoices

/-!
# Symmetry of the countable ideal trees

The summable, product and almost disjoint ideals give homogeneous
trees admitting homeomorphisms without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

/-- The summable tree admits arbitrary ordered pair matchings. -/
theorem summable_pairs : StronglyTwoHomogeneousSpace SummableTree :=
  strongly_two_homogeneous noLimit_summableFilter.ne

/-- Star neighbourhoods witness monotone normality. -/
theorem summable_monotone : MonotonicallyNormalSpace SummableTree :=
  monotonically_normal noLimit_summableFilter.ne

/-- The summable tree has a homeomorphism without fixed points. -/
theorem summable_fixed : ¬ HomeomorphismFixedPointProperty SummableTree :=
  no_fixed_point_property noLimit_summableFilter.ne

/-- The product tree admits arbitrary ordered pair matchings. -/
theorem product_pairs : StronglyTwoHomogeneousSpace ProductTree :=
  strongly_two_homogeneous noLimit_productFilter.ne

/-- Star neighbourhoods witness monotone normality. -/
theorem product_monotone : MonotonicallyNormalSpace ProductTree :=
  monotonically_normal noLimit_productFilter.ne

/-- The product tree has a homeomorphism without fixed points. -/
theorem product_fixed : ¬ HomeomorphismFixedPointProperty ProductTree :=
  no_fixed_point_property noLimit_productFilter.ne

/-- The first level fails to be closed. -/
theorem product_nodec : ¬ NodecSpace ProductTree := not_nodec

/-- The family tree admits arbitrary ordered pair matchings. -/
theorem family_pairs : StronglyTwoHomogeneousSpace FamilyTree :=
  strongly_two_homogeneous (noLimit_familyFilter maximal_infiniteMADFamily).ne

/-- Star neighbourhoods witness monotone normality. -/
theorem family_monotone : MonotonicallyNormalSpace FamilyTree :=
  monotonically_normal (noLimit_familyFilter maximal_infiniteMADFamily).ne

/-- The family tree has a homeomorphism without fixed points. -/
theorem family_fixed : ¬ HomeomorphismFixedPointProperty FamilyTree :=
  no_fixed_point_property (noLimit_familyFilter maximal_infiniteMADFamily).ne

/-- The first level fails to be closed. -/
theorem family_nodec : ¬ NodecSpace FamilyTree := not_nodec

/-- One selected cone per child witnesses failure of extremal disconnectedness. -/
theorem product_extremal : ¬ ExtremallyDisconnected ProductTree :=
  not_extremal noLimit_productFilter.ne

end TopologyByExample.FilterTree
