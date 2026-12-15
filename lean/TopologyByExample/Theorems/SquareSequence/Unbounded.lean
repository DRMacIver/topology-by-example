/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SquareSequence.Coherence

/-!
# Unboundedness of the step count `ρ₂` along a square sequence

For a square sequence `C` on `ω₂` (`IsSquareSeq C`), every unbounded `Γ ⊆ ω₂` contains
`α < β` with `ρ₂(α, β)` arbitrarily large (`exists_rho2_gt`), and hence with `d(α, β)`
arbitrarily large (`exists_d_ge`). Only the properties of `IsSquareSeq C` that concern each
`C β` separately are used, not coherence.

The proof is a double induction in the style of Todorčević's Theorem 6.3.6, with Fodor's lemma on
the set `E` of points of cofinality `ω₁` (`exists_gamma`) replacing an elementary-submodel
argument: the main statement (`unbounded_family`) produces, from any unbounded family of
countable sets indexed by an unbounded set, an unbounded subset along which all the sets are
pairwise far apart in the sense of `ρ₂`.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Theorem 6.3.6
  and Lemma 7.1.19.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.SquareSequence

/-- A subset of `ω₂` is unbounded. -/
def Unb (H : Set Omega2) : Prop := ∀ θ, ∃ x ∈ H, θ < x

/-! ### Thinning -/

