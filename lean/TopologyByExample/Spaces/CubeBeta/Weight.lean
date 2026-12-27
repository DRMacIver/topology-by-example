/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Core
public import TopologyByExample.Spaces.CubeBeta.Cantor
public import TopologyByExample.Spaces.CubeBeta.CubeAlpha
public import TopologyByExample.Theorems.TinyBundle050
public import TopologyByExample.Spaces.UpperChain.Transfer

/-!
# Clopen tests and copies of βℕ

A space with a small separating family of clopens has small weight.
On the other hand, in βℕ all subsets of the natural numbers give
distinct clopens. The converse for cubes uses their indicator maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open ClopenPatterns TopologicalSpace

theorem weight {K L : Type} [TopologicalSpace K] [CompactSpace K] (D : Diagram K L)
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hl : #L ≤ κ) : WeightAtMost K κ := by
  let V (G) := inside D ⁻¹' wing D G
  refine ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨G, rfl⟩
    exact (clopen_trace D G).isOpen
  · intro x U hx ho
    obtain ⟨G, hg, hs⟩ := trace_basis D x (ho.mem_nhds hx)
    exact ⟨V G, mem_range_self G, hg, hs⟩
  classical
  exact (mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le hκ hl))

theorem continuum_le_of_beta {K : Type} [TopologicalSpace K] {κ : Cardinal}
    (hκ : ℵ₀ ≤ κ) (hw : WeightAtMost K κ) (h : ContainsBetaNat K) : 𝔠 ≤ κ := by
  obtain ⟨f, hf⟩ := h.out
  let e (A : Set ℕ) : Clopens (Ultrafilter ℕ) :=
    ⟨{p | A ∈ p}, ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
  have hi : Injective e := by
    intro A B he
    ext n
    exact (show pure n ∈ e A ↔ pure n ∈ e B by rw [he])
  have hm : #(Set ℕ) = 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]
  exact hm.symm.trans_le ((mk_le_of_injective hi).trans
    (cardinal_clopens_le hκ (WeightAtMost.of_isInducing hf.isInducing hw)))

theorem cube_contains_beta {J : Type} (h : 𝔠 ≤ #J) : ContainsBetaNat (J → Bool) := by
  have hj : #(Set ℕ) ≤ #J := by rw [mk_set, mk_nat, two_power_aleph0]; exact h
  obtain ⟨j⟩ := hj
  obtain ⟨e, he⟩ := lift_cube j
  let V (A : Set ℕ) := {p : Ultrafilter ℕ | A ∈ p}
  let g (p : Ultrafilter ℕ) (A : Set ℕ) := (V A).boolIndicator p
  have hg : Continuous g := continuous_pi fun A ↦
    (continuous_boolIndicator_iff_isClopen _).mpr
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
  have hi : Injective g := by
    intro p q heq
    ext A
    apply ((V A).mem_iff_boolIndicator p).trans
    change g p A = true ↔ _
    rw [congrFun heq A]
    exact ((V A).mem_iff_boolIndicator q).symm
  exact ⟨_, he.comp (hg.isClosedEmbedding hi).isEmbedding⟩

theorem labels_card_le {J : Type} {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (h : #J ≤ κ) :
    #(J × Bool) ≤ κ := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' h (mk_le_aleph0.trans hκ)).trans_eq (Cardinal.mul_eq_self hκ)

theorem cube_beta_iff (J : Type) : ContainsBetaNat (J → Bool) ↔ 𝔠 ≤ #J := by
  refine ⟨fun h ↦ ?_, cube_contains_beta⟩
  have hκ : ℵ₀ ≤ max ℵ₀ #J := le_max_left _ _
  exact (le_max_iff.mp (continuum_le_of_beta hκ
    (weight (cube J) hκ (labels_card_le hκ (le_max_right _ _))) h)).resolve_left
      aleph0_lt_continuum.not_ge

end TopologyByExample.CubeBeta
