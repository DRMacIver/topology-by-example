/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Existence questions about full homeomorphism groups

Each question specifies a finite list of requirements on one T₀ space. Omitting any
single requirement after T₀ admits a verified example in the homeomorphism study.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- Countably infinitely many homeomorphisms and strong local homogeneity. -/
def HomeomorphismObstructionRowMUA11501 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Periodic transitive actions with a nontrivial stabiliser. -/
def HomeomorphismObstructionRowMUA11502 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    PreconnectedSpace X

/-- A compact connected space with a periodic transitive action and a nontrivial stabiliser.
-/
def HomeomorphismObstructionRowMUA11503 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    CompactSpace X ∧
    PreconnectedSpace X

/-- Abelian symmetries and a discontinuous group operation in a metric space. -/
def HomeomorphismObstructionRowMUA11504 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologicalSpace.MetrizableSpace X

/-- Uncountably many periodic symmetries with fixed points and finitely many orbits. -/
def HomeomorphismObstructionRowMUA11505 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    T1Space X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Compact Hausdorff spaces with periodic actions and finitely many orbits. -/
def HomeomorphismObstructionRowMUA11506 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    T2Space X ∧
    CompactSpace X

/-- Periodic homogeneous metric spaces without a compatible group law. -/
def HomeomorphismObstructionRowMUA11507 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    TopologicalSpace.MetrizableSpace X

/-- Uncountably many maps and double transitivity without either local motions or dense set
matching. -/
def HomeomorphismObstructionRowMUA11508 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Transitivity and fixed points without strong local homogeneity. -/
def HomeomorphismObstructionRowMUA11509 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    T1Space X ∧
    PreconnectedSpace X

/-- Periodic metric actions with open orbits and dense set matching. -/
def HomeomorphismObstructionRowMUA11510 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Failure of dense set matching in a nonmetrizable homogeneous Hausdorff space with fixed
points. -/
def HomeomorphismObstructionRowMUA11511 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Periodic open orbits and the compact-open topology. -/
def HomeomorphismObstructionRowMUA11512 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Discontinuous group operations on a connected metric space with periodic symmetries. -/
def HomeomorphismObstructionRowMUA11513 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    PreconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Periodic doubly transitive Hausdorff spaces without local motions. -/
def HomeomorphismObstructionRowMUA11514 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    T2Space X

/-- A connected Hausdorff space with several orbits and uncountably many commuting maps. -/
def HomeomorphismObstructionRowMUA11515 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    T2Space X ∧
    PreconnectedSpace X

/-- Several orbits of an uncountable periodic group on a connected Hausdorff space. -/
def HomeomorphismObstructionRowMUA11516 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    T2Space X ∧
    PreconnectedSpace X

/-- A periodic action with fixed points and finitely many orbits outside compact spaces. -/
def HomeomorphismObstructionRowMUA11517 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Periodic actions with finitely many orbits and discontinuous group operations.
-/
def HomeomorphismObstructionRowMUA11518 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    T1Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X

/-- A periodic metric action with finitely many orbits that are not all open. -/
def HomeomorphismObstructionRowMUA11519 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    ¬(TopologyByExample.OpenOrbitsSpace X) ∧
    TopologicalSpace.MetrizableSpace X

/-- Commuting metric symmetries of infinite order with finitely many orbits. -/
def HomeomorphismObstructionRowMUA11520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Disconnected homogeneous spaces with fixed points and different countable dense sets. -/
def HomeomorphismObstructionRowMUA11521 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(PreconnectedSpace X)

/-- Noncommuting periodic maps with finitely many orbits on a connected noncompact space. -/
def HomeomorphismObstructionRowMUA11522 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    T1Space X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- A homeomorphism of infinite order on a nonmetrizable compact homogeneous space with fixed
points. -/
def HomeomorphismObstructionRowMUA11523 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    CompactSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Countably many metric symmetries with discontinuous group operations. -/
def HomeomorphismObstructionRowMUA11524 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologicalSpace.MetrizableSpace X

/-- Disconnected homogeneous spaces with periodic maps and fixed points. -/
def HomeomorphismObstructionRowMUA11525 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(PreconnectedSpace X)

/-- A compact Hausdorff space with finitely many orbits and uncountably many commuting maps.
-/
def HomeomorphismObstructionRowMUA11526 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    T2Space X ∧
    CompactSpace X

/-- Supported local motions on compact spaces with discontinuous group operations. -/
def HomeomorphismObstructionRowMUA11527 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    CompactSpace X

/-- Disconnected homogeneous spaces with fixed points and continuous group operations. -/
def HomeomorphismObstructionRowMUA11528 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(PreconnectedSpace X)

/-- Connected double transitivity with a derangement and dense set matching but no local
motions. -/
def HomeomorphismObstructionRowMUA11529 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    PreconnectedSpace X

/-- Nontrivial periodic maps without dense set matching on a nonmetric continuum. -/
def HomeomorphismObstructionRowMUA11530 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.RigidSpace X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Periodic maps with fixed points and discontinuous operations on a compact connected space.
-/
def HomeomorphismObstructionRowMUA11531 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    T1Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X

/-- Fixed points for an uncountable commuting group with finitely many orbits. -/
def HomeomorphismObstructionRowMUA11532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    T1Space X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Fixed points without interchanges or dense set matching. -/
def HomeomorphismObstructionRowMUA11533 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.BihomogeneousSpace X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Global homogeneity without interchanges in a metric space. -/
def HomeomorphismObstructionRowMUA11534 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.BihomogeneousSpace X) ∧
    TopologicalSpace.MetrizableSpace X

