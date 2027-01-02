/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CayleyTopology
public import TopologyByExample.Spaces.CayleyExamples
import TopologyByExample.Spaces.CayleyAction
import TopologyByExample.Theorems.HomeomorphismPieces.StoneCechHomeomorphisms

/-!
# The Stone–Čech compactification of a network with two homeomorphisms

We consider a connected separable metrizable network whose homeomorphism group has two elements. Its
nodes are the two elements of the group, which are interchanged, and `n` further nodes, which are
fixed. The Stone–Čech compactification of the network is a nonmetrizable continuum with a
homeomorphism group of order two. If `n = 1`, then both homeomorphisms have a fixed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open StoneCechHomeomorphisms

/-- The Stone–Čech compactification of the network for the group of order two with `n` fixed
nodes. -/
abbrev CayleyStoneCech (n : ℕ) : Type :=
  StoneCech (Cayley.Space (Multiplicative (ZMod 2)) n ℕ false)

namespace CayleyStoneCech

variable (n : ℕ)

private abbrev Network : Type := Cayley.Space (Multiplicative (ZMod 2)) n ℕ false

private instance : MetrizableSpace (Network n) := Cayley.metrizable _ n ℕ

private theorem network_not_compact : ¬CompactSpace (Network n) := Cayley.noncompact _ n ℕ false

instance : Nonempty (CayleyStoneCech n) :=
  ⟨stoneCechUnit (Cayley.origin (Multiplicative (ZMod 2)) n ℕ false)⟩

/-- The space is compact. -/
theorem compactSpace : CompactSpace (CayleyStoneCech n) := inferInstance

/-- The space is Hausdorff. -/
theorem t2Space : T2Space (CayleyStoneCech n) := inferInstance

/-- The space is connected. -/
theorem preconnectedSpace : PreconnectedSpace (CayleyStoneCech n) :=
  have : PreconnectedSpace (Network n) := Cayley.connected _ n ℕ false
  denseRange_stoneCechUnit.preconnectedSpace continuous_stoneCechUnit

/-- The space is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace (CayleyStoneCech n) :=
  not_metrizableSpace (network_not_compact n)

/-- The homeomorphism group is finite. -/
theorem finiteHomeo : FiniteHomeomorphismGroup (CayleyStoneCech n) :=
  have : Finite (Network n ≃ₜ Network n) := (Cayley.homeo_finite _ n ℕ false).out
  ⟨finite_homeomorph⟩

/-- The homeomorphism group is not trivial. -/
theorem not_rigid : ¬RigidSpace (CayleyStoneCech n) :=
  not_rigidSpace (Cayley.homeo_nontrivial _ n ℕ false)

/-- The homeomorphism group is abelian. -/
theorem abelian : AbelianHomeomorphismGroup (CayleyStoneCech n) :=
  StoneCechHomeomorphisms.abelian (Cayley.homeo_abelian _ n ℕ false mul_comm)

/-- If there is one fixed node, then every homeomorphism has a fixed point. -/
theorem fixedPoint : HomeomorphismFixedPointProperty (CayleyStoneCech 1) :=
  StoneCechHomeomorphisms.fixedPoint (Cayley.fixed _ ℕ false)

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace (CayleyStoneCech n) :=
  have : SeparableSpace (Network n) := Cayley.separable _ n ℕ false
  not_countableDenseHomogeneousSpace (network_not_compact n)

end CayleyStoneCech

end TopologyByExample
