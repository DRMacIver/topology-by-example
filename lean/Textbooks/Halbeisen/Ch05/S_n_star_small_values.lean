/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_small_values: small values of the counting function n-star

The item lists the first five values of the sequence `n*` (the number of repetition-free finite
sequences built from `n` distinct objects), namely `0* = 1`, `1* = 2`, `2* = 5`, `3* = 16` and
`4* = 65`, and then gives two decimal approximations, for `100*` and `256*`. The Lean glossary's
`nStar` is the count of repetition-free lists over `Fin n`, so each exact value is a statement
about `nStar` at a numeral.

Reading choice: the book's approximation sign is taken to mean that the value is correct to the
six significant figures printed, that is, the mantissa `2.53687` (resp. `2.33179`) is within
`5 * 10^-6` of the true mantissa. A stricter reading, that the printed digits are truncated, would
give a different statement and is not formalized here.

Proof method. The book leaves the small values to the reader. Here they are obtained from a
counting formula that is proved in this file: a repetition-free list of length `k` over `Fin n` is
the same thing as an injection `Fin k ↪ Fin n`, and there are `n.descFactorial k` of those, so
`n*` is the sum of `n.descFactorial k` over `k ≤ n`. That sum is a computation with natural
numbers at each numeral, and the exact values at `100` and `256` are checked by kernel evaluation
of the same sum; the approximations then follow from those exact values by rational arithmetic.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Finset

/-- The repetition-free lists over `Fin n`, indexed by the injections from an initial segment
`Fin k` of the naturals into `Fin n`, with `k ≤ n` recorded in the index. -/
private abbrev EmbSigma (n : ℕ) : Type := Σ k : Fin (n + 1), (Fin k.val ↪ Fin n)

/-- Map an index to the list of values of its injection. -/
private def embSigmaToList {n : ℕ} (x : EmbSigma n) : {l : List (Fin n) // l.Nodup} :=
  ⟨List.ofFn (fun i => x.2 i), List.nodup_ofFn.2 x.2.injective⟩

/-- The map `embSigmaToList` is a bijection, so the repetition-free lists are counted by the
indexed injections. -/
private theorem card_nodup_lists_eq_card_embSigma (n : ℕ) :
    Nat.card {l : List (Fin n) // l.Nodup} = Nat.card (EmbSigma n) := by
  refine (Nat.card_congr (Equiv.ofBijective embSigmaToList ⟨?_, ?_⟩)).symm
  · rintro ⟨k₁, e₁⟩ ⟨k₂, e₂⟩ h
    have hlen : (List.ofFn (fun i => e₁ i)).length = (List.ofFn (fun i => e₂ i)).length :=
      congrArg (fun l : {l : List (Fin n) // l.Nodup} => l.1.length) h
    have hk : k₁ = k₂ := Fin.ext (by simpa using hlen)
    subst hk
    have h1 : List.ofFn (fun i => e₁ i) = List.ofFn (fun i => e₂ i) := congrArg Subtype.val h
    have h2 : (fun i => e₁ i) = (fun i => e₂ i) := List.ofFn_injective h1
    have h3 : e₁ = e₂ := Function.Embedding.ext (fun i => congrFun h2 i)
    subst h3
    rfl
  · rintro ⟨l, hl⟩
    have hlen : l.length ≤ n := by
      have := hl.length_le_card
      simpa using this
    exact ⟨⟨⟨l.length, Nat.lt_succ_of_le hlen⟩, ⟨fun i => l.get i, List.nodup_iff_injective_get.1 hl⟩⟩,
      Subtype.ext (List.ofFn_get l)⟩

/-- The count `n*` is the sum of the falling factorials `n (n-1) ⋯ (n-k+1)` over `k ≤ n`. -/
private theorem nStar_eq_sum_descFactorial (n : ℕ) :
    nStar n = ∑ k ∈ range (n + 1), n.descFactorial k := by
  unfold nStar
  rw [card_nodup_lists_eq_card_embSigma, Nat.card_eq_fintype_card, Fintype.card_sigma]
  simp only [Fintype.card_embedding_eq, Fintype.card_fin]
  exact Fin.sum_univ_eq_sum_range (fun k => n.descFactorial k) (n + 1)

/-- Halbeisen 5.S.n_star_small_values. The value `0*` is `1`. -/
theorem nStar_value_zero : nStar 0 = 1 := by
  rw [nStar_eq_sum_descFactorial]
  simp

/-- Halbeisen 5.S.n_star_small_values. The value `1*` is `2`. -/
theorem nStar_value_one : nStar 1 = 2 := by
  rw [nStar_eq_sum_descFactorial]
  simp [Finset.sum_range_succ]

/-- Halbeisen 5.S.n_star_small_values. The value `2*` is `5`. -/
theorem nStar_value_two : nStar 2 = 5 := by
  rw [nStar_eq_sum_descFactorial]
  simp [Finset.sum_range_succ]

/-- Halbeisen 5.S.n_star_small_values. The value `3*` is `16`. -/
theorem nStar_value_three : nStar 3 = 16 := by
  rw [nStar_eq_sum_descFactorial]
  simp [Finset.sum_range_succ]

/-- Halbeisen 5.S.n_star_small_values. The value `4*` is `65`. -/
theorem nStar_value_four : nStar 4 = 65 := by
  rw [nStar_eq_sum_descFactorial]
  simp [Finset.sum_range_succ]

/-- The exact value of `100*`, obtained from the counting formula by kernel evaluation. -/
private theorem nStar_hundred_exact :
    nStar 100 = 253686955560127297415270748212280220445147578566298142232775185987449253908386446518940485425152049793267407732328003493609513499849694176709764490323163992001 := by
  rw [nStar_eq_sum_descFactorial]
  decide +kernel

/-- The exact value of `256*`, obtained from the counting formula by kernel evaluation. -/
private theorem nStar_two_hundred_fifty_six_exact :
    nStar 256 = 2331790470843612819133684096035810590071842238162401525283660965771173806393532385687179646070527149847551855026814388294772741114250710244653786339514841785720572738766330995066470237703023428384406209175792207133687889558267187072210499302586079355663394762174497419804665116156959081622683064949998614449453994728844661027173130511421741150635849676264679053333304179766766248993943738940638327188693712039744871163006032240468294857474844963839392731674554723521568228045464060405899532209024691848723457 := by
  rw [nStar_eq_sum_descFactorial]
  decide +kernel

/-- Halbeisen 5.S.n_star_small_values. The value `100*` is approximately `2.53687 * 10^158`,
correct to the six significant figures printed (reading choice, see the module docstring). -/
theorem nStar_value_hundred_approx :
    |((nStar 100 : ℝ) / (10 : ℝ) ^ 158) - 2.53687| ≤ 5 / (10 : ℝ) ^ 6 := by
  rw [nStar_hundred_exact, abs_le]
  constructor <;> norm_num

/-- Halbeisen 5.S.n_star_small_values. The value `256*` is approximately `2.33179 * 10^507`,
correct to the six significant figures printed (reading choice, see the module docstring). -/
theorem nStar_value_two_hundred_fifty_six_approx :
    |((nStar 256 : ℝ) / (10 : ℝ) ^ 507) - 2.33179| ≤ 5 / (10 : ℝ) ^ 6 := by
  rw [nStar_two_hundred_fifty_six_exact, abs_le, show (10 : ℝ) ^ 507 = (10 ^ 3) ^ 169 by rw [← pow_mul]]
  constructor <;> norm_num

end Halbeisen
