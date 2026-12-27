/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowMain
public import TopologyByExample.Spaces.BlowUp.BlowTube
public import TopologyByExample.Spaces.BlowUp.BlowPi
public import TopologyByExample.Spaces.CWTubePerfect
public import TopologyByExample.Spaces.CWTubeGroups
public import TopologyByExample.Theorems.LeafBundle024
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions

/-!
# A homogeneous complex on which every homeomorphism has a fixed point

Take the space of disjoint face pairs around an acyclic complex whose fundamental group is
the binary icosahedral group, with enough unused vertices for its dimension to be a multiple
of four. It is a closed manifold with the integral homology of a sphere and the same
fundamental group. Replace a ball by a neighbourhood of a complex projective hyperplane. The
result is a homogeneous finite cell complex with vanishing first homology and the rational
homology of a complex projective space of even complex dimension, so every homeomorphism has
a fixed point by the Lefschetz theorem. It is not simply connected, since the original
manifold is not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology Metric TopologyByExample.McCord TopologyByExample.CWTube

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

open TopologyByExample.BlowUp

/-- The blow-up around an acyclic complex which is not simply connected. -/
theorem exists_blow (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)]
    (hP : AcyclicSpace (Realization P)) (hs : ¬SimplyConnectedSpace (Realization P)) :
    FrontierMined.CWObstructionRowMUA11644 := by
  obtain ⟨g, hg, h4⟩ : ∃ g, 4 ≤ g ∧ (Fintype.card P + g) % 4 = 3 :=
    ⟨4 + (3 + 3 * Fintype.card P) % 4, by omega, by omega⟩
  have hp : 0 < Fintype.card P := by
    obtain ⟨w⟩ := (inferInstance : PathConnectedSpace (Realization P)).nonempty
    exact Fintype.card_pos_iff.mpr ⟨(Realization.exists_pos_weight w).choose⟩
  obtain ⟨m, hm⟩ : ∃ m, Fintype.card P + g = 2 * m + 5 :=
    ⟨(Fintype.card P + g - 5) / 2, by omega⟩
  have hodd : Odd m := by
    rw [Nat.odd_iff]
    omega
  let K := flags P g (by omega)
  have hV : Fintype.card (P ⊕ Fin g) = 2 * m + 5 := by
    rw [Fintype.card_sum, Fintype.card_fin, hm]
  have hK : AcyclicSpace (Realization (Faces K)) := (flags_acyclic P g _).mpr hP
  have hG : Ghosts K 4 := by
    obtain ⟨j, hj⟩ := ghosts_flags P g (by omega)
    exact ⟨(Fin.castLEEmb hg).trans j, fun i ↦ hj _⟩
  obtain ⟨p⟩ := Fintype.card_pos_iff.mp hp
  have hv : K.face {Sum.inl p} :=
    ⟨fun i h ↦ Sum.inr_ne_inl (mem_singleton_iff.mp h), IsChain.singleton⟩
  obtain ⟨s⟩ := exists_chain K hV hv (hG.choose_spec 0)
  let b := simplexBall s (chain_bound K hV)
  have : CWComplexSpace (CWTube.Space K) := Realization.cwComplexSpace
  have : CompactSpace (CWTube.Space K) := compactSpace_realization
  have : T2Space (CWTube.Space K) := Realization.t2Space
  have := flags_pathConnected P g (by omega)
  have : PathConnectedSpace (CWTube.Space K) := CWTube.pathConnected K hG
  have hcw : CWComplexSpace (Space b) := simplex_cw s (chain_bound K hV)
  have hpre : PreconnectedSpace (Space b) := connected_blow b
  have := nonempty_sphere (m := m)
  have : LocallyPathConnectedSpace (CWTube.Space K) := CWComplexes.cw_locallyPathConnected
  have hM (w : CWTube.Space K) : LocalModels.At w (Fin (2 * (m + 1)) → ℝ) := by
    have h1 := (levelChart K (levelHomeo K w)).map (levelHomeo K).symm
    rw [Homeomorph.symm_apply_apply, hV] at h1
    exact h1
  have hhom : HomogeneousSpace (Space b) := LocalModels.homogeneous (fixed_space b hM)
  have hne : Nonempty (Space b) := ⟨ray b (Classical.arbitrary _) 0⟩
  have : PathConnectedSpace (Space b) := CWComplexes.cw_connected_nonempty_pathConnected
  refine ⟨Space b, inferInstance, hcw, hpre, inferInstance, fun h ↦ hs ?_, ?_, hhom, ?_⟩
  · have h1 := simplyConnected_original b
    refine (CWTube.Groups.simply (X := CWTube.Space K) (Y := Realization P) fun x ↦ ?_).mp h1
    obtain ⟨q, ⟨e⟩⟩ := flags_pi P g (by omega) (projection K (Realization.comparison x))
    exact ⟨q, ⟨(piEquiv K hG x).trans e⟩⟩
  · have := pairs_vanish K hV hK 1 le_rfl (by omega)
    exact ⟨first_homology b hodd.pos ℤ⟩
  · exact fixed_blow b hodd (pairs_vanish_rational K hV hK) (pairs_top K hV hK)

/-- There is a homogeneous finite cell complex with vanishing first homology and nontrivial
fundamental group on which every homeomorphism has a fixed point. -/
theorem op11644 : FrontierMined.CWObstructionRowMUA11644 := by
  have := Small.pathConnected
  refine exists_blow Small.P Small.acyclic fun h ↦ Small.nonabelian ?_
  exact CWComplexes.simplyConnected_abelianFundamentalGroup

end TopologyByExample.OpenProblems.Resolved.BlowUp
