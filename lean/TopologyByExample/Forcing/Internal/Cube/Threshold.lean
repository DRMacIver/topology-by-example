/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Compact
public import TopologyByExample.Forcing.Internal.Cube.Splitting

/-!
# Splitting families and small compact Hausdorff spaces

If a splitting family injects into an index set whose power set injects into the
continuum, its binary cube witnesses failure of T. All objects involved are internal
to one model, including the topology, compactness test and sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}}

/-- Sequential compactness in the actual cube topology is equivalent to failure of splitting. -/
theorem seqCompact_cube_iff_not_splitting (hI : I ∈ M) :
    Internal.SeqCompact M (powersetIn M I) (opens M I) ↔ ¬ SmallSplitting M I :=
  (seqCompact_cube_iff hI).trans (seqCompact_iff hI)

/-- At the first uncountable ordinal this is exactly the internal splitting number test. -/
theorem seqCompact_alephOne_cube_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Internal.SeqCompact M (powersetIn M (aleph1In M)) (opens M (aleph1In M)) ↔
      ¬ SplittingNumberEqAleph1In M :=
  seqCompact_cube_iff_not_splitting aleph1In_mem

/-- A small cube with a splitting family on its coordinates refutes T. -/
theorem not_T_of_smallSplitting (hI : I ∈ M) (hsize : Internal.Small M (powersetIn M I))
    (hs : SmallSplitting M I) : ¬ Internal.T M := fun ht ↦
  (seqCompact_cube_iff_not_splitting hI).mp
    (ht _ (powersetIn_mem hI) _ (opens_mem hI) (isTopology hI) (compact hI) (hausdorff hI)
      hsize) hs

/-- The obstruction to T at `ω₁` in a single transitive model. -/
theorem not_T_of_power_splitting (hp : PowerAleph1EqContinuumIn M)
    (hs : SplittingNumberEqAleph1In M) : ¬ Internal.T M :=
  not_T_of_smallSplitting aleph1In_mem hp hs

end TopologyByExample.Forcing.InternalCube
