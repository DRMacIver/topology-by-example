/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Oscillation

/-!
# Reflection of finite arrays of walks on the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- A cut below a tuple, separating the initial traces from all later ones. -/
structure Cut (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (γ θ δ : Ω)
    (b : Fin l → Ω) : Prop where
  above : ∀ j, δ ≤ b j
  early : ∀ j, ∀ x ∈ L δ (b j), x < γ
  agree : ∀ j x, γ < x → x < δ → e (b j) x = e δ x
  late : ∀ ξ, θ < ξ → ξ < δ → ∀ x ∈ L ξ δ, γ < x

theorem cut_exists (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {δ : Ω} (hd : IsSuccLimit δ) {b : Fin l → Ω} (hb : ∀ j, δ ≤ b j) :
    ∃ γ < δ, ∃ θ < δ, Cut e L γ θ δ b := by
  obtain ⟨γ, hg, ht⟩ := exists_gt_of_finite hd
    (finite_iUnion fun j ↦ (he.finite_ne' (hb j)).union (L δ (b j)).finite_toSet)
    (fun x hx ↦ by
      obtain ⟨j, hm⟩ := mem_iUnion.mp hx
      exact hm.elim (fun h ↦ h.1) (fun h ↦ hL.lt_of_mem hd.bot_lt h))
  obtain ⟨θ, hθ, hh⟩ := hL.limit δ hd γ hg
  refine ⟨γ, hg, θ, hθ, hb, fun j x hx ↦ ht x (mem_iUnion.mpr ⟨j, .inr hx⟩),
    fun j x hx hx' ↦ ?_, hh⟩
  by_contra hn
  exact hx.not_gt (ht x (mem_iUnion.mpr ⟨j, .inl ⟨hx', hn⟩⟩))

/-- Finite arrays that occur at a reflection point can be reproduced arbitrarily high. -/
def Reflects (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)) (δ : Ω) : Prop :=
  ∀ γ < δ, ∀ θ < δ,
    (∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ ν, ∃ a' ∈ A, (∀ i, ν < a' i) ∧
      ∀ i x, x < γ → e (a' i) x = e (a i) x) ∧
    (∀ b ∈ B, Cut e L γ θ δ b → ∀ ν, ∃ τ > ν, ∃ b' ∈ B, Cut e L γ θ τ b' ∧
      (∀ j, L τ (b' j) = L δ (b j)) ∧ ∀ j x, x < γ → e (b' j) x = e (b j) x)


private abbrev Data (l : ℕ) := Ω × Ω × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

private def valid (e : Ω → Ω → ℕ) (d : Data l) :=
  (∀ j, d.2.2.1 j ∈ range (restr e d.1)) ∧ ∀ j, ∀ x ∈ d.2.2.2 j, x < d.1

private theorem small (he : CoherentFTO e) (ν : Ω) :
    {d : Data l | valid e d ∧ max d.1 d.2.1 ≤ ν}.Countable := by
  refine ((OmegaOne.countable_Iic ν).biUnion fun γ _ ↦
    (countable_singleton γ).prod ((OmegaOne.countable_Iic ν).prod
      ((countable_pi fun _ ↦ countable_range_restr he γ).prod
        (countable_pi fun _ ↦ countable_finset_lt γ)))).mono ?_
  rintro ⟨γ, θ, f, s⟩ ⟨⟨hf, hs⟩, hr⟩
  exact mem_biUnion (x := γ) (max_le_iff.mp hr).1
    ⟨rfl, (max_le_iff.mp hr).2, hf, hs⟩

theorem reflection (he : CoherentFTO e) (L : Ω → Ω → Finset Ω)
    (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → Reflects e L A B δ := by
  obtain ⟨F, hf, ha⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {τ | ∃ a ∈ A, (∀ i, τ ≤ a i) ∧ ∀ i, restr e p.1 (a i) = p.2.2.2.1 i}
  let D (d : Data l) := {τ | ∃ b ∈ B, Cut e L d.1 d.2.1 τ b ∧
    (∀ j, L τ (b j) = d.2.2.2 j) ∧ ∀ j, restr e d.1 (b j) = d.2.2.1 j}
  obtain ⟨G, hg, hb⟩ := reflect_unbounded (P := {p : Data l // valid e p})
    (fun d ↦ max d.val.1 d.val.2.1)
    (fun ν ↦ ((small (l := l) he ν).preimage Subtype.val_injective).mono
      fun d hd ↦ show valid e d.val ∧ max d.val.1 d.val.2.1 ≤ ν from ⟨d.property, hd⟩)
    (fun d ↦ D d.val)
  refine ⟨F ⊔ G, fun ν ↦ (hf ν).union (hg ν), ?_⟩
  intro δ hc γ hγ θ hθ
  obtain ⟨h₁, h₂⟩ := closedUnder_union.mp hc
  constructor
  · intro a ham had ν
    let p : Param k := (γ, θ, 0, fun i ↦ restr e γ (a i), restr e γ γ, ∅)
    have hv : ParamValid e p := ⟨fun i ↦ restr_mem_range .., restr_mem_range ..,
      by simp [p]⟩
    have hu := ha δ h₁ p hv (max_lt hγ hθ) ⟨a, ham, had, fun _ ↦ rfl⟩
    obtain ⟨τ, ⟨a', ha', hτ, hr⟩, ht⟩ := not_bddAbove_iff.mp hu ν
    exact ⟨a', ha', fun i ↦ ht.trans_le (hτ i), fun i _ hx ↦ eq_of_restr_eq (hr i) hx⟩
  intro b hbm cut ν
  let d : Data l := (γ, θ, fun j ↦ restr e γ (b j), fun j ↦ L δ (b j))
  have hv : valid e d := ⟨fun j ↦ restr_mem_range .., cut.early⟩
  have hu := hb δ h₂ ⟨d, hv⟩ (max_lt hγ hθ) ⟨b, hbm, cut, fun _ ↦ rfl, fun _ ↦ rfl⟩
  obtain ⟨τ, ⟨b', hb', hτ, ht, hr⟩, hlt⟩ := not_bddAbove_iff.mp hu ν
  exact ⟨τ, hlt, b', hb', hτ, ht, fun j _ hx ↦ eq_of_restr_eq (hr j) hx⟩

end TopologyByExample.PengWu