/-- A greedy thinning of an unbounded set so that each element is bounded by `b` of the
earlier ones. -/
theorem exists_thin {H : Set Omega2} (hH : Unb H) (b : Omega2 → Omega2) :
    ∃ H' ⊆ H, Unb H' ∧ ∀ η ∈ H', ∀ ζ ∈ H', η < ζ → b η ≤ ζ := by
  let good : Omega2 → Prop :=
    wellFounded_lt.fix fun ζ IH ↦ ζ ∈ H ∧ ∀ η (h : η < ζ), IH η h → b η ≤ ζ
  have hgood : ∀ ζ, good ζ ↔ ζ ∈ H ∧ ∀ η, η < ζ → good η → b η ≤ ζ := by
    intro ζ
    have := WellFounded.fix_eq (wellFounded_lt (α := Omega2))
      (fun ζ (IH : ∀ y, y < ζ → Prop) ↦ ζ ∈ H ∧ ∀ η (h : η < ζ), IH η h → b η ≤ ζ) ζ
    exact this ▸ Iff.rfl
  refine ⟨{ζ | good ζ}, fun ζ hζ ↦ ((hgood ζ).1 hζ).1, ?_, ?_⟩
  · intro θ
    by_contra hθ
    push Not at hθ
    obtain ⟨θ', hθ'⟩ := exists_gt θ
    have hsub : {ζ | good ζ} ⊆ Iio θ' := fun ζ hζ ↦ (hθ ζ hζ).trans_lt hθ'
    have hcard : #({ζ | good ζ} : Set Omega2) ≤ ℵ₁ :=
      (Cardinal.mk_le_mk_of_subset hsub).trans (mk_Iio_le θ')
    have himg : #(b '' {ζ | good ζ}) ≤ ℵ₁ := (Cardinal.mk_image_le).trans hcard
    obtain ⟨s, hs⟩ := exists_gt_of_mk_le_aleph1 himg
    obtain ⟨ζ, hζH, hζ⟩ := hH (max θ s)
    have hgζ : good ζ := by
      refine (hgood ζ).2 ⟨hζH, fun η hηζ hη ↦ ?_⟩
      exact ((hs _ ⟨η, hη, rfl⟩).trans_le ((le_max_right _ _).trans hζ.le)).le
    exact absurd (hθ ζ hgζ) (not_le.mpr ((le_max_left _ _).trans_lt hζ))
  · intro η hη ζ hζ hηζ
    exact ((hgood ζ).1 hζ).2 η hηζ hη

/-! ### Fodor's lemma step -/

variable {C : Omega2 → Set Omega2}

/-- Given an unbounded `H` and countable sets `a ζ ⊆ [ζ, ω₂)` for `ζ ∈ H`, there is a single bound
`γ` such that, for arbitrarily large `η`, some `ζ ∈ H` above `η` has all the `C β` (`β ∈ a ζ`)
meeting `[0, η)` inside `[0, γ)`. -/
theorem exists_gamma (hC : IsSquareSeq C) {H : Set Omega2} (hH : Unb H) (a : Omega2 → Set Omega2)
    (ha : ∀ ζ ∈ H, (a ζ).Countable ∧ a ζ ⊆ Ici ζ) :
    ∃ γ, ∀ η, ∃ ζ ∈ H, η < ζ ∧ ∀ β ∈ a ζ, ∀ c ∈ C β, c < η → c < γ := by
  choose z hzH hz using hH
  let S : Omega2 → Set Omega2 := fun ξ ↦ ⋃ β ∈ a (z ξ), (C β ∩ Iio ξ)
  have hg : ∀ ξ, ∃ g, ξ ∈ E → g < ξ ∧ ∀ s ∈ S ξ, s < g := by
    intro ξ
    by_cases hξ : ξ ∈ E
    · have hcount : (S ξ).Countable := by
        have hpiece : ∀ β ∈ a (z ξ), (C β ∩ Iio ξ).Countable := by
          intro β hβ
          have hβ' : z ξ ≤ β := (ha _ (hzH ξ)).2 hβ
          obtain ⟨c₀, hc₀, hξc₀⟩ := hC.cofinal ξ β ((hz ξ).trans_le hβ')
          have hsub : C β ∩ Iio ξ ⊆ C β ∩ Iio c₀ := fun x hx ↦ ⟨hx.1, hx.2.trans_le hξc₀⟩
          exact (hC.countable β c₀ hc₀).mono hsub
        exact ((ha _ (hzH ξ)).1).biUnion hpiece
      have hlt : ∀ s ∈ S ξ, s < ξ := by
        intro s hs
        simp only [S, mem_iUnion] at hs
        obtain ⟨β, _, _, hsξ⟩ := hs
        exact hsξ
      obtain ⟨γ, hγ, hγs⟩ := exists_bound_of_mem_E hξ hcount hlt
      exact ⟨γ, fun _ ↦ ⟨hγ, hγs⟩⟩
    · exact ⟨ξ, fun h ↦ absurd h hξ⟩
  choose g hg using hg
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber (h := g) fun x hx ↦ (hg x hx).1
  refine ⟨γ, fun η ↦ ?_⟩
  obtain ⟨ξ, hξE, hgξ, hηξ⟩ := hγ η
  refine ⟨z ξ, hzH ξ, hηξ.trans (hz ξ), fun β hβ c hc hcη ↦ ?_⟩
  have hcS : c ∈ S ξ := by
    simp only [S, mem_iUnion]
    exact ⟨β, hβ, hc, hcη.trans hηξ⟩
  rw [← hgξ]
  exact (hg ξ hξE).2 c hcS

/-! ### The main induction -/

/-- The main combinatorial statement: from an unbounded set `H` and countable sets `a η ⊆ [η, ω₂)`
(`η ∈ H`), one extracts an unbounded `H' ⊆ H` such that, for `η < η'` in `H'`, the set `a η` lies
below `η'` and every step count `ρ₂(x, y)` with `x ∈ a η`, `y ∈ a η'` exceeds `n`. -/
theorem unbounded_family (hC : IsSquareSeq C) (n : ℕ) :
    ∀ (H : Set Omega2) (a : Omega2 → Set Omega2), Unb H →
      (∀ η ∈ H, (a η).Countable ∧ a η ⊆ Ici η) →
      ∃ H' ⊆ H, Unb H' ∧ ∀ η ∈ H', ∀ η' ∈ H', η < η' →
        (∀ x ∈ a η, x < η') ∧ ∀ x ∈ a η, ∀ y ∈ a η', n < rho2 C x y := by
  induction n with
  | zero =>
    intro H a hH ha
    have hb : ∀ η, ∃ b, η ∈ H → ∀ x ∈ a η, x < b := by
      intro η
      by_cases hη : η ∈ H
      · obtain ⟨b, hb⟩ := exists_gt_of_countable (ha η hη).1
        exact ⟨b, fun _ ↦ hb⟩
      · exact ⟨η, fun h ↦ absurd h hη⟩
    choose b hb using hb
    obtain ⟨H', hH'H, hH', hthin⟩ := exists_thin hH b
    refine ⟨H', hH'H, hH', fun η hη η' hη' hlt ↦ ?_⟩
    have h1 : ∀ x ∈ a η, x < η' := fun x hx ↦
      (hb η (hH'H hη) x hx).trans_le (hthin η hη η' hη' hlt)
    refine ⟨h1, fun x hx y hy ↦ ?_⟩
    have hy' : η' ≤ y := (ha η' (hH'H hη')).2 hy
    have := one_le_rho2 C ((h1 x hx).trans_le hy')
    omega
  | succ n IH =>
    intro H a hH ha
    obtain ⟨γ, hγ⟩ := exists_gamma hC hH a ha
    choose ζ hζH hηζ hζ using hγ
    let H₀ : Set Omega2 := Ioi γ
    have hH₀ : Unb H₀ := fun θ ↦ by
      obtain ⟨x, hx⟩ := exists_gt (max θ γ)
      exact ⟨x, (le_max_right _ _).trans_lt hx, (le_max_left _ _).trans_lt hx⟩
    let a' : Omega2 → Set Omega2 := fun η ↦
      {ζ η} ∪ a (ζ η) ∪ (fun β ↦ nxt C η β) '' a (ζ η)
    have ha' : ∀ η ∈ H₀, (a' η).Countable ∧ a' η ⊆ Ici η := by
      intro η _
      refine ⟨((countable_singleton _).union (ha _ (hζH η)).1).union
        ((ha _ (hζH η)).1.image _), ?_⟩
      rintro x ((rfl | hx) | ⟨β, hβ, rfl⟩)
      · exact (hηζ η).le
      · exact ((hηζ η).trans_le ((ha _ (hζH η)).2 hx)).le
      · exact le_nxt hC ((hηζ η).trans_le ((ha _ (hζH η)).2 hβ))
    obtain ⟨H₁, hH₁H₀, hH₁, hstep⟩ := IH H₀ a' hH₀ ha'
    have hmono : ∀ η ∈ H₁, ∀ η' ∈ H₁, η < η' → ζ η < ζ η' := by
      intro η hη η' hη' hlt
      have : ζ η ∈ a' η := Or.inl (Or.inl rfl)
      exact ((hstep η hη η' hη' hlt).1 _ this).trans (hηζ η')
    have hmono' : ∀ η₁ ∈ H₁, ∀ η₂ ∈ H₁, ζ η₁ < ζ η₂ → η₁ < η₂ := by
      intro η₁ h₁ η₂ h₂ hlt
      rcases lt_trichotomy η₁ η₂ with h | rfl | h
      · exact h
      · exact absurd hlt (lt_irrefl _)
      · exact absurd (hmono η₂ h₂ η₁ h₁ h) (not_lt.mpr hlt.le)
    refine ⟨ζ '' H₁, ?_, ?_, ?_⟩
    · rintro _ ⟨η, _, rfl⟩
      exact hζH η
    · intro θ
      obtain ⟨η, hη, hθη⟩ := hH₁ θ
      exact ⟨ζ η, ⟨η, hη, rfl⟩, hθη.trans (hηζ η)⟩
    · rintro _ ⟨η₁, h₁, rfl⟩ _ ⟨η₂, h₂, rfl⟩ hlt
      have hη : η₁ < η₂ := hmono' η₁ h₁ η₂ h₂ hlt
      obtain ⟨hs1, hs2⟩ := hstep η₁ h₁ η₂ h₂ hη
      have hx1 : ∀ x ∈ a (ζ η₁), x < ζ η₂ := fun x hx ↦
        (hs1 x (Or.inl (Or.inr hx))).trans (hηζ η₂)
      refine ⟨hx1, fun x hx y hy ↦ ?_⟩
      have hγx : γ < x :=
        (hH₁H₀ h₁ : γ < η₁).trans ((hηζ η₁).trans_le ((ha _ (hζH η₁)).2 hx))
      have hxη₂ : x < η₂ := hs1 x (Or.inl (Or.inr hx))
      have hη₂y : η₂ < y := (hηζ η₂).trans_le ((ha _ (hζH η₂)).2 hy)
      have hnx : nxt C x y = nxt C η₂ y := by
        refine nxt_eq_of_empty hC hxη₂.le hη₂y fun c hc hxc hcη ↦ ?_
        exact absurd (hζ η₂ y hy c hc hcη) (not_lt.mpr (hγx.le.trans hxc))
      have h3 := hs2 x (Or.inl (Or.inr hx)) (nxt C η₂ y) (Or.inr ⟨y, hy, rfl⟩)
      rw [rho2_of_lt C (hxη₂.trans hη₂y), hnx]
      omega

/-! ### Corollaries -/

/-- Every unbounded set contains `α < β` with `ρ₂(α, β) > n`. -/
theorem exists_rho2_gt (hC : IsSquareSeq C) {Γ : Set Omega2} (hΓ : Unb Γ) (n : ℕ) :
    ∃ α ∈ Γ, ∃ β ∈ Γ, α < β ∧ n < rho2 C α β := by
  obtain ⟨H', hH'Γ, hH', hstep⟩ := unbounded_family hC n Γ (fun η ↦ {η}) hΓ
    (fun η _ ↦ ⟨countable_singleton _, by simp⟩)
  obtain ⟨x, hx, -⟩ := hH' (Classical.arbitrary Omega2)
  obtain ⟨y, hy, hxy⟩ := hH' x
  refine ⟨x, hH'Γ hx, y, hH'Γ hy, hxy, ?_⟩
  exact (hstep x hx y hy hxy).2 x rfl y rfl

/-- Every unbounded set contains `α < β` with `d(α, β) ≥ n`. -/
theorem exists_d_ge (hC : IsSquareSeq C) {Γ : Set Omega2} (hΓ : Unb Γ) (n : ℕ) :
    ∃ α ∈ Γ, ∃ β ∈ Γ, α < β ∧ n ≤ d C hC α β := by
  obtain ⟨α, hα, β, hβ, hαβ, h⟩ := exists_rho2_gt hC hΓ n
  exact ⟨α, hα, β, hβ, hαβ, h.le.trans (rho2_le_d hC hαβ.le)⟩

/-- A function `Ω → ℕ` is constant on an unbounded set. -/
theorem exists_unbounded_fiber (f : Omega2 → ℕ) : ∃ k, ∀ θ, ∃ x, f x = k ∧ θ < x := by
  by_contra h
  push Not at h
  choose b hb using h
  obtain ⟨b₀, hb₀⟩ := exists_gt_of_countable (Set.countable_range b)
  have h1 := hb (f b₀) b₀ rfl
  exact absurd (hb₀ _ ⟨f b₀, rfl⟩) (not_lt.mpr h1)

end TopologyByExample.SquareSequence
