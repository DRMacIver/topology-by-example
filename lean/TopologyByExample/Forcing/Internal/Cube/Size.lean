/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Threshold
public import TopologyByExample.Forcing.Internal.Cube.Separable

/-!
# The size bound on separable sequentially compact compacta

For the cube on the first uncountable ordinal, separability and compactness are automatic.
Whenever the splitting number exceeds the first uncountable cardinal, the size bound V
therefore implies that the power of `ℵ₁` is the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}}

/-- Every coordinate set admitting real codes but no splitting family gives a size test for V. -/
theorem small_cube_of_V (hv : Internal.V M) (hI : I ∈ M)
    (hi : Internal.Small M I) (hs : ¬ SmallSplitting M I) :
    Internal.Small M (powersetIn M I) :=
  hv _ (powersetIn_mem hI) _ (opens_mem hI) (isTopology hI) (compact hI) (hausdorff hI)
    (separable_of_small hI hi) ((seqCompact_cube_iff_not_splitting hI).mpr hs)

/-- If the `ω₁` cube is sequentially compact and too large then V fails. -/
theorem not_V_of_large_sequential_cube (hp : ¬ PowerAleph1EqContinuumIn M)
    (hs : ¬ SplittingNumberEqAleph1In M) : ¬ Internal.V M := fun hv ↦
  hp (small_cube_of_V hv aleph1In_mem (hasInjectionIn_cardSuccIn_powersetIn omega_mem) hs)

/-- In the presence of T and V, smallness and sequential compactness must agree on
all separable binary cubes. -/
theorem small_cube_iff_not_splitting (ht : Internal.T M) (hv : Internal.V M)
    (hI : I ∈ M) (hi : Internal.Small M I) :
    Internal.Small M (powersetIn M I) ↔ ¬ SmallSplitting M I :=
  ⟨fun hp hs ↦ not_T_of_smallSplitting hI hp hs ht, small_cube_of_V hv hI hi⟩

end TopologyByExample.Forcing.InternalCube
