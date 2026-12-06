/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.1: pairs in an infinite set

For every positive number `r`, every infinite subset `S` of `ω`, and every colouring of the
2-element subsets of `S` with `r` colours, there is an infinite subset `H` of `S` whose 2-element
subsets all receive one colour. This is the case `n = 2` of Ramsey's theorem. The colouring is a
total function on finite subsets of `ω`, and the statement mentions only its values on `[S]^2`.
Infinite subsets of `ω` are `Set ℕ` members of `infSubsets`, and monochromatic means
`IsMonochromatic` from the chapter glossary. The proof follows the book's diagonal construction:
a sequence of least elements, each with an infinite tail of constant colour, followed by one
pigeonhole step on the resulting colours.

No claim of this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Infinite pigeonhole: an infinite set of naturals splits into finitely many fibres of a colouring,
and one of the fibres is infinite. -/
private lemma exists_infinite_fiber {r : ℕ} {X : Set ℕ} (hX : X.Infinite) (f : ℕ → Fin r) :
    ∃ c : Fin r, (X ∩ f ⁻¹' {c}).Infinite := by
  by_contra h
  simp only [not_exists, Set.not_infinite] at h
  apply hX
  refine Set.Finite.subset (Set.finite_iUnion h) ?_
  intro x hx
  exact Set.mem_iUnion.mpr ⟨f x, hx, rfl⟩

/-- Halbeisen 4.1. For a positive number `r`, an infinite `S ⊆ ω` and an `r`-colouring of the
2-element subsets of `S`, some infinite `H ⊆ S` has all its 2-element subsets of one colour. -/
theorem exists_infinite_monochromatic_pairs (r : ℕ) (hr : 0 < r) (S : Set ℕ)
    (hS : S ∈ infSubsets (Set.univ : Set ℕ)) (π : Finset ℕ → Fin r) :
    ∃ H ∈ infSubsets S, IsMonochromatic π 2 H := by
  have hSinf : S.Infinite := ((mem_infSubsets_nat _ _).mp hS).2
  have : Nonempty (Fin r) := ⟨⟨0, hr⟩⟩
  -- One step of the diagonal construction: pick the least element `sInf S` and thin out the rest
  -- to an infinite set on which its colours to the other elements are constant.
  have step : ∀ T : Set ℕ, T.Infinite → ∃ T' : Set ℕ, ∃ ρ : Fin r,
      T'.Infinite ∧ T' ⊆ T \ {sInf T} ∧ ∀ b ∈ T', π {sInf T, b} = ρ := by
    intro T hT
    obtain ⟨c, hc⟩ := exists_infinite_fiber (hT.sdiff (Set.finite_singleton (sInf T)))
      (fun b => π {sInf T, b})
    exact ⟨_, c, hc, Set.inter_subset_left, fun b hb => hb.2⟩
  choose! f g hf using step
  -- The iterated sequence of infinite sets `S = T₀ ⊇ T₁ ⊇ ⋯`.
  have hinf : ∀ n, (f^[n] S).Infinite := by
    intro n
    induction n with
    | zero => exact hSinf
    | succ n ih => rw [Function.iterate_succ_apply']; exact (hf _ ih).1
  have hsub : ∀ n, f^[n + 1] S ⊆ f^[n] S \ {sInf (f^[n] S)} := by
    intro n
    rw [Function.iterate_succ_apply']
    exact (hf _ (hinf n)).2.1
  have hanti : Antitone (fun n => f^[n] S) :=
    antitone_nat_of_succ_le (fun n => Set.Subset.trans (hsub n) Set.sdiff_subset)
  obtain ⟨a, ha⟩ : ∃ a : ℕ → ℕ, ∀ n, a n = sInf (f^[n] S) := ⟨_, fun n => rfl⟩
  obtain ⟨ρ, hρ⟩ : ∃ ρ : ℕ → Fin r, ∀ n, ρ n = g (f^[n] S) := ⟨_, fun n => rfl⟩
  have hamem : ∀ n, a n ∈ f^[n] S := by
    intro n
    rw [ha n]
    exact Nat.sInf_mem (hinf n).nonempty
  have hstep : ∀ n, ∀ b ∈ f^[n + 1] S, π {a n, b} = ρ n := by
    intro n b hb
    rw [Function.iterate_succ_apply'] at hb
    rw [ha n, hρ n]
    exact (hf _ (hinf n)).2.2 b hb
  have hpair : ∀ m k, m < k → π {a m, a k} = ρ m := fun m k hmk =>
    hstep m (a k) (hanti (show m + 1 ≤ k from hmk) (hamem k))
  have hlt : ∀ m k, m < k → a m < a k := by
    intro m k hmk
    have hk : a k ∈ f^[m + 1] S := hanti (show m + 1 ≤ k from hmk) (hamem k)
    have hk' := hsub m hk
    rw [← ha m] at hk'
    have hne : a k ≠ a m := by simpa using hk'.2
    have hle : a m ≤ a k := by
      rw [ha m]
      exact Nat.sInf_le (hanti (Nat.le_succ m) hk)
    exact lt_of_le_of_ne hle (Ne.symm hne)
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun n => hlt n (n + 1) (Nat.lt_succ_self n)
  -- The colours `ρ n` of the chosen points, restricted to an infinite set of indices.
  obtain ⟨c, hc⟩ := exists_infinite_fiber (Set.infinite_univ : (univ : Set ℕ).Infinite) ρ
  have hT : ∀ n ∈ univ ∩ ρ ⁻¹' {c}, ρ n = c := fun n hn => hn.2
  have hsubS : a '' (univ ∩ ρ ⁻¹' {c}) ⊆ S := by
    rintro _ ⟨n, _, rfl⟩
    exact hanti (Nat.zero_le n) (hamem n)
  have hinfH : (a '' (univ ∩ ρ ⁻¹' {c})).Infinite :=
    (Set.infinite_image_iff hmono.injective.injOn).mpr hc
  refine ⟨a '' (univ ∩ ρ ⁻¹' {c}), (mem_infSubsets_nat _ _).mpr ⟨hsubS, hinfH⟩, ?_⟩
  unfold IsMonochromatic
  refine ⟨c, fun x hx => ?_⟩
  obtain ⟨hxsub, hxcard⟩ := hx
  obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.mp hxcard
  obtain ⟨m, hm, rfl⟩ : u ∈ a '' (univ ∩ ρ ⁻¹' {c}) := hxsub (by simp)
  obtain ⟨n, hn, rfl⟩ : v ∈ a '' (univ ∩ ρ ⁻¹' {c}) := hxsub (by simp)
  rcases lt_trichotomy m n with h | h | h
  · rw [hpair m n h, hT m hm]
  · subst h
    exact absurd rfl huv
  · rw [Finset.pair_comm, hpair n m h, hT n hn]

end Halbeisen
