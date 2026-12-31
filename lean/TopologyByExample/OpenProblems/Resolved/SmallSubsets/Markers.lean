/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallSubsets.Rank

/-!
# Finding a small set of translating elements

For a bounded family of ranks use countably many markers above it.
Read the normal form from the inverse side and take a low part of
the arbitrary translate at the supremum of the marker ranks.

For an unbounded family use one marker per member. Choose a regular
successor cardinal large enough for this member and the size of the
family. All the low parts of the family at this cardinal have bounded
ranks. A single marker above their bound controls every translate
whose rank does not exceed that of the given member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.SmallSubsets

open Cardinal hiding univ


open UltrametricLength

variable {G : Type} [Group G]

/-- Small sets of left translates can be avoided by a small family of markers. -/
def Avoid (A : Set G) : Prop :=
  ∀ F : Set G, #F < #G → ∃ B : Set G, #B < #G ∧
    ∀ x, ∃ b ∈ B, ∀ f ∈ F, f⁻¹ * b * x ∉ A

namespace Test

variable (T : Test G) {F : Set G}

/-- The level of the symmetric test on an element and its inverse. -/
def level (n : ℕ) : Set G := {x | max (T.d x) (T.d x⁻¹) = n}

private theorem bounded (hG : ℵ₀ < #G) (n : ℕ) {β : Ordinal.{0}} (hβ : β < (#G).ord)
    (hb : ∀ f ∈ F, T.L.rk f ≤ β) :
    ∃ B : Set G, #B < #G ∧ ∀ x, ∃ b ∈ B, ∀ f ∈ F, f⁻¹ * b * x ∉ T.level n := by
  have step (a : G) : ∃ b, max (T.L.rk a) β < T.L.rk b ∧
      ∀ w, T.L.rk w = T.L.rk b → n < T.d w := by
    obtain ⟨b,ha,-,hc⟩ := T.marker _ hG le_rfl _ (max_lt (T.below a) hβ) n
    exact ⟨b,ha,hc⟩
  choose v hv hc using step
  let a : ℕ → G := Nat.rec 1 (fun _ b ↦ v b)
  let b (m : ℕ) := v (a m)
  let θ := ⨆ m, T.L.rk (b m)
  have ht (m : ℕ) : T.L.rk (b m) < θ :=
    ((le_max_left _ _).trans_lt (hv (a (m+1)))).trans_le
      (Ordinal.le_iSup (fun k ↦ T.L.rk (b k)) (m+1))
  have ht' : 0 < θ := (bot_le : 0 ≤ T.L.rk (b 0)).trans_lt (ht 0)
  refine ⟨range b,mk_range_le.trans_lt (mk_nat.trans_lt hG),fun x ↦ ?_⟩
  obtain ⟨y,hy,he⟩ := T.low x⁻¹ θ ht'
  obtain ⟨m,hm⟩ := Ordinal.lt_iSup_iff.mp hy
  refine ⟨b m,mem_range_self _,fun f hf ↦ ?_⟩
  have h₁ : T.L.rk ((b m)⁻¹ * f) = T.L.rk (b m) := by
    have h := (hb f hf).trans_lt ((le_max_right _ _).trans_lt (hv (a m)))
    rw [T.L.rk_mul_of_lt (by rw [T.L.rk_inv]; exact h),T.L.rk_inv]
  have h₂ := T.L.rk_mul_of_lt' (x := (b m)⁻¹ * f) (v := y) (h₁.symm ▸ hm)
  have hd := (hc (a m) _ (h₂.trans h₁)).trans_le
    (he _ (h₁.trans_lt (ht m)))
  have h' : n < T.d (f⁻¹ * b m * x)⁻¹ := by simpa only [mul_inv_rev,inv_inv] using hd
  exact (h'.trans_le (le_max_right _ _)).ne'

private theorem one_marker (hG : ℵ₀ < #G) (n : ℕ) (hF : #F < #G) (z : G) :
    ∃ b, ∀ x, T.L.rk x ≤ T.L.rk z → ∀ f ∈ F, f⁻¹ * b * x ∉ T.level n := by
  let κ := max (max #F (T.L.rk z).card) ℵ₀
  let θ := Order.succ κ
  have hκ : κ < #G := max_lt (max_lt hF (Cardinal.lt_ord.mp (T.below z))) hG
  have hθ : ℵ₀ < θ := (le_max_right _ _).trans_lt (Order.lt_succ _)
  have hθG : θ ≤ #G := Order.succ_le_of_lt hκ
  have hreg : θ.IsRegular := isRegular_succ (le_max_right _ _)
  have hθ0 : 0 < θ.ord := (isSuccLimit_ord hθ.le).bot_lt
  have hz : T.L.rk z < θ.ord := Cardinal.lt_ord.mpr
    (((le_max_right _ _).trans (le_max_left _ _)).trans_lt (Order.lt_succ κ))
  choose y hy he using fun f : F ↦ T.low f.val⁻¹ θ.ord hθ0
  let β := ⨆ f, T.L.rk (y f)
  have hβ : β < θ.ord := by
    refine Ordinal.iSup_lt_of_lt_cof ?_ hy
    rw [hreg.cof_ord]
    exact ((le_max_left _ _).trans (le_max_left _ _)).trans_lt (Order.lt_succ κ)
  obtain ⟨b,hb,ht,hc⟩ := T.marker θ hθ hθG _ (max_lt hβ hz) n
  refine ⟨b,fun x hx f hf ↦ ?_⟩
  have h₁ : T.L.rk (b * x) = T.L.rk b :=
    T.L.rk_mul_of_lt ((hx.trans (le_max_right _ _)).trans_lt hb)
  have h₂ : T.L.rk (y ⟨f,hf⟩) < T.L.rk (b * x) := by
    rw [h₁]
    exact ((Ordinal.le_iSup (fun a ↦ T.L.rk (y a)) ⟨f,hf⟩).trans
      (le_max_left _ _)).trans_lt hb
  have hd := (hc _ ((T.L.rk_mul_of_lt' h₂).trans h₁)).trans_le
    (he ⟨f,hf⟩ _ (h₁.trans_lt ht))
  rw [← mul_assoc] at hd
  exact (hd.trans_le (le_max_left _ _)).ne'

theorem avoid (hG : ℵ₀ < #G) (n : ℕ) : Avoid (T.level n) := by
  intro F hF
  by_cases h : ∃ β < (#G).ord, ∀ f ∈ F, T.L.rk f ≤ β
  · obtain ⟨β,hβ,hb⟩ := h
    exact T.bounded hG n hβ hb
  push Not at h
  choose b hb using T.one_marker hG n hF
  refine ⟨b '' F,mk_image_le.trans_lt hF,fun x ↦ ?_⟩
  obtain ⟨z,hz,hx⟩ := h _ (T.below x)
  exact ⟨_,mem_image_of_mem _ hz,hb z x hx.le⟩

end Test

end TopologyByExample.OpenProblems.Resolved.SmallSubsets
