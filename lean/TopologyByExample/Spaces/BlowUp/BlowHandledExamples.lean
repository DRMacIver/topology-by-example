/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandled
public import TopologyByExample.Spaces.BlowUp.BlowExamples

/-!
# Nine sequences separating the fixed-point properties

An odd sphere product adds a sphere retract but keeps the Euler
characteristic odd and the rational Betti numbers at most one. Use
the same finite orders as in the examples with the full fixed-point
property, preserving their fundamental groups and homology torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.Examples.Handled

open McCord CWComplexes

attribute [local instance] Order.order Order.points

variable (k : Model) (r : ℕ)

local instance : PathConnectedSpace (Realization (input k).P) := (input k).rational.pathConnected

/-- The blow-up after taking the connected sum with a sphere product. -/
def Space := Around.Handled.T (input k).P r

instance : TopologicalSpace (Space k r) :=
  inferInstanceAs (TopologicalSpace (Around.Handled.T (input k).P r))

theorem nonempty : Nonempty (Space k r) := Around.Handled.nonempty (input k).P r

theorem cw : CWComplexSpace (Space k r) := Around.Handled.cw (input k).P r

theorem compact : CompactSpace (Space k r) := Around.Handled.compact (input k).P r

theorem connected : PreconnectedSpace (Space k r) := Around.Handled.connected (input k).P r

theorem manifold : LocalModels.Manifold false (Space k r) := Around.Handled.manifold (input k).P r

theorem homogeneous : HomogeneousSpace (Space k r) := Around.Handled.homogeneous (input k).P r

theorem noFixed : ¬FixedPointProperty (Space k r) := Around.Handled.no_fixed (input k).P r

theorem fixedHomeomorphism : HomeomorphismFixedPointProperty (Space k r) :=
  Around.Handled.fixed_homeomorphism _ r (input k).rational

theorem notAspherical : ¬AsphericalSpace (Space k r) := Around.Handled.not_aspherical (input k).P r

theorem nonzero : ¬EulerCharacteristicZeroSpace (Space k r) :=
  Around.Handled.nonzero _ r (input k).rational

theorem notRationallyAcyclic : ¬RationallyAcyclicSpace (Space k r) :=
  Around.Handled.not_rationallyAcyclic _ r (input k).rational

theorem noH : ¬AdmitsHSpaceStructure (Space k r) :=
  Around.Handled.not_hSpace _ r (input k).rational

theorem abelian : AbelianFundamentalGroupSpace (Space k r) ↔ k = .suspension :=
  (Around.Handled.abelian_iff _ r).trans ((input k).abelian.trans decide_eq_true_iff)

theorem finite : FiniteFundamentalGroupSpace (Space k r) ↔ k.finite :=
  (Around.Handled.finite_iff _ r).trans (input k).finite

theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space k r) ↔ k.torsionFree :=
  (Around.Handled.torsionFree_iff _ r).trans (input k).torsionFree

theorem simply : SimplyConnectedSpace (Space k r) ↔ k = .suspension := by
  have : PathConnectedSpace (Space k r) := Around.Handled.path (input k).P r
  refine ⟨fun _ ↦ (abelian k r).mp simplyConnected_abelianFundamentalGroup, fun he ↦ ?_⟩
  subst k
  have := (finite .suspension r).mpr rfl
  have := (torsionFree .suspension r).mpr rfl
  exact pathConnected_finite_torsionFree_simplyConnected

theorem first : TrivialFirstHomologySpace (Space k r) ↔ k.first :=
  (Around.Handled.first_iff _ r).trans (input k).first

theorem homology : TorsionFreeHomologySpace (Space k r) ↔ k.free :=
  (Around.Handled.homology_iff _ r).trans (input k).homology

/-- The fundamental group is that of the original order complex. -/
theorem pi (x : Space k r) :
    ∃ y : Realization (input k).P, Nonempty
      (FundamentalGroup (Space k r) x ≃* FundamentalGroup (Realization (input k).P) y) :=
  Around.Handled.pi (input k).P r x

/-- There are two odd generators and one in each positive even degree
through the dimension of the manifold. -/
theorem rational :
    RankOneHomology ℚ (Space k r) ({3, Around.Handled.k (input k).P r} ∪
      degrees (Around.m (input k).P (r + 1) + 1)) :=
  Around.Handled.rational _ r (input k).rational

/-- The Euler characteristic is half the dimension minus one. -/
theorem characteristic : HasEuler (Space k r) (Around.m (input k).P (r + 1) : ℤ) :=
  Around.Handled.characteristic _ r (input k).rational

/-- A fixed input gives distinct homotopy types. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (Space k r) (Space k s)) : r = s :=
  Around.Handled.parameter (input k).P r (input k).rational (s := s) e

end TopologyByExample.BlowUp.Examples.Handled
