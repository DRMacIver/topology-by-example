/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Unique
public import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Order.Compact

/-!
# Lifting from a normal quotient in a finite unitary representation

The unique maximizer near the identity is fixed by conjugation by the
normal subgroup. The cosets meeting the centralizer therefore form an
open subgroup, hence the whole group by connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open Matrix
open scoped ComplexOrder Matrix.Norms.L2Operator

variable {n : Type} [Fintype n] [DecidableEq n]

local notation "M" => Matrix n n ℂ
local notation "U" => unitaryGroup n ℂ

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G]

omit [IsTopologicalGroup G] in
/-- On a compact group a value sufficiently close to the maximum forces
the matrix to lie in any prescribed neighbourhood of the identity. -/
theorem near_maximum {ρ : G →* U} (hc : Continuous ρ) {W : Set U} (hw : W ∈ 𝓝 1) :
    ∀ᶠ g in 𝓝 (1 : G), ∀ y, value (ρ g).val ≤ value (ρ y).val → ρ y ∈ W := by
  let F (y : G) := value (ρ y).val
  have hF : Continuous F := continuous_value.comp hc.subtypeVal
  obtain ⟨V, hv, ho, h₁⟩ := mem_nhds_iff.mp hw
  let B := (ρ ⁻¹' V)ᶜ
  by_cases hb : B.Nonempty
  · obtain ⟨x, hx, hmax⟩ :=
      (ho.preimage hc).isClosed_compl.isCompact.exists_isMaxOn hb hF.continuousOn
    have ht : F x < F 1 := by
      apply lt_of_not_ge
      intro h
      simp only [F, map_one] at h
      exact hx (show ρ x ∈ V from (eq_one_of_value h).symm ▸ h₁)
    filter_upwards [hF.continuousAt (Ioi_mem_nhds ht)] with g hg
    intro y hy
    apply hv
    by_contra hn
    exact (not_le.mpr (show F x < F g from hg)) (hy.trans (hmax hn))
  · exact Eventually.of_forall fun g y _ ↦ hv (by_contra fun h ↦ hb ⟨y, h⟩)

/-- Lift each sufficiently small element into the centralizer modulo `ker ρ`. -/
theorem local_lift {ρ : G →* U} (hc : Continuous ρ) (K : Subgroup G)
    [K.Normal] (hk : IsClosed (K : Set G)) :
    ∀ᶠ g in 𝓝 (1 : G), ∃ k ∈ K, ∀ b ∈ K, ρ b * ρ (g * k) = ρ (g * k) * ρ b := by
  let D := K.map ρ
  obtain ⟨W, hw, hu⟩ := unique_near_one D
  filter_upwards [near_maximum hc hw] with g hg
  have hF : Continuous (fun k ↦ value (ρ (g * k)).val) :=
    continuous_value.comp (hc.comp (continuous_const.mul continuous_id)).subtypeVal
  obtain ⟨k, hk', hm⟩ := hk.isCompact.exists_isMaxOn ⟨1, K.one_mem⟩ hF.continuousOn
  let a := ρ (g * k)
  have ha : Peak D a := by
    rintro _ ⟨d, hd, rfl⟩
    dsimp only [a]
    rw [← map_mul, mul_assoc]
    exact hm (K.mul_mem hk' hd)
  have hga : value (ρ g).val ≤ value a.val := by
    simpa only [mul_one] using
      (show value (ρ (g * 1)).val ≤ value a.val from hm K.one_mem)
  refine ⟨k, hk', fun b hb ↦ ?_⟩
  have hb' : ρ b ∈ D := ⟨b, hb, rfl⟩
  have he : a⁻¹ * (ρ b * a * (ρ b)⁻¹) ∈ D := by
    rw [← mul_assoc, ← mul_assoc]
    apply D.mul_mem _ (D.inv_mem hb')
    have h := Subgroup.Normal.conj_mem b hb (g * k)⁻¹
    rw [inv_inv] at h
    exact ⟨_, h, by simp only [map_mul, map_inv, a]⟩
  have hy : a = ρ b * a * (ρ b)⁻¹ := hu _ (hg _ hga) _
    (by
      have h := hg (b * (g * k) * b⁻¹)
      rw [map_mul, map_inv, map_mul] at h
      apply h
      rw [value_conj]
      simpa only [a, map_mul] using hga)
    ha (ha.conj hb') he
  exact (mul_inv_eq_iff_eq_mul.mp hy.symm)

/-- Each coset has a representative centralizing the subgroup in the representation. -/
theorem matrix_lift [ConnectedSpace G] {ρ : G →* U} (hc : Continuous ρ)
    (K : Subgroup G) [K.Normal] (hk : IsClosed (K : Set G)) (g : G) :
    ∃ k ∈ K, ∀ b ∈ K, ρ b * ρ (g * k) = ρ (g * k) * ρ b := by
  let H := (Subgroup.centralizer (K.map ρ : Set U)).comap ρ
  have hn : (↑(H ⊔ K) : Set G) ∈ 𝓝 1 := by
    filter_upwards [local_lift hc K hk] with x hx
    obtain ⟨k, h, hh⟩ := hx
    refine Subgroup.mem_sup_of_normal_right.mpr
      ⟨x * k, ?_, k⁻¹, K.inv_mem h, mul_inv_cancel_right _ _⟩
    apply Subgroup.mem_centralizer_iff.mpr
    rintro _ ⟨b, hb, rfl⟩
    exact hh b hb
  have ho := (H ⊔ K).isOpen_of_mem_nhds hn
  have htop : H ⊔ K = ⊤ := Subgroup.coe_eq_univ.mp
    (IsClopen.eq_univ ⟨(H ⊔ K).isClosed_of_isOpen ho, ho⟩ ⟨1, (H ⊔ K).one_mem⟩)
  obtain ⟨y, hy, k, h, rfl⟩ := Subgroup.mem_sup_of_normal_right.mp
    (show g ∈ H ⊔ K by simp [htop])
  refine ⟨k⁻¹, K.inv_mem h, fun b hb ↦ ?_⟩
  rw [mul_inv_cancel_right]
  exact Subgroup.mem_centralizer_iff.mp (Subgroup.mem_comap.mp hy) _ ⟨b, hb, rfl⟩

end TopologyByExample.HereditaryNss
