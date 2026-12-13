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
# Homeomorphism groups

These statements belong to the research frontier catalogue in `OpenProblems.FrontierMined`.

The original catalogue was written by Antigravity (Google's AI model) with additions by
Claude (Anthropic's AI model). Codex (OpenAI's AI model) separated the statements into
modules under the direction of David R. MacIver, who reviews them and is responsible for them.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- Existence of a uniquely homogeneous space with an uncountable homeomorphism group
[steen-seebach-2e, Homeomorphism groups minimal ZFC-unresolved size-2 combination
(~countable-homeomorphism-group, uniquely-homogeneous); Type A (ZFC)]. Does there exist in ZFC a
uniquely homogeneous topological space whose autohomeomorphism group is uncountable (equivalently,
an uncountable uniquely homogeneous space)? (Arhangel'skii, van Mill, Ungar, and Barit studied
uniquely homogeneous spaces and strong obstructions on their cardinality and algebraic structure.)
-/
def HomeoGroupsFrontierUncountableUniquelyHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.UniquelyHomogeneousSpace X

/-- Existence of a space with a torsion homeomorphism group failing compact-open continuity
[steen-seebach-2e, Homeomorphism groups minimal ZFC-unresolved size-2 combination
(torsion-homeomorphism-group, ~compact-open-homeo-group); Type A (ZFC)]. Does there exist in ZFC a
topological space whose autohomeomorphism group is torsion (every autohomeomorphism has finite
order) yet fails to be a topological group in the compact-open topology? -/
def HomeoGroupsFrontierTorsionNotCompactOpenHomeoGroup : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X)

/-- T₀ strongly 2-homogeneous space that is not strongly locally homogeneous [steen-seebach-2e,
Homeomorphism groups frontier (size 2): strongly-2-homogeneous, ~strongly-locally-homogeneous;
Type A (ZFC)]. Does there exist a T₀ strongly 2-homogeneous space that is not strongly locally
homogeneous? -/
def HomeomorphismGroupsFrontierStrongly2HomNotSlh : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬ TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Homeomorphism groups Open Row Frontier (size 2): not finite homeomorphism group, torsion
homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 2430 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finite homeomorphism group, torsion homeomorphism group? -/
def HomeomorphismGroupsRowMUA2x001NotFiniteHomeomorphismGroupAndTorsionHomeomH011D50 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 2): not countable homeomorphism group, torsion
homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 1448 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not countable homeomorphism group, torsion homeomorphism group? -/
def HomeomorphismGroupsRowMUA2x002NotCountableHomeomorphismGroupAndTorsionHomHF29C61 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 3): not finite homeomorphism group, countable
homeomorphism group, not abelian homeomorphism group [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 530 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not finite homeomorphism group, countable
homeomorphism group, not abelian homeomorphism group? -/
def HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): countable homeomorphism group, not abelian
homeomorphism group, not torsion homeomorphism group [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 530 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is countable homeomorphism group, not abelian
homeomorphism group, not torsion homeomorphism group? -/
def HomeomorphismGroupsRowMUA3x004CountableHomeomorphismGroupAndNotAbelianHomH1D3651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X)

