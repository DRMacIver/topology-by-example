/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Guessing one bit from an initial segment

Let `W` be a well-order with countable initial segments in which countable sets are bounded, and
let `𝔠 < 2 ^ #W`. Suppose that `F δ f` is a statement about a point `δ` and a function `f` on `W`
with at most `𝔠` values, and that it depends only on the values of `f` below `δ`. Then one function
`g : W → Bool` predicts `F δ f` correctly at unboundedly many `δ`, for each `f`.

This is a form of the weak diamond of K. Devlin and S. Shelah, with unbounded sets in place of
stationary sets. If there is no such `g`, then each function `h` is coded, above some bound, by
countably many functions `f` in such a way that the values of the functions `f` below `δ` determine
`h δ`. Repeat this for the functions `f`. The countable family obtained is determined by its
restriction to one initial segment, so there are at most `𝔠` functions `h`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.WeakDiamond

variable {W A : Type}

/-- The functions obtained from `h` by repeated coding. -/
private def codes (Φ : (W → A) → ℕ → W → A) (h : W → A) : List ℕ → W → A
  | [] => h
  | k :: s => Φ (codes Φ h s) k

/-- **Guessing one bit.** If `𝔠 < 2 ^ #W`, then one function predicts, unboundedly often for each
`f`, a statement which depends only on the restrictions of `f` to initial segments. -/
theorem exists_guess [LinearOrder W] [WellFoundedLT W] [Nontrivial A]
    (hW : #W ≤ 𝔠) (hc : ∀ a : W, (Iic a).Countable)
    (hb : ∀ s : Set W, s.Countable → BddAbove s) (hA : #A ≤ 𝔠) (h2 : 𝔠 < 2 ^ #W)
    (F : W → (W → A) → Prop)
    (hF : ∀ δ f f', (∀ β < δ, f β = f' β) → (F δ f ↔ F δ f')) :
    ∃ g : W → Bool, ∀ f b, ∃ δ, b < δ ∧ (F δ f ↔ g δ = true) := by
  classical
  by_contra! hno
  obtain ⟨e⟩ : Nonempty (A ↪ (ℕ → Bool)) := Cardinal.le_def _ _ |>.mp (hA.trans (by simp))
  -- the bits of `h` are coded by the functions `Φ h k` above the bounds `β h k`
  have hex (h : W → A) (k : ℕ) :
      ∃ (f : W → A) (b : W), ∀ δ, b < δ → (F δ f ↔ e (h δ) k = true) := by
    obtain ⟨f, b, hfb⟩ := hno fun δ ↦ !(e (h δ) k)
    refine ⟨f, b, fun δ hδ ↦ ?_⟩
    have := hfb δ hδ
    cases he : e (h δ) k <;> simp_all
  choose Φ β hΦ using hex
  have hbound (h : W → A) : ∃ b, ∀ s k, β (codes Φ h s) k ≤ b := by
    let v (p : List ℕ × ℕ) : W := β (codes Φ h p.1) p.2
    obtain ⟨b, hb⟩ := hb _ (countable_range v)
    exact ⟨b, fun s k ↦ hb (mem_range_self (f := v) (s, k))⟩
  choose B hB using hbound
  have hen (a : W) : ∃ u : ℕ → W, Iic a = range u := (hc a).exists_eq_range ⟨a, le_rfl⟩
  choose u hu using hen
  let Ψ (h : W → A) : W × (List ℕ × ℕ → A) := (B h, fun p ↦ codes Φ h p.1 (u (B h) p.2))
  have hinj : Function.Injective Ψ := fun h h' hh ↦ by
    obtain ⟨h₁, h₂⟩ := Prod.ext_iff.mp hh
    change B h = B h' at h₁
    have key (δ : W) : ∀ s, codes Φ h s δ = codes Φ h' s δ := by
      induction δ using WellFoundedLT.induction with
      | ind δ ih =>
        intro s
        rcases le_or_gt δ (B h) with hδ | hδ
        · obtain ⟨n, rfl⟩ := (hu (B h) ▸ hδ : δ ∈ range (u (B h)))
          have := congrFun h₂ (s, n)
          change codes Φ h s (u (B h) n) = codes Φ h' s (u (B h') n) at this
          rwa [← h₁] at this
        · refine e.injective (funext fun k ↦ Bool.eq_iff_iff.mpr ?_)
          rw [← hΦ (codes Φ h s) k δ ((hB h s k).trans_lt hδ),
            ← hΦ (codes Φ h' s) k δ ((hB h' s k).trans_lt (h₁ ▸ hδ))]
          exact hF δ _ _ fun γ hγ ↦ ih γ hγ (k :: s)
    exact funext fun δ ↦ key δ []
  have h₁ : #(W → A) ≤ 𝔠 := by
    refine (mk_le_of_injective hinj).trans ?_
    have h : #(List ℕ × ℕ → A) ≤ 𝔠 := by
      rw [← power_def, mk_eq_aleph0 (List ℕ × ℕ), ← continuum_power_aleph0]
      exact power_le_power_right hA
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hW h).trans continuum_mul_self.le
  refine (h2.trans_le ?_).not_ge h₁
  rw [← power_def]
  exact power_le_power_right (two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance))

end TopologyByExample.WeakDiamond