/-- An infinite order map among commuting metric symmetries with open orbits. -/
def HomeomorphismObstructionRowMUA11535 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- A homogeneous compact Hausdorff space without all interchanges. -/
def HomeomorphismObstructionRowMUA11536 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.BihomogeneousSpace X) ∧
    T2Space X ∧
    CompactSpace X

/-- Interchanges without double transitivity on a connected noncompact Hausdorff space. -/
def HomeomorphismObstructionRowMUA11537 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.BihomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    T2Space X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Disconnected homogeneous metric spaces with fixed points. -/
def HomeomorphismObstructionRowMUA11538 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(PreconnectedSpace X) ∧
    TopologicalSpace.MetrizableSpace X

/-- Transitivity with stabilisers but without double transitivity in a noncompact metric
space. -/
def HomeomorphismObstructionRowMUA11539 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- A group topology on the space but discontinuity on its homeomorphisms. -/
def HomeomorphismObstructionRowMUA11540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X

/-- A nonmetrizable periodic group example with dense set matching. -/
def HomeomorphismObstructionRowMUA11541 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Double transitivity without dense set matching or a group law in a disconnected space. -/
def HomeomorphismObstructionRowMUA11542 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    ¬(PreconnectedSpace X)

/-- Abelian actions with nonopen orbits and discontinuous group operations. -/
def HomeomorphismObstructionRowMUA11543 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    ¬(TopologyByExample.OpenOrbitsSpace X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T1Space X ∧
    CompactSpace X

/-- Finitely many orbits and continuous operations on a connected metric space without
interchanges. -/
def HomeomorphismObstructionRowMUA11544 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    ¬(TopologyByExample.BihomogeneousSpace X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    PreconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Infinitely many open orbits in a periodic metric action. -/
def HomeomorphismObstructionRowMUA11545 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- A nonmetric compactum with infinitely many commuting maps, a derangement and different
countable dense sets. -/
def HomeomorphismObstructionRowMUA11546 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X ∧
    CompactSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Commuting maps with fixed points and discontinuous operations on a compact connected
space. -/
def HomeomorphismObstructionRowMUA11547 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    T1Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X

/-- A countable transitive action with fixed points and discontinuous operations. -/
def HomeomorphismObstructionRowMUA11548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- A nonmetric continuum with a nontrivial countable group and different countable dense
sets. -/
def HomeomorphismObstructionRowMUA11549 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.RigidSpace X) ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Infinite order and a topological homeomorphism group in a noncompact doubly transitive
space. -/
def HomeomorphismObstructionRowMUA11550 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(T2Space X) ∧
    ¬(CompactSpace X)

/-- Finitely many orbits of commuting maps with discontinuous operations on a connected
compact space. -/
def HomeomorphismObstructionRowMUA11551 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    T1Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X

/-- Countable double transitivity on a noncompact space. -/
def HomeomorphismObstructionRowMUA11552 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(CompactSpace X)

/-- Disconnected metric double transitivity without a group law. -/
def HomeomorphismObstructionRowMUA11553 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    ¬(PreconnectedSpace X) ∧
    TopologicalSpace.MetrizableSpace X

/-- A nonmetric continuum with infinitely many maps and orbits, fixed points and different
countable dense sets. -/
def HomeomorphismObstructionRowMUA11554 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
    ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X ∧
    CompactSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- An abelian action of infinite order on infinitely many open orbits. -/
def HomeomorphismObstructionRowMUA11555 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X

/-- Commuting maps with fixed points and dense set matching on a connected space. -/
def HomeomorphismObstructionRowMUA11556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.FinitelyManyOrbitsSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Countable transitive actions with stabilisers and missing interchanges on compact
connected spaces. -/
def HomeomorphismObstructionRowMUA11557 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    ¬(TopologyByExample.BihomogeneousSpace X) ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    CompactSpace X ∧
    PreconnectedSpace X

/-- Countable symmetries with interchanges and discontinuous group operations. -/
def HomeomorphismObstructionRowMUA11558 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.BihomogeneousSpace X ∧
    CompactSpace X

/-- Local motions and fixed points with discontinuous compact-open group operations. -/
def HomeomorphismObstructionRowMUA11559 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    T1Space X ∧
    PreconnectedSpace X

/-- Local motions on a nonseparated space with continuous group operations but no dense set
matching. -/
def HomeomorphismObstructionRowMUA11560 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(T1Space X)

/-- Double transitivity with fixed points but without supported local motions. -/
def HomeomorphismObstructionRowMUA11561 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    ¬(PreconnectedSpace X)

/-- A homogeneous space failing the first separation axiom with fixed points and continuous
operations but no local motions. -/
def HomeomorphismObstructionRowMUA11562 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    ¬(T1Space X)

/-- A connected noncompact group without double transitivity and with continuous compact-open
operations. -/
def HomeomorphismObstructionRowMUA11563 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Supported motions and fixed points in connected noncompact metric spaces. -/
def HomeomorphismObstructionRowMUA11564 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Double transitivity without dense set matching on a disconnected compact space. -/
def HomeomorphismObstructionRowMUA11565 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    CompactSpace X ∧
    ¬(PreconnectedSpace X)

/-- Sharply transitive nonabelian periodic actions with dense set matching. -/
def HomeomorphismObstructionRowMUA11566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.UniquelyHomogeneousSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    T2Space X

/-- Local motions and a derangement without double transitivity on a connected space. -/
def HomeomorphismObstructionRowMUA11567 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    T1Space X ∧
    PreconnectedSpace X

end TopologyByExample.OpenProblems.FrontierMined