/-- Homeomorphism groups Open Row Frontier (size 2): torsion homeomorphism group, not compact-open
topological homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 2, 1090 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is torsion homeomorphism group, not compact-open topological homeomorphism
group? -/
def HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 2): not countable homeomorphism group, abelian
homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 765 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not countable homeomorphism group, abelian homeomorphism group? -/
def HomeomorphismGroupsRowMUA2x006NotCountableHomeomorphismGroupAndAbelianHomHD788B1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not abelian homeomorphism group, not strongly
locally homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 415 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not abelian homeomorphism group, not strongly
locally homogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not compact-open topological homeomorphism
group, not finitely many homeomorphism orbits [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 2, 576 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, not finitely
many homeomorphism orbits? -/
def HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, not
strongly locally homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 279 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not strongly
locally homogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not finitely many homeomorphism orbits, open
homeomorphism orbits [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 396 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finitely many homeomorphism orbits, open homeomorphism orbits? -/
def HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finite homeomorphism group, countable
homeomorphism group, compact-open topological homeomorphism group
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
472 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not finite
homeomorphism group, countable homeomorphism group, compact-open topological homeomorphism group?
-/
def HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not torsion
homeomorphism group, compact-open topological homeomorphism group
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
163 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is abelian
homeomorphism group, not torsion homeomorphism group, compact-open topological homeomorphism
group? -/
def HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X)

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly 2-homogeneous,
not admits a topological group structure [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 241 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not strongly 2-homogeneous, not admits a topological
group structure? -/
def HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, homeomorphism
fixed-point property, not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 223 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is open homeomorphism orbits, homeomorphism fixed-point property, not
hausdorff? -/
def HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): strongly locally homogeneous, hausdorff, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 137 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
strongly locally homogeneous, hausdorff, not metrizable? -/
def HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not connected, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 175 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not compact-open topological homeomorphism group, not connected, not
metrizable? -/
def HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not strongly locally homogeneous, t₁ [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 202 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, not strongly
locally homogeneous, t₁? -/
def HomeomorphismGroupsRowMUA3x017NotCompactOpenHomeoGroupAndNotStronglyLocalHC95CF8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): countable homeomorphism group, not
homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 293 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is countable homeomorphism group, not homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x018CountableHomeomorphismGroupAndNotHomogeneouHB48020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): finite homeomorphism group, t₁, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 80 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
finite homeomorphism group, t₁, not metrizable? -/
def HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, not strongly
locally homogeneous, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 247 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is open homeomorphism orbits, not strongly locally homogeneous, not
connected? -/
def HomeomorphismGroupsRowMUA3x020OpenOrbitsAndNotStronglyLocallyHomogeneousAHD322EA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, strongly
locally homogeneous, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 160 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is homeomorphism fixed-point property, strongly locally homogeneous, not
metrizable? -/
def HomeomorphismGroupsRowMUA3x021HomeomorphismFixedPointPropertyAndStronglyLH7E57D6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, not
abelian homeomorphism group, uniquely homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 107 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not abelian
homeomorphism group, uniquely homogeneous? -/
def HomeomorphismGroupsRowMUA3x022NotCountableHomeomorphismGroupAndNotAbelianHD1A568 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X ∧
      TopologyByExample.UniquelyHomogeneousSpace X

