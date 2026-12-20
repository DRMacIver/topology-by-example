/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeCarrierStep

/-!
# Exactness passes between conical models

Carried chain maps exist in both directions. The composite agrees with the
identity on the augmentation, and applying the same extension argument to
their difference gives a chain homotopy. Thus a primitive in either complex
yields a primitive in the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Dual.Carrier

variable {V I J : Type} {K : Complex V}
    [LinearOrder I] [LinearOrder J] (M : Model K I) (N : Model K J)

/-- Construct a chain map respecting the assigned faces and the augmentation. -/
theorem chain_map [Finite I] :
    ∃ F : C I →ₗ[ℤ] C J, Carried M N F ∧ F (e ∅) = e ∅ ∧
      ∀ x, x ∈ supported M.valid → d (F x) = F (d x) := by
  have h : e ∅ ∈ supported (over N (M.shape ∅)) :=
    e_mem ⟨N.empty, by rw [N.shape_empty, M.shape_empty]⟩
  obtain ⟨F, hF, he, hf⟩ := extend (σ := 1) (M := M) (N := N) carried_zero
    (by intro s _; rw [LinearMap.zero_apply, LinearMap.zero_apply, map_zero, smul_zero, add_zero])
    (e ∅) h d_empty
  exact ⟨F, hF, he, fun x hx ↦ by
    simpa only [LinearMap.zero_apply, one_smul, zero_add] using hf x hx⟩

/-- A carried chain endomorphism fixing the augmentation is homotopic to the identity. -/
theorem homotopy [Finite I] (F : C I →ₗ[ℤ] C I) (hF : Carried M M F)
    (he : F (e ∅) = e ∅) (hf : ∀ x, x ∈ supported M.valid → d (F x) = F (d x)) :
    ∃ H : C I →ₗ[ℤ] C I, Carried M M H ∧
      ∀ x, x ∈ supported M.valid → d (H x) = x - F x - H (d x) := by
  have hb (s) (hs : M.valid s) :
      d ((LinearMap.id - F : C I →ₗ[ℤ] C I) (e s)) +
        (-1 : ℤ) • (LinearMap.id - F : C I →ₗ[ℤ] C I) (d (e s)) = 0 := by
    simp only [LinearMap.sub_apply, LinearMap.id_apply, map_sub, hf _ (e_mem hs),
      neg_one_smul, add_neg_cancel]
  have hz : d (0 : C I) = (LinearMap.id - F : C I →ₗ[ℤ] C I) (e ∅) := by
    rw [map_zero, LinearMap.sub_apply, LinearMap.id_apply, he, sub_self]
  obtain ⟨H, hH, _, hh⟩ := extend (carried_id.sub hF) hb 0 (supported _).zero_mem hz
  exact ⟨H, hH, fun x hx ↦ by
    rw [hh _ hx, LinearMap.sub_apply, LinearMap.id_apply, neg_one_smul, ← sub_eq_add_neg]⟩

/-- A carried chain map respecting the augmentation detects boundaries on cycles. -/
theorem fill_of_map [Finite I] [Finite J] (F : C I →ₗ[ℤ] C J) (hF : Carried M N F)
    (he : F (e ∅) = e ∅) (hf : ∀ x, x ∈ supported M.valid → d (F x) = F (d x))
    {x : C I} (hx : x ∈ supported M.valid) (hd : d x = 0)
    (h : ∃ y, y ∈ supported N.valid ∧ d y = F x) :
    ∃ z, z ∈ supported M.valid ∧ d z = x := by
  obtain ⟨y, hy, dy⟩ := h
  obtain ⟨G, hG, ge, hg⟩ := chain_map N M
  have id_empty : (G.comp F) (e ∅) = e ∅ := by
    rw [LinearMap.comp_apply, he, ge]
  have id_map (x) (hx : x ∈ supported M.valid) :
      d ((G.comp F) x) = (G.comp F) (d x) := by
    rw [LinearMap.comp_apply, hg _ (hF.maps hx), hf x hx, LinearMap.comp_apply]
  obtain ⟨H, hH, hh⟩ := homotopy M _ (hG.comp hF) id_empty id_map
  refine ⟨H x + G y, (supported _).add_mem (hH.maps hx) (hG.maps hy), ?_⟩
  rw [map_add, hh _ hx, hg _ hy, dy, hd, map_zero, sub_zero, LinearMap.comp_apply, sub_add_cancel]

/-- Exactness of the target gives exactness of the source. -/
theorem exact_of_model [Finite I] [Finite J] (h : Exact N.valid) : Exact M.valid := by
  obtain ⟨F, hF, he, hf⟩ := chain_map M N
  intro x hx hd
  apply fill_of_map M N F hF he hf hx hd
  exact h (F x) (hF.maps hx) (by rw [hf _ hx, hd, map_zero])

theorem exact_iff [Finite I] [Finite J] : Exact M.valid ↔ Exact N.valid :=
  ⟨exact_of_model N M, exact_of_model M N⟩

end TopologyByExample.CWTube.Dual.Carrier
