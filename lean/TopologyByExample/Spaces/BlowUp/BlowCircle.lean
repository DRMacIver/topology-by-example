/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandled

/-!
# A circle handle on the manifold around a finite order

Add a product of the circle and the complementary sphere, then blow up
the joining cylinder. This gives two odd generators in degrees one and
one below the dimension. Their contribution to Euler characteristic is
minus two, and the circle is a retract.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.Around.CircleHandle

open CWComplexes McCord LocalModels

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)

attribute [local instance] compact_original t2_original path_original homogeneous_original

/-- Dimension of the complementary sphere. -/
def k := 2 * m P r + 1

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem dim : 1 + k P r = 2 * (m P r + 1) := by unfold k; omega

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem three : 3 ≤ k P r := by have := (odd P r).pos; unfold k; omega

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem odd_k : Odd (k P r) := ⟨_, rfl⟩

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem distinct : 1 ≠ k P r := by have := three P r; omega

/-- Use the product of a circle and the complementary sphere in the sum. -/
def data : Handle (ball P r) 1 (k P r) :=
  handle P r (by decide) (by have := three P r; omega) (dim P r)

/-- The manifold obtained by blowing up the connecting cylinder. -/
abbrev T := (data P r).T

theorem cw : CWComplexSpace (T P r) := (data P r).cw

theorem compact : CompactSpace (T P r) := (data P r).compact

theorem path : PathConnectedSpace (T P r) := (data P r).path

theorem connected : PreconnectedSpace (T P r) := (data P r).connected

theorem nonempty : Nonempty (T P r) := (data P r).nonempty

theorem homogeneous : HomogeneousSpace (T P r) := (data P r).homogeneous

theorem manifold : Manifold false (T P r) := (data P r).manifold

theorem not_aspherical : ¬AsphericalSpace (T P r) := (data P r).not_aspherical (odd P r).pos

theorem no_fixed : ¬FixedPointProperty (T P r) := (data P r).no_fixed

attribute [local instance] cw compact path Around.path

/-- The two new integral generators leave torsion unchanged. -/
theorem homology_iff :
    TorsionFreeHomologySpace (T P r) ↔ TorsionFreeHomologySpace (Realization P) :=
  ((data P r).torsion_iff (distinct P r)).trans (Around.homology_iff P r)

variable (hp : RationallyAcyclicSpace (Realization P))

include hp

/-- The rational generators occur in degrees one, one below the dimension,
and all positive even degrees up to the dimension. -/
theorem rational :
    RankOneHomology ℚ (T P r) ({k P r, 1} ∪ degrees (m P r + 1)) :=
  (data P r).rank_one (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp)

/-- The two new generators lower the Euler characteristic by two. -/
theorem characteristic : HasEuler (T P r) (m P r : ℤ) :=
  (data P r).characteristic (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp)

/-- Different parameters give different homotopy types. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (T P r) (T P s)) : r = s := by
  have he := (characteristic P r hp).unique (HasEulerOver.of_equiv
    (homotopyEquivSingularHomologyEquiv ℚ e) (characteristic P s hp))
  unfold m at he
  omega

theorem nonzero : ¬EulerCharacteristicZeroSpace (T P r) :=
  (data P r).nonzero (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp) (odd P r)

theorem not_rationallyAcyclic : ¬RationallyAcyclicSpace (T P r) :=
  (data P r).not_rationallyAcyclic (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp)

theorem not_hSpace : ¬AdmitsHSpaceStructure (T P r) :=
  (data P r).not_hSpace (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp) (odd P r)

/-- Every homeomorphism has a fixed point. -/
theorem fixed_homeomorphism : HomeomorphismFixedPointProperty (T P r) :=
  (data P r).fixed_homeomorphism (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp)
    (odd P r)

/-- Rationally acyclic compact CW factors preserve the conclusion. -/
theorem fixed_prod (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : HomeomorphismFixedPointProperty (T P r × Y) :=
  (data P r).fixed_prod (by decide) (odd_k P r) (distinct P r) (Around.rational P r hp)
    (odd P r) Y

end TopologyByExample.BlowUp.Around.CircleHandle
