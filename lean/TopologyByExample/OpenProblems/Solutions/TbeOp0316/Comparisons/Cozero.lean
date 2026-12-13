/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma

/-!
# Covering dimension and the Stone–Čech compactification of a normal space

Extend a finite cover using a shrinking and Urysohn functions. The extended sets cover
the compactification and each trace lies in the corresponding original member. Density
bounds the multiplicity of the extended cover by that of the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] [NormalSpace X]

private theorem extend_cover {k : ℕ} (U : Fin k → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) :
    ∃ V : Fin k → Set (StoneCech X), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      (∀ i, stoneCechUnit ⁻¹' V i ⊆ U i) := by
  obtain ⟨W, hw, _, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ => toFinite _) hc
  choose f hf₀ hf₁ hf using fun i => exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl isClosed_closure (disjoint_compl_left_iff_subset.mpr (hs i))
  let g (i : Fin k) (x : X) : unitInterval := ⟨f i x, hf i x⟩
  have hg (i : Fin k) : Continuous (g i) := (f i).continuous.subtype_mk _
  let p (i : Fin k) (z : StoneCech X) : ℝ := (stoneCechExtend (hg i) z).val
  have hp (i : Fin k) : Continuous (p i) :=
    continuous_subtypeVal.comp (continuous_stoneCechExtend (hg i))
  have htrace (i : Fin k) (x : X) : p i (stoneCechUnit x) = f i x := by
    simp [p, stoneCechExtend_stoneCechUnit, g]
  refine ⟨fun i => {z | p i z ≠ 0}, fun i => isOpen_ne_fun (hp i) continuous_const, ?_, ?_⟩
  · have hclosed : IsClosed (⋃ i, {z | p i z = 1}) :=
      isClosed_iUnion_of_finite fun i => isClosed_eq (hp i) continuous_const
    refine eq_univ_of_forall fun z => ?_
    have hz : z ∈ ⋃ i, {z | p i z = 1} := by
      refine denseRange_stoneCechUnit.induction_on z hclosed fun x => ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, (htrace i x).trans (hf₁ i (subset_closure hi))⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i, (show p i z = 1 from hi).trans_ne one_ne_zero⟩
  · intro i x hx
    by_contra h
    exact hx ((htrace i x).trans (hf₀ i h))

/-- For a normal space the finite open cover dimension is unchanged by
taking the Stone–Čech compactification. -/
public theorem cozero_iff {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} :
    CozeroCoveringDimLe n X ↔ CoveringDimLe n X := by
  constructor
  · intro h k U ho hc
    obtain ⟨V, hv, hcv, hs⟩ := extend_cover U ho hc
    obtain ⟨m, P, hp, hcp, horder⟩ := h k V hv hcv
    refine ⟨m, fun j => stoneCechUnit ⁻¹' P j, fun j => ?_, ?_, fun x => horder (stoneCechUnit x)⟩
    · obtain ⟨i, hi⟩ := (hp j).2
      exact ⟨(hp j).1.preimage continuous_stoneCechUnit, i, (preimage_mono hi).trans (hs i)⟩
    · rw [← preimage_iUnion, hcp, preimage_univ]
  · intro h k U ho hc
    obtain ⟨W, hw, hwo, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ => toFinite _) hc
    obtain ⟨m, P, hp, hcp, horder⟩ := h k (fun i => stoneCechUnit ⁻¹' W i)
      (fun i => (hwo i).preimage continuous_stoneCechUnit) (by rw [← preimage_iUnion, hw,
        preimage_univ])
    obtain ⟨V, hv, hcv, hsub⟩ := extend_cover P (fun i => (hp i).1) hcp
    refine ⟨m, V, fun j => ⟨hv j, ?_⟩, hcv, fun z => ?_⟩
    · obtain ⟨i, hi⟩ := (hp j).2
      refine ⟨i, (Dense.open_subset_closure_inter denseRange_stoneCechUnit (hv j)).trans
        ((closure_mono ?_).trans (hs i))⟩
      rintro _ ⟨hx, x, rfl⟩
      exact hi (hsub j hx)
    · let S := {i | z ∈ V i}
      obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open
        (isOpen_iInter_of_finite fun i : S => hv i.val)
        ⟨z, mem_iInter.mpr fun i => i.property⟩
      refine (ncard_le_ncard (s := S) (t := {i | x ∈ P i}) ?_).trans (horder x)
      exact fun i hi => hsub i (mem_iInter.mp hx ⟨i, hi⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
