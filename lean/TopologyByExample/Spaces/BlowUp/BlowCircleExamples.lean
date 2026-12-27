/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowCirclePi
public import TopologyByExample.Spaces.BlowUp.BlowExamples

/-!
# Circle handles on the nine order-complex manifolds

Each sequence consists of compact homogeneous manifolds with nonzero
first homology. Every homeomorphism has a fixed point, while the circle
retract gives a continuous map without fixed points. The finite order
determines torsion in the fundamental group and in integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped Monoid.Coprod

namespace TopologyByExample.BlowUp.Examples.CircleHandle

open McCord CWComplexes

attribute [local instance] Order.order Order.points

variable (k : Model) (r : ℕ)

local instance : PathConnectedSpace (Realization (input k).P) := (input k).rational.pathConnected

/-- The blow-up after taking a connected sum with the circle product. -/
def Space := Around.CircleHandle.T (input k).P r

instance : TopologicalSpace (Space k r) :=
  inferInstanceAs (TopologicalSpace (Around.CircleHandle.T (input k).P r))

theorem nonempty : Nonempty (Space k r) := Around.CircleHandle.nonempty (input k).P r

theorem cw : CWComplexSpace (Space k r) := Around.CircleHandle.cw (input k).P r

theorem compact : CompactSpace (Space k r) := Around.CircleHandle.compact (input k).P r

theorem connected : PreconnectedSpace (Space k r) := Around.CircleHandle.connected (input k).P r

theorem manifold : LocalModels.Manifold false (Space k r) :=
  Around.CircleHandle.manifold (input k).P r

theorem homogeneous : HomogeneousSpace (Space k r) := Around.CircleHandle.homogeneous (input k).P r

theorem noFixed : ¬FixedPointProperty (Space k r) := Around.CircleHandle.no_fixed (input k).P r

theorem fixedHomeomorphism : HomeomorphismFixedPointProperty (Space k r) :=
  Around.CircleHandle.fixed_homeomorphism _ r (input k).rational

theorem notAspherical : ¬AsphericalSpace (Space k r) :=
  Around.CircleHandle.not_aspherical (input k).P r

theorem nonzero : ¬EulerCharacteristicZeroSpace (Space k r) :=
  Around.CircleHandle.nonzero _ r (input k).rational

theorem notRationallyAcyclic : ¬RationallyAcyclicSpace (Space k r) :=
  Around.CircleHandle.not_rationallyAcyclic _ r (input k).rational

theorem noH : ¬AdmitsHSpaceStructure (Space k r) :=
  Around.CircleHandle.not_hSpace _ r (input k).rational

theorem abelian : AbelianFundamentalGroupSpace (Space k r) ↔ k = .suspension :=
  (Around.CircleHandle.abelian_iff _ r).trans
    ((Around.simply_iff _ r).symm.trans (Examples.simply k r))

theorem infinite : ¬FiniteFundamentalGroupSpace (Space k r) :=
  Around.CircleHandle.not_finite (input k).P r

theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space k r) ↔ k.torsionFree :=
  (Around.CircleHandle.torsionFree_iff _ r).trans (input k).torsionFree

theorem notSimple : ¬SimplyConnectedSpace (Space k r) :=
  fun _ ↦ infinite k r simplyConnected_finiteFundamentalGroup

theorem notFirst : ¬TrivialFirstHomologySpace (Space k r) :=
  Around.CircleHandle.not_first (input k).P r

theorem homology : TorsionFreeHomologySpace (Space k r) ↔ k.free :=
  (Around.CircleHandle.homology_iff _ r).trans (input k).homology

/-- The order-complex group with one free generator added. -/
theorem pi (z : Space k r) (x : Realization (input k).P) :
    Nonempty (FundamentalGroup (Space k r) z ≃*
      (FundamentalGroup (Realization (input k).P) x ∗ Multiplicative ℤ)) :=
  Around.CircleHandle.pi (input k).P r z x

/-- The first integral homology has an extra infinite cyclic summand. -/
theorem firstHomology :
    Nonempty (SingularHomology ℤ (Space k r) 1 ≃ₗ[ℤ]
      (SingularHomology ℤ (Realization (input k).P) 1 × ℤ)) :=
  Around.CircleHandle.firstHomology (input k).P r

/-- The rational homology has two odd generators and the projective generators. -/
theorem rational :
    RankOneHomology ℚ (Space k r) ({Around.CircleHandle.k (input k).P r, 1} ∪
      degrees (Around.m (input k).P r + 1)) :=
  Around.CircleHandle.rational _ r (input k).rational

/-- The Euler characteristic is half the real dimension minus one. -/
theorem characteristic : HasEuler (Space k r) (Around.m (input k).P r : ℤ) :=
  Around.CircleHandle.characteristic _ r (input k).rational

/-- The parameter distinguishes the homotopy types for each order. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (Space k r) (Space k s)) : r = s :=
  Around.CircleHandle.parameter (input k).P r (input k).rational (s := s) e

end TopologyByExample.BlowUp.Examples.CircleHandle
