/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowTube
public import TopologyByExample.Spaces.BlowUp.BlowHom
import TopologyByExample.Theorems.LeafBundle024

/-!
# Blowing up a manifold around an order complex

Choose any multiple of four strictly larger than the number of vertices.
Add enough unused vertices to make the complex of disjoint face pairs
a manifold of this dimension. Choose a simplex of top dimension and
replace its interior by the complement of a point in projective space.
The resulting manifold still has a finite CW structure.

The construction is adapted from Deklan Webster's solutions to TBE-OP-11642
and TBE-OP-11644, written by Claude Opus 5.6 (Anthropic's AI model) under
his direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BlowUp.Around

open CWTube CWComplexes McCord LocalModels

variable (P : Type) [PartialOrder P] [Fintype P] (r : ℕ)

/-- Complex dimension of the exceptional divisor. -/
def m := 2 * (Fintype.card P / 4 + r) + 1

omit [PartialOrder P] in
theorem odd : Odd (m P r) := ⟨_, rfl⟩

omit [PartialOrder P] in
theorem dimension : 2 * (m P r + 1) = 4 * (Fintype.card P / 4 + 1 + r) := by
  unfold m
  omega

/-- Number of extra vertices in the ambient sphere construction. -/
def extra := 2 * m P r + 5 - Fintype.card P

omit [PartialOrder P] in
theorem four : 4 ≤ extra P r := by
  unfold extra m
  omega

omit [PartialOrder P] in
theorem enough : 1 ≤ extra P r := le_trans (by decide) (four P r)

omit [PartialOrder P] in
theorem vertices : Fintype.card (P ⊕ Fin (extra P r)) = 2 * m P r + 5 := by
  rw [Fintype.card_sum, Fintype.card_fin]
  unfold extra m
  omega

/-- The order complex inside the enlarged simplex. -/
abbrev core := flags P (extra P r) (enough P r)

/-- The manifold of disjoint face pairs. -/
abbrev M := CWTube.Space (core P r)

theorem unused : Ghosts (core P r) 4 := by
  obtain ⟨j, hj⟩ := ghosts_flags P (extra P r) (enough P r)
  exact ⟨(Fin.castLEEmb (four P r)).trans j, fun i ↦ hj _⟩

theorem compact_original : CompactSpace (M P r) := compactSpace_realization

theorem t2_original : T2Space (M P r) := Realization.t2Space

theorem chart_original (x : M P r) : At x (Fin (2 * (m P r + 1)) → ℝ) := by
  let K := core P r
  have h := (levelChart K (levelHomeo K x)).map (levelHomeo K).symm
  rw [Homeomorph.symm_apply_apply, vertices] at h
  exact h

variable [PathConnectedSpace (Realization P)]

theorem path_original : PathConnectedSpace (M P r) := by
  have := flags_pathConnected P (extra P r) (enough P r)
  exact CWTube.pathConnected (core P r) (unused P r)

/-- Choose a simplex of top dimension in the manifold of disjoint pairs. -/
def chamber : Realization.Cell (Pairs (core P r)) (2 * (m P r + 1)) := by
  let w := Classical.arbitrary (Realization P)
  let p := (Realization.exists_pos_weight w).choose
  have hv : (core P r).face {Sum.inl p} :=
    ⟨fun i h ↦ Sum.inr_ne_inl (mem_singleton_iff.mp h), IsChain.singleton⟩
  exact (exists_chain (core P r) (vertices P r) hv ((unused P r).choose_spec 0)).some

/-- The closed ball parametrising the chosen simplex. -/
def ball : Ball (M P r) (m P r + 1) :=
  simplexBall (chamber P r) (chain_bound (core P r) (vertices P r))

/-- The blow-up of the pair manifold at the centre of the chosen simplex. -/
abbrev B := BlowUp.Space (ball P r)

attribute [local instance] compact_original t2_original path_original

theorem cw : CWComplexSpace (B P r) :=
  simplex_cw (chamber P r) (chain_bound (core P r) (vertices P r))

theorem compact : CompactSpace (B P r) := inferInstance

theorem connected : PreconnectedSpace (B P r) := connected_blow (ball P r)

theorem nonempty : Nonempty (B P r) := by
  have := nonempty_sphere (m := m P r)
  exact ⟨ray (ball P r) (Classical.arbitrary _) 0⟩

attribute [local instance] cw compact connected nonempty

theorem path : PathConnectedSpace (B P r) := cw_connected_nonempty_pathConnected

theorem homogeneous : HomogeneousSpace (B P r) :=
  LocalModels.homogeneous (fixed_space (ball P r) (chart_original P r))

theorem manifold : Manifold false (B P r) := by
  have := cw_compact_metrizable (X := B P r)
  exact LocalModels.manifold (fixed_space (ball P r) (chart_original P r))

end TopologyByExample.BlowUp.Around
