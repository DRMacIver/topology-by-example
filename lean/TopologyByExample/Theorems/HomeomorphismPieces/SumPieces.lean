/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Connected.Basic

/-!
# Homeomorphisms of a sum of connected spaces

If the spaces `A i` are connected, nonempty and pairwise not homeomorphic, then every homeomorphism
of their topological sum is a sum of homeomorphisms of the pieces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
The theorem that collects the statements at the end was added by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SumPieces

variable {ι : Type} {A : ι → Type} [∀ i, TopologicalSpace (A i)]

private theorem exists_factor {i j : ι} {f : (Σ i, A i) → Σ i, A i} (hf : Continuous f)
    (h : ∀ x : A i, (f ⟨i, x⟩).1 = j) :
    ∃ r : A i → A j, Continuous r ∧ ∀ x, f ⟨i, x⟩ = ⟨j, r x⟩ := by
  have h1 (x : A i) : ∃ y : A j, f ⟨i, x⟩ = ⟨j, y⟩ := by
    have := h x
    generalize f ⟨i, x⟩ = p at this ⊢
    obtain ⟨k, y⟩ := p
    cases this
    exact ⟨y, rfl⟩
  choose r hr using h1
  refine ⟨r, IsEmbedding.sigmaMk.continuous_iff.2 ?_, hr⟩
  exact (hf.comp continuous_sigmaMk).congr hr

private theorem exists_piece {i j : ι} (f : (Σ i, A i) ≃ₜ Σ i, A i)
    (h : ∀ x : A i, (f ⟨i, x⟩).1 = j) (h' : ∀ y : A j, (f.symm ⟨j, y⟩).1 = i) :
    ∃ r : A i ≃ₜ A j, ∀ x, f ⟨i, x⟩ = ⟨j, r x⟩ := by
  obtain ⟨r, hr, hfr⟩ := exists_factor f.continuous h
  obtain ⟨s, hs, hfs⟩ := exists_factor f.symm.continuous h'
  refine ⟨⟨⟨r, s, fun x ↦ ?_, fun y ↦ ?_⟩, hr, hs⟩, hfr⟩
  · refine sigma_mk_injective (i := i) ?_
    rw [← hfs, ← hfr, f.symm_apply_apply]
  · refine sigma_mk_injective (i := j) ?_
    rw [← hfr, ← hfs, f.apply_symm_apply]

/-- A homeomorphism of a sum of connected pairwise nonhomeomorphic spaces is a sum of
homeomorphisms. -/
theorem exists_restrict [∀ i, ConnectedSpace (A i)]
    (hA : ∀ i j, Nonempty (A i ≃ₜ A j) → i = j) (f : (Σ i, A i) ≃ₜ Σ i, A i) :
    ∃ r : ∀ i, A i ≃ₜ A i, ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩ := by
  have hconst (g : (Σ i, A i) ≃ₜ Σ i, A i) (i : ι) : ∃ j, ∀ x : A i, (g ⟨i, x⟩).1 = j := by
    let : TopologicalSpace ι := ⊥
    have : DiscreteTopology ι := ⟨rfl⟩
    have h1 : Continuous (Sigma.fst : (Σ i, A i) → ι) :=
      continuous_sigma fun i ↦ continuous_const
    have h2 : Continuous fun x : A i ↦ (g ⟨i, x⟩).1 :=
      h1.comp (g.continuous.comp continuous_sigmaMk)
    exact ⟨_, fun x ↦ h2.isConst_of_preconnectedSpace x (Classical.arbitrary (A i))⟩
  choose σ hσ using hconst f
  choose τ hτ using hconst f.symm
  have h1 (i : ι) : τ (σ i) = i := by
    have x : A i := Classical.arbitrary (A i)
    have h2 := hσ i x
    have h3 := f.symm_apply_apply ⟨i, x⟩
    generalize f ⟨i, x⟩ = p at h2 h3
    obtain ⟨j, y⟩ := p
    rw [← h2, ← hτ j y, h3]
  have h2 (i : ι) : σ i = i := by
    obtain ⟨r, -⟩ := exists_piece f (hσ i) fun y ↦ (hτ _ y).trans (h1 i)
    exact (hA _ _ ⟨r⟩).symm
  choose r hr using fun i ↦ exists_piece (j := i) f (fun x ↦ (hσ i x).trans (h2 i)) fun y ↦
    (hτ i y).trans ((congrArg τ (h2 i)).symm.trans (h1 i))
  exact ⟨r, hr⟩

/-- A family of homeomorphisms of the pieces gives a homeomorphism of the sum. -/
def sumMap (r : ∀ i, A i ≃ₜ A i) : (Σ i, A i) ≃ₜ Σ i, A i where
  toFun x := ⟨x.1, r x.1 x.2⟩
  invFun x := ⟨x.1, (r x.1).symm x.2⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (r i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (r i).symm.continuous

@[simp] theorem sumMap_apply (r : ∀ i, A i ≃ₜ A i) (i : ι) (x : A i) :
    sumMap r ⟨i, x⟩ = ⟨i, r i x⟩ := rfl

/-- A homeomorphism that is given by homeomorphisms of the pieces maps every piece onto itself. -/
theorem image_range {f : (Σ i, A i) ≃ₜ Σ i, A i} {r : ∀ i, A i ≃ₜ A i}
    (h : ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩) (i : ι) :
    f '' Set.range (Sigma.mk i) = Set.range (Sigma.mk i) := by
  rw [← Set.range_comp, show f ∘ Sigma.mk i = Sigma.mk i ∘ r i from funext (h i),
    (r i).surjective.range_comp]

/-- If every homeomorphism of a sum maps every piece onto itself, then every homeomorphism is given
by homeomorphisms of the pieces. -/
theorem exists_restrict_of_image
    (h : ∀ (f : (Σ i, A i) ≃ₜ Σ i, A i) i, f '' Set.range (Sigma.mk i) = Set.range (Sigma.mk i))
    (f : (Σ i, A i) ≃ₜ Σ i, A i) : ∃ r : ∀ i, A i ≃ₜ A i, ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩ := by
  have key (g : (Σ i, A i) ≃ₜ Σ i, A i) (i : ι) (x : A i) : (g ⟨i, x⟩).1 = i := by
    obtain ⟨y, hy⟩ := (h g i).subset (Set.mem_image_of_mem g (Set.mem_range_self x))
    rw [← hy]
  choose r hr using fun i ↦ exists_piece f (key f i) (key f.symm i)
  exact ⟨r, hr⟩

/-- The homeomorphisms of a sum of connected pairwise nonhomeomorphic spaces map every piece onto
itself, and they are exactly the unions of homeomorphisms of the pieces. -/
theorem homeomorphisms_sum [∀ i, ConnectedSpace (A i)]
    (hA : ∀ i j, Nonempty (A i ≃ₜ A j) → i = j) :
    (∀ f : (Σ i, A i) ≃ₜ Σ i, A i,
      (∀ i, f '' Set.range (Sigma.mk i) = Set.range (Sigma.mk i)) ∧
        ∃ r : ∀ i, A i ≃ₜ A i, ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩) ∧
    ∀ r : ∀ i, A i ≃ₜ A i, ∃ f : (Σ i, A i) ≃ₜ Σ i, A i, ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩ := by
  refine ⟨fun f ↦ ?_, fun r ↦ ⟨sumMap r, sumMap_apply r⟩⟩
  obtain ⟨r, hr⟩ := exists_restrict hA f
  exact ⟨image_range hr, r, hr⟩

end TopologyByExample.SumPieces
