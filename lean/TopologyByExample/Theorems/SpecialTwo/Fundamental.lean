/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Standard
public import TopologyByExample.Theorems.SpecialTwo.Stabilization
import TopologyByExample.Theorems.SpecialTwo.Conjugacy
import TopologyByExample.Theorems.SpecialTwo.Paths
import Mathlib.Analysis.Normed.Module.RCLike.Basic

/-!
# Standard blocks detect third homology in every larger dimension

An embedding in complex dimension two is detected by the first-column
retraction. Stabilization carries this property to all higher dimensions.
A path of conjugating matrices identifies the induced homology maps of
any two standard blocks in the same general linear group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open CWGMV Module CWGBundle

namespace Split

variable {A : Type} [NormedAddCommGroup A] [NormedSpace ℂ A] [FiniteDimensional ℂ A]

theorem standard_homotopic (s t : Split Col A) :
    ContinuousMap.Homotopic s.standard t.standard := by
  obtain ⟨B, hB⟩ := t.conjugate s
  let γ := (General.path B).choose
  refine ⟨⟨⟨fun p ↦ γ p.1 * s.standard p.2 * (γ p.1)⁻¹, ?_⟩, ?_, ?_⟩⟩
  · exact ((γ.continuous.comp continuous_fst).mul
      (s.standard.continuous.comp continuous_snd)).mul (γ.continuous.comp continuous_fst).inv
  · intro g
    simp
  · intro g
    simp only [γ.target]
    exact (hB (defining g)).symm

theorem standard_push (s t : Split Col A) (n : ℕ) :
    push s.standard n = push t.standard n := by
  rw [push, push, singularHomologyMap_congr_homotopic ℤ (s.standard_homotopic t)]

theorem extend_equiv {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
    (e : V ≃ₗ[ℂ] A) (g : General V) (x : A) :
    ((ofEquiv e).extend g).val x = e (g.val (e.symm x)) := by
  change x + e (g.val (e.symm x) - e.symm x) = _
  rw [map_sub, e.apply_symm_apply, add_sub_cancel]

theorem inverse_equiv (e : Col ≃ₗ[ℂ] A) :
    (recover.comp (ofEquiv e.symm).extension).comp (ofEquiv e).standard = ContinuousMap.id _ := by
  rw [← recover_defining]
  refine ContinuousMap.ext fun g ↦ congrArg recover (General.ext fun x ↦ ?_)
  change ((ofEquiv e.symm).extend ((ofEquiv e).extend (defining g))).val x = _
  rw [extend_equiv, extend_equiv, LinearEquiv.symm_symm, e.symm_apply_apply, e.symm_apply_apply]

theorem standard_trans {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] (s : Split Col V) (t : Split V A) :
    (s.trans t).standard = t.extension.comp s.standard := by
  rw [standard, extension_trans]
  rfl

theorem exists_standard (n : ℕ) (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [FiniteDimensional ℂ E] (hd : finrank ℂ E = n + 2) :
    ∃ s : Split Col E, Function.Injective (push s.standard 3) := by
  induction n generalizing E with
  | zero =>
    let e : Col ≃ₗ[ℂ] E := LinearEquiv.ofFinrankEq _ _ (by simp [hd, Col])
    exact ⟨_, push_injective _ _ (inverse_equiv e) 3⟩
  | succ n ih =>
    have : Nontrivial E := Module.finrank_pos_iff.mp (show 0 < finrank ℂ E by omega)
    obtain ⟨u⟩ : Nonempty (S E) := NormedSpace.sphere_nonempty_rclike ℂ zero_le_one
    have : Fact (finrank ℂ E = (n + 2) + 1) := ⟨hd⟩
    have hu : u.val ≠ 0 := norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp u.property).symm ▸ one_ne_zero)
    have he : finrank ℂ (General.Hyperplane u) = n + 2 :=
      Submodule.finrank_orthogonal_span_singleton hu
    obtain ⟨s, hs⟩ := ih _ he
    refine ⟨s.trans (General.planeSplit u), ?_⟩
    intro x y h
    rw [standard_trans, ← push_comp, ← push_comp] at h
    exact hs (General.stabilized u (by omega) h)

theorem standard_injective {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [FiniteDimensional ℂ E] (s : Split Col E) : Function.Injective (push s.standard 3) := by
  have he := s.coordinates.finrank_eq
  rw [Module.finrank_prod, show finrank ℂ Col = 2 by simp [Col], add_comm] at he
  obtain ⟨t, ht⟩ := exists_standard _ E he.symm
  rw [standard_push s t]
  exact ht

end Split

end TopologyByExample.SpecialTwo
