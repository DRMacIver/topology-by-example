/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3608.Cross
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# Subcontinua with connected full preimage

A nonempty connected subset of a circle invariant under the antipodal map is the whole
circle. Applied to the two coordinate projections of a full preimage in the grid cover,
this forces a closed subset of the base to contain both complete coordinate circles.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

private theorem real_point {w : Circle} (h : (w : ℂ).im = 0) : w = 1 ∨ w = -1 := by
  have hinv : w⁻¹ = w := by
    apply Circle.coe_injective
    rw [Circle.coe_inv_eq_conj]
    exact Complex.ext (by simp) (by simp [h])
  have hs : w ^ 2 = (1 : Circle) ^ 2 := by
    calc
      w ^ 2 = w⁻¹ * w := by rw [hinv, pow_two]
      _ = 1 ^ 2 := by simp
  exact circle_square_eq.mp hs

private theorem antipodal_eq_univ {S : Set Circle} (hS : IsConnected S)
    (hneg : ∀ x ∈ S, -x ∈ S) : S = univ := by
  apply eq_univ_of_forall
  intro v
  let f (x : Circle) := ((x / v : Circle) : ℂ).im
  have hf : Continuous f :=
    Complex.continuous_im.comp (continuous_subtypeVal.comp (continuous_id.div_const v))
  have hn (x : Circle) : f (-x) = -f x := by simp [f, neg_div]
  obtain ⟨x, hx⟩ := hS.1
  have hz : (0 : ℝ) ∈ f '' S := by
    rcases le_total (f x) 0 with hx₀ | hx₀
    · exact hS.2.intermediate_value hx (hneg x hx) hf.continuousOn
        ⟨hx₀, by rwa [hn, neg_nonneg]⟩
    · exact hS.2.intermediate_value (hneg x hx) hx hf.continuousOn
        ⟨by rwa [hn, neg_nonpos], hx₀⟩
  obtain ⟨z, hzS, hz⟩ := hz
  rcases real_point hz with hpos | hminus
  · exact (div_eq_one.mp hpos) ▸ hzS
  · have h : z = -v := by simpa using (div_eq_iff_eq_mul.mp hminus)
    simpa [h] using hneg z hzS

private theorem full_image {K : Set ↥cross} (hc : IsConnected (cover ⁻¹' K))
    (p : ↥grid → Circle) (hp : Continuous p)
    (hf : ∀ x ∈ cover ⁻¹' K, ∃ z ∈ cover ⁻¹' K, p z = -p x) :
    p '' (cover ⁻¹' K) = univ := by
  apply antipodal_eq_univ (hc.image p hp.continuousOn)
  rintro _ ⟨x, hx, rfl⟩
  exact hf x hx

/-- A closed subset of the figure eight with connected nonempty full preimage is the
whole figure eight. -/
theorem base_eq_univ {K : Set ↥cross} (hK : IsClosed K) (hc : IsConnected (cover ⁻¹' K)) :
    K = univ := by
  let p (x : ↥grid) := x.val.1
  let q (x : ↥grid) := x.val.2
  have hp : p '' (cover ⁻¹' K) = univ := by
    apply full_image hc p (continuous_fst.comp continuous_subtypeVal)
    intro x hx
    have he : sqMap (-x.val.1, x.val.2) = sqMap x.val := Prod.ext (by simp [sqMap, pow_two]) rfl
    let z : ↥grid := ⟨(-x.val.1, x.val.2), show sqMap _ ∈ cross from he.symm ▸ x.property⟩
    exact ⟨z, show cover z ∈ K from (show cover z = cover x from Subtype.ext he) ▸ hx, rfl⟩
  have hq : q '' (cover ⁻¹' K) = univ := by
    apply full_image hc q (continuous_snd.comp continuous_subtypeVal)
    intro x hx
    have he : sqMap (x.val.1, -x.val.2) = sqMap x.val := Prod.ext rfl (by simp [sqMap, pow_two])
    let z : ↥grid := ⟨(x.val.1, -x.val.2), show sqMap _ ∈ cross from he.symm ▸ x.property⟩
    exact ⟨z, show cover z ∈ K from (show cover z = cover x from Subtype.ext he) ▸ hx, rfl⟩
  let row (a : Circle) : ↥cross := ⟨(a, 1), Or.inr rfl⟩
  let col (a : Circle) : ↥cross := ⟨(1, a), Or.inl rfl⟩
  have rows (a : Circle) (ha : a ≠ 1) : row a ∈ K := by
    obtain ⟨v, hv⟩ := square_surjective a
    obtain ⟨u, huK, huv⟩ := hp.ge (mem_univ v)
    have h₁ : (cover u).val.1 = a := by rw [← hv, ← huv]; rfl
    have h₂ : (cover u).val.2 = 1 := (cover u).property.resolve_left (h₁ ▸ ha)
    exact (show cover u = row a from Subtype.ext (Prod.ext h₁ h₂)) ▸ huK
  have cols (a : Circle) (ha : a ≠ 1) : col a ∈ K := by
    obtain ⟨v, hv⟩ := square_surjective a
    obtain ⟨u, huK, huv⟩ := hq.ge (mem_univ v)
    have h₂ : (cover u).val.2 = a := by rw [← hv, ← huv]; rfl
    have h₁ : (cover u).val.1 = 1 := (cover u).property.resolve_right (h₂ ▸ ha)
    exact (show cover u = col a from Subtype.ext (Prod.ext h₁ h₂)) ▸ huK
  have hrow : Continuous row := (continuous_id.prodMk continuous_const).subtype_mk _
  have hd : Dense ({1}ᶜ : Set Circle) := dense_compl_singleton_iff_not_open.mpr fun h ↦ by
    have hu := (show IsClopen ({1} : Set Circle) from ⟨isClosed_singleton, h⟩).eq_univ
      (singleton_nonempty _)
    exact Circle.neg_ne_self 1 (hu.ge (mem_univ (-1)))
  have h₀ : row 1 ∈ K := closure_minimal (s := ({1}ᶜ : Set Circle)) (t := row ⁻¹' K)
    (fun a ha ↦ rows a ha) (hK.preimage hrow) (hd 1)
  apply eq_univ_of_forall
  rintro ⟨⟨a, b⟩, (ha | hb)⟩
  · change a = 1 at ha
    subst a
    by_cases hb : b = 1
    · subst b
      exact h₀
    · exact cols b hb
  · change b = 1 at hb
    subst b
    by_cases ha : a = 1
    · subst a
      exact h₀
    · exact rows a ha

end TopologyByExample.OpenProblems.Solutions.TbeOp3608
