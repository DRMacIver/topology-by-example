/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Analysis.LocallyConvex.WithSeminorms
public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Topology.Bornology.BoundedOperation

/-!
# Descending and lifting circle maps

Two facts about continuity combine to detect separation on the boundary
of a planar domain. First, a closed parametrisation and a closed subset
covering the target allow one to check continuity on the two pieces, even
if the map being checked is only defined on part of the target. Second,
a circle map on the punctured plane tending to one at infinity has a real
lift. Inversion about the puncture lets us apply the lifting theorem on
the entire plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Set Topology

namespace TopologyByExample

/-- Check continuity on a subset of a space covered by a closed set and
the image of a closed map. The subset need not be closed. -/
theorem continuousOn_of_closed_image_cover {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {S : Set X} {K T : Set Y} {f : X → Y} {g : Y → Z}
    (hs : IsClosed S) (hk : IsClosed K) (hcover : Kᶜ ⊆ f '' S)
    (hf : ∀ A ⊆ S, IsClosed A → IsClosed (f '' A))
    (hg : ContinuousOn g (K ∩ T))
    (hgf : ContinuousOn (g ∘ f) (S ∩ f ⁻¹' T)) : ContinuousOn g T := by
  rw [continuousOn_iff_isClosed] at hg hgf ⊢
  intro W hw
  obtain ⟨A, ha, he⟩ := hg W hw
  obtain ⟨B, hb, he'⟩ := hgf W hw
  refine ⟨A ∩ K ∪ f '' (B ∩ S),
    (ha.inter hk).union (hf _ inter_subset_right (hb.inter hs)), ?_⟩
  ext y
  constructor
  · rintro ⟨hyw, hyt⟩
    refine ⟨?_, hyt⟩
    by_cases hy : y ∈ K
    · exact Or.inl ⟨(show y ∈ A ∩ (K ∩ T) from he ▸ ⟨hyw, hy, hyt⟩).1, hy⟩
    · obtain ⟨x, hx, rfl⟩ := hcover hy
      have h : x ∈ B ∩ (S ∩ f ⁻¹' T) := by rw [← he']; exact ⟨hyw, hx, hyt⟩
      exact Or.inr ⟨x, ⟨h.1, hx⟩, rfl⟩
  · rintro ⟨⟨hya, hyk⟩ | ⟨x, ⟨hxb, hxs⟩, rfl⟩, hyt⟩
    · have h : y ∈ g ⁻¹' W ∩ (K ∩ T) := by rw [he]; exact ⟨hya, hyk, hyt⟩
      exact ⟨h.1, hyt⟩
    · have h : x ∈ (g ∘ f) ⁻¹' W ∩ (S ∩ f ⁻¹' T) := by
        rw [he']
        exact ⟨hxb, hxs, hyt⟩
      exact ⟨h.1, hyt⟩

/-- A circle map continuous off a point and tending to one at infinity
lifts through the exponential covering on the punctured space. -/
theorem exists_circle_lift_of_tendsto_cobounded {𝕜 : Type*}
    [NormedDivisionRing 𝕜] [NormedSpace ℝ 𝕜] {p : 𝕜} {f : 𝕜 → Circle}
    (hc : ContinuousOn f {p}ᶜ) (ht : Tendsto f (cobounded 𝕜) (𝓝 1)) :
    ∃ L : 𝕜 → ℝ, ContinuousOn L {p}ᶜ ∧ EqOn (Circle.exp ∘ L) f {p}ᶜ := by
  classical
  let g := Function.update (fun z : 𝕜 ↦ f (p + z⁻¹)) 0 1
  have hgc : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro z
    rcases eq_or_ne z 0 with rfl | hz
    · exact continuousAt_update_same.mpr <|
        ht.comp ((tendsto_const_add_cobounded p).comp tendsto_inv₀_nhdsNE_zero)
    · apply (continuousAt_update_of_ne hz).mpr
      have hm : p + z⁻¹ ∈ ({p} : Set 𝕜)ᶜ := by simp [hz]
      have h : ContinuousAt (fun w : 𝕜 ↦ p + w⁻¹) z :=
        continuousAt_const.add (continuousAt_id.inv₀ hz)
      exact (hc.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds hm)).comp
        (f := fun w : 𝕜 ↦ p + w⁻¹) h
  obtain ⟨L, ⟨-, he⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨g, hgc⟩ 0 0 (show Circle.exp 0 = g 0 by simp [g])
  refine ⟨fun z ↦ L (z - p)⁻¹, L.continuous.comp_continuousOn
    ((continuousOn_id.sub continuousOn_const).inv₀ fun _ h ↦ sub_ne_zero.mpr h), ?_⟩
  intro z hz
  have h : (z - p)⁻¹ ≠ 0 := inv_ne_zero (sub_ne_zero.mpr hz)
  change (Circle.exp ∘ L) (z - p)⁻¹ = f z
  rw [show Circle.exp ∘ L = g from he]
  simp [g, h]

/-- Every circle-valued map on the complement of a set which extends
continuously to infinity with value one admits a continuous real argument.
The condition on the value at infinity removes the obstruction of winding
around the omitted set as a whole. -/
@[expose] def HasCircleLiftsAtInfinity {X : Type*} [TopologicalSpace X] [Bornology X]
    (H : Set X) : Prop :=
  ∀ g : X → Circle, ContinuousOn g Hᶜ → Tendsto g (cobounded X) (𝓝 1) →
    ∃ L : X → ℝ, ContinuousOn L Hᶜ ∧ EqOn (Circle.exp ∘ L) g Hᶜ

/-- A singleton has the circle lifting property at infinity. -/
theorem hasCircleLiftsAtInfinity_singleton {𝕜 : Type*}
    [NormedDivisionRing 𝕜] [NormedSpace ℝ 𝕜] (p : 𝕜) :
    HasCircleLiftsAtInfinity ({p} : Set 𝕜) :=
  fun _ hc ht ↦ exists_circle_lift_of_tendsto_cobounded hc ht

end TopologyByExample