/-- Homeomorphism groups Open Row Frontier (size 3): countable homeomorphism group, t₁, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 286 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
countable homeomorphism group, t₁, not metrizable? -/
def HomeomorphismGroupsRowMUA3x023CountableHomeomorphismGroupAndT1AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, not
torsion homeomorphism group, uniquely homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 107 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not torsion
homeomorphism group, uniquely homogeneous? -/
def HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.UniquelyHomogeneousSpace X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not uniquely
homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 132 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is abelian homeomorphism group, not uniquely homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, strongly
2-homogeneous, not strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 71 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not countable homeomorphism group, strongly 2-homogeneous, not
strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not finitely many homeomorphism orbits,
strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 2, 132 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finitely many homeomorphism orbits, strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not admits a topological group
structure, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 166 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not admits a topological group structure, not connected?
-/
def HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not homogeneous, open homeomorphism orbits,
not countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 144 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not homogeneous, open homeomorphism orbits, not countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, not bihomogeneous, metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
50 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is homogeneous,
not bihomogeneous, metrizable? -/
def HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly 2-homogeneous,
not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 208 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is bihomogeneous, not strongly 2-homogeneous, not metrizable? -/
def HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): strongly 2-homogeneous, hausdorff, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 65 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
strongly 2-homogeneous, hausdorff, not metrizable? -/
def HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not strongly 2-homogeneous, countable dense homogeneous
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
177 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, not strongly 2-homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x033NotCompactOpenHomeoGroupAndNotStrongly2HomoH5815B7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
homeomorphism fixed-point property, not metrizable [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 98 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not finitely many homeomorphism orbits, not
homeomorphism fixed-point property, not metrizable? -/
def HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group, not
strongly locally homogeneous, t₁, not metrizable [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 20 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not strongly
locally homogeneous, t₁, not metrizable? -/
def HomeomorphismGroupsRowMUA4x035NotCountableHomeomorphismGroupAndNotStronglH3810D5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): compact-open topological homeomorphism group,
countable dense homogeneous, not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 220 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is compact-open topological homeomorphism group, countable dense
homogeneous, not hausdorff? -/
def HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, homeomorphism fixed-point
property, not countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 118 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is bihomogeneous, homeomorphism fixed-point property, not
countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x037BihomogeneousAndHomeomorphismFixedPointPropHFAFAC7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
hausdorff, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 68 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finitely many homeomorphism orbits, not hausdorff, not connected? -/
def HomeomorphismGroupsRowMUA3x038NotFinitelyManyOrbitsAndNotT2AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group, not
homeomorphism fixed-point property, not strongly locally homogeneous, not metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4,
18 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not countable
homeomorphism group, not homeomorphism fixed-point property, not strongly locally homogeneous, not
metrizable? -/
def HomeomorphismGroupsRowMUA4x039NotCountableHomeomorphismGroupAndNotHomeomoHEE0411 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, not t₁, compact
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
80 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is open
homeomorphism orbits, not t₁, compact? -/
def HomeomorphismGroupsRowMUA3x040OpenOrbitsAndNotT1AndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
homeomorphism fixed-point property, connected [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 65 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not finitely many homeomorphism orbits, not homeomorphism
fixed-point property, connected? -/
def HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not homeomorphism fixed-point property, compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 73 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, not homeomorphism fixed-point property, compact? -/
def HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, homeomorphism fixed-point property, t₁ [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 186 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, homeomorphism
fixed-point property, t₁? -/
def HomeomorphismGroupsRowMUA3x043NotCompactOpenHomeoGroupAndHomeomorphismFixHAC9257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): rigid, not bihomogeneous, countable dense
homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 14 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is rigid, not bihomogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x044RigidAndNotBihomogeneousAndCountableDenseHoHF05ED2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.RigidSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not open homeomorphism orbits, not homeomorphism fixed-point property
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
72 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, not open homeomorphism orbits, not homeomorphism
fixed-point property? -/
def HomeomorphismGroupsRowMUA3x045NotCompactOpenHomeoGroupAndNotOpenOrbitsAndHC30900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, t₁, not
hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 213 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
homeomorphism fixed-point property, t₁, not hausdorff? -/
def HomeomorphismGroupsRowMUA3x046HomeomorphismFixedPointPropertyAndT1AndNotT2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group,
compact-open topological homeomorphism group, not connected, not metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4,
14 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not countable
homeomorphism group, compact-open topological homeomorphism group, not connected, not metrizable?
-/
def HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
strongly locally homogeneous, not countable dense homogeneous, hausdorff
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 9
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly locally homogeneous, not countable dense homogeneous,
hausdorff? -/
def HomeomorphismGroupsRowMUA4x048CompactOpenHomeoGroupAndStronglyLocallyHomoH1F7774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not t₁, not
connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 33 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
abelian homeomorphism group, not t₁, not connected? -/
def HomeomorphismGroupsRowMUA3x049AbelianHomeomorphismGroupAndNotT1AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, not strongly locally
homogeneous, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 137 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is homogeneous, not strongly locally homogeneous, not connected? -/
def HomeomorphismGroupsRowMUA3x050HomogeneousAndNotStronglyLocallyHomogeneousH837679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
strongly locally homogeneous, not countable dense homogeneous, metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 9
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly locally homogeneous, not countable dense homogeneous,
metrizable? -/
def HomeomorphismGroupsRowMUA4x051CompactOpenHomeoGroupAndStronglyLocallyHomoHC5FB9C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): compact-open topological homeomorphism group,
strongly locally homogeneous, not t₁ [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is compact-open topological homeomorphism group, strongly locally
homogeneous, not t₁? -/
def HomeomorphismGroupsRowMUA3x052CompactOpenHomeoGroupAndStronglyLocallyHomoH0D1E82 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, strongly
locally homogeneous, not countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 123 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is homeomorphism fixed-point property, strongly
locally homogeneous, not countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not rigid, not finitely many homeomorphism
orbits, t₁, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not rigid, not finitely many homeomorphism orbits, t₁, connected? -/
def HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly locally
homogeneous, not compact [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 152 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not strongly locally homogeneous, not compact? -/
def HomeomorphismGroupsRowMUA3x055BihomogeneousAndNotStronglyLocallyHomogeneoH09EA65 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, homeomorphism
fixed-point property, not strongly locally homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 212 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is open homeomorphism orbits, homeomorphism
fixed-point property, not strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x056OpenOrbitsAndHomeomorphismFixedPointPropertHD3CEB2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not homogeneous, open homeomorphism orbits,
not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 224 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not homogeneous, open homeomorphism orbits, not metrizable? -/
def HomeomorphismGroupsRowMUA3x057NotHomogeneousAndOpenOrbitsAndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not rigid, not finitely many homeomorphism
orbits, hausdorff, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 4, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not rigid, not finitely many homeomorphism orbits, hausdorff, connected?
-/
def HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not
bihomogeneous, t₁, not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 4, 11 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not abelian homeomorphism group, not bihomogeneous, t₁, not hausdorff?
-/
def HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): finite homeomorphism group, not homogeneous,
countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 70 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is finite homeomorphism group, not homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x060FiniteHomeomorphismGroupAndNotHomogeneousAnH205E21 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, bihomogeneous, not strongly 2-homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 140 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, bihomogeneous, not strongly 2-homogeneous? -/
def HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): strongly 2-homogeneous, not admits a
topological group structure, not connected [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 34 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is strongly 2-homogeneous, not admits a topological group
structure, not connected? -/
def HomeomorphismGroupsRowMUA3x062Strongly2HomogeneousAndNotAdmitsTopologicalH64B678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): bihomogeneous, not countable dense
homogeneous, not compact, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not countable dense homogeneous, not compact, connected?
-/
def HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
not strongly 2-homogeneous, strongly locally homogeneous, connected
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 6
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, not strongly 2-homogeneous, strongly locally homogeneous,
connected? -/
def HomeomorphismGroupsRowMUA4x064CompactOpenHomeoGroupAndNotStrongly2HomogenHE19E47 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not compact-open topological homeomorphism
group, strongly 2-homogeneous, hausdorff, connected [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, strongly 2-homogeneous, hausdorff, connected? -/
def HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      PreconnectedSpace X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, compact-open
topological homeomorphism group, not homeomorphism fixed-point property, not t₁
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 6
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not abelian
homeomorphism group, compact-open topological homeomorphism group, not homeomorphism fixed-point
property, not t₁? -/
def HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not hausdorff, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 134 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not compact-open topological homeomorphism group, not hausdorff, not
connected? -/
def HomeomorphismGroupsRowMUA3x067NotCompactOpenHomeoGroupAndNotT2AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
t₁, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finitely many homeomorphism orbits, not t₁, not connected? -/
def HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group, not
finitely many homeomorphism orbits, hausdorff, compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 5 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not finitely
many homeomorphism orbits, hausdorff, compact? -/
def HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 60 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property? -/
def HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, not
connected, finite [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is homeomorphism fixed-point property, not connected, finite? -/
def HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      Finite X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly locally
homogeneous, not admits a topological group structure [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 188 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is bihomogeneous, not strongly locally homogeneous,
not admits a topological group structure? -/
def HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not strongly 2-homogeneous, strongly locally
homogeneous, t₁, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 4, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not strongly 2-homogeneous, strongly locally homogeneous, t₁, connected?
-/
def HomeomorphismGroupsRowMUA4x073NotStrongly2HomogeneousAndStronglyLocallyHoH4CA8ED : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not bihomogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 145 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, not bihomogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x074NotCompactOpenHomeoGroupAndNotBihomogeneousH1879BD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, open homeomorphism orbits, compact [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 97 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, open
homeomorphism orbits, compact? -/
def HomeomorphismGroupsRowMUA3x075NotCompactOpenHomeoGroupAndOpenOrbitsAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not homogeneous, strongly locally
homogeneous, not countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 56 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not homogeneous, strongly locally homogeneous, not countable
dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x076NotHomogeneousAndStronglyLocallyHomogeneousH0967E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): finite homeomorphism group, not homogeneous,
open homeomorphism orbits [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is finite homeomorphism group, not homogeneous, open homeomorphism orbits?
-/
def HomeomorphismGroupsRowMUA3x077FiniteHomeomorphismGroupAndNotHomogeneousAnHC090CA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): torsion homeomorphism group, not
bihomogeneous, strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 2 open rows); Type A (ZFC)]. Does there exist in ZFC
a t₀ topological space that is torsion homeomorphism group, not bihomogeneous, strongly locally
homogeneous? -/
def HomeomorphismGroupsRowMUA3x078TorsionHomeomorphismGroupAndNotBihomogeneouHEC3690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 4): bihomogeneous, not admits a topological group
structure, not compact, metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not admits a topological group structure, not compact,
metrizable? -/
def HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): finitely many homeomorphism orbits, not open
homeomorphism orbits, not homeomorphism fixed-point property, not connected
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is finitely many
homeomorphism orbits, not open homeomorphism orbits, not homeomorphism fixed-point property, not
connected? -/
def HomeomorphismGroupsRowMUA4x080FinitelyManyOrbitsAndNotOpenOrbitsAndNotHomH33B117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 5): not rigid, finite homeomorphism group,
homeomorphism fixed-point property, t₁, not compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not rigid, finite homeomorphism group,
homeomorphism fixed-point property, t₁, not compact? -/
def HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, homogeneous,
not bihomogeneous, not strongly locally homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 6 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not abelian homeomorphism group, homogeneous,
not bihomogeneous, not strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not open
homeomorphism orbits, hausdorff, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not abelian homeomorphism group, not open homeomorphism orbits,
hausdorff, not metrizable? -/
def HomeomorphismGroupsRowMUA4x083NotAbelianHomeomorphismGroupAndNotOpenOrbitHD222CE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not open
homeomorphism orbits, not t₁, not connected [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC
a t₀ topological space that is not abelian homeomorphism group, not open homeomorphism orbits, not
t₁, not connected? -/
def HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, homeomorphism fixed-point
property, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 136 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is homogeneous, homeomorphism fixed-point property, not connected? -/
def HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, homeomorphism fixed-point
property, not compact [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 124 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is bihomogeneous, homeomorphism fixed-point property, not compact? -/
def HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
strongly 2-homogeneous, not admits a topological group structure, not compact
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 3
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly 2-homogeneous, not admits a topological group structure,
not compact? -/
def HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, hausdorff, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 85 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not compact-open topological homeomorphism group, hausdorff, not
metrizable? -/
def HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not finite homeomorphism group, not finitely
many homeomorphism orbits, t₁, compact [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finite homeomorphism group, not finitely many homeomorphism orbits,
t₁, compact? -/
def HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not open
homeomorphism orbits, not homeomorphism fixed-point property, not hausdorff
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4,
10 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not abelian
homeomorphism group, not open homeomorphism orbits, not homeomorphism fixed-point property, not
hausdorff? -/
def HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 5): not rigid, torsion homeomorphism group,
homeomorphism fixed-point property, hausdorff, not compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not rigid, torsion homeomorphism group,
homeomorphism fixed-point property, hausdorff, not compact? -/
def HomeomorphismGroupsRowMUA5x091NotRigidAndTorsionHomeomorphismGroupAndHomeH112FE7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T2Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, homeomorphism fixed-point
property, not strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 130 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is homogeneous, homeomorphism fixed-point property, not strongly
locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not strongly 2-homogeneous, admits a topological group structure
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
14 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, not strongly 2-homogeneous, admits a topological
group structure? -/
def HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, t₁,
not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 68 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finitely many homeomorphism orbits, t₁, not hausdorff? -/
def HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): finitely many homeomorphism orbits, not
homeomorphism fixed-point property, not strongly locally homogeneous, not connected
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is finitely many
homeomorphism orbits, not homeomorphism fixed-point property, not strongly locally homogeneous,
not connected? -/
def HomeomorphismGroupsRowMUA4x095FinitelyManyOrbitsAndNotHomeomorphismFixedPHA08CB4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finite homeomorphism group, countable
homeomorphism group, hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 190 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finite homeomorphism group, countable homeomorphism group,
hausdorff? -/
def HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 5): compact-open topological homeomorphism group,
strongly 2-homogeneous, not compact, not connected, not discrete
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 5, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly 2-homogeneous, not compact, not connected, not discrete?
-/
def HomeomorphismGroupsRowMUA5x097CompactOpenHomeoGroupAndStrongly2HomogeneouH895F9F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(DiscreteTopology X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not compact-open topological homeomorphism
group, strongly 2-homogeneous, not countable dense homogeneous, not admits a topological group
structure [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, strongly 2-homogeneous, not countable dense
homogeneous, not admits a topological group structure? -/
def HomeomorphismGroupsRowMUA4x098NotCompactOpenHomeoGroupAndStrongly2HomogenH9D875C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not abelian homeomorphism group, admits a
topological group structure, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 62 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not abelian homeomorphism group, admits a topological group
structure, not metrizable? -/
def HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not compact-open topological homeomorphism
group, not uniquely homogeneous, connected, metrizable [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, not uniquely homogeneous, connected, metrizable? -/
def HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, not t₁, compact
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
57 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is homogeneous,
not t₁, compact? -/
def HomeomorphismGroupsRowMUA3x101HomogeneousAndNotT1AndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not strongly locally homogeneous, admits a
topological group structure, not compact [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 19 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not strongly locally homogeneous, admits a topological group structure,
not compact? -/
def HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly 2-homogeneous,
homeomorphism fixed-point property [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 108 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not strongly 2-homogeneous, homeomorphism fixed-point
property? -/
def HomeomorphismGroupsRowMUA3x103BihomogeneousAndNotStrongly2HomogeneousAndHH5DE226 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not torsion homeomorphism group, strongly
2-homogeneous, not strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 86 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not torsion homeomorphism group, strongly 2-homogeneous, not
strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X)

/-- Homeomorphism groups Open Row Frontier (size 3): not abelian homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 80 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not abelian homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property? -/
def HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not hausdorff,
not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 58 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is abelian homeomorphism group, not hausdorff, not connected? -/
def HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

end TopologyByExample.OpenProblems.FrontierMined
