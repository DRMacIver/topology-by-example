/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.2: Finite Ramsey theorem

Corollary 4.2 of the book, the finite form of Ramsey's theorem. For positive `r` and `n ≤ m`
there is a bound `N ≥ m` such that every `r`-colouring of the `n`-element subsets of `N` has an
`m`-element set `H ⊆ N` whose `n`-element subsets all receive one colour. The colourings are total
functions `Finset ℕ → Fin r`; only their values on `[N]^n` affect the statement, since the
homogeneity of `H` is checked on `[H]^n ⊆ [N]^n`. The statement is about finite homogeneous sets,
so no infiniteness is required of `H`. The case `n = 0` is covered by the convention that `[H]^0`
is `{∅}`, which is always monochromatic. No hypothesis is added beyond those of the book.

The proof is by induction on `n`, with the level-`n` statement `RamseyLevel` quantified over all
ground sets of a given size. Each step peels off the least vertex of a shrinking set and applies
the level below to the colouring it induces; a pigeonhole count over the colours then gives a
large monochromatic set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The level-`n` statement: for every `K` there is a bound `g` such that every `r`-colouring of the
`n`-element subsets of a set of size at least `g` has a `K`-element subset all of whose `n`-element
subsets get one colour. -/
private def RamseyLevel (r n : ℕ) : Prop :=
  ∀ K : ℕ, ∃ g : ℕ, ∀ T : Finset ℕ, g ≤ T.card → ∀ π : Finset ℕ → Fin r,
    ∃ H ⊆ T, H.card = K ∧ ∃ c : Fin r, ∀ x ⊆ H, x.card = n → π x = c

/-- Level zero: the only `0`-element subset is `∅`, so any colour works. -/
private lemma ramseyLevel_zero (r : ℕ) : RamseyLevel r 0 := by
  unfold RamseyLevel
  intro K
  refine ⟨K, fun T hT π => ?_⟩
  obtain ⟨H, hHT, hHcard⟩ := Finset.exists_subset_card_eq hT
  refine ⟨H, hHT, hHcard, π ∅, fun x _ hx0 => ?_⟩
  rw [Finset.card_eq_zero.mp hx0]

/-- Peeling chains: from level `n`, a large enough ground set contains `L` vertices `v₁ < ⋯` with
colours `c v` such that every `v` gets colour `c v` against all `n`-subsets of later chosen vertices. -/
private lemma chain_bound (r n : ℕ) (hr : 0 < r) (h : RamseyLevel r n) (L : ℕ) :
    ∃ B : ℕ, ∀ T : Finset ℕ, B ≤ T.card → ∀ π : Finset ℕ → Fin r,
      ∃ V ⊆ T, V.card = L ∧ ∃ c : ℕ → Fin r, ∀ v ∈ V, ∀ y ⊆ V, y.card = n →
        (∀ z ∈ y, v < z) → π (insert v y) = c v := by
  unfold RamseyLevel at h
  choose g hg using h
  induction L with
  | zero => exact ⟨0, fun T _ π => ⟨∅, Finset.empty_subset _, rfl, fun _ => ⟨0, hr⟩, by simp⟩⟩
  | succ L ih =>
    obtain ⟨B, hB⟩ := ih
    refine ⟨g B + 1, fun T hT π => ?_⟩
    have hne : T.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨v, hvT, hvmin⟩ : ∃ v ∈ T, ∀ w ∈ T, v ≤ w :=
      ⟨T.min' hne, T.min'_mem hne, fun w hw => T.min'_le w hw⟩
    have hT' : g B ≤ (T.erase v).card := by
      rw [Finset.card_erase_of_mem hvT]
      omega
    obtain ⟨H, hHT', hHcard, d, hd⟩ := hg B (T.erase v) hT' (fun y => π (insert v y))
    obtain ⟨V', hV'H, hV'card, c', hc'⟩ := hB H (by omega) π
    have hvH : v ∉ H := fun hh => (Finset.mem_erase.mp (hHT' hh)).1 rfl
    have hV'T : ∀ w ∈ V', w ∈ T.erase v := fun w hw => hHT' (hV'H hw)
    have hvV' : v ∉ V' := fun hh => hvH (hV'H hh)
    refine ⟨insert v V', ?_, ?_, fun w => if w = v then d else c' w, ?_⟩
    · intro w hw
      rcases Finset.mem_insert.mp hw with hwv | hwV'
      · rw [hwv]
        exact hvT
      · exact (Finset.mem_erase.mp (hV'T w hwV')).2
    · rw [Finset.card_insert_of_notMem hvV', hV'card]
    · intro w hw y hyV hyc hy
      rcases Finset.mem_insert.mp hw with hwv | hwV'
      · show π (insert w y) = if w = v then d else c' w
        rw [hwv]
        simp only [↓reduceIte]
        have hyV' : y ⊆ V' := by
          intro z hz
          rcases Finset.mem_insert.mp (hyV hz) with hzv | hzV'
          · have h1 := hy z hz
            omega
          · exact hzV'
        exact hd y (fun z hz => hV'H (hyV' hz)) hyc
      · show π (insert w y) = if w = v then d else c' w
        have hwv : w ≠ v := fun hh => hvV' (hh ▸ hwV')
        have hvw : v < w :=
          lt_of_le_of_ne (hvmin w (Finset.mem_of_mem_erase (hV'T w hwV'))) (Ne.symm hwv)
        have hyV' : y ⊆ V' := by
          intro z hz
          rcases Finset.mem_insert.mp (hyV hz) with hzv | hzV'
          · have h1 := hy z hz
            omega
          · exact hzV'
        simp only [hwv, ↓reduceIte]
        exact hc' w hwV' y hyV' hyc hy

