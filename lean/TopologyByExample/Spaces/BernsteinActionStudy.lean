/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionGroups
public import TopologyByExample.Spaces.BernsteinGroupCompactOpen

/-!
# Products of incomparable splitting Bernstein spaces

Two fixed evaluations recover the scalar part of an affine self-homeomorphism. Evaluation
at a variable input is then continuous in both arguments together.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

open CDHBernstein BernsteinGroup

attribute [local instance] compactOpenHomeoTopology

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {X : Set V}

theorem joint_of_affine [Nontrivial X]
    (ha : ∀ h : X ≃ₜ X, ∃ q : ℝ, ∃ b : V, ∀ x : X, (h x).val = q • x.val + b) :
    Joint X := by
  obtain ⟨w, x, hn⟩ := exists_pair_ne X
  have hp : ‖w.val - x.val‖ ≠ 0 :=
    norm_ne_zero_iff.mpr (sub_ne_zero.mpr fun e ↦ hn (Subtype.ext e))
  obtain ⟨L, -, hL⟩ := exists_dual_vector ℝ (w.val - x.val) hp
  change L (w.val - x.val) = ‖w.val - x.val‖ at hL
  let m := fun h : X ≃ₜ X ↦ L ((h w).val - (h x).val) / ‖w.val - x.val‖
  have hv (z : X) : Continuous (fun h : X ≃ₜ X ↦ (h z).val) := by
    have ht : Continuous (_root_.Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
      continuous_induced_dom
    exact continuous_subtypeVal.comp ((show Continuous (fun f : C(X, X) ↦ f z) from
      continuous_eval_const z).comp ht)
  have hm : Continuous m := (L.continuous.comp ((hv w).sub (hv x))).div_const _
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2)
  rw [IsInducing.subtypeVal.continuous_iff]
  have hd : Continuous (fun p : (X ≃ₜ X) × X ↦ p.2.val - x.val) :=
    (continuous_subtypeVal.comp continuous_snd).sub continuous_const
  apply (((hm.comp continuous_fst).smul hd).add ((hv x).comp continuous_fst)).congr
  rintro ⟨h, y⟩
  obtain ⟨q, b, he⟩ := ha h
  change m h • (y.val - x.val) + (h x).val = (h y).val
  unfold m
  rw [he, he, he, add_sub_add_right_eq_sub, ← smul_sub, map_smul, hL, smul_eq_mul,
    mul_div_cancel_right₀ _ hp, smul_sub, ← add_assoc, sub_add_cancel]

theorem affine_joint [CompleteSpace V] [Nontrivial V] [SeparableSpace V]
    (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V) : Joint X := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have : Uncountable X := hx.uncountable
  apply joint_of_affine
  intro h
  obtain ⟨q, -, b, he⟩ := BernsteinGroup.affine hx ho hr h
  exact ⟨q, b, he⟩

end TopologyByExample.BernsteinAction
