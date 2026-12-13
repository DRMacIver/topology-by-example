/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Polish spaces with countable dispersion sets

The digits in each name give the 31 truth values in the order of the
Polish space study. Each conjunction uses a subset of the properties
that distinguishes that profile under the recorded implications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.PolishProfiles

/-- Polish, strongly infinite-dimensional, with a countable dispersion set, not biconnected,
bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1000010000011000001011010000000; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is not biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, admits a topological group
structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1000010000011000001011010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, with a countable dispersion
set, not biconnected, bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1000010000011000001011010000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is not biconnected,
has no dispersion point, is punctiform, has a countable dispersion set, does not have the
fixed-point property, is homogeneous, is bihomogeneous, is not countable dense homogeneous, admits
a topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1000010000011000001011010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, with a countable dispersion set, not
biconnected, bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1000010000011000001011010000011; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is not biconnected,
has no dispersion point, is punctiform, has a countable dispersion set, does not have the
fixed-point property, is homogeneous, is bihomogeneous, is not countable dense homogeneous, admits
a topological group structure, is not rigid, is not finite-dimensional, and is
countable-dimensional? -/
def PolishProfile1000010000011000001011010000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, with a countable dispersion set, not
biconnected, bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1000010000011000001011010000111; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is not biconnected,
has no dispersion point, is punctiform, has a countable dispersion set, does not have the
fixed-point property, is homogeneous, is bihomogeneous, is not countable dense homogeneous, admits
a topological group structure, is not rigid, does not have dimension at most one, and is
finite-dimensional? -/
def PolishProfile1000010000011000001011010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, with a countable dispersion set, not biconnected, bihomogeneous,
non-CDH, group topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces,
profile 1000010000011000001011010001111; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is not biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, admits a topological group
structure, is not rigid, and has dimension at most one? -/
def PolishProfile1000010000011000001011010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, with a countable dispersion set, not biconnected,
bihomogeneous, CDH, group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1000010000011000001011110000000; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is not biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological group
structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1000010000011000001011110000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, with a countable dispersion
set, not biconnected, bihomogeneous, CDH, group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1000010000011000001011110000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is not biconnected,
has no dispersion point, is punctiform, has a countable dispersion set, does not have the
fixed-point property, is homogeneous, is bihomogeneous, is countable dense homogeneous, admits a
topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1000010000011000001011110000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, with a countable dispersion set, not
biconnected, bihomogeneous, CDH, group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1000010000011000001011110000011; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is not biconnected, has no
dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological
group structure, is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1000010000011000001011110000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, with a countable dispersion set, not
biconnected, bihomogeneous, CDH, group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1000010000011000001011110000111; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is not biconnected, has no
dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological
group structure, is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1000010000011000001011110000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, with a countable dispersion set, not biconnected, bihomogeneous, CDH,
group topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1000010000011000001011110001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is not biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological group
structure, is not rigid, and has dimension at most one? -/
def PolishProfile1000010000011000001011110001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, nonhomogeneous
and nonrigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001000000000000; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, nonhomogeneous and nonrigid, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1001010000011000001000000000001; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
not homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1001010000011000001000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
nonhomogeneous and nonrigid, fixed-point-free continuous self-map [Topology by Example, Polish
Spaces, profile 1001010000011000001000000000011; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is not
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not finite-dimensional, and is
countable-dimensional? -/
def PolishProfile1001010000011000001000000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
nonhomogeneous and nonrigid, fixed-point-free continuous self-map [Topology by Example, Polish
Spaces, profile 1001010000011000001000000000111; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is not
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, does not have dimension at most one, and is
finite-dimensional? -/
def PolishProfile1001010000011000001000000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, nonhomogeneous and nonrigid,
fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001000000001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and has dimension at most one? -/
def PolishProfile1001010000011000001000000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, rigid,
fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001000001000000; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001000001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, rigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces,
profile 1001010000011000001000001000001; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is not
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1001010000011000001000001000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
rigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001000001000011; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011000001000001000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
rigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001000001000111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011000001000001000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, rigid, fixed-point-free
continuous self-map [Topology by Example, Polish Spaces, profile 1001010000011000001000001001111;
Type A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected,
is biconnected, has no dispersion point, is punctiform, has a countable dispersion set, does not
have the fixed-point property, is not homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is rigid, and has dimension at most
one? -/
def PolishProfile1001010000011000001000001001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, homogeneous but
not bihomogeneous, non-CDH, no group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1001010000011000001010000000000; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, homogeneous but not bihomogeneous, non-CDH, no group topology, fixed-point-free
continuous self-map [Topology by Example, Polish Spaces, profile 1001010000011000001010000000001;
Type A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected,
is biconnected, has no dispersion point, is punctiform, has a countable dispersion set, does not
have the fixed-point property, is homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is not rigid, is not
countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001010000011000001010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
homogeneous but not bihomogeneous, non-CDH, no group topology, fixed-point-free continuous
self-map [Topology by Example, Polish Spaces, profile 1001010000011000001010000000011; Type A
(ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected, is
biconnected, has no dispersion point, is punctiform, has a countable dispersion set, does not have
the fixed-point property, is homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is not rigid, is not
finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011000001010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
homogeneous but not bihomogeneous, non-CDH, no group topology, fixed-point-free continuous
self-map [Topology by Example, Polish Spaces, profile 1001010000011000001010000000111; Type A
(ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected, is
biconnected, has no dispersion point, is punctiform, has a countable dispersion set, does not have
the fixed-point property, is homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is not rigid, does not have dimension
at most one, and is finite-dimensional? -/
def PolishProfile1001010000011000001010000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, homogeneous but not
bihomogeneous, non-CDH, no group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1001010000011000001010000001111; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, and has dimension at most one? -/
def PolishProfile1001010000011000001010000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, homogeneous but
not bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1001010000011000001010100000000; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a topological
group structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001010100000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, homogeneous but not bihomogeneous, CDH, no group topology, fixed-point-free
continuous self-map [Topology by Example, Polish Spaces, profile 1001010000011000001010100000001;
Type A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected,
is biconnected, has no dispersion point, is punctiform, has a countable dispersion set, does not
have the fixed-point property, is homogeneous, is not bihomogeneous, is countable dense
homogeneous, does not admit a topological group structure, is not rigid, is not
countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001010000011000001010100000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
homogeneous but not bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001010000011000001010100000011; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not finite-dimensional, and is
countable-dimensional? -/
def PolishProfile1001010000011000001010100000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
homogeneous but not bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001010000011000001010100000111; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a
topological group structure, is not rigid, does not have dimension at most one, and is
finite-dimensional? -/
def PolishProfile1001010000011000001010100000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, homogeneous but not
bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001010100001111; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a topological
group structure, is not rigid, and has dimension at most one? -/
def PolishProfile1001010000011000001010100001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, bihomogeneous,
non-CDH, no group topology, fixed-point-free continuous self-map [Topology by Example, Polish
Spaces, profile 1001010000011000001011000000000; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, does not admit a topological
group structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001011000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, bihomogeneous, non-CDH, no group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001010000011000001011000000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1001010000011000001011000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
bihomogeneous, non-CDH, no group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1001010000011000001011000000011; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, does not admit a topological
group structure, is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011000001011000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
bihomogeneous, non-CDH, no group topology, fixed-point-free continuous self-map [Topology by
Example, Polish Spaces, profile 1001010000011000001011000000111; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, does not admit a topological
group structure, is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011000001011000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, bihomogeneous, non-CDH, no
group topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001011000001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is homogeneous, is
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and has dimension at most one? -/
def PolishProfile1001010000011000001011000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, bihomogeneous,
non-CDH, group topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces,
profile 1001010000011000001011010000000; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, admits a topological group
structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001011010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001010000011000001011010000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is bihomogeneous, is not countable dense homogeneous, admits a
topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1001010000011000001011010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001011010000011; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, admits a topological group
structure, is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011000001011010000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
bihomogeneous, non-CDH, group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001011010000111; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, admits a topological group
structure, is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011000001011010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, bihomogeneous, non-CDH, group
topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001011010001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is homogeneous, is
bihomogeneous, is not countable dense homogeneous, admits a topological group structure, is not
rigid, and has dimension at most one? -/
def PolishProfile1001010000011000001011010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, bihomogeneous,
CDH, no group topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces,
profile 1001010000011000001011100000000; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, does not admit a topological group
structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001011100000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001010000011000001011100000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is bihomogeneous, is countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1001010000011000001011100000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001011100000011; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, does not admit a topological group
structure, is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011000001011100000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
bihomogeneous, CDH, no group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001011100000111; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, does not admit a topological group
structure, is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011000001011100000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, bihomogeneous, CDH, no group
topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001011100001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is homogeneous, is
bihomogeneous, is countable dense homogeneous, does not admit a topological group structure, is
not rigid, and has dimension at most one? -/
def PolishProfile1001010000011000001011100001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, bihomogeneous,
CDH, group topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces,
profile 1001010000011000001011110000000; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological group
structure, is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011000001011110000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, bihomogeneous, CDH, group topology, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001010000011000001011110000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological
group structure, is not rigid, is not countable-dimensional, and is weakly infinite-dimensional?
-/
def PolishProfile1001010000011000001011110000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
bihomogeneous, CDH, group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001011110000011; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological group
structure, is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011000001011110000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
bihomogeneous, CDH, group topology, fixed-point-free continuous self-map [Topology by Example,
Polish Spaces, profile 1001010000011000001011110000111; Type A (ZFC)]. Does there exist a space
that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, does not have the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, admits a topological group
structure, is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011000001011110000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, bihomogeneous, CDH, group
topology, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001010000011000001011110001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, does not have the fixed-point property, is homogeneous, is
bihomogeneous, is countable dense homogeneous, admits a topological group structure, is not rigid,
and has dimension at most one? -/
def PolishProfile1001010000011000001011110001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, nonhomogeneous
and nonrigid, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001000000000000; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011010001000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, nonhomogeneous and nonrigid, fixed point property [Topology by Example, Polish
Spaces, profile 1001010000011010001000000000001; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is not homogeneous, is
not bihomogeneous, is not countable dense homogeneous, does not admit a topological group
structure, is not rigid, is not countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001010000011010001000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
nonhomogeneous and nonrigid, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001000000000011; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011010001000000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
nonhomogeneous and nonrigid, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001000000000111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011010001000000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, nonhomogeneous and nonrigid,
fixed point property [Topology by Example, Polish Spaces, profile 1001010000011010001000000001111;
Type A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected,
is biconnected, has no dispersion point, is punctiform, has a countable dispersion set, has the
fixed-point property, is not homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is not rigid, and has dimension at most
one? -/
def PolishProfile1001010000011010001000000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, rigid, fixed
point property [Topology by Example, Polish Spaces, profile 1001010000011010001000001000000; Type
A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected, is
biconnected, has no dispersion point, is punctiform, has a countable dispersion set, has the
fixed-point property, is not homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is rigid, and is not weakly
infinite-dimensional? -/
def PolishProfile1001010000011010001000001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, rigid, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001000001000001; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, is not countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001010000011010001000001000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
rigid, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001000001000011; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011010001000001000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
rigid, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001000001000111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011010001000001000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, rigid, fixed point property
[Topology by Example, Polish Spaces, profile 1001010000011010001000001001111; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, has the fixed-point property,
is not homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is rigid, and has dimension at most one? -/
def PolishProfile1001010000011010001000001001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, homogeneous but
not bihomogeneous, non-CDH, no group topology, fixed point property [Topology by Example, Polish
Spaces, profile 1001010000011010001010000000000; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011010001010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, homogeneous but not bihomogeneous, non-CDH, no group topology, fixed point
property [Topology by Example, Polish Spaces, profile 1001010000011010001010000000001; Type A
(ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected, is
biconnected, has no dispersion point, is punctiform, has a countable dispersion set, has the
fixed-point property, is homogeneous, is not bihomogeneous, is not countable dense homogeneous,
does not admit a topological group structure, is not rigid, is not countable-dimensional, and is
weakly infinite-dimensional? -/
def PolishProfile1001010000011010001010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
homogeneous but not bihomogeneous, non-CDH, no group topology, fixed point property [Topology by
Example, Polish Spaces, profile 1001010000011010001010000000011; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not finite-dimensional, and is
countable-dimensional? -/
def PolishProfile1001010000011010001010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
homogeneous but not bihomogeneous, non-CDH, no group topology, fixed point property [Topology by
Example, Polish Spaces, profile 1001010000011010001010000000111; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, does not have dimension at most one, and is
finite-dimensional? -/
def PolishProfile1001010000011010001010000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, homogeneous but not
bihomogeneous, non-CDH, no group topology, fixed point property [Topology by Example, Polish
Spaces, profile 1001010000011010001010000001111; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and has dimension at most one? -/
def PolishProfile1001010000011010001010000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, homogeneous but
not bihomogeneous, CDH, no group topology, fixed point property [Topology by Example, Polish
Spaces, profile 1001010000011010001010100000000; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is not
bihomogeneous, is countable dense homogeneous, does not admit a topological group structure, is
not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001010000011010001010100000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, homogeneous but not bihomogeneous, CDH, no group topology, fixed point property
[Topology by Example, Polish Spaces, profile 1001010000011010001010100000001; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
no dispersion point, is punctiform, has a countable dispersion set, has the fixed-point property,
is homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a topological
group structure, is not rigid, is not countable-dimensional, and is weakly infinite-dimensional?
-/
def PolishProfile1001010000011010001010100000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
homogeneous but not bihomogeneous, CDH, no group topology, fixed point property [Topology by
Example, Polish Spaces, profile 1001010000011010001010100000011; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is
homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a topological
group structure, is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011010001010100000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
homogeneous but not bihomogeneous, CDH, no group topology, fixed point property [Topology by
Example, Polish Spaces, profile 1001010000011010001010100000111; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is
homogeneous, is not bihomogeneous, is countable dense homogeneous, does not admit a topological
group structure, is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011010001010100000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, homogeneous but not
bihomogeneous, CDH, no group topology, fixed point property [Topology by Example, Polish Spaces,
profile 1001010000011010001010100001111; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is not
bihomogeneous, is countable dense homogeneous, does not admit a topological group structure, is
not rigid, and has dimension at most one? -/
def PolishProfile1001010000011010001010100001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, bihomogeneous,
non-CDH, no group topology, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001011000000000; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is homogeneous, is bihomogeneous, is
not countable dense homogeneous, does not admit a topological group structure, is not rigid, and
is not weakly infinite-dimensional? -/
def PolishProfile1001010000011010001011000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, bihomogeneous, non-CDH, no group topology, fixed point property [Topology by
Example, Polish Spaces, profile 1001010000011010001011000000001; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is
homogeneous, is bihomogeneous, is not countable dense homogeneous, does not admit a topological
group structure, is not rigid, is not countable-dimensional, and is weakly infinite-dimensional?
-/
def PolishProfile1001010000011010001011000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
bihomogeneous, non-CDH, no group topology, fixed point property [Topology by Example, Polish
Spaces, profile 1001010000011010001011000000011; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011010001011000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
bihomogeneous, non-CDH, no group topology, fixed point property [Topology by Example, Polish
Spaces, profile 1001010000011010001011000000111; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011010001011000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, bihomogeneous, non-CDH, no
group topology, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001011000001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is homogeneous, is bihomogeneous, is
not countable dense homogeneous, does not admit a topological group structure, is not rigid, and
has dimension at most one? -/
def PolishProfile1001010000011010001011000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, biconnected without a dispersion point, bihomogeneous,
CDH, no group topology, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001011100000000; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is homogeneous, is bihomogeneous, is
countable dense homogeneous, does not admit a topological group structure, is not rigid, and is
not weakly infinite-dimensional? -/
def PolishProfile1001010000011010001011100000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, biconnected without a
dispersion point, bihomogeneous, CDH, no group topology, fixed point property [Topology by
Example, Polish Spaces, profile 1001010000011010001011100000001; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has no dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is
homogeneous, is bihomogeneous, is countable dense homogeneous, does not admit a topological group
structure, is not rigid, is not countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001010000011010001011100000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, biconnected without a dispersion point,
bihomogeneous, CDH, no group topology, fixed point property [Topology by Example, Polish Spaces,
profile 1001010000011010001011100000011; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is
bihomogeneous, is countable dense homogeneous, does not admit a topological group structure, is
not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001010000011010001011100000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, biconnected without a dispersion point,
bihomogeneous, CDH, no group topology, fixed point property [Topology by Example, Polish Spaces,
profile 1001010000011010001011100000111; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has no dispersion point, is
punctiform, has a countable dispersion set, has the fixed-point property, is homogeneous, is
bihomogeneous, is countable dense homogeneous, does not admit a topological group structure, is
not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001010000011010001011100000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, biconnected without a dispersion point, bihomogeneous, CDH, no group
topology, fixed point property [Topology by Example, Polish Spaces, profile
1001010000011010001011100001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has no dispersion point, is punctiform,
has a countable dispersion set, has the fixed-point property, is homogeneous, is bihomogeneous, is
countable dense homogeneous, does not admit a topological group structure, is not rigid, and has
dimension at most one? -/
def PolishProfile1001010000011010001011100001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, with a dispersion point, nonhomogeneous and nonrigid,
fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000000000000; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001110000011000001000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, with a dispersion point,
nonhomogeneous and nonrigid, fixed-point-free continuous self-map [Topology by Example, Polish
Spaces, profile 1001110000011000001000000000001; Type A (ZFC)]. Does there exist a space that is
completely metrizable, is separable, is connected, is biconnected, has a dispersion point, is
punctiform, has a countable dispersion set, does not have the fixed-point property, is not
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is not rigid, is not countable-dimensional, and is weakly
infinite-dimensional? -/
def PolishProfile1001110000011000001000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, with a dispersion point, nonhomogeneous
and nonrigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000000000011; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001110000011000001000000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, with a dispersion point, nonhomogeneous
and nonrigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000000000111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001110000011000001000000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, with a dispersion point, nonhomogeneous and nonrigid,
fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000000001111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, and has dimension at most one? -/
def PolishProfile1001110000011000001000000001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, strongly infinite-dimensional, with a dispersion point, rigid, fixed-point-free
continuous self-map [Topology by Example, Polish Spaces, profile 1001110000011000001000001000000;
Type A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected,
is biconnected, has a dispersion point, is punctiform, has a countable dispersion set, does not
have the fixed-point property, is not homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is rigid, and is not weakly
infinite-dimensional? -/
def PolishProfile1001110000011000001000001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, with a dispersion point,
rigid, fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000001000001; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, is not countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001110000011000001000001000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, with a dispersion point, rigid,
fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000001000011; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, is not finite-dimensional, and is countable-dimensional? -/
def PolishProfile1001110000011000001000001000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, with a dispersion point, rigid,
fixed-point-free continuous self-map [Topology by Example, Polish Spaces, profile
1001110000011000001000001000111; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, does not have the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, does not have dimension at most one, and is finite-dimensional? -/
def PolishProfile1001110000011000001000001000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, with a dispersion point, rigid, fixed-point-free continuous self-map
[Topology by Example, Polish Spaces, profile 1001110000011000001000001001111; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
a dispersion point, is punctiform, has a countable dispersion set, does not have the fixed-point
property, is not homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not
admit a topological group structure, is rigid, and has dimension at most one? -/
def PolishProfile1001110000011000001000001001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologyByExample.DimAtMostOneSpace X

/-- Polish, weakly infinite-dimensional but not countable-dimensional, with a dispersion point,
nonhomogeneous and nonrigid, fixed point property [Topology by Example, Polish Spaces, profile
1001110000011010001000000000001; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is not rigid, is not countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001110000011010001000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, strongly infinite-dimensional, with a dispersion point, rigid, fixed point property
[Topology by Example, Polish Spaces, profile 1001110000011010001000001000000; Type A (ZFC)]. Does
there exist a space that is completely metrizable, is separable, is connected, is biconnected, has
a dispersion point, is punctiform, has a countable dispersion set, has the fixed-point property,
is not homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is rigid, and is not weakly infinite-dimensional? -/
def PolishProfile1001110000011010001000001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- Polish, weakly infinite-dimensional but not countable-dimensional, with a dispersion point,
rigid, fixed point property [Topology by Example, Polish Spaces, profile
1001110000011010001000001000001; Type A (ZFC)]. Does there exist a space that is completely
metrizable, is separable, is connected, is biconnected, has a dispersion point, is punctiform, has
a countable dispersion set, has the fixed-point property, is not homogeneous, is not
bihomogeneous, is not countable dense homogeneous, does not admit a topological group structure,
is rigid, is not countable-dimensional, and is weakly infinite-dimensional? -/
def PolishProfile1001110000011010001000001000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish, countable-dimensional of infinite dimension, with a dispersion point, rigid, fixed
point property [Topology by Example, Polish Spaces, profile 1001110000011010001000001000011; Type
A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected, is
biconnected, has a dispersion point, is punctiform, has a countable dispersion set, has the
fixed-point property, is not homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is rigid, is not finite-dimensional,
and is countable-dimensional? -/
def PolishProfile1001110000011010001000001000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.CountableDimensionalSpace X

/-- Polish, finite-dimensional of dimension at least two, with a dispersion point, rigid, fixed
point property [Topology by Example, Polish Spaces, profile 1001110000011010001000001000111; Type
A (ZFC)]. Does there exist a space that is completely metrizable, is separable, is connected, is
biconnected, has a dispersion point, is punctiform, has a countable dispersion set, has the
fixed-point property, is not homogeneous, is not bihomogeneous, is not countable dense
homogeneous, does not admit a topological group structure, is rigid, does not have dimension at
most one, and is finite-dimensional? -/
def PolishProfile1001110000011010001000001000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X

/-- Polish, one-dimensional, with a dispersion point, rigid, fixed point property [Topology by
Example, Polish Spaces, profile 1001110000011010001000001001111; Type A (ZFC)]. Does there exist a
space that is completely metrizable, is separable, is connected, is biconnected, has a dispersion
point, is punctiform, has a countable dispersion set, has the fixed-point property, is not
homogeneous, is not bihomogeneous, is not countable dense homogeneous, does not admit a
topological group structure, is rigid, and has dimension at most one? -/
def PolishProfile1001110000011010001000001001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BiconnectedSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologyByExample.DimAtMostOneSpace X

end TopologyByExample.OpenProblems.PolishProfiles
