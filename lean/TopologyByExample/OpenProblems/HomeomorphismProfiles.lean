/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Spaces with prescribed homeomorphism actions

The digits in each name give the 23 truth values in the order of the
homeomorphism group study. Each conjunction uses a subset of the properties
that distinguishes that profile under the recorded implications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.HomeomorphismProfiles

/-- Connected nonmetrizable compact Hausdorff spaces with nontorsion homeomorphism group,
homogeneous, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00000110001110001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a torsion homeomorphism group, is homogeneous, is not
bihomogeneous, has the homeomorphism fixed-point property, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00000110001110001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with nontorsion homeomorphism group, homogeneous, HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00000110001110001111100; Type A
(ZFC)]. Does there exist a connected compact metrizable space that does not have a torsion
homeomorphism group, is homogeneous, is not bihomogeneous, and has the homeomorphism fixed-point
property? -/
def HomeomorphismProfile00000110001110001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X

/-- Connected nonmetrizable compact Hausdorff spaces with nontorsion homeomorphism group,
homogeneous, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00000110001110101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a torsion homeomorphism group, is homogeneous, is not
bihomogeneous, has the homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00000110001110101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with nontorsion homeomorphism group, strongly
2-homogeneous, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00000111101100001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a torsion homeomorphism group, is strongly 2-homogeneous, does
not have the homeomorphism fixed-point property, is not strongly locally homogeneous, is not
countable dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00000111101100001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with nontorsion homeomorphism group, strongly
2-homogeneous, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00000111101100101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a torsion homeomorphism group, is strongly 2-homogeneous, does
not have the homeomorphism fixed-point property, is not strongly locally homogeneous, is countable
dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00000111101100101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with nontorsion homeomorphism group, strongly
2-homogeneous, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00000111101110001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a torsion homeomorphism group, is strongly 2-homogeneous, has
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00000111101110001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable compact Hausdorff spaces with nontorsion homeomorphism group, strongly
2-homogeneous, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00000111101110101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a torsion homeomorphism group, is strongly 2-homogeneous, has
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00000111101110101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001100001000001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not
have the homeomorphism fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001000001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected compact metrizable spaces with torsion homeomorphism group, a nonopen orbit, no
HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001000001110100; Type A
(ZFC)]. Does there exist a disconnected compact metrizable space that does not have a countable
homeomorphism group, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, and does
not have the homeomorphism fixed-point property? -/
def HomeomorphismProfile00001100001000001110100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001100001000001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not
have the homeomorphism fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001000001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, a nonopen orbit, no
HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001000001111100; Type A
(ZFC)]. Does there exist a connected compact metrizable space that does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has finitely many homeomorphism orbits,
does not have open homeomorphism orbits, and does not have the homeomorphism fixed-point property?
-/
def HomeomorphismProfile00001100001000001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001100001000101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not
have the homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001000101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile 00001100001000101111000;
Type A (ZFC)]. Does there exist a connected nonmetrizable compact Hausdorff space that does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has finitely many
homeomorphism orbits, does not have open homeomorphism orbits, does not have the homeomorphism
fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001000101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001100001010001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, has the
homeomorphism fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001010001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected compact metrizable spaces with torsion homeomorphism group, a nonopen orbit,
HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001010001110100; Type A
(ZFC)]. Does there exist a disconnected compact metrizable space that does not have a countable
homeomorphism group, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, and has
the homeomorphism fixed-point property? -/
def HomeomorphismProfile00001100001010001110100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001010001111000;
Type A (ZFC)]. Does there exist a connected nonmetrizable compact Hausdorff space that does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has finitely many
homeomorphism orbits, does not have open homeomorphism orbits, has the homeomorphism fixed-point
property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001010001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, a nonopen orbit, HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001010001111100; Type A
(ZFC)]. Does there exist a connected compact metrizable space that does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has finitely many homeomorphism orbits,
does not have open homeomorphism orbits, and has the homeomorphism fixed-point property? -/
def HomeomorphismProfile00001100001010001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001100001010101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has finitely many homeomorphism orbits, does not have open homeomorphism orbits, has the
homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001010101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile 00001100001010101111000; Type
A (ZFC)]. Does there exist a connected nonmetrizable compact Hausdorff space that does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has finitely many homeomorphism
orbits, does not have open homeomorphism orbits, has the homeomorphism fixed-point property, and
is countable dense homogeneous? -/
def HomeomorphismProfile00001100001010101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001100001100001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that does not have an abelian homeomorphism group, has a torsion homeomorphism
group, is not homogeneous, has open homeomorphism orbits, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00001100001100001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected compact metrizable spaces with torsion homeomorphism group, open orbits, no HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001100001110100; Type A
(ZFC)]. Does there exist a disconnected compact metrizable space that does not have an abelian
homeomorphism group, has a torsion homeomorphism group, is not homogeneous, has open homeomorphism
orbits, does not have the homeomorphism fixed-point property, and is not strongly locally
homogeneous? -/
def HomeomorphismProfile00001100001100001110100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile 00001100001100101110000;
Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact Hausdorff space that does not
have an abelian homeomorphism group, has a torsion homeomorphism group, is not homogeneous, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001100101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, no HFPP, not CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001100001101001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is not homogeneous, does not have the
homeomorphism fixed-point property, is strongly locally homogeneous, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00001100001101001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, no HFPP, CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001100001101101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is not homogeneous, does not have the
homeomorphism fixed-point property, is strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001100001101101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001110001110000;
Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact Hausdorff space that does not
have an abelian homeomorphism group, has a torsion homeomorphism group, is not homogeneous, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001110001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected compact metrizable spaces with torsion homeomorphism group, open orbits, HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00001100001110001110100; Type A
(ZFC)]. Does there exist a disconnected compact metrizable space that does not have an abelian
homeomorphism group, has a torsion homeomorphism group, is not homogeneous, has open homeomorphism
orbits, has the homeomorphism fixed-point property, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00001100001110001110100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile 00001100001110101110000;
Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact Hausdorff space that does not
have an abelian homeomorphism group, has a torsion homeomorphism group, is not homogeneous, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001110101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, HFPP, not CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001100001111001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is not homogeneous, has the homeomorphism
fixed-point property, is strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001111001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, open
orbits, HFPP, CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001100001111101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is not homogeneous, has the homeomorphism
fixed-point property, is strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001111101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
homogeneous, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001110001100001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is homogeneous, is not bihomogeneous, is
not uniquely homogeneous, does not have the homeomorphism fixed-point property, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00001110001100001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected compact metrizable spaces with torsion homeomorphism group, homogeneous, no HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00001110001100001110100; Type A
(ZFC)]. Does there exist a disconnected compact metrizable space that has a torsion homeomorphism
group, is homogeneous, is not bihomogeneous, is not uniquely homogeneous, and does not have the
homeomorphism fixed-point property? -/
def HomeomorphismProfile00001110001100001110100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
homogeneous, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001110001100001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is homogeneous, is not bihomogeneous, is
not uniquely homogeneous, does not have the homeomorphism fixed-point property, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00001110001100001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, homogeneous, no HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00001110001100001111100; Type A
(ZFC)]. Does there exist a connected compact metrizable space that has a torsion homeomorphism
group, is homogeneous, is not bihomogeneous, is not uniquely homogeneous, and does not have the
homeomorphism fixed-point property? -/
def HomeomorphismProfile00001110001100001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
homogeneous, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001110001100101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is homogeneous, is not bihomogeneous, is
not uniquely homogeneous, does not have the homeomorphism fixed-point property, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001110001100101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
homogeneous, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001110001100101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is homogeneous, is not bihomogeneous, is
not uniquely homogeneous, does not have the homeomorphism fixed-point property, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001110001100101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
homogeneous, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001110001110001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is homogeneous, is not bihomogeneous, has
the homeomorphism fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001110001110001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, homogeneous, HFPP, not
CDH [Topology by Example, Homeomorphism Groups, profile 00001110001110001111100; Type A (ZFC)].
Does there exist a connected compact metrizable space that has a torsion homeomorphism group, is
homogeneous, is not bihomogeneous, and has the homeomorphism fixed-point property? -/
def HomeomorphismProfile00001110001110001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
homogeneous, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001110001110101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is homogeneous, is not bihomogeneous, has
the homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00001110001110101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001111001100001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not uniquely
homogeneous, does not have the homeomorphism fixed-point property, is not strongly locally
homogeneous, is not countable dense homogeneous, and does not admit a topological group structure?
-/
def HomeomorphismProfile00001111001100001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected compact metrizable spaces with torsion homeomorphism group, bihomogeneous, no
HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001111001100001110100; Type A
(ZFC)]. Does there exist a disconnected compact metrizable space that has a torsion homeomorphism
group, is bihomogeneous, is not uniquely homogeneous, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, and does not admit a topological group structure?
-/
def HomeomorphismProfile00001111001100001110100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001111001100001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not strongly
2-homogeneous, is not uniquely homogeneous, does not have the homeomorphism fixed-point property,
is not countable dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111001100001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, bihomogeneous, no HFPP,
not CDH [Topology by Example, Homeomorphism Groups, profile 00001111001100001111100; Type A
(ZFC)]. Does there exist a connected compact metrizable space that has a torsion homeomorphism
group, is bihomogeneous, is not strongly 2-homogeneous, is not uniquely homogeneous, does not have
the homeomorphism fixed-point property, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111001100001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001111001100101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not uniquely
homogeneous, does not have the homeomorphism fixed-point property, is not strongly locally
homogeneous, is countable dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111001100101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001111001100101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not strongly
2-homogeneous, is not uniquely homogeneous, does not have the homeomorphism fixed-point property,
is countable dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111001100101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, no HFPP, not CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111001101001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not strongly
2-homogeneous, does not have the homeomorphism fixed-point property, is strongly locally
homogeneous, is not countable dense homogeneous, and does not admit a topological group structure?
-/
def HomeomorphismProfile00001111001101001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, no HFPP, CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111001101101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not strongly
2-homogeneous, does not have the homeomorphism fixed-point property, is strongly locally
homogeneous, is countable dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111001101101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001111001110001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not strongly
2-homogeneous, has the homeomorphism fixed-point property, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00001111001110001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, bihomogeneous, HFPP, not
CDH [Topology by Example, Homeomorphism Groups, profile 00001111001110001111100; Type A (ZFC)].
Does there exist a connected compact metrizable space that has a torsion homeomorphism group, is
bihomogeneous, is not strongly 2-homogeneous, and has the homeomorphism fixed-point property? -/
def HomeomorphismProfile00001111001110001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group,
bihomogeneous, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001111001110101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is bihomogeneous, is not strongly
2-homogeneous, has the homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00001111001110101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001111101100001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is strongly 2-homogeneous, does not have
the homeomorphism fixed-point property, is not strongly locally homogeneous, is not countable
dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111101100001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, strongly 2-homogeneous,
no HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001111101100001111100; Type
A (ZFC)]. Does there exist a connected compact metrizable space that has a torsion homeomorphism
group, is strongly 2-homogeneous, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111101100001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, no HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101100101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is strongly 2-homogeneous, does not have
the homeomorphism fixed-point property, is not strongly locally homogeneous, is countable dense
homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111101100101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, no HFPP, not CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111101101001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is strongly 2-homogeneous, does not have
the homeomorphism fixed-point property, is not countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00001111101101001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, no HFPP, not CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111101101001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, does not have the homeomorphism
fixed-point property, is strongly locally homogeneous, is not countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001111101101001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, no HFPP, CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111101101101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is strongly 2-homogeneous, does not have
the homeomorphism fixed-point property, is countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00001111101101101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, no HFPP, CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111101101101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a countable homeomorphism group, has a torsion homeomorphism
group, does not have the homeomorphism fixed-point property, is strongly locally homogeneous, is
countable dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00001111101101101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is strongly 2-homogeneous, has the
homeomorphism fixed-point property, is not strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00001111101110001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected compact metrizable spaces with torsion homeomorphism group, strongly 2-homogeneous,
HFPP, not CDH [Topology by Example, Homeomorphism Groups, profile 00001111101110001111100; Type A
(ZFC)]. Does there exist a connected compact metrizable space that has a torsion homeomorphism
group, is strongly 2-homogeneous, has the homeomorphism fixed-point property, and is not strongly
locally homogeneous? -/
def HomeomorphismProfile00001111101110001111100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, HFPP, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, is strongly 2-homogeneous, has the
homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001111101110101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, HFPP, not CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111101111001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has a torsion homeomorphism group, has the homeomorphism fixed-point
property, is strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001111101111001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, strongly
2-homogeneous, HFPP, CDH, SLH [Topology by Example, Homeomorphism Groups, profile
00001111101111101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that does not have a countable homeomorphism group, has a torsion homeomorphism
group, has the homeomorphism fixed-point property, is strongly locally homogeneous, and is
countable dense homogeneous? -/
def HomeomorphismProfile00001111101111101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, no HFPP, not CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001000001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not have the
homeomorphism fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001000001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, no HFPP, not CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001000001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not have the
homeomorphism fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001000001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, no HFPP, CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001000101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not have the
homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001000101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, no HFPP, CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001000101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, does not have the
homeomorphism fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001000101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, HFPP, not CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001010001110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, has the homeomorphism
fixed-point property, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001010001110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, HFPP, not CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001010001111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, has the homeomorphism fixed-point property, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00011100001010001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a
nonopen orbit, HFPP, CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001010101110000; Type A (ZFC)]. Does there exist a disconnected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, has the homeomorphism
fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001010101110000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable compact Hausdorff spaces with torsion homeomorphism group, a nonopen
orbit, HFPP, CDH, abelian [Topology by Example, Homeomorphism Groups, profile
00011100001010101111000; Type A (ZFC)]. Does there exist a connected nonmetrizable compact
Hausdorff space that has an abelian homeomorphism group, has a torsion homeomorphism group, has
finitely many homeomorphism orbits, does not have open homeomorphism orbits, has the homeomorphism
fixed-point property, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001010101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian
nontorsion homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000010011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, does not have a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000010011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000010011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000010011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000010011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian
nontorsion homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000010011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, does not have a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000010011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000010011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000010011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000110011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian
nontorsion homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000110011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100001111000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00000110011100001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000110011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian
nontorsion homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000110011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000110011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian nontorsion
homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00000110011100101111000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00000110011100101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001010011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001010011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion
of exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001010011100001101000; Type A (ZFC)]. Does there exist a space
that is uniquely homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a
countable homeomorphism group, does not have an abelian homeomorphism group, has a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00001010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian torsion of exponent
greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001010011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001010011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001010011100101001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001010011100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001010011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001010011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion
of exponent greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001010011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001010011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian torsion of exponent
greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups,
profile 00001010011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001010011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001110011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001110011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion
of exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has a compact-open topological homeomorphism group, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00001110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian torsion of exponent
greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001110011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001110011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100001111000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001110011100001111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100101001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001110011100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001110011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion
of exponent greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has a compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001110011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable nonabelian torsion of exponent
greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00001110011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001110011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable nonabelian torsion of
exponent greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00001110011100101111000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00001110011100101111000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00010010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00010010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00010010011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, has
an abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00010010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile
00010010011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00010010011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile
00010010011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, has
an abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00010010011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile
00010010011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00010010011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00010110011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, has a compact-open topological
homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00010110011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00010110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, has
an abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00010110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00010110011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00010110011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00010110011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, has a compact-open topological
homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00010110011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00010110011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, does not have a countable homeomorphism group, has
an abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00010110011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian nontorsion
homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00010110011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00010110011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011010011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, does not have a compact-open topological homeomorphism group, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00011010011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00011010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, does
not have a compact-open topological homeomorphism group, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00011010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011010011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, does not have a compact-open topological homeomorphism group, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00011010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00011010011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, does not have a compact-open topological homeomorphism group, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00011010011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00011010011100101001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, does not have a compact-open topological homeomorphism group, and is countable
dense homogeneous? -/
def HomeomorphismProfile00011010011100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups,
profile 00011010011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, does
not have a compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00011010011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00011010011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, does not have a compact-open topological homeomorphism group, and is countable
dense homogeneous? -/
def HomeomorphismProfile00011010011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, no COG, CDH [Topology by Example, Homeomorphism Groups,
profile 00011010011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, does not have a compact-open topological homeomorphism group, and is countable
dense homogeneous? -/
def HomeomorphismProfile00011010011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism
group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00011011011100001001000;
Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is not compact, is not
Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, is bihomogeneous, does not have a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011011011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism group,
no COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00011011011100001011000; Type A
(ZFC)]. Does there exist a space that is uniquely homogeneous, is compact, is not Hausdorff, is
T₁, does not have a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, does not have a compact-open topological
homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011011011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable Boolean
homeomorphism group, no COG, no CDH, no compatible group [Topology by Example, Homeomorphism
Groups, profile 00011011011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is
bihomogeneous, does not have a compact-open topological homeomorphism group, is not countable
dense homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00011011011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism
group, no COG, CDH [Topology by Example, Homeomorphism Groups, profile 00011011011100101001000;
Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is not compact, is not
Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, is bihomogeneous, does not have a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00011011011100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism group,
no COG, CDH [Topology by Example, Homeomorphism Groups, profile 00011011011100101011000; Type A
(ZFC)]. Does there exist a space that is uniquely homogeneous, is compact, is not Hausdorff, is
T₁, does not have a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, does not have a compact-open topological
homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00011011011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable Boolean
homeomorphism group, no COG, CDH, no compatible group [Topology by Example, Homeomorphism Groups,
profile 00011011011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is
bihomogeneous, does not have a compact-open topological homeomorphism group, is countable dense
homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00011011011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable Boolean homeomorphism group, no
COG, CDH, no compatible group [Topology by Example, Homeomorphism Groups, profile
00011011011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is bihomogeneous, does not have a
compact-open topological homeomorphism group, is countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00011011011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011110011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, has a compact-open topological homeomorphism group, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00011110011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00011110011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011110011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, has a compact-open topological homeomorphism group, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00011110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00011110011100001101100; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, has a compact-open topological homeomorphism group, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00011110011100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00011110011100101001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, has a compact-open topological homeomorphism group, and is countable dense
homogeneous? -/
def HomeomorphismProfile00011110011100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00011110011100101011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, has a compact-open
topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00011110011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable abelian torsion of
exponent greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism
Groups, profile 00011110011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is not
bihomogeneous, has a compact-open topological homeomorphism group, and is countable dense
homogeneous? -/
def HomeomorphismProfile00011110011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable abelian torsion of exponent
greater than two homeomorphism group, COG, CDH [Topology by Example, Homeomorphism Groups, profile
00011110011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, has a
compact-open topological homeomorphism group, and is countable dense homogeneous? -/
def HomeomorphismProfile00011110011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism
group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00011111011100001001000;
Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is not compact, is not
Hausdorff, is T₁, does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, is bihomogeneous, has a compact-open topological
homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011111011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism group,
COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00011111011100001011000; Type A
(ZFC)]. Does there exist a space that is uniquely homogeneous, is compact, is not Hausdorff, is
T₁, does not have a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, has a compact-open topological homeomorphism group,
and is not countable dense homogeneous? -/
def HomeomorphismProfile00011111011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable Boolean
homeomorphism group, COG, no CDH, no compatible group [Topology by Example, Homeomorphism Groups,
profile 00011111011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is
bihomogeneous, has a compact-open topological homeomorphism group, is not countable dense
homogeneous, and does not admit a topological group structure? -/
def HomeomorphismProfile00011111011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable Boolean
homeomorphism group, COG, no CDH, compatible group [Topology by Example, Homeomorphism Groups,
profile 00011111011100011101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is
bihomogeneous, has a compact-open topological homeomorphism group, is not countable dense
homogeneous, and admits a topological group structure? -/
def HomeomorphismProfile00011111011100011101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism
group, COG, CDH [Topology by Example, Homeomorphism Groups, profile 00011111011100101001000; Type
A (ZFC)]. Does there exist a space that is uniquely homogeneous, is not compact, is not Hausdorff,
is T₁, does not have a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, has a compact-open topological homeomorphism group,
and is countable dense homogeneous? -/
def HomeomorphismProfile00011111011100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, uncountable Boolean homeomorphism group,
COG, CDH [Topology by Example, Homeomorphism Groups, profile 00011111011100101011000; Type A
(ZFC)]. Does there exist a space that is uniquely homogeneous, is compact, is not Hausdorff, is
T₁, does not have a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, has a compact-open topological homeomorphism group,
and is countable dense homogeneous? -/
def HomeomorphismProfile00011111011100101011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable Boolean
homeomorphism group, COG, CDH, no compatible group [Topology by Example, Homeomorphism Groups,
profile 00011111011100101101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is
bihomogeneous, has a compact-open topological homeomorphism group, is countable dense homogeneous,
and does not admit a topological group structure? -/
def HomeomorphismProfile00011111011100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable Boolean homeomorphism group,
COG, CDH, no compatible group [Topology by Example, Homeomorphism Groups, profile
00011111011100101101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is bihomogeneous, has a
compact-open topological homeomorphism group, is countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00011111011100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, uncountable Boolean
homeomorphism group, COG, CDH, compatible group [Topology by Example, Homeomorphism Groups,
profile 00011111011100111101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, does not have a countable
homeomorphism group, has an abelian homeomorphism group, has a torsion homeomorphism group, is
bihomogeneous, has a compact-open topological homeomorphism group, is countable dense homogeneous,
and admits a topological group structure? -/
def HomeomorphismProfile00011111011100111101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Noncompact metrizable uniquely homogeneous spaces, uncountable Boolean homeomorphism group,
COG, CDH, compatible group [Topology by Example, Homeomorphism Groups, profile
00011111011100111101100; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is metrizable, does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is bihomogeneous, has a
compact-open topological homeomorphism group, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00011111011100111101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, countable nonabelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00100010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, has a countable homeomorphism group, does not have an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00100010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable nonabelian
nontorsion homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00100010011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group, does not have
an abelian homeomorphism group, does not have a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00100010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable nonabelian
nontorsion homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00100110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group, does not have
an abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00100110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, countable nonabelian torsion of
exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00101010011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, has a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00101010011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, countable nonabelian torsion of exponent
greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00101010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, has a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00101010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable nonabelian torsion
of exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example,
Homeomorphism Groups, profile 00101010011100001101000; Type A (ZFC)]. Does there exist a space
that is uniquely homogeneous, is not compact, is Hausdorff, is not metrizable, has a countable
homeomorphism group, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00101010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, countable nonabelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00101110011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, has a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00101110011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable nonabelian torsion
of exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00101110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group,
does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00101110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, countable abelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00110010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
compact, is not Hausdorff, is T₁, has a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00110010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable abelian nontorsion
homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00110010011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00110010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable abelian nontorsion
homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile
00110110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is
not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group, has an abelian
homeomorphism group, does not have a torsion homeomorphism group, has a compact-open topological
homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00110110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, countable abelian torsion of exponent
greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00111010011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, has a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, does not
have a compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00111010011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, countable abelian torsion of exponent
greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00111010011100001011000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is compact, is not Hausdorff, is T₁, has a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, does not
have a compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00111010011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable abelian torsion of
exponent greater than two homeomorphism group, no COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00111010011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, does
not have a compact-open topological homeomorphism group, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00111010011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, countable Boolean homeomorphism
group, no COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00111011011100001001000;
Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is not compact, is not
Hausdorff, is T₁, has a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, does not have a compact-open topological
homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00111011011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Compact T₁ non-Hausdorff uniquely homogeneous spaces, countable Boolean homeomorphism group,
no COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00111011011100001011000; Type A
(ZFC)]. Does there exist a space that is uniquely homogeneous, is compact, is not Hausdorff, is
T₁, has a countable homeomorphism group, has an abelian homeomorphism group, has a torsion
homeomorphism group, is bihomogeneous, does not have a compact-open topological homeomorphism
group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00111011011100001011000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      CompactSpace X ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable Boolean
homeomorphism group, no COG, no CDH, no compatible group [Topology by Example, Homeomorphism
Groups, profile 00111011011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is bihomogeneous, does not
have a compact-open topological homeomorphism group, is not countable dense homogeneous, and does
not admit a topological group structure? -/
def HomeomorphismProfile00111011011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, countable abelian torsion of exponent
greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism Groups,
profile 00111110011100001001000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is not Hausdorff, is T₁, has a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00111110011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable abelian torsion of
exponent greater than two homeomorphism group, COG, no CDH [Topology by Example, Homeomorphism
Groups, profile 00111110011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is not bihomogeneous, has a
compact-open topological homeomorphism group, and is not countable dense homogeneous? -/
def HomeomorphismProfile00111110011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact T₁ non-Hausdorff uniquely homogeneous spaces, countable Boolean homeomorphism
group, COG, no CDH [Topology by Example, Homeomorphism Groups, profile 00111111011100001001000;
Type A (ZFC)]. Does there exist a space that is uniquely homogeneous, is not compact, is not
Hausdorff, is T₁, has a countable homeomorphism group, has an abelian homeomorphism group, has a
torsion homeomorphism group, is bihomogeneous, has a compact-open topological homeomorphism group,
and is not countable dense homogeneous? -/
def HomeomorphismProfile00111111011100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff uniquely homogeneous spaces, countable Boolean
homeomorphism group, COG, no CDH, no compatible group [Topology by Example, Homeomorphism Groups,
profile 00111111011100001101000; Type A (ZFC)]. Does there exist a space that is uniquely
homogeneous, is not compact, is Hausdorff, is not metrizable, has a countable homeomorphism group,
has an abelian homeomorphism group, has a torsion homeomorphism group, is bihomogeneous, has a
compact-open topological homeomorphism group, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00111111011100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.UniquelyHomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101100001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does
not have a countable homeomorphism group, does not have a compact-open topological homeomorphism
group, does not have the homeomorphism fixed-point property, is not strongly locally homogeneous,
and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101100001100000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is not connected, is not metrizable, does not have a countable homeomorphism group,
does not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, is not countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001011101100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, no CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100001100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00001011101100001100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101100001101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, does not have a countable homeomorphism group, does
not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, is not countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001011101100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, no CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100001101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00001011101100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, no CDH, compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101100011100000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is not connected, is not metrizable, does not have a countable homeomorphism group,
does not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, is not countable dense homogeneous, and
admits a topological group structure? -/
def HomeomorphismProfile00001011101100011100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100011100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101100011100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, no CDH, compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101100011101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, does not have a countable homeomorphism group, does
not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, is not countable dense homogeneous, and
admits a topological group structure? -/
def HomeomorphismProfile00001011101100011101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100011101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101100011101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101100101001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does
not have a countable homeomorphism group, does not have a compact-open topological homeomorphism
group, does not have the homeomorphism fixed-point property, is not strongly locally homogeneous,
and is countable dense homogeneous? -/
def HomeomorphismProfile00001011101100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101100101100000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is not connected, is not metrizable, does not have a countable homeomorphism group,
does not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, is countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001011101100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100101100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and does not admit
a topological group structure? -/
def HomeomorphismProfile00001011101100101100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101100101101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, does not have a countable homeomorphism group, does
not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not strongly locally homogeneous, is countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001011101100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100101101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and does not admit
a topological group structure? -/
def HomeomorphismProfile00001011101100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100111100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, does not have
a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101100111100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100111100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101100111100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100111101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101100111101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101100111101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101100111101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101101001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does
not have a countable homeomorphism group, does not have a compact-open topological homeomorphism
group, does not have the homeomorphism fixed-point property, is strongly locally homogeneous, and
is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101101001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101101001100000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is not connected, is not metrizable, does not have a countable homeomorphism group,
does not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is strongly locally homogeneous, is not countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001011101101001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001011101101001101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, does not have a countable homeomorphism group, does
not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is strongly locally homogeneous, is not countable dense homogeneous, and
does not admit a topological group structure? -/
def HomeomorphismProfile00001011101101001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101101011100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, does not have
a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is not countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101101011100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101101011101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is not countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101101011101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001011101101101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, does
not have the homeomorphism fixed-point property, is strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001011101101101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101101101100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, does not have
a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00001011101101101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101101101101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00001011101101101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101101111100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, does not have
a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101101111100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, no HFPP, SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001011101101111101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001011101101111101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101110001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does
not have a countable homeomorphism group, does not have a compact-open topological homeomorphism
group, has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00001011101110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001011101110001100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101110001100100; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101110001100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001011101110001101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101110001101100; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101110001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001011101110101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, has
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001011101110101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101110101100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001011101110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001011101110101100100; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected, is metrizable,
does not have a countable homeomorphism group, does not have a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001011101110101100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101110101101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001011101110101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001011101110101101100; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is metrizable, does
not have a countable homeomorphism group, does not have a compact-open topological homeomorphism
group, has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is
countable dense homogeneous? -/
def HomeomorphismProfile00001011101110101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00001011101111001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, has
the homeomorphism fixed-point property, is strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00001011101111001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101111001100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101111001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101111001101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001011101111001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001011101111101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, has
the homeomorphism fixed-point property, is strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001011101111101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101111101100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001011101111101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001011101111101101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001011101111101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101100001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does
not have a countable homeomorphism group, has a compact-open topological homeomorphism group, does
not have the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00001111101100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001111101100001100000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is not connected, is not metrizable, does not have a countable homeomorphism group, has
a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00001111101100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, no CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100001100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is not countable dense homogeneous, and does not admit a topological
group structure? -/
def HomeomorphismProfile00001111101100001100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00001111101100001101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00001111101100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, no CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100001101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is not countable dense homogeneous, and does not admit a topological
group structure? -/
def HomeomorphismProfile00001111101100001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100011100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001111101100011100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100011100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is not countable dense homogeneous, and admits a topological group
structure? -/
def HomeomorphismProfile00001111101100011100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100011101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is not countable dense homogeneous, and admits a topological group
structure? -/
def HomeomorphismProfile00001111101100011101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100011101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is not countable dense homogeneous, and admits a topological group
structure? -/
def HomeomorphismProfile00001111101100011101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101100101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001111101100101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100101100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and does not admit
a topological group structure? -/
def HomeomorphismProfile00001111101100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100101100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is countable dense homogeneous, and does not admit a topological
group structure? -/
def HomeomorphismProfile00001111101100101100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100101101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is countable dense homogeneous, and does not admit a topological
group structure? -/
def HomeomorphismProfile00001111101100101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100101101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is countable dense homogeneous, and does not admit a topological
group structure? -/
def HomeomorphismProfile00001111101100101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100111100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001111101100111100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100111100100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is countable dense homogeneous, and admits a topological group
structure? -/
def HomeomorphismProfile00001111101100111100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100111101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is countable dense homogeneous, and admits a topological group
structure? -/
def HomeomorphismProfile00001111101100111101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, no SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101100111101100; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
strongly locally homogeneous, is countable dense homogeneous, and admits a topological group
structure? -/
def HomeomorphismProfile00001111101100111101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00001111101101001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00001111101101001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, no CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101001100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is not countable dense homogeneous, and does not admit
a topological group structure? -/
def HomeomorphismProfile00001111101101001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, no CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101001101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, is not countable dense homogeneous, and does not admit a topological group
structure? -/
def HomeomorphismProfile00001111101101001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101011100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is not countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001111101101011100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, no CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101011101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, is not countable dense homogeneous, and admits a topological group structure?
-/
def HomeomorphismProfile00001111101101011101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101101101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001111101101101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101101100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is countable dense homogeneous, and does not admit a
topological group structure? -/
def HomeomorphismProfile00001111101101101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, CDH, no compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101101101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, is countable dense homogeneous, and does not admit a topological group
structure? -/
def HomeomorphismProfile00001111101101101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101111100000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is not connected, is not metrizable, does not have a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, is countable dense homogeneous, and admits a
topological group structure? -/
def HomeomorphismProfile00001111101101111100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, no HFPP, SLH, CDH, compatible group [Topology by Example,
Homeomorphism Groups, profile 00001111101101111101000; Type A (ZFC)]. Does there exist a space
that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff,
is connected, is not metrizable, does not have a countable homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, is countable dense homogeneous, and admits a topological group structure? -/
def HomeomorphismProfile00001111101101111101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is not strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00001111101110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101110001100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001111101110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110001100100; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected, is metrizable,
does not have a countable homeomorphism group, has a compact-open topological homeomorphism group,
has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00001111101110001100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101110001101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001111101110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110001101100; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is metrizable, does
not have a countable homeomorphism group, has a compact-open topological homeomorphism group, has
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00001111101110001101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001111101110101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101110101100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001111101110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110101100100; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected, is metrizable,
does not have a countable homeomorphism group, has a compact-open topological homeomorphism group,
has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001111101110101100100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101110101101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001111101110101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected metrizable noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101110101101100; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is metrizable, does
not have a countable homeomorphism group, has a compact-open topological homeomorphism group, has
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00001111101110101101100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00001111101111001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is strongly locally homogeneous, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00001111101111001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101111001100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is strongly locally homogeneous,
and is not countable dense homogeneous? -/
def HomeomorphismProfile00001111101111001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101111001101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is strongly locally homogeneous,
and is not countable dense homogeneous? -/
def HomeomorphismProfile00001111101111001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with uncountable torsion
homeomorphism group, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups, profile
00001111101111101001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, does not have a
countable homeomorphism group, has a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00001111101111101001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Disconnected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101111101100000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is not connected,
is not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is strongly locally homogeneous,
and is countable dense homogeneous? -/
def HomeomorphismProfile00001111101111101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with uncountable
torsion homeomorphism group, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001111101111101101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, does not have a countable homeomorphism group, has a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is strongly locally homogeneous,
and is countable dense homogeneous? -/
def HomeomorphismProfile00001111101111101101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00101011101100001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, does
not have the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00101011101100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with countable
torsion homeomorphism group, no COG, no HFPP, no SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00101011101100001101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, has a countable homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00101011101100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, no COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00101011101101001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, does
not have the homeomorphism fixed-point property, is strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00101011101101001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00101011101110001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a
countable homeomorphism group, does not have a compact-open topological homeomorphism group, has
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00101011101110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with countable
torsion homeomorphism group, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00101011101110001101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, has a countable homeomorphism group, does not have a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00101011101110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, no COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00101011101111001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a countable
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is strongly locally homogeneous, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00101011101111001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00101111101100001001000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a
countable homeomorphism group, has a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not countable
dense homogeneous? -/
def HomeomorphismProfile00101111101100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with countable
torsion homeomorphism group, COG, no HFPP, no SLH, no CDH, no compatible group [Topology by
Example, Homeomorphism Groups, profile 00101111101100001101000; Type A (ZFC)]. Does there exist a
space that is strongly 2-homogeneous, has a torsion homeomorphism group, is not compact, is
Hausdorff, is connected, is not metrizable, has a countable homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, is not countable dense homogeneous, and does not
admit a topological group structure? -/
def HomeomorphismProfile00101111101100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00101111101101001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a countable
homeomorphism group, has a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is strongly locally homogeneous, and is not countable dense
homogeneous? -/
def HomeomorphismProfile00101111101101001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00101111101110001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a countable
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not strongly locally homogeneous, and is not countable dense homogeneous?
-/
def HomeomorphismProfile00101111101110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected nonmetrizable Hausdorff noncompact strongly 2-homogeneous spaces with countable
torsion homeomorphism group, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00101111101110001101000; Type A (ZFC)]. Does there exist a space that is strongly
2-homogeneous, has a torsion homeomorphism group, is not compact, is Hausdorff, is connected, is
not metrizable, has a countable homeomorphism group, has a compact-open topological homeomorphism
group, has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00101111101110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Connected T₁ non-Hausdorff noncompact strongly 2-homogeneous spaces with countable torsion
homeomorphism group, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups, profile
00101111101111001001000; Type A (ZFC)]. Does there exist a space that is strongly 2-homogeneous,
has a torsion homeomorphism group, is not compact, is not Hausdorff, is T₁, has a countable
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00101111101111001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(CompactSpace X) ∧
      ¬(T2Space X) ∧
      T1Space X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100000001000001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and
does not have open homeomorphism orbits? -/
def HomeomorphismProfile00100000001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100000001000001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is Hausdorff, is not connected, is not metrizable, and
does not have open homeomorphism orbits? -/
def HomeomorphismProfile00100000001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100000001000001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
does not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00100000001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100000001010001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and
does not have open homeomorphism orbits? -/
def HomeomorphismProfile00100000001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100000001010001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is Hausdorff, is not connected, is not metrizable, and does
not have open homeomorphism orbits? -/
def HomeomorphismProfile00100000001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100000001010001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is Hausdorff, is connected, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00100000001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100000001100001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is Hausdorff, is not connected, is not metrizable, is not
homogeneous, and has open homeomorphism orbits? -/
def HomeomorphismProfile00100000001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100000001110001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is Hausdorff, is not connected, is not metrizable, is not
homogeneous, and has open homeomorphism orbits? -/
def HomeomorphismProfile00100000001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, composition or inversion discontinuous,
fixed-point-free homeomorphism [Topology by Example, Homeomorphism Groups, profile
00100010001100001001000; Type A (ZFC)]. Does there exist a space that has a countable
homeomorphism group, has finitely many homeomorphism orbits, does not have an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
Hausdorff, is connected, is T₁, is not compact, is homogeneous, is not bihomogeneous, is not
strongly locally homogeneous, and is not uniquely homogeneous? -/
def HomeomorphismProfile00100010001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, composition or inversion discontinuous,
fixed-point-free homeomorphism [Topology by Example, Homeomorphism Groups, profile
00100010001100001101000; Type A (ZFC)]. Does there exist a space that has a countable
homeomorphism group, has finitely many homeomorphism orbits, does not have an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is connected, is homogeneous, is not bihomogeneous, and is not uniquely homogeneous? -/
def HomeomorphismProfile00100010001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, composition or inversion discontinuous, fixed point
property for homeomorphisms [Topology by Example, Homeomorphism Groups, profile
00100010001110001001000; Type A (ZFC)]. Does there exist a space that has a countable
homeomorphism group, has finitely many homeomorphism orbits, does not have an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not Hausdorff, is
connected, is T₁, is not compact, is homogeneous, is not bihomogeneous, and is not strongly
locally homogeneous? -/
def HomeomorphismProfile00100010001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, composition or inversion discontinuous, fixed point
property for homeomorphisms [Topology by Example, Homeomorphism Groups, profile
00100010001110001101000; Type A (ZFC)]. Does there exist a space that has a countable
homeomorphism group, has finitely many homeomorphism orbits, does not have an abelian
homeomorphism group, does not have a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is Hausdorff, is
connected, is homogeneous, and is not bihomogeneous? -/
def HomeomorphismProfile00100010001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100011001100001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is
bihomogeneous, is not strongly 2-homogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00100011001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100011001100001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, does not have
the homeomorphism fixed-point property, is Hausdorff, is connected, is bihomogeneous, and is not
strongly 2-homogeneous? -/
def HomeomorphismProfile00100011001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100011001110001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is
bihomogeneous, is not strongly 2-homogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00100011001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100011001110001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is Hausdorff, is connected, is bihomogeneous, and is not
strongly 2-homogeneous? -/
def HomeomorphismProfile00100011001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Hausdorff, connected, 2-transitive, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100011101100001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
does not have a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is Hausdorff, is connected, and is strongly 2-homogeneous? -/
def HomeomorphismProfile00100011101100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X

/-- Hausdorff, connected, 2-transitive, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100011101110001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, does not have a compact-open topological homeomorphism group, has the
homeomorphism fixed-point property, is Hausdorff, is connected, and is strongly 2-homogeneous? -/
def HomeomorphismProfile00100011101110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100100001000001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00100100001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100100001000001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism
orbits? -/
def HomeomorphismProfile00100100001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00100100001000001101000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00100100001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100100001010001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and does not have
open homeomorphism orbits? -/
def HomeomorphismProfile00100100001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100100001010001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is not connected, is not metrizable, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00100100001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00100100001010001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00100100001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100100001100001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open
homeomorphism orbits? -/
def HomeomorphismProfile00100100001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100100001110001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and
has open homeomorphism orbits? -/
def HomeomorphismProfile00100100001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, continuous group operations, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100110001100001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is
homogeneous, is not bihomogeneous, is not strongly locally homogeneous, and is not uniquely
homogeneous? -/
def HomeomorphismProfile00100110001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, continuous group operations, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00100110001100001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is Hausdorff, is connected, is homogeneous, is not
bihomogeneous, and is not uniquely homogeneous? -/
def HomeomorphismProfile00100110001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100110001110001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is homogeneous, is
not bihomogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00100110001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100110001110001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is connected, is homogeneous, and is not bihomogeneous? -/
def HomeomorphismProfile00100110001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100111001100001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, is bihomogeneous, is not strongly
2-homogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00100111001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00100111001100001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, is bihomogeneous, and is not strongly 2-homogeneous? -/
def HomeomorphismProfile00100111001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100111001110001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is bihomogeneous, is
not strongly 2-homogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00100111001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00100111001110001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, does not have a torsion
homeomorphism group, has a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is connected, is bihomogeneous, and is not strongly
2-homogeneous? -/
def HomeomorphismProfile00100111001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Hausdorff, connected, 2-transitive, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00100111101100001101000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, and is strongly 2-homogeneous? -/
def HomeomorphismProfile00100111101100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X

/-- Hausdorff, connected, 2-transitive, finitely many orbits, countable nonabelian nontorsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00100111101110001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, does not have a torsion homeomorphism group,
has a compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is connected, and is strongly 2-homogeneous? -/
def HomeomorphismProfile00100111101110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
torsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101000001000001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and
does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101000001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00101000001000001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism
orbits? -/
def HomeomorphismProfile00101000001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00101000001000001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101000001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
torsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101000001010001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and does not have
open homeomorphism orbits? -/
def HomeomorphismProfile00101000001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101000001010001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is not connected, is not metrizable, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00101000001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101000001010001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101000001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
torsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101000001100001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is Hausdorff, is not connected, is not metrizable, is not
homogeneous, and has open homeomorphism orbits? -/
def HomeomorphismProfile00101000001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
torsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101000001110001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and
has open homeomorphism orbits? -/
def HomeomorphismProfile00101000001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101010001100001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is
homogeneous, is not bihomogeneous, is not strongly locally homogeneous, and is not uniquely
homogeneous? -/
def HomeomorphismProfile00101010001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101010001100001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is Hausdorff, is connected, is homogeneous, is not
bihomogeneous, and is not uniquely homogeneous? -/
def HomeomorphismProfile00101010001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, composition or inversion discontinuous, fixed point
property for homeomorphisms [Topology by Example, Homeomorphism Groups, profile
00101010001110001001000; Type A (ZFC)]. Does there exist a space that has a countable
homeomorphism group, has finitely many homeomorphism orbits, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is not Hausdorff, is connected,
is T₁, is not compact, is homogeneous, is not bihomogeneous, and is not strongly locally
homogeneous? -/
def HomeomorphismProfile00101010001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, composition or inversion discontinuous, fixed point
property for homeomorphisms [Topology by Example, Homeomorphism Groups, profile
00101010001110001101000; Type A (ZFC)]. Does there exist a space that has a countable
homeomorphism group, has finitely many homeomorphism orbits, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, has the homeomorphism fixed-point property, is Hausdorff, is connected, is
homogeneous, and is not bihomogeneous? -/
def HomeomorphismProfile00101010001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
torsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101011001100001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is
bihomogeneous, is not strongly 2-homogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00101011001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00101011001100001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, is bihomogeneous, and is not strongly 2-homogeneous? -/
def HomeomorphismProfile00101011001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
torsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101011001110001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is bihomogeneous, is
not strongly 2-homogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00101011001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101011001110001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is connected, is bihomogeneous, and is not strongly
2-homogeneous? -/
def HomeomorphismProfile00101011001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
torsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology
by Example, Homeomorphism Groups, profile 00101100001000001001000; Type A (ZFC)]. Does there exist
a space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
Hausdorff, is connected, is T₁, is not compact, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101100001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00101100001000001100000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101100001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00101100001000001101000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101100001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable nonabelian
torsion homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00101100001010001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is not
Hausdorff, is connected, is T₁, is not compact, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101100001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00101100001010001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101100001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable nonabelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00101100001010001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00101100001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
torsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology
by Example, Homeomorphism Groups, profile 00101100001100001100000; Type A (ZFC)]. Does there exist
a space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open homeomorphism
orbits? -/
def HomeomorphismProfile00101100001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable nonabelian
torsion homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00101100001110001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open homeomorphism
orbits? -/
def HomeomorphismProfile00101100001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, continuous group operations, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101110001100001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, is homogeneous, is
not bihomogeneous, is not strongly locally homogeneous, and is not uniquely homogeneous? -/
def HomeomorphismProfile00101110001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, continuous group operations, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00101110001100001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has a compact-open topological homeomorphism group, does not have the homeomorphism
fixed-point property, is Hausdorff, is connected, is homogeneous, is not bihomogeneous, and is not
uniquely homogeneous? -/
def HomeomorphismProfile00101110001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101110001110001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, is homogeneous, is not
bihomogeneous, and is not strongly locally homogeneous? -/
def HomeomorphismProfile00101110001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, homogeneous, not bihomogeneous, finitely many orbits, countable
nonabelian torsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00101110001110001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism
group, has a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is Hausdorff, is connected, is homogeneous, and is not bihomogeneous? -/
def HomeomorphismProfile00101110001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
torsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology
by Example, Homeomorphism Groups, profile 00101111001100001001000; Type A (ZFC)]. Does there exist
a space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is not
Hausdorff, is connected, is T₁, is not compact, is bihomogeneous, is not strongly 2-homogeneous,
and is not strongly locally homogeneous? -/
def HomeomorphismProfile00101111001100001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00101111001100001101000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is connected, is bihomogeneous, and is not strongly 2-homogeneous? -/
def HomeomorphismProfile00101111001100001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, bihomogeneous only, finitely many orbits, countable nonabelian
torsion homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00101111001110001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is not
Hausdorff, is connected, is T₁, is not compact, is bihomogeneous, is not strongly 2-homogeneous,
and is not strongly locally homogeneous? -/
def HomeomorphismProfile00101111001110001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Hausdorff, connected, bihomogeneous only, finitely many orbits, countable nonabelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00101111001110001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is connected, is bihomogeneous, and is not strongly 2-homogeneous? -/
def HomeomorphismProfile00101111001110001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00110000001000001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and
does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110000001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00110000001000001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism
orbits? -/
def HomeomorphismProfile00110000001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00110000001000001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110000001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00110000001010001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is not Hausdorff, is connected, is T₁, is not compact, and does not have
open homeomorphism orbits? -/
def HomeomorphismProfile00110000001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00110000001010001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is not connected, is not metrizable, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00110000001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00110000001010001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110000001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed-point-free
homeomorphism [Topology by Example, Homeomorphism Groups, profile 00110000001100001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, does not have the
homeomorphism fixed-point property, is Hausdorff, is not connected, is not metrizable, is not
homogeneous, and has open homeomorphism orbits? -/
def HomeomorphismProfile00110000001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian
nontorsion homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00110000001110001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, does not have a compact-open topological homeomorphism group, has the homeomorphism
fixed-point property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and
has open homeomorphism orbits? -/
def HomeomorphismProfile00110000001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00110100001000001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00110100001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00110100001000001100000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, has an
abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110100001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00110100001000001101000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, has an
abelian homeomorphism group, does not have a torsion homeomorphism group, has a compact-open
topological homeomorphism group, does not have the homeomorphism fixed-point property, is
Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110100001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00110100001010001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, has a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00110100001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00110100001010001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110100001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian nontorsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00110100001010001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, has the homeomorphism fixed-point property, is
Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00110100001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian
nontorsion homeomorphism group, continuous group operations, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00110100001100001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism group, has a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open
homeomorphism orbits? -/
def HomeomorphismProfile00110100001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian
nontorsion homeomorphism group, continuous group operations, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00110100001110001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, does not have a torsion homeomorphism
group, has a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open
homeomorphism orbits? -/
def HomeomorphismProfile00110100001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00111000001000001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00111000001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00111000001000001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism
orbits? -/
def HomeomorphismProfile00111000001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00111000001000001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111000001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00111000001010001001000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does
not have a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is not Hausdorff, is connected, is T₁, is not compact, and does not have open
homeomorphism orbits? -/
def HomeomorphismProfile00111000001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00111000001010001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does
not have a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, and does not have open homeomorphism
orbits? -/
def HomeomorphismProfile00111000001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00111000001010001101000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does
not have a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is Hausdorff, is connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111000001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed-point-free homeomorphism
[Topology by Example, Homeomorphism Groups, profile 00111000001100001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, does not have the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open
homeomorphism orbits? -/
def HomeomorphismProfile00111000001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian torsion
homeomorphism group, composition or inversion discontinuous, fixed point property for
homeomorphisms [Topology by Example, Homeomorphism Groups, profile 00111000001110001100000; Type A
(ZFC)]. Does there exist a space that has a countable homeomorphism group, has finitely many
homeomorphism orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, does
not have a compact-open topological homeomorphism group, has the homeomorphism fixed-point
property, is Hausdorff, is not connected, is not metrizable, is not homogeneous, and has open
homeomorphism orbits? -/
def HomeomorphismProfile00111000001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00111100001000001001000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, has an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, does not have the homeomorphism fixed-point property, is not Hausdorff, is
connected, is T₁, is not compact, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111100001000001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00111100001000001100000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, has an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, does not have the homeomorphism fixed-point property, is Hausdorff, is not
connected, is not metrizable, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111100001000001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00111100001000001101000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, has an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, does not have the homeomorphism fixed-point property, is Hausdorff, is
connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111100001000001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Non-Hausdorff T₁, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00111100001010001001000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is not Hausdorff, is
connected, is T₁, is not compact, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111100001010001001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(T2Space X) ∧
      PreconnectedSpace X ∧
      T1Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00111100001010001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is Hausdorff, is not
connected, is not metrizable, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111100001010001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, connected, a nonopen orbit, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00111100001010001101000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is Hausdorff, is
connected, and does not have open homeomorphism orbits? -/
def HomeomorphismProfile00111100001010001101000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.OpenOrbitsSpace X)

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed-point-free homeomorphism [Topology by
Example, Homeomorphism Groups, profile 00111100001100001100000; Type A (ZFC)]. Does there exist a
space that has a countable homeomorphism group, has finitely many homeomorphism orbits, has an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, does not have the homeomorphism fixed-point property, is Hausdorff, is not
connected, is not metrizable, is not homogeneous, and has open homeomorphism orbits? -/
def HomeomorphismProfile00111100001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Hausdorff, disconnected, several open orbits, finitely many orbits, countable abelian torsion
homeomorphism group, continuous group operations, fixed point property for homeomorphisms
[Topology by Example, Homeomorphism Groups, profile 00111100001110001100000; Type A (ZFC)]. Does
there exist a space that has a countable homeomorphism group, has finitely many homeomorphism
orbits, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, has the homeomorphism fixed-point property, is Hausdorff, is not
connected, is not metrizable, is not homogeneous, and has open homeomorphism orbits? -/
def HomeomorphismProfile00111100001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T2Space X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000100001000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, does not have finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000100001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000100001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000100101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, does not have finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000100101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000100101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000101001000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, does not have finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000101001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000101001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000101001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000101101000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000101101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000101101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000101101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000110001000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, does not have finitely many
homeomorphism orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property,
is not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000110001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001000000110001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000110101000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000110101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000110101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000111001000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000111001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000111001100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000000111001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000111101000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000111101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001000000111101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000000111101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001100001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001100001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001100001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001100101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001100101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001100101100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001101001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001101001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001101001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001101001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001101101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point
property, is strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001101101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001101101100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001101101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001110001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property,
is not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001110001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001110001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001110101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property,
is not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001110101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001110101100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001111001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, does not
have a compact-open topological homeomorphism group, is not homogeneous, has finitely many
homeomorphism orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property,
is strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001111001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001000001111001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001000001111001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001000001111101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001111101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001000001111101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001000001111101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001100000100001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100000100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000100101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100000100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000101001000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100000101001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000101001100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100000101001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000101101000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100000101101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000101101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100000101101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000110001100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100000110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000110101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100000110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000111001000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100000111001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000111001100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100000111001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000111101000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100000111101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00001100000111101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, does not have an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100000111101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001100001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001100001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001100001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001100101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001100101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001100101100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001101001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001101001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001101001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001101001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001101101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001101101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001101101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, does not have the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001101101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001110001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, does not have an abelian homeomorphism group, has a torsion homeomorphism group, has a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001110001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00001100001110001100000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does
not have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001110101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001110101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001110101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001111001000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001111001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001111001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally homogeneous,
and is not countable dense homogeneous? -/
def HomeomorphismProfile00001100001111001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001111101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, does not
have an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001111101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable nonabelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00001100001111101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, does not have an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is strongly locally homogeneous,
and is countable dense homogeneous? -/
def HomeomorphismProfile00001100001111101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011000000100001000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000000100001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011000000100001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000000100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00011000000100101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000000100101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00011000000100101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000000100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011000000110001000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, does not have a compact-open
topological homeomorphism group, is not homogeneous, does not have finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000000110001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011000000110001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000000110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00011000000110101000000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
non-Hausdorff T₁ space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000000110101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00011000000110101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, does not have a compact-open topological homeomorphism
group, is not homogeneous, does not have finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000000110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00011000001100001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000001100001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, no COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011000001100001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00011000001100101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, does not have the homeomorphism fixed-point property, is
not strongly locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000001100101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, no COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00011000001100101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000001100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00011000001110001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000001110001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, no COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011000001110001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011000001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00011000001110101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, does not have a
compact-open topological homeomorphism group, is not homogeneous, has finitely many homeomorphism
orbits, has open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000001110101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, no COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00011000001110101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, does not have a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011000001110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011100000100001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, does not have finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100000100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00011100000100101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, has a compact-open topological homeomorphism group, is
not homogeneous, does not have finitely many homeomorphism orbits, has open homeomorphism orbits,
does not have the homeomorphism fixed-point property, is not strongly locally homogeneous, and is
countable dense homogeneous? -/
def HomeomorphismProfile00011100000100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism Groups,
profile 00011100000110001100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, has a compact-open topological homeomorphism group, is
not homogeneous, does not have finitely many homeomorphism orbits, has open homeomorphism orbits,
has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is not
countable dense homogeneous? -/
def HomeomorphismProfile00011100000110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group,
infinitely many open orbits, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00011100000110101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, has a compact-open topological homeomorphism group, is
not homogeneous, does not have finitely many homeomorphism orbits, has open homeomorphism orbits,
has the homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable
dense homogeneous? -/
def HomeomorphismProfile00011100000110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00011100001100001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001100001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, COG, no HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011100001100001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001100001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, no HFPP, no SLH, CDH [Topology by Example,
Homeomorphism Groups, profile 00011100001100101000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001100101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, COG, no HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00011100001100101100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, does not have the homeomorphism fixed-point property, is not strongly
locally homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001100101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, no SLH, no CDH [Topology by Example,
Homeomorphism Groups, profile 00011100001110001000000; Type A (ZFC)]. Does there exist a
noncompact, nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism
group, has an abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open
topological homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has
open homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001110001000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, COG, HFPP, no SLH, no CDH [Topology by Example, Homeomorphism
Groups, profile 00011100001110001100000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable Hausdorff space that does not have a countable homeomorphism group, has an abelian
homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is not countable dense homogeneous? -/
def HomeomorphismProfile00011100001110001100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Noncompact nonmetrizable non-Hausdorff T₁, uncountable abelian torsion homeomorphism group,
multiple but finitely many open orbits, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism
Groups, profile 00011100001110101000000; Type A (ZFC)]. Does there exist a noncompact,
nonmetrizable non-Hausdorff T₁ space that does not have a countable homeomorphism group, has an
abelian homeomorphism group, has a torsion homeomorphism group, has a compact-open topological
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, has open
homeomorphism orbits, has the homeomorphism fixed-point property, is not strongly locally
homogeneous, and is countable dense homogeneous? -/
def HomeomorphismProfile00011100001110101000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

/-- Noncompact nonmetrizable Hausdorff, uncountable abelian torsion homeomorphism group, multiple
but finitely many open orbits, COG, HFPP, no SLH, CDH [Topology by Example, Homeomorphism Groups,
profile 00011100001110101100000; Type A (ZFC)]. Does there exist a noncompact, nonmetrizable
Hausdorff space that does not have a countable homeomorphism group, has an abelian homeomorphism
group, has a torsion homeomorphism group, has a compact-open topological homeomorphism group, is
not homogeneous, has finitely many homeomorphism orbits, has open homeomorphism orbits, has the
homeomorphism fixed-point property, is not strongly locally homogeneous, and is countable dense
homogeneous? -/
def HomeomorphismProfile00011100001110101100000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T1Space X ∧
      T2Space X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X

end TopologyByExample.OpenProblems.HomeomorphismProfiles