/-- Level `n + 1` from level `n`: run the peeling chain of length `r K + 1`, then a pigeonhole gives
`K` chosen vertices of one colour, and any `n + 1` of them have that colour. -/
private lemma ramseyLevel_succ (r n : ℕ) (hr : 0 < r) (h : RamseyLevel r n) :
    RamseyLevel r (n + 1) := by
  unfold RamseyLevel
  intro K
  obtain ⟨B, hB⟩ := chain_bound r n hr h (r * K + 1)
  refine ⟨B, fun T hT π => ?_⟩
  obtain ⟨V, hVT, hVcard, c, hc⟩ := hB T hT π
  obtain ⟨d, -, hd⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (s := V) (t := (Finset.univ : Finset (Fin r))) (f := c) (n := K - 1)
    (fun a _ => Finset.mem_univ _) (by
      rw [Finset.card_univ, Fintype.card_fin, hVcard]
      exact Nat.lt_succ_of_le (Nat.mul_le_mul le_rfl (Nat.sub_le K 1)))
  obtain ⟨H, hHF, hHcard⟩ := Finset.exists_subset_card_eq
    (s := {x ∈ V | c x = d}) (n := K) (by omega)
  refine ⟨H, fun x hx => (Finset.mem_filter.mp (hHF hx)).1 |> hVT, hHcard, d, ?_⟩
  intro x hxH hxc
  have hxne : x.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨v, hvx, hvmin⟩ : ∃ v ∈ x, ∀ w ∈ x, v ≤ w :=
    ⟨x.min' hxne, x.min'_mem hxne, fun w hw => x.min'_le w hw⟩
  have hyc : (x.erase v).card = n := by
    rw [Finset.card_erase_of_mem hvx]
    omega
  have hxeq : insert v (x.erase v) = x := Finset.insert_erase hvx
  have hyV : x.erase v ⊆ V := fun z hz => (Finset.mem_filter.mp (hHF (hxH (Finset.mem_of_mem_erase hz)))).1
  have hgt : ∀ z ∈ x.erase v, v < z := fun z hz =>
    lt_of_le_of_ne (hvmin z (Finset.mem_of_mem_erase hz)) (Ne.symm (Finset.ne_of_mem_erase hz))
  have hvV : v ∈ V := (Finset.mem_filter.mp (hHF (hxH hvx))).1
  have hcv : c v = d := (Finset.mem_filter.mp (hHF (hxH hvx))).2
  rw [← hxeq, hc v hvV (x.erase v) hyV hyc hgt, hcv]

/-- Level `n` holds for every `n`. -/
private lemma ramseyLevel_all (r : ℕ) (hr : 0 < r) (n : ℕ) : RamseyLevel r n := by
  induction n with
  | zero => exact ramseyLevel_zero r
  | succ n ih => exact ramseyLevel_succ r n hr ih

/-- Halbeisen 4.2. For all `m, n, r` with `0 < r` and `n ≤ m`, there is `N ≥ m` such that every
`r`-colouring of the `n`-element subsets of `N` has an `m`-element set `H ⊆ N` whose `n`-element
subsets all have one colour. -/
theorem finite_ramsey_theorem (m n r : ℕ) (hr : 0 < r) (hnm : n ≤ m) :
    ∃ N : ℕ, m ≤ N ∧
      ∀ π : Finset ℕ → Fin r,
        ∃ H ∈ finSubsets (Set.Iio N) m, IsHomogeneous π n (H : Set ℕ) := by
  have _hnm_unused : n ≤ m := hnm
  have hlev := ramseyLevel_all r hr n
  unfold RamseyLevel at hlev
  obtain ⟨g, hg⟩ := hlev m
  refine ⟨g + m, by omega, fun π => ?_⟩
  obtain ⟨H, hHT, hHcard, c, hc⟩ :=
    hg (Finset.range (g + m)) (by rw [Finset.card_range]; omega) π
  refine ⟨H, ?_, ?_⟩
  · show (H : Set ℕ) ⊆ Set.Iio (g + m) ∧ H.card = m
    refine ⟨fun a ha => ?_, hHcard⟩
    exact Finset.mem_range.mp (hHT (Finset.mem_coe.mp ha))
  · unfold IsHomogeneous IsMonochromatic
    refine ⟨c, fun x hx => ?_⟩
    have hx' : (x : Set ℕ) ⊆ (H : Set ℕ) ∧ x.card = n := hx
    exact hc x (Finset.coe_subset.mp hx'.1) hx'.2

end Halbeisen
