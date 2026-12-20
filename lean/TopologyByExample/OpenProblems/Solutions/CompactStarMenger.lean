/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Theorems.ProjectionFanNormal
public import TopologyByExample.Theorems.ProjectionFanCozero
public import TopologyByExample.Theorems.ProjectionFanLocal
public import TopologyByExample.Theorems.DendriteLocal
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Spaces.Circle
import all TopologyByExample.Theorems.ProjectionFan

/-!
# A locally simply connected Menger space without cozero complementation

A compact star of uncountably many intervals has no simple closed curve.
Removing the hub from the image of a circle would leave a connected set
and hence would confine the circle to a single arm.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CompactStarMenger

open IndependentProjection.Fan Space

private abbrev Star := Space (cofinite : Filter ℝ) univ (0 : I)

private theorem no_circle : NoSimpleClosedCurve Star := by
  intro e he
  let S := {z | e z ≠ hub}
  have hc : IsPreconnected S := by
    by_cases h : ∃ z, e z = hub
    · obtain ⟨z, hz⟩ := h
      have eq : S = {z}ᶜ := by ext; simp [S, ← hz, he.eq_iff]
      exact eq ▸ CutMore.circle_puncture z
    push Not at h
    have eq : S = univ := eq_univ_of_forall h
    rw [eq]
    exact isPreconnected_univ
  have hn : S.Nonempty := by
    by_contra h
    have hh (z : Circle) : e z = hub := by
      by_contra heq
      exact h ⟨z, heq⟩
    have : Infinite Circle := not_finite_iff_infinite.mp Circle.not_finite
    obtain ⟨z, hz⟩ := exists_ne (1 : Circle)
    exact hz (he ((hh z).trans (hh 1).symm))
  obtain ⟨z, hz⟩ := hn
  obtain ⟨i, y, hy⟩ := covered (e z)
  let U (j : ℝ) := (arm j : I → Star) '' {(0 : I)}ᶜ
  have ho j : IsOpen (U j) := open_arm j isOpen_compl_singleton (by simp)
  have hm : e z ∈ U i := ⟨y, fun h ↦ hz (by rw [← hy, show y = 0 from h, arm_root]), hy⟩
  let V := ⋃ j ≠ i, U j
  have hv : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j
  have hsub : e '' S ⊆ U i ∪ V := by
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨j, a, ha⟩ := covered (e w)
    have hu : e w ∈ U j := ⟨a, fun h ↦ hw (by rw [← ha, show a = 0 from h, arm_root]), ha⟩
    by_cases h : j = i
    · exact Or.inl (h ▸ hu)
    exact Or.inr (mem_iUnion₂.mpr ⟨j, h, hu⟩)
  have hfix (w : Circle) : (arm i (retract i (e w)) : Star) = e w := by
    by_cases h : e w = hub
    · rw [h, retract, arm_root]
    have hw := mem_image_of_mem e (show w ∈ S from h)
    rcases hsub hw with ⟨a, _, ha⟩ | hvw
    · rw [← ha, retract_arm]
    obtain ⟨u, _, ⟨a, ha, hua⟩, huv⟩ := hc.image e e.continuous.continuousOn _ _ (ho i) hv
      hsub ⟨_, mem_image_of_mem _ hz, hm⟩ ⟨_, hw, hvw⟩
    obtain ⟨j, hj, b, _, hub'⟩ := mem_iUnion₂.mp huv
    exact (hj (arm_inj ha (hua.trans hub'.symm)).1.symm).elim
  apply Circle.not_injective_of_continuous (fun z ↦ (retract i (e z) : I).val)
    (continuous_subtypeVal.comp ((continuous_retract le_rfl i).comp e.continuous))
  intro a b hab
  exact he ((hfix a).symm.trans ((congrArg (arm i) (Subtype.ext hab)).trans (hfix b)))

/-- TBE-OP-11456. The compact star supplies the three properties. -/
theorem compactStarMenger : FrontierMined.RankedTriple0801 := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : T2Space Star := hausdorff le_rfl
  have : CompactSpace Star := compact
  have : LocallyPathConnectedSpace Star := locallyPathConnected isPathConnected_univ (mem_univ _)
  have : CoverGames.SigmaRelative Star := CoverGames.sigmaRelative_of_sigmaCompact
  refine ⟨Star, inferInstance, not_cozero le_rfl ?_ dense_univ,
    LocalHomotopy.localSimple_of_local_no_circle ?_,
    CoverGames.markov_of_sigmaRelative.strategic.selection⟩
  · exact fun _ h ↦ mem_cocountable.mpr (mem_cofinite.mp h).countable
  intro _
  refine ⟨univ, univ_mem, fun f hf ↦ no_circle ⟨fun z ↦ (f z).val,
    continuous_subtypeVal.comp f.continuous⟩ (Subtype.val_injective.comp hf)⟩

end TopologyByExample.OpenProblems.Resolved.CompactStarMenger
