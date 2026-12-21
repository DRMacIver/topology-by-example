/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Spaces.ArensFort
import TopologyByExample.Spaces.LexicographicSquare
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.SparseTwin001

/-!
# Separable spaces with an ordinal tail

An ordinal tail obstructs Lindelöfness and hence σ-compactness. The open part
determines the failures of first countability and local connectedness used below.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTailExamples

open Solutions.Sweep30E1 Solutions.Sweep30E2Constructions

/-- TBE-OP-11678. Put the continuum cube above the ordinal tail. -/
public theorem op11678 : FrontierMined.GeneralObstructionRowMUA11678 := by
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have : LocallyInjectivelyPathConnectedSpace ContinuumCube :=
    ContinuumCube.locallyInjectivelyPathConnectedSpace
  refine ⟨RightOrderOmegaOneTail ContinuumCube, inferInstance, inferInstance, inferInstance,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.mpr inferInstance,
    rot_not_firstCountableTopology ?_, rot_separableSpace_of_nonempty,
    fun _ ↦ RightOrderOmegaOneTail.not_lindelofSpace (X := ContinuumCube) inferInstance,
    rot_weaklyLocallyCompactSpace_of_compact⟩
  exact fun _ ↦ ContinuumCube.not_seqCompactSpace inferInstance

/-- TBE-OP-11716. The open Arens–Fort subspace prevents first countability. -/
public theorem op11716 : FrontierMined.GeneralObstructionRowMUA11716 :=
  ⟨RightOrderOmegaOneTail ArensFort, inferInstance, inferInstance, inferInstance,
    rot_not_firstCountableTopology ArensFort.not_firstCountableTopology,
    rot_separableSpace_of_nonempty, fun _ ↦
      RightOrderOmegaOneTail.not_lindelofSpace (X := ArensFort) inferInstance, inferInstance⟩

private theorem combTail :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ NormalSpace X ∧
      PreconnectedSpace X ∧ ¬ LocallyConnectedSpace X ∧ FirstCountableTopology X ∧
      SeparableSpace X ∧ ¬ SigmaCompactSpace X ∧ ¬ SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X := by
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let p : CombSpace × ℝ := (CombSpace.origin, 0)
  exact ⟨PointedTail (CombSpace × ℝ) p LeftRay, inferInstance, PointedTail.t0Space,
    PointedTail.normalSpace isClosed_singleton, PointedTail.preconnectedSpace,
    PointedTail.not_locallyConnectedSpace
      (Solutions.Sweep29FToolkit.not_locallyConnected_prod_left
        CombSpace.not_locallyConnectedSpace),
    PointedTail.firstCountableTopology, PointedTail.separableSpace,
    PointedTail.not_sigmaCompactSpace_right (fun _ ↦ LeftRay.not_lindelofSpace inferInstance),
    PointedTail.not_seqCompactSpace Solutions.Sweep29E1.not_seqCompactSpace_prod_real,
    PointedTail.weaklyLocallyCompactSpace⟩

/-- TBE-OP-11726. An ordinal tail attached at one point of the comb times the real line. -/
public theorem op11726 : FrontierMined.GeneralObstructionRowMUA11726 := by
  obtain ⟨X, t, h₀, hn, hc, hl, _, hs, hσ, hseq, hw⟩ := combTail
  exact ⟨X, t, h₀, hn, hc, hl, hs, hσ, hseq, hw⟩

/-- TBE-OP-11733. The same space also has a countable neighbourhood base at each point. -/
public theorem op11733 : FrontierMined.GeneralObstructionRowMUA11733 := by
  obtain ⟨X, t, _, hn, hc, hl, hf, hs, hσ, hseq, hw⟩ := combTail
  exact ⟨X, t, hn, hc, hl, hf, hs, hσ, hseq, hw⟩

/-- TBE-OP-11665. Specialization on the tail is total, giving complete normality. -/
public theorem op11665 : FrontierMined.GeneralObstructionRowMUA11665 := by
  let p : CombSpace × ℝ := (CombSpace.origin, 0)
  let X := PointedTail (CombSpace × ℝ) p LeftRay
  have : T0Space X := PointedTail.t0Space
  exact ⟨X, inferInstance, fun _ ↦ PointedTail.not_t1Space (x₀ := p) (B := LeftRay) inferInstance,
    PointedTail.completelyNormalSpace isClosed_singleton leftRay_specializes_total,
    PointedTail.preconnectedSpace, PointedTail.separableSpace,
    PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace,
    PointedTail.not_seqCompactSpace Solutions.Sweep29E1.not_seqCompactSpace_prod_real⟩

