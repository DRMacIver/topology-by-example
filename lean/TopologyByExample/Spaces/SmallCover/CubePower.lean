/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeMarked
public import TopologyByExample.Spaces.SmallCover.Profiles
public import TopologyByExample.Spaces.CWConnectedSumMarkedPower
import TopologyByExample.Spaces.SmallCover.CliqueTest
import TopologyByExample.Theorems.AcyclicTransfers
import TopologyByExample.Theorems.CWTorsion
import TopologyByExample.Theorems.SparseTwin031

/-!
# Positive powers of the rationally acyclic small cover

Mark a cube of largest dimension in the four-dimensional quotient and then
in each positive power. The powers are homogeneous, rationally acyclic and
have nonabelian torsion-free fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeManifold

open CWConnectedSum CWComplexes

theorem clique_bound (s : Finset Vert)
    (h : ∀ u ∈ s, ∀ v ∈ s, u ≠ v → graph u v) : s.card ≤ 4 :=
  of_checkCliques graph (fun t ↦ t.card ≤ 4) (List.finRange 11) (by decide) (by decide +kernel) s h

/-- Choose the all-positive cube on a maximal clique of size four. -/
def small_marked : Marked Small 4 :=
  marked group_free (by decide) {1, 2, 5, 6} (by decide) (by decide) clique_bound

namespace Power

/-- A positive finite power of the small cover. -/
abbrev Space (n : ℕ) := Fin (n + 1) → Small

variable (n : ℕ)

attribute [local instance] small_connected small_cw small_aspherical small_rational

theorem cw : CWComplexSpace (Space n) := (small_marked.power n).cells.cw

theorem path : PathConnectedSpace (Space n) := inferInstance

theorem homogeneous : HomogeneousSpace (Space n) := by
  refine ⟨fun x y ↦ ?_⟩
  choose f hf using fun i ↦ small_homogeneous.out (x i) (y i)
  exact ⟨Homeomorph.piCongrRight f, funext hf⟩

theorem rational : RationallyAcyclicSpace (Space n) := by
  induction n with
  | zero => exact (Homeomorph.rationallyAcyclicSpace_iff
      (Homeomorph.funUnique (Fin 1) Small)).mpr small_rational
  | succ n ih =>
    exact (Homeomorph.rationallyAcyclicSpace_iff (Marked.split Small (n + 1))).mpr
      (AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_right.mpr ih)

theorem aspherical : AsphericalSpace (Space n) := by
  induction n with
  | zero => exact (Homeomorph.asphericalSpace_iff
      (Homeomorph.funUnique (Fin 1) Small)).mpr small_aspherical
  | succ n ih =>
    exact (Homeomorph.asphericalSpace_iff (Marked.split Small (n + 1))).mpr
      (prod_aspherical_iff.mpr ⟨ih, small_aspherical⟩)

theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space n) := by
  have := cw n
  have := path n
  have := aspherical n
  exact cw_compact_connected_aspherical_torsionFree

theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space n) := by
  intro h
  have hp := (Homeomorph.abelianFundamentalGroupSpace_iff (Marked.split Small n)).mp h
  exact small_nonabelian (prod_abelianFundamentalGroup_iff.mp hp).2

end Power
end TopologyByExample.CubeManifold
