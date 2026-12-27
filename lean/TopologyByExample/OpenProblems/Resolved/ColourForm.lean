/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LetterSupport

/-!
# The bilinear form of a colouring

We define an invariant form on the vector space with basis `Y N` from a partial colouring of the
pairs of generators. The colour of a pair of generators codes the orbit of a pair of points. If the
supports of two elements of the group are unrelated and the pairs of generators in the supports
have the right colour, then exactly one pair of points in the supports of the crossed
homomorphisms contributes to the form.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.CrossedHom

variable {K : Type} {E : K → K → Prop} {N : Subgroup (FreeGroup K)} [Stable N]

variable (E N) in
/-- A point of the support of `D u` that is minimal for the retractions. -/
structure IsMin (u : FreeGroup K) (D' : Set K) (ξ : K) (v : FreeGroup K) : Prop where
  /-- The summand is given by an element of the set. -/
  mem : ξ ∈ D'
  /-- The representative has its support in the set. -/
  fixed : ρ D' v = v
  /-- The point is in the support. -/
  supp : (pt ξ v : Y E N) ∈ (D E N u).support
  /-- The point is minimal. -/
  min : ∀ B, r B (pt ξ v : Y E N) ∈ (D E N u).support → r B (pt ξ v : Y E N) = pt ξ v

theorem exists_isMin {u : FreeGroup K} {D' : Finset K} (hu : ρ (D' : Set K) u = u)
    (hn : D E N u ≠ 0) : ∃ ξ v, IsMin E N u D' ξ v := by
  classical
  have h : ∃ n, ∃ x ∈ (D E N u).support, ∃ B : Finset K, B.card = n ∧ r (B : Set K) x = x := by
    obtain ⟨x₀, hx₀⟩ := Finsupp.support_nonempty_iff.2 hn
    exact ⟨_, x₀, hx₀, D', rfl, (mem_support hu hx₀).2⟩
  obtain ⟨x, hx, B, hB, hBx⟩ := Nat.find_spec h
  obtain ⟨h1, h2⟩ := mem_support hu hx
  obtain ⟨v, hv, hxv⟩ := exists_pt_fixed h2
  refine ⟨x.1, v, h1, hv, hxv ▸ hx, fun A hA ↦ ?_⟩
  rw [← hxv] at hA ⊢
  have h3 : ((B.filter (· ∈ A) : Finset K) : Set K) = (B : Set K) ∩ A := by
    ext
    simp
  have h4 : r ((B.filter (· ∈ A) : Finset K) : Set K) (r A x) = r A x := by
    rw [h3, r_r, inter_assoc, inter_self, inter_comm, ← r_r, hBx]
  have h5 : B.card ≤ (B.filter (· ∈ A)).card := hB.trans_le (Nat.find_min' h ⟨_, hA, _, rfl, h4⟩)
  have h6 : (B : Set K) ⊆ A := by
    have h7 := Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _) h5
    intro ξ hξ
    rw [← h7] at hξ
    exact (Finset.mem_filter.1 hξ).2
  conv_lhs => rw [← hBx]
  rw [r_r, inter_eq_right.2 h6, hBx]

variable {T : Type} (τ : ℕ → K → T) (c : K → K → Option ℕ) (code : ℕ × T × FreeGroup T × T → ℕ)

variable (E) in
/-- The colour of the pair codes the triple. -/
def Codes (ξ η : K) (q : FreeGroup K) : Prop := ¬ E ξ η ∧ ∃ n, ∃ B : Set K,
  c ξ η = some (code (n, τ n ξ, FreeGroup.map (τ n) q, τ n η)) ∧ InjOn (τ n) B ∧ ρ B q = q

open Classical in
variable (E N) in
/-- The form of a colouring. -/
noncomputable def cform (x y : Y E N) : ZMod 2 :=
  if ∃ (g : FreeGroup K) (ξ η : K) (q : FreeGroup K), Codes E τ c code ξ η q ∧
    x = pt ξ g ∧ y = pt η (g * q) then 1 else 0

omit [Stable N] in
theorem cform_smul (g : FreeGroup K) (x y : Y E N) :
    cform E N τ c code (g • x) (g • y) = cform E N τ c code x y := by
  classical
  unfold cform
  refine if_congr ⟨?_, ?_⟩ rfl rfl
  · rintro ⟨w, ξ, η, q, h, h1, h2⟩
    refine ⟨g⁻¹ * w, ξ, η, q, h, ?_, ?_⟩
    · rw [← smul_pt, ← h1, inv_smul_smul]
    · rw [mul_assoc, ← smul_pt, ← h2, inv_smul_smul]
  · rintro ⟨w, ξ, η, q, h, h1, h2⟩
    exact ⟨g * w, ξ, η, q, h, by rw [← smul_pt, ← h1], by rw [mul_assoc, ← smul_pt, ← h2]⟩

omit [Stable N] in
theorem cform_related (ξ η : K) (h : E η ξ) : cform E N τ c code (pt η 1) (pt ξ 1) = 0 := by
  refine ite_eq_right ?_
  rintro ⟨w, ξ', η', q, h1, h2, h3⟩
  exact h1.1 (fst_eq h2 ▸ fst_eq h3 ▸ h)

variable {τ c code} (hcode : Injective code) [N.Normal]
include hcode