private theorem bernsteinTail :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬RegularSpace X ∧ NormalSpace X ∧
      PreconnectedSpace X ∧ ¬PathPreconnectedSpace X ∧ LocallyConnectedSpace X ∧
      FirstCountableTopology X ∧ SeparableSpace X ∧ ¬LindelofSpace X := by
  obtain ⟨p⟩ := (inferInstance : Nonempty BernsteinPlane.carrier)
  let X := PointedTail BernsteinPlane.carrier p LeftRay
  have : T0Space X := PointedTail.t0Space
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  have : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  refine ⟨X, inferInstance, fun _ ↦ PointedTail.not_t1Space (x₀ := p) (B := LeftRay) inferInstance,
    PointedTail.normalSpace isClosed_singleton, PointedTail.preconnectedSpace,
    PointedTail.not_pathPreconnectedSpace ?_, PointedTail.locallyConnectedSpace,
    PointedTail.firstCountableTopology, PointedTail.separableSpace,
    PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace⟩
  intro hp
  have : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
    BernsteinPlane.totally_path_disconnected
  have : Subsingleton BernsteinPlane.carrier := TotallyPathDisconnectedSpace.subsingleton
  exact BernsteinPlane.not_sigmaCompactSpace inferInstance

/-- TBE-OP-11685. The connected Bernstein set is a retract of the space. -/
public theorem op11685 : FrontierMined.GeneralObstructionRowMUA11685 := by
  obtain ⟨X, t, _, hn, hc, hp, hl, _, hs, hL⟩ := bernsteinTail
  exact ⟨X, t, hn, hc, hp, hl, hs, hL⟩

/-- TBE-OP-11694. The tail also preserves first countability and prevents regularity. -/
public theorem op11694 : FrontierMined.GeneralObstructionRowMUA11694 := by
  obtain ⟨X, t, hr, hn, hc, hp, hl, hf, _, hL⟩ := bernsteinTail
  exact ⟨X, t, hr, hn, hc, hp, hl, hf, hL⟩

/-- TBE-OP-11736. A countable power of the ordinal tail prevents weak local compactness. -/
public theorem op11736 : FrontierMined.GeneralObstructionRowMUA11736 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  let p : CombSpace × ℝ := (CombSpace.origin, 0)
  refine ⟨PointedTail (CombSpace × ℝ) p (ℕ → LeftRay), inferInstance, PointedTail.t0Space,
    fun _ ↦ PointedTail.not_t2Space (x₀ := p) (B := ℕ → LeftRay) inferInstance,
    PointedTail.normalSpace isClosed_singleton, PointedTail.pathPreconnectedSpace,
    PointedTail.not_locallyConnectedSpace
      (Solutions.Sweep29FToolkit.not_locallyConnected_prod_left
        CombSpace.not_locallyConnectedSpace),
    PointedTail.firstCountableTopology, PointedTail.separableSpace,
    PointedTail.not_lindelofSpace_right ?_,
    PointedTail.not_seqCompactSpace Solutions.Sweep29E1.not_seqCompactSpace_prod_real,
    PointedTail.not_weaklyLocallyCompactSpace_right piNat_leftRay_not_weaklyLocallyCompactSpace⟩
  intro hl
  exact LeftRay.not_lindelofSpace (.of_continuous_surjective
    (continuous_apply (A := fun _ : ℕ ↦ LeftRay) 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))

/-- TBE-OP-11721. Use the lexicographic square as the retract of a countably compact space. -/
public theorem op11721 : FrontierMined.GeneralObstructionRowMUA11721 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : LocallyPathConnectedSpace (ℕ → LeftRay) := piNat_leftRay_locallyPathConnectedSpace
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  exact ⟨PointedTail LexicographicSquare (toLex (0, 0)) (ℕ → LeftRay), inferInstance,
    PointedTail.t0Space, PointedTail.normalSpace isClosed_singleton,
    PointedTail.preconnectedSpace,
    PointedTail.not_pathPreconnectedSpace LexicographicSquare.not_pathPreconnectedSpace,
    PointedTail.locallyConnectedSpace, PointedTail.countablyCompactSpace,
    PointedTail.not_weaklyLocallyCompactSpace_right piNat_leftRay_not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.OrdinalTailExamples
