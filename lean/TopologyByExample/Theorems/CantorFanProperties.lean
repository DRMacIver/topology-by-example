/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.CantorFanExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import Mathlib.Analysis.Convex.PathConnected

/-!
# Paths and size of cones and suspensions of Cantor cubes

Every point lies on a segment through the pole at height zero. Away from the poles the bits of the
cube point are locally constant, which excludes local connectedness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.CantorFan

variable (J : Type) (s : Bool)

/-- Every point is joined to the pole at height zero. -/
theorem pathPreconnected : PathPreconnectedSpace (Space J s) := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  have pole (x : Space J s) : Joined (axis J s 0) x := by
    obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
    have hc : Continuous (fun r ↦ join J s (b, r)) :=
      (continuous_join J s).comp (continuous_const.prodMk continuous_id)
    have h := (PathConnectedSpace.joined (0 : I) t).map hc
    rwa [collapse J s b (fun _ ↦ false) ((width_zero s 0).mpr (Or.inl rfl))] at h
  exact ⟨fun x y ↦ (pole x).symm.trans (pole y)⟩

/-- The level of height one half is a copy of the Cantor cube of weight continuum, which contains
`βℕ`. -/
theorem containsBetaNat : ContainsBetaNat (Space ℝ s) := by
  obtain ⟨g, hg⟩ := CantorCubeContinuum.containsBetaNat.out
  exact ⟨_, (embeds_slice ℝ s (middle_ne s)).isEmbedding.comp hg⟩

/-- The cone and the suspension are not locally connected: a connected set avoiding the poles
meets each level in at most one point. -/
theorem not_locallyConnected [Uncountable J] : ¬LocallyConnectedSpace (Space J s) := by
  intro hl
  let o : J → Bool := fun _ ↦ false
  let U : Set (Space J s) := {z | width s (height J s z) ≠ 0}
  have hw : Continuous (fun z : Space J s ↦ width s (height J s z)) :=
    (continuous_width s).comp (continuous_height J s)
  have hu : IsOpen U := isOpen_ne_fun hw continuous_const
  obtain ⟨V, ⟨ho, hm, hc⟩, hV⟩ := (LocallyConnectedSpace.open_connected_basis
    (join J s (o, middle))).mem_iff.mp (hu.mem_nhds (middle_ne s))
  have bit (i : J) : Continuous (fun z : Space J s ↦ z.val.2 i) :=
    (continuous_apply i).comp continuous_subtypeVal.snd
  have zero (z : Space J s) (hz : z ∈ V) (i : J) : z.val.2 i = 0 := by
    by_contra hn
    obtain ⟨y, hy, h0, h1⟩ := hc.isPreconnected
      {z | z.val.2 i ≠ width s (height J s z)} {z | z.val.2 i ≠ 0}
      (isOpen_ne_fun (bit i) hw) (isOpen_ne_fun (bit i) continuous_const)
      (fun y hy ↦ by
        by_cases h : y.val.2 i = 0
        · exact Or.inl fun he ↦ hV hy (he.symm.trans h)
        · exact Or.inr h)
      ⟨_, hm, fun he ↦ middle_ne s he.symm⟩ ⟨z, hz, hn⟩
    obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s y
    change (if b i then width s t else 0) ≠ width s t at h0
    change (if b i then width s t else 0) ≠ 0 at h1
    cases hb : b i <;> simp [hb] at h0 h1
  have hs : IsOpen ({o} : Set (J → Bool)) := by
    convert ho.preimage (embeds_slice J s (middle_ne s)).continuous using 1
    ext b
    simp only [mem_singleton_iff, mem_preimage]
    refine ⟨fun h ↦ h ▸ hm, fun h ↦ funext fun i ↦ ?_⟩
    have hz : (if b i then width s middle else 0) = 0 := zero _ h i
    cases hb : b i
    · rfl
    · simp [hb, middle_ne s] at hz
  apply cube_not_first J o
  rw [isOpen_singleton_iff_nhds_eq_pure o |>.mp hs]
  infer_instance

/-- The cone and suspension of a Cantor cube are continuous images of its product with the unit
interval, so they are dyadic. -/
theorem dyadic : DyadicSpace (Space J s) := by
  have : DyadicSpace (J → Bool) := ⟨inferInstance, inferInstance, .inr ⟨J, id, continuous_id,
    surjective_id⟩⟩
  have : DyadicSpace I := CompactHausdorff.compact_metrizable_dyadic
  have h : DyadicSpace ((J → Bool) × I) := CompactHausdorff.dyadicSpace_prod
  obtain ⟨-, -, he | ⟨ι, f, hf, hs⟩⟩ := h.out
  · exact (he.false (fun _ ↦ false, 0)).elim
  · exact ⟨inferInstance, inferInstance, .inr ⟨ι, join J s ∘ f, (continuous_join J s).comp hf,
      (surjective J s).comp hs⟩⟩

/-- The cone and the suspension of a Cantor cube of uncountable weight are dyadic and path connected
but not locally connected. -/
theorem properties [Uncountable J] : DyadicSpace (Space J s) ∧ PathPreconnectedSpace (Space J s) ∧
    ¬LocallyConnectedSpace (Space J s) :=
  ⟨dyadic J s, pathPreconnected J s, not_locallyConnected J s⟩

/-- The cone and suspension of the cube of weight `2 ^ 𝔠` are not locally connected. -/
theorem large_not_locallyConnected : ¬LocallyConnectedSpace (Space (Set ℝ) s) :=
  have : Uncountable (Set ℝ) := singleton_injective.uncountable
  not_locallyConnected (Set ℝ) s

/-- A level of the cone or suspension of the cube of weight `2 ^ 𝔠` has more than `2 ^ 𝔠`
points. -/
theorem not_cardinalityAtMostTwoToContinuum :
    ¬Cardinal.mk (Space (Set ℝ) s) ≤ 2 ^ Cardinal.continuum := by
  intro hu
  have hc := (Cardinal.mk_le_of_injective (slice_injective (Set ℝ) s (middle_ne s))).trans hu
  rw [Cardinal.mk_arrow, Cardinal.lift_uzero, Cardinal.lift_uzero, Cardinal.mk_set,
    Cardinal.mk_real, Cardinal.mk_fintype, Fintype.card_bool] at hc
  exact (Cardinal.cantor _).not_ge hc

end TopologyByExample.CantorFan
