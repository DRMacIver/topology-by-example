/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowCases
public import TopologyByExample.Spaces.BlowUp.BlowAroundFixed

/-!
# Nine sequences of homogeneous fixed-point manifolds

Choose an order complex controlling the fundamental group and homology
torsion. Each choice gives a manifold in every dimension divisible by
four strictly larger than the order. The fixed-point property holds for
all of them. Euler characteristic distinguishes dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.Examples

open McCord CWComplexes

/-- The nine choices of input order complex. -/
inductive Model
  /-- The suspension of the real projective plane. -/
  | suspension
  /-- The icosahedral complex. -/
  | icosahedral
  /-- Two icosahedral complexes meeting at a vertex. -/
  | double
  /-- The 84-point order for Higman's group. -/
  | higman
  /-- The product of the suspension with the icosahedral complex. -/
  | suspendedIcosahedral
  /-- The product of the suspension with the double complex. -/
  | suspendedDouble
  /-- The product of the suspension with the Higman complex. -/
  | suspendedHigman
  /-- The Klein bottle attachment. -/
  | klein
  /-- The product of the Klein bottle attachment and the icosahedral complex. -/
  | mixed
  deriving DecidableEq

/-- Orders giving finite fundamental group. -/
def Model.finite : Model → Bool
  | .suspension | .icosahedral | .suspendedIcosahedral => true
  | _ => false

/-- Orders giving torsion-free fundamental group. -/
def Model.torsionFree : Model → Bool
  | .suspension | .higman | .suspendedHigman | .klein => true
  | _ => false

/-- Orders giving zero first homology. -/
def Model.first : Model → Bool
  | .klein | .mixed => false
  | _ => true

/-- Orders giving torsion-free integral homology. -/
def Model.free : Model → Bool
  | .icosahedral | .double | .higman => true
  | _ => false

/-- Select the finite order used in the manifold construction. -/
def input : (k : Model) → Order (decide (k = .suspension)) k.finite k.torsionFree k.first k.free
  | .suspension => suspended
  | .icosahedral => small
  | .double => double
  | .higman => large
  | .suspendedIcosahedral => suspended.product small
  | .suspendedDouble => suspended.product double
  | .suspendedHigman => suspended.product large
  | .klein => klein
  | .mixed => klein.product small

attribute [local instance] Order.order Order.points

variable (k : Model) (r : ℕ)

local instance : PathConnectedSpace (Realization (input k).P) := (input k).rational.pathConnected

/-- A compact homogeneous manifold with the fixed-point property. -/
def Space := Around.B (input k).P r

instance : TopologicalSpace (Space k r) :=
  inferInstanceAs (TopologicalSpace (Around.B (input k).P r))

theorem nonempty : Nonempty (Space k r) := Around.nonempty (input k).P r

theorem cw : CWComplexSpace (Space k r) := Around.cw (input k).P r

theorem compact : CompactSpace (Space k r) := Around.compact (input k).P r

theorem connected : PreconnectedSpace (Space k r) := Around.connected (input k).P r

theorem manifold : LocalModels.Manifold false (Space k r) := Around.manifold (input k).P r

theorem homogeneous : HomogeneousSpace (Space k r) := Around.homogeneous (input k).P r

theorem fixed : FixedPointProperty (Space k r) := Around.fixed _ r (input k).rational

theorem notAspherical : ¬AsphericalSpace (Space k r) := Around.not_aspherical (input k).P r

theorem nonzero : ¬EulerCharacteristicZeroSpace (Space k r) :=
  Around.nonzero _ r (input k).rational

theorem notRationallyAcyclic : ¬RationallyAcyclicSpace (Space k r) :=
  Around.not_rationallyAcyclic _ r (input k).rational

theorem noH : ¬AdmitsHSpaceStructure (Space k r) := Around.not_hSpace _ r (input k).rational

theorem abelian : AbelianFundamentalGroupSpace (Space k r) ↔ k = .suspension :=
  (Around.abelian_iff _ r).trans ((input k).abelian.trans decide_eq_true_iff)

theorem finite : FiniteFundamentalGroupSpace (Space k r) ↔ k.finite :=
  (Around.finite_iff _ r).trans (input k).finite

theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space k r) ↔ k.torsionFree :=
  (Around.torsionFree_iff _ r).trans (input k).torsionFree

theorem simply : SimplyConnectedSpace (Space k r) ↔ k = .suspension := by
  have : PathConnectedSpace (Space k r) := Around.path (input k).P r
  refine ⟨fun _ ↦ (abelian k r).mp simplyConnected_abelianFundamentalGroup, fun he ↦ ?_⟩
  subst k
  have := (finite .suspension r).mpr rfl
  have := (torsionFree .suspension r).mpr rfl
  exact pathConnected_finite_torsionFree_simplyConnected

theorem first : TrivialFirstHomologySpace (Space k r) ↔ k.first :=
  (Around.first_iff _ r).trans (input k).first

theorem homology : TorsionFreeHomologySpace (Space k r) ↔ k.free :=
  (Around.homology_iff _ r).trans (input k).homology

/-- The fundamental group is the original one. -/
theorem pi (x : Space k r) :
    ∃ y : Realization (input k).P, Nonempty
      (FundamentalGroup (Space k r) x ≃* FundamentalGroup (Realization (input k).P) y) :=
  Around.pi (input k).P r x

/-- Each example has the rational homology of a projective space. -/
theorem rational :
    ProjectiveHomology ℚ (Space k r) (Around.m (input k).P r + 1) :=
  Around.rational _ r (input k).rational

/-- For a fixed input, the homotopy type detects the parameter. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (Space k r) (Space k s)) : r = s :=
  Around.parameter (input k).P r (input k).rational (s := s) e

end TopologyByExample.BlowUp.Examples
