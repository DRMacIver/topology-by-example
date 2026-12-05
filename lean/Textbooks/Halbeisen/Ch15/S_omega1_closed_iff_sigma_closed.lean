/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.omega1_closed_iff_sigma_closed: the ω₁-closed forcing notions are the σ-closed ones

The item observes that, for a forcing notion, closure under increasing sequences of countable length
is the same as closure under increasing ω-sequences. The Lean `IsKappaClosed (Cardinal.aleph 1) P` is
the glossary κ-closed notion at κ = ℵ₁, which is an infinite cardinal, so the book's standing
infinitude of κ holds and no hypothesis is added for it. `IsSigmaClosed P` is the glossary σ-closed
notion. The statement is made for a forcing notion `P`, as the book's standing context for κ-closed
requires, by the hypothesis `IsForcingNotion P`. That hypothesis is not needed for the equivalence
(for an empty `P` both sides hold, and for a non-empty `P` the length-zero case is witnessed by any
condition), but it is kept as the book's standing context. The ω₁ of the book is the cardinal
`Cardinal.aleph 1`.

The proof has two directions. Given ℵ₁-closure, a sequence indexed by ℕ is extended to a family
indexed by the ordinals below ω, which is countable, so an upper bound for the whole family bounds
the sequence. Given σ-closure, a family indexed by a countable ordinal `γ` is reduced to a monotone
ℕ-indexed sequence of ordinals below `γ` that is cofinal in `γ`; its upper bound bounds the family.
The length-zero case uses that `P` has a least element.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- A countable ordinal `γ`, nonzero, admits a monotone sequence of ordinals below `γ` that is
cofinal in `γ`. The sequence is obtained from a surjection of `ℕ` onto the ordinals below `γ` by
taking, at stage `n`, the supremum of the first `n + 1` values. -/
private theorem exists_monotone_cofinal_seq {γ : Ordinal.{u}} (hγ : 0 < γ)
    (hc : γ < Cardinal.ord (Cardinal.aleph 1)) :
    ∃ s : ℕ → Ordinal.{u}, (∀ n, s n < γ) ∧ (∀ m k : ℕ, m ≤ k → s m ≤ s k) ∧
      ∀ ξ : Ordinal.{u}, ξ < γ → ∃ n : ℕ, ξ ≤ s n := by
  rw [Cardinal.ord_aleph] at hc
  have hcount : (Set.Iio γ).Countable := Cardinal.countable_Iio_of_lt_omega_one hc
  have : Countable (Set.Iio γ) := hcount.to_subtype
  have : Nonempty (Set.Iio γ) := ⟨⟨0, hγ⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set.Iio γ)
  refine ⟨fun n => (Finset.range (n + 1)).sup (fun k => ((f k : Set.Iio γ) : Ordinal.{u})), ?_, ?_, ?_⟩
  · intro n
    dsimp only
    rw [Finset.sup_lt_iff (by rw [bot_eq_zero]; exact hγ)]
    intro b _
    exact Set.mem_Iio.mp (f b).2
  · intro m k hmk
    dsimp only
    exact Finset.sup_mono (Finset.range_subset_range.mpr (by omega))
  · intro ξ hξ
    obtain ⟨n, hn⟩ := hf ⟨ξ, hξ⟩
    refine ⟨n, ?_⟩
    have h1 : ((f n : Set.Iio γ) : Ordinal.{u}) = ξ := congrArg Subtype.val hn
    rw [← h1]
    dsimp only
    exact Finset.le_sup (f := fun k => ((f k : Set.Iio γ) : Ordinal.{u}))
      (Finset.mem_range.mpr (Nat.lt_succ_self n))

/-- Halbeisen 15.S.omega1_closed_iff_sigma_closed. For a forcing notion `P`, the poset is ℵ₁-closed
exactly when it is σ-closed. -/
theorem omega1_closed_iff_sigma_closed {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsKappaClosed (Cardinal.aleph 1) P ↔ IsSigmaClosed P := by
  have hω : Ordinal.omega0.{u} < Cardinal.ord (Cardinal.aleph 1) := by
    rw [Cardinal.ord_aleph, ← Ordinal.omega_zero]
    exact Ordinal.omega_lt_omega.mpr zero_lt_one
  constructor
  · intro h p hp
    have hex : ∀ ξ : Ordinal.{u}, ∃ n : ℕ, ξ < Ordinal.omega0 → ξ = (n : Ordinal.{u}) := by
      intro ξ
      by_cases hξ : ξ < Ordinal.omega0
      · obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hξ
        exact ⟨n, fun _ => hn⟩
      · exact ⟨0, fun h' => absurd h' hξ⟩
    choose ν hν using hex
    obtain ⟨q, hq⟩ := h Ordinal.omega0 hω (fun ξ => p (ν ξ)) (by
      intro ξ η hξ hη hξη
      have hlt : (ν ξ : Ordinal.{u}) < (ν η : Ordinal.{u}) := by
        rw [← hν ξ hξ, ← hν η hη]
        exact hξη
      exact hp (ν ξ) (ν η) (Nat.cast_lt.mp hlt))
    refine ⟨q, fun n => ?_⟩
    have hn : (n : Ordinal.{u}) < Ordinal.omega0 := Ordinal.natCast_lt_omega0 n
    have hνn : ν n = n := Nat.cast_injective (hν n hn).symm
    have h1 : p (ν (n : Ordinal.{u})) ≤ q := hq _ hn
    rw [hνn] at h1
    exact h1
  · intro h
    obtain ⟨p₀, -⟩ := hP.1
    intro γ hγ p hp
    rcases eq_zero_or_pos γ with h0 | hpos
    · subst h0
      exact ⟨p₀, fun ξ hξ => absurd hξ (not_lt.mpr zero_le)⟩
    · obtain ⟨s, hs_lt, hs_mono, hs_cof⟩ := exists_monotone_cofinal_seq hpos hγ
      obtain ⟨q, hq⟩ := h (fun n => p (s n)) (by
        intro m k hmk
        rcases (hs_mono m k hmk.le).lt_or_eq with hlt | heq
        · exact hp (s m) (s k) (hs_lt m) (hs_lt k) hlt
        · show p (s m) ≤ p (s k)
          rw [heq])
      refine ⟨q, fun ξ hξ => ?_⟩
      obtain ⟨n, hn⟩ := hs_cof ξ hξ
      rcases hn.lt_or_eq with hlt | heq
      · exact (hp ξ (s n) hξ (hs_lt n) hlt).trans (hq n)
      · rw [heq]
        exact hq n

end Halbeisen
