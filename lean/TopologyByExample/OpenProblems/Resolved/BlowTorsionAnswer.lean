/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowMain
public import TopologyByExample.Spaces.BlowUp.BlowRational
public import TopologyByExample.Spaces.BlowUp.BlowPi
public import TopologyByExample.Spaces.CWTubeGroups
public import TopologyByExample.Spaces.CWTubeTorsion
public import TopologyByExample.Theorems.LeafBundle024
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.CWManifoldBase

/-!
# A homogeneous complex with torsion on which every homeomorphism has a fixed point

Take the space of disjoint face pairs around a simply connected complex which is rationally
acyclic but has torsion in its second homology, with enough unused vertices for its dimension
to be a multiple of four. It is a simply connected closed manifold with the rational homology
of a sphere, and the second homology of the complex is a direct summand of its own. Replace a
ball by a neighbourhood of a complex projective hyperplane. The result is a homogeneous
finite cell complex with torsion in its homology and the rational homology of a complex
projective space of even complex dimension, so every homeomorphism has a fixed point by the
Lefschetz theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology Metric TopologyByExample.McCord TopologyByExample.CWTube

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

open TopologyByExample.BlowUp

/-- Torsion of a rationally acyclic face complex survives in the blow-up. -/
theorem second_vanish {V : Type} [Fintype V] (K : Complex V) (hg : Ghosts K 4) {m : ℕ}
    (hm : 1 ≤ m) (hK : RationallyAcyclicSpace (Realization (Faces K)))
    [CompactSpace (CWTube.Space K)] [T2Space (CWTube.Space K)]
    (b : Ball (CWTube.Space K) (m + 1)) (h : TorsionFreeHomologySpace (Space b)) :
    Subsingleton (SingularHomology ℤ (Realization (Faces K)) 2) := by
  obtain ⟨e⟩ := homology_sum b ℤ 1 (by omega) (by omega)
  let c := Realization.weakComparison (α := Faces K)
  let c' := Realization.weakComparison (α := Pairs K)
  have hF : RationallyAcyclicSpace (WithUpperSet (Faces K)) :=
    c.rationallyAcyclicSpace_iff.mp hK
  have zero (a : SingularHomology ℤ (WithUpperSet (Faces K)) 2) : a = 0 := by
    obtain ⟨n, hn, ha⟩ := (CWComplexes.rationallyAcyclic_homology_torsion 1 a).exists_nsmul_eq_zero
    let y := singularHomologyMap ℤ (Pivot.sectionMap K hg) 2 a
    have h1 : n • e (0, (c'.homologyEquiv ℤ 2).symm y) = 0 := by
      rw [← map_nsmul, Prod.smul_mk, smul_zero, ← map_nsmul, ← map_nsmul, ha, map_zero, map_zero]
      exact map_zero e
    have h2 := h.out 2 _ n hn.ne' h1
    have h3 : y = 0 := by
      have h4 := congrArg Prod.snd ((map_eq_zero_iff e e.injective).mp h2)
      exact (map_eq_zero_iff _ (c'.homologyEquiv ℤ 2).symm.injective).mp h4
    have h5 : singularHomologyMap ℤ (projection K) 2 y = a := by
      have h6 : (projection K).comp (Pivot.sectionMap K hg) = ContinuousMap.id _ := rfl
      rw [← CategoryTheory.ConcreteCategory.comp_apply, ← singularHomologyMap_comp, h6,
        singularHomologyMap_id]
      rfl
    rw [← h5, h3, map_zero]
  have : Subsingleton (SingularHomology ℤ (WithUpperSet (Faces K)) 2) :=
    ⟨fun x y ↦ (zero x).trans (zero y).symm⟩
  exact (c.homologyEquiv ℤ 2).toEquiv.subsingleton

/-- The blow-up around a simply connected rationally acyclic complex with torsion. -/
theorem exists_blow_torsion (P : Type) [PartialOrder P] [Fintype P]
    [PathConnectedSpace (Realization P)] (hP : RationallyAcyclicSpace (Realization P))
    (hs : SimplyConnectedSpace (Realization P))
    (ht : ¬Subsingleton (SingularHomology ℤ (Realization P) 2)) :
    FrontierMined.CWObstructionRowMUA11642 := by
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
  have hK : RationallyAcyclicSpace (Realization (Faces K)) :=
    (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv (flagsEquiv P g (by omega))).mpr hP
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
  have hsc : SimplyConnectedSpace (CWTube.Space K) := by
    refine (CWTube.Groups.simply (X := CWTube.Space K) (Y := Realization P) fun x ↦ ?_).mpr hs
    obtain ⟨q, ⟨e⟩⟩ := flags_pi P g (by omega) (projection K (Realization.comparison x))
    exact ⟨q, ⟨(piEquiv K hG x).trans e⟩⟩
  refine ⟨Space b, inferInstance, hcw, hpre, inferInstance, ?_, fun h ↦ ht ?_, hhom, ?_⟩
  · have := (simplyConnected_trivialFirstHomology (X := CWTube.Space K)).out
    exact ⟨first_homology b hodd.pos ℤ⟩
  · have := second_vanish K hG hodd.pos hK b h
    exact (homotopyEquivSingularHomologyEquiv ℤ
      (flagsEquiv P g _) 2).symm.toEquiv.subsingleton
  · exact fixed_blow b hodd (rational_vanish K hV hK) (rational_top K hV hK)

/-- There is a homogeneous finite cell complex with vanishing first homology and with torsion
in its homology on which every homeomorphism has a fixed point. -/
theorem op11642 : FrontierMined.CWObstructionRowMUA11642 := by
  have := Torsion.simply
  exact exists_blow_torsion Torsion.P Torsion.rational Torsion.simply Torsion.second

end TopologyByExample.OpenProblems.Resolved.BlowUp
