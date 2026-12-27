/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.SmallSpan
public import TopologyByExample.Theorems.Banach.General.Extension
public import TopologyByExample.Theorems.Banach.Shrinking.Straightening

/-!
# Ambient extension for closed subsets of smaller density

Move both prescribed closed copies into the first factor of a
square, then use the two graph shears associated to extensions in
opposite directions. No compactness condition on either copy is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Shrinking Cardinal

/-- A homeomorphism between two closed copies extends after
stabilization by the entire ambient space. -/
theorem matching_in_square {K E : Type*} [TopologicalSpace K]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {f g : K → E}
    (hf : IsClosedEmbedding f) (hg : IsClosedEmbedding g) :
    ∃ e : E × E ≃ₜ E × E, ∀ k, e (f k, 0) = (g k, 0) := by
  obtain ⟨a, ha, he⟩ := exists_extension_of_isClosedEmbedding hf hg.continuous
  obtain ⟨b, hb, hr⟩ := exists_extension_of_isClosedEmbedding hg hf.continuous
  refine ⟨((addShear a ha).trans (.prodComm _ _)).trans (addShear b hb).symm, fun k ↦ ?_⟩
  change (0 + a (f k), f k - b (0 + a (f k))) = (g k, 0)
  rw [zero_add, he, hr, sub_self]

/-- The extension theorem in a Banach space, for closed copies
of a space of strictly smaller density. -/
theorem banach_matching_of_lt {K E : Type u} [TopologicalSpace K]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (h : density K < density E) {f g : K → E}
    (hf : IsClosedEmbedding f) (hg : IsClosedEmbedding g) :
    ∃ H : E ≃ₜ E, ∀ k, H (f k) = g k := by
  obtain ⟨S, hc, hd, h₁, h₂⟩ := exists_small_submodule hf.continuous hg.continuous
  obtain ⟨d, hfix⟩ := exists_square_fixing S (hd.trans_lt h)
  obtain ⟨e, he⟩ := matching_in_square hf hg
  refine ⟨(d.trans e).trans d.symm, fun k ↦ d.injective ?_⟩
  rw [Homeomorph.trans_apply, d.apply_symm_apply, Homeomorph.trans_apply,
    hfix _ (h₁ k), he, hfix _ (h₂ k)]

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]
variable {Y : Type v} [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y]
  [IsTopologicalAddGroup Y] [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y]
  [IsCompletelyMetrizableSpace Y]

/-- Any prescribed homeomorphism of closed sets extends across
Fréchet spaces of the same density, provided those sets have
strictly smaller density. -/
theorem frechet_extending_of_lt
    (hd : lift.{v} (density X) = lift.{u} (density Y))
    {A : Set X} {B : Set Y} (ha : IsClosed A) (hb : IsClosed B)
    (h : density A < density X) (u : A ≃ₜ B) :
    ∃ e : X ≃ₜ Y, ∀ x : A, e x = u x := by
  have hx : ¬ FiniteDimensional ℝ X := by
    intro hfin
    have : SeparableSpace X := by
      let e := (Module.finBasis ℝ X).equivFun.toContinuousLinearEquiv.toHomeomorph
      exact e.symm.isQuotientMap.separableSpace
    exact h.not_ge ((density_eq_aleph0_iff.mpr this).le.trans (aleph0_le_density _))
  have hy : ¬ FiniteDimensional ℝ Y := by
    intro hfin
    have he : density Y = ℵ₀ := by
      let e := (Module.finBasis ℝ Y).equivFun.toContinuousLinearEquiv.toHomeomorph
      exact density_eq_aleph0_iff.mpr e.symm.isQuotientMap.separableSpace
    rw [he, lift_aleph0, ← lift_aleph0.{v, u}, lift_inj] at hd
    exact h.not_ge (hd.le.trans (aleph0_le_density _))
  obtain ⟨E, _, _, _, ⟨a⟩⟩ := frechet_banach_model X
  obtain ⟨c⟩ := (frechet_homeomorph_iff_lift_density_eq hx hy).mpr hd
  let b := c.symm.trans a
  obtain ⟨H, he⟩ := banach_matching_of_lt (h.trans_eq (density_homeomorph a))
    (a.isClosedEmbedding.comp ha.isClosedEmbedding_subtypeVal)
    (b.isClosedEmbedding.comp (hb.isClosedEmbedding_subtypeVal.comp u.isClosedEmbedding))
  refine ⟨(a.trans H).trans b.symm, fun x ↦ ?_⟩
  change b.symm (H ((a ∘ Subtype.val) x)) = _
  rw [he, comp_apply, b.symm_apply_apply]
  rfl

end TopologyByExample.Banach