theorem form_eq_one {D₁ D₂ : Set K} (hD : Far E D₁ D₂) {u₁ u₂ v₁ v₂ : FreeGroup K} {ξ₁ ξ₂ : K}
    (hu₁ : ρ D₁ u₁ = u₁) (hu₂ : ρ D₂ u₂ = u₂) (hm₁ : IsMin E N u₁ D₁ ξ₁ v₁)
    (hm₂ : IsMin E N u₂ D₂ ξ₂ v₂) {n : ℕ} (hn : InjOn (τ n) (D₁ ∪ D₂))
    (hc : ∀ ξ ∈ D₁, ∀ η ∈ D₂,
      c ξ η = some (code (n, τ n ξ₁, FreeGroup.map (τ n) (v₁⁻¹ * v₂), τ n ξ₂))) :
    form (cform E N τ c code) (D E N u₁) (D E N u₂) = 1 := by
  have hq : ρ (D₁ ∪ D₂) (v₁⁻¹ * v₂) = v₁⁻¹ * v₂ := by
    rw [map_mul, map_inv, ρ_eq_of_subset subset_union_left hm₁.fixed,
      ρ_eq_of_subset subset_union_right hm₂.fixed]
  have key {x y : Y E N} (hx : x ∈ (D E N u₁).support) (hy : y ∈ (D E N u₂).support)
      (h : cform E N τ c code x y ≠ 0) : x = pt ξ₁ v₁ ∧ y = pt ξ₂ v₂ := by
    have h1 := of_not_not fun h1 ↦ h (ite_eq_right h1)
    obtain ⟨g, ξ, η, q, ⟨-, m, B, h2, h3, h4⟩, h5, h6⟩ := h1
    obtain ⟨hx1, hx2⟩ := mem_support hu₁ hx
    obtain ⟨hy1, hy2⟩ := mem_support hu₂ hy
    have h7 : ξ ∈ D₁ := by rwa [h5] at hx1
    have h8 : η ∈ D₂ := by rwa [h6] at hy1
    have h9 := hcode (Option.some_injective _ (h2.symm.trans (hc ξ h7 η h8)))
    simp only [Prod.mk.injEq] at h9
    obtain ⟨rfl, h10, h11, h12⟩ := h9
    obtain rfl := hn (Or.inl h7) (Or.inl hm₁.mem) h10
    obtain rfl := hn (Or.inr h8) (Or.inr hm₂.mem) h12
    have h13 := ρ_eq_of_map_eq (τ m) hn h3 hq h4 h11
    have hx3 : r (D₁ ∪ D₂) x = x := by
      conv_lhs => rw [← hx2]
      rw [r_r, inter_eq_right.2 subset_union_left, hx2]
    have hy3 : r (D₁ ∪ D₂) y = y := by
      conv_lhs => rw [← hy2]
      rw [r_r, inter_eq_right.2 subset_union_right, hy2]
    let w := ρ (D₁ ∪ D₂) g * (ρ B v₁)⁻¹
    have h14 : x = w • r B (pt ξ v₁) := by
      rw [r_pt, smul_pt, inv_mul_cancel_right, ← r_pt, ← h5, hx3]
    have h15 : y = w • r B (pt η v₂) := by
      rw [r_pt, smul_pt, mul_assoc, ← map_inv, ← map_mul, ← h13, ← map_mul, ← r_pt, ← h6, hy3]
    have h16 : r D₁ (r B (pt ξ v₁ : Y E N)) = r B (pt ξ v₁) := by
      rw [r_r, inter_comm, ← r_r, r_pt, hm₁.fixed]
    have h17 : r D₂ (r B (pt η v₂ : Y E N)) = r B (pt η v₂) := by
      rw [r_r, inter_comm, ← r_r, r_pt, hm₂.fixed]
    have h18 := orbit_snd hD.symm (w := w) hm₂.mem h17 (by rw [← h15, hy2]) h16
      (by rw [← h14, hx2])
    have h19 := orbit_snd hD (w := w) hm₁.mem h16 (by rw [← h14, hx2]) h17 (by rw [← h15, hy2])
    rw [← h14] at h18
    rw [← h15] at h19
    exact ⟨h18.trans (hm₁.min B (h18 ▸ hx)), h19.trans (hm₂.min B (h19 ▸ hy))⟩
  rw [form_eq, Finset.sum_eq_single (pt ξ₁ v₁), Finset.sum_eq_single (pt ξ₂ v₂)]
  · exact ite_eq_left ⟨v₁, ξ₁, ξ₂, v₁⁻¹ * v₂, ⟨(hD.2 _ hm₁.mem _ hm₂.mem).1, n, _,
      hc _ hm₁.mem _ hm₂.mem, hn, hq⟩, rfl, by rw [mul_inv_cancel_left]⟩
  · exact fun y hy hne ↦ of_not_not fun h ↦ hne (key hm₁.supp hy h).2
  · exact fun h ↦ (h hm₂.supp).elim
  · exact fun x hx hne ↦ Finset.sum_eq_zero fun y hy ↦ of_not_not fun h ↦ hne (key hx hy h).1
  · exact fun h ↦ (h hm₁.supp).elim

omit hcode [N.Normal] in
theorem form_eq_zero {D₁ D₂ : Set K} {u₁ u₂ : FreeGroup K} (hu₁ : ρ D₁ u₁ = u₁)
    (hu₂ : ρ D₂ u₂ = u₂) (hc : ∀ ξ ∈ D₁, ∀ η ∈ D₂, c η ξ = none) :
    form (cform E N τ c code) (D E N u₂) (D E N u₁) = 0 := by
  rw [form_eq]
  refine Finset.sum_eq_zero fun x hx ↦ Finset.sum_eq_zero fun y hy ↦ ite_eq_right ?_
  rintro ⟨g, ξ, η, q, ⟨-, m, B, h2, -⟩, h5, h6⟩
  have h7 := (mem_support hu₂ hx).1
  have h8 := (mem_support hu₁ hy).1
  rw [h5] at h7
  rw [h6] at h8
  have h9 : c ξ η = none := hc η h8 ξ h7
  rw [h9] at h2
  exact absurd h2 (by simp)

end TopologyByExample.OpenProblems.Resolved.CrossedHom
