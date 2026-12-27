/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowCoverSum
public import TopologyByExample.Theorems.FundamentalGroupPi
public import TopologyByExample.Spaces.CWTubeTorsion
import all TopologyByExample.Theorems.BinaryHomology

/-!
# Nonaspherical rationally acyclic manifolds with torsion-free fundamental group

Adding the pair manifold around the suspended projective plane preserves
the fundamental group and rational homology of a power of the small cover.
A simply connected retract has nonvanishing second homology, ruling out
asphericity of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.CoverExample

open CWComplexes CWTube McCord CubeManifold Around

attribute [local instance] Torsion.simply

variable (r : ℕ)

/-- A power of the small cover joined to the pair manifold around the
suspended projective plane. -/
def Space := CoverSum.Space Torsion.P r

instance : TopologicalSpace (Space r) :=
  inferInstanceAs (TopologicalSpace (CoverSum.Space Torsion.P r))

theorem cardinality : Fintype.card Torsion.P = 33 := by decide

theorem exponent : CoverSum.index Torsion.P r + 1 = r + 9 := by
  unfold CoverSum.index
  rw [cardinality]
  omega

theorem chart (x : Space r) : LocalModels.At x (Fin (4 * (r + 9)) → ℝ) := by
  rw [← exponent r, CoverSum.dim]
  exact CoverSum.chart Torsion.P r x

theorem path : PathConnectedSpace (Space r) := CoverSum.path Torsion.P r

theorem nonempty : Nonempty (Space r) := (path r).nonempty

theorem connected : PreconnectedSpace (Space r) :=
  have := path r
  inferInstance

theorem compact : CompactSpace (Space r) := CoverSum.compact Torsion.P r

theorem cw : CWComplexSpace (Space r) := CoverSum.cw Torsion.P r

theorem manifold : LocalModels.Manifold false (Space r) := CoverSum.manifold Torsion.P r

theorem homogeneous : HomogeneousSpace (Space r) := CoverSum.homogeneous Torsion.P r

theorem rational : RationallyAcyclicSpace (Space r) := CoverSum.rational _ r Torsion.rational

theorem fixed : FixedPointProperty (Space r) := CoverSum.fixed _ r Torsion.rational

theorem notFirst : ¬TrivialFirstHomologySpace (Space r) :=
  CoverSum.not_first _ r Torsion.rational

theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space r) := CoverSum.nonabelian Torsion.P r

theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space r) :=
  (CoverSum.torsionFree_iff Torsion.P r).mpr simplyConnected_torsionFreeFundamentalGroup

theorem infinite : ¬FiniteFundamentalGroupSpace (Space r) := by
  have := path r
  have := torsionFree r
  intro h
  have := pathConnected_finite_torsionFree_simplyConnected (X := Space r)
  exact nonabelian r simplyConnected_abelianFundamentalGroup

theorem torsion : ¬TorsionFreeHomologySpace (Space r) := CoverSum.torsion _ r Torsion.torsion

theorem notAspherical : ¬AsphericalSpace (Space r) :=
  CoverSum.not_aspherical Torsion.P r fun h ↦
    Torsion.second ((acyclic_of_simplyConnected_aspherical h).vanish 2 (by decide))

/-- The fundamental group is the direct power of the original group. -/
theorem pi (z : Space r) (x : Small) :
    Nonempty (FundamentalGroup (Space r) z ≃* (Fin (r + 9) → FundamentalGroup Small x)) := by
  rw [← exponent r]
  obtain ⟨e⟩ := CoverSum.pi_of_simple Torsion.P r z (fun _ ↦ x)
  exact ⟨e.trans (fundamentalGroupPi (fun _ ↦ x))⟩

/-- The second homology group contains the nonzero second homology of
the suspended plane. -/
theorem second : ¬Subsingleton (SingularHomology ℤ (Space r) 2) := by
  intro h
  obtain ⟨s, p, hi⟩ := CoverSum.retract Torsion.P r
  have := sub_of_retract ℤ s p hi 2 h
  exact Torsion.second (homotopyEquivSingularHomologyEquiv ℤ
    (flagsEquiv Torsion.P _ (enough Torsion.P r)).symm 2).toEquiv.subsingleton

/-- The homotopy type determines the exponent. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (Space r) (Space s)) : r = s :=
  CoverSum.parameter Torsion.P r e

end TopologyByExample.BlowUp.CoverExample
