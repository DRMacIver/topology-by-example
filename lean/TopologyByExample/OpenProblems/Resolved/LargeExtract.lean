/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeMass
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Data.Nat.Pairing

/-!
# An extraction principle for operators on continuous functions

Let f₀, f₁, … be continuous functions on a compact space K with values in [0, 1] and with pairwise
disjoint supports, let T be a bounded operator and let Uₙ be nonempty open sets. For a set N of
indices consider the functions G which vanish off the closure of the union of the sets {fₙ ≠ 0} for
n ∈ N and satisfy |G| ≤ fₙ on {fₙ ≠ 0} for n ∈ N. There are an infinite set N and nonempty open sets
Vₙ ⊆ Uₙ such that |T G| ≤ ε on Vₙ whenever n ∈ N and G is such a function for N without n. This is a
version of Rosenthal's lemma.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K] {f : ℕ → C(K, ℝ)}

/-- The functions which are carried by the supports of the functions with index in a given set and
bounded by these functions there. -/
structure Below (f : ℕ → C(K, ℝ)) (N : Set ℕ) (G : C(K, ℝ)) : Prop where
  carried : ∀ x, G x ≠ 0 → x ∈ closure (⋃ n ∈ N, {x | f n x ≠ 0})
  bounded : ∀ n ∈ N, ∀ x, f n x ≠ 0 → |G x| ≤ f n x

theorem isOpen_ne_zero (h : C(K, ℝ)) : IsOpen {x | h x ≠ 0} :=
  isOpen_ne_fun h.continuous continuous_const

namespace Below

variable {N N' : Set ℕ} {G G' : C(K, ℝ)}

theorem eq_zero (hf : Disj f) (hG : Below f N G) {n : ℕ} (hn : n ∉ N) {x : K} (hx : f n x ≠ 0) :
    G x = 0 := by
  by_contra h
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hG.carried x h) _ (isOpen_ne_zero (f n)) hx
  simp only [mem_iUnion] at hy'
  obtain ⟨m, hm, hy'⟩ := hy'
  exact (hf n m (fun h => hn (h ▸ hm)) y).elim hy hy'

theorem mono (hf : Disj f) (h0 : ∀ n x, 0 ≤ f n x) (hG : Below f N G) (h : N ⊆ N') :
    Below f N' G := by
  refine ⟨fun x hx => closure_mono (biUnion_subset_biUnion_left h) (hG.carried x hx),
    fun n hn x hx => ?_⟩
  by_cases hnN : n ∈ N
  · exact hG.bounded n hnN x hx
  · rw [hG.eq_zero hf hnN hx, abs_zero]
    exact h0 n x

theorem neg (hG : Below f N G) : Below f N (-G) :=
  ⟨fun x hx => hG.carried x fun h => hx (by simp [h]), fun n hn x hx => by
    simpa using hG.bounded n hn x hx⟩

theorem add (hf : Disj f) (hG : Below f N G) (hG' : Below f N' G') (h : Disjoint N N') :
    Below f (N ∪ N') (G + G') := by
  refine ⟨fun x hx => ?_, fun n hn x hx => ?_⟩
  · by_cases hx' : G x = 0
    · refine closure_mono (biUnion_subset_biUnion_left subset_union_right)
        (hG'.carried x fun h => ?_)
      exact hx (by simp [hx', h])
    · exact closure_mono (biUnion_subset_biUnion_left subset_union_left) (hG.carried x hx')
  · rw [ContinuousMap.add_apply]
    rcases hn with hn | hn
    · rw [hG'.eq_zero hf (disjoint_left.mp h hn) hx, add_zero]
      exact hG.bounded n hn x hx
    · rw [hG.eq_zero hf (disjoint_right.mp h hn) hx, zero_add]
      exact hG'.bounded n hn x hx

theorem abs_le_one (h1 : ∀ n x, f n x ≤ 1) (hG : Below f N G) (x : K) : |G x| ≤ 1 := by
  by_cases hx : G x = 0
  · simp [hx]
  have hc : IsClosed {x | |G x| ≤ 1} := isClosed_le (by fun_prop) continuous_const
  refine closure_minimal ?_ hc (hG.carried x hx)
  simp only [iUnion_subset_iff]
  exact fun n hn y hy => (hG.bounded n hn y hy).trans (h1 n y)

end Below

variable [CompactSpace K]

omit [CompactSpace K] in
theorem isOpen_lt_abs (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (G : C(K, ℝ)) (ε : ℝ) :
    IsOpen {x | ε < |T G x|} := isOpen_lt continuous_const (by fun_prop)

omit [CompactSpace K] in
/-- The extraction principle, by induction on a bound for the operator. -/
theorem exists_extract_aux (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (hf : Disj f) (h0 : ∀ n x, 0 ≤ f n x)
    {ε : ℝ} (hε : 0 < ε) (k : ℕ) : ∀ (N : Set ℕ) (U : ℕ → Set K), N.Infinite →
      (∀ n ∈ N, IsOpen (U n) ∧ (U n).Nonempty) →
      (∀ n ∈ N, ∀ x ∈ U n, ∀ G, Below f N G → |T G x| ≤ k * ε) →
      ∃ N' ⊆ N, N'.Infinite ∧ ∃ V : ℕ → Set K, ∀ n ∈ N', IsOpen (V n) ∧ (V n).Nonempty ∧
        V n ⊆ U n ∧ ∀ x ∈ V n, ∀ G, Below f (N' \ {n}) G → |T G x| ≤ ε := by
  induction k with
  | zero =>
    intro N U hN hU hb
    refine ⟨N, subset_rfl, hN, U, fun n hn => ⟨(hU n hn).1, (hU n hn).2, subset_rfl,
      fun x hx G hG => (hb n hn x hx G (hG.mono hf h0 sdiff_subset)).trans ?_⟩⟩
    simpa using hε.le
  | succ k ih =>
    intro N U hN hU hb
    have := hN.to_subtype
    let e := Nat.Subtype.orderIsoOfNat N
    let P : ℕ → Set ℕ := fun j => range fun i => (e (Nat.pair j i)).val
    have hPN (j : ℕ) : P j ⊆ N := by
      rintro _ ⟨i, rfl⟩
      exact (e (Nat.pair j i)).property
    have hPi (j : ℕ) : (P j).Infinite := by
      refine infinite_range_of_injective fun i i' h => ?_
      have := e.injective (Subtype.ext h)
      exact (Nat.pair_eq_pair.mp this).2
    have hPd {j j' m : ℕ} (h : m ∈ P j) (h' : m ∈ P j') : j = j' := by
      obtain ⟨i, rfl⟩ := h
      obtain ⟨i', h⟩ := h'
      have := e.injective (Subtype.ext h)
      exact (Nat.pair_eq_pair.mp this).1.symm
    by_cases H : ∃ j, ∀ n ∈ P j, ∀ x ∈ U n, ∀ G, Below f (P j \ {n}) G → |T G x| ≤ ε
    · obtain ⟨j, hj⟩ := H
      exact ⟨P j, hPN j, hPi j, U, fun n hn => ⟨(hU n (hPN j hn)).1, (hU n (hPN j hn)).2,
        subset_rfl, hj n hn⟩⟩
    · push Not at H
      choose n hn x hx G hG hGx using H
      have hinj : Function.Injective n := fun j j' h => hPd (hn j) (h ▸ hn j')
      let V : ℕ → Set K := fun m => U m ∩ {x | ∀ j, n j = m → ε < |T (G j) x|}
      have hV (j : ℕ) : V (n j) = U (n j) ∩ {x | ε < |T (G j) x|} := by
        ext x
        refine and_congr_right fun _ => ⟨fun h => h j rfl, fun h i hi => ?_⟩
        rw [hinj hi]
        exact h
      have hN' : range n ⊆ N := by
        rintro _ ⟨j, rfl⟩
        exact hPN j (hn j)
      obtain ⟨N', h1, h2, W, hW⟩ := ih (range n) V (infinite_range_of_injective hinj) (by
          rintro _ ⟨j, rfl⟩
          rw [hV]
          exact ⟨(hU _ (hPN j (hn j))).1.inter (isOpen_lt_abs T (G j) ε),
            x j, hx j, hGx j⟩) (by
          rintro _ ⟨j, rfl⟩ y hy G' hG'
          rw [hV] at hy
          have hd : Disjoint (range n) (P j \ {n j}) := by
            rw [disjoint_left]
            rintro _ ⟨i, rfl⟩ ⟨hi, hi'⟩
            exact hi' (congrArg n (hPd (hn i) hi))
          have key {A B : C(K, ℝ)} (hA : Below f (range n) A) (hB : Below f (P j \ {n j}) B) :
              T A y + T B y ≤ (k + 1 : ℕ) * ε := by
            have h3 := (hA.add hf hB hd).mono hf h0
              (union_subset hN' (sdiff_subset.trans (hPN j)))
            have h4 := hb _ (hPN j (hn j)) y hy.1 _ h3
            rw [map_add] at h4
            exact (le_abs_self _).trans h4
          have h3 : ε < |T (G j) y| := hy.2
          have h5 := key hG' (hG j)
          have h6 := key hG'.neg (hG j)
          have h7 := key hG' (hG j).neg
          have h8 := key hG'.neg (hG j).neg
          simp only [map_neg, ContinuousMap.neg_apply] at h6 h7 h8
          push_cast at h5 h6 h7 h8
          rcases abs_cases (T G' y) with ⟨h9, -⟩ | ⟨h9, -⟩ <;>
          rcases abs_cases (T (G j) y) with ⟨h10, -⟩ | ⟨h10, -⟩ <;>
          rw [h9] <;> rw [h10] at h3 <;> linarith)
      refine ⟨N', h1.trans hN', h2, W, fun m hm => ?_⟩
      obtain ⟨h3, h4, h5, h6⟩ := hW m hm
      exact ⟨h3, h4, h5.trans inter_subset_left, h6⟩

/-- The extraction principle. -/
theorem exists_extract (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (hf : Disj f) (h0 : ∀ n x, 0 ≤ f n x)
    (h1 : ∀ n x, f n x ≤ 1) {ε : ℝ} (hε : 0 < ε) {N : Set ℕ} {U : ℕ → Set K} (hN : N.Infinite)
    (hU : ∀ n ∈ N, IsOpen (U n) ∧ (U n).Nonempty) :
    ∃ N' ⊆ N, N'.Infinite ∧ ∃ V : ℕ → Set K, ∀ n ∈ N', IsOpen (V n) ∧ (V n).Nonempty ∧
      V n ⊆ U n ∧ ∀ x ∈ V n, ∀ G, Below f (N' \ {n}) G → |T G x| ≤ ε := by
  obtain ⟨k, hk⟩ := exists_nat_ge (‖T‖ / ε)
  refine exists_extract_aux T hf h0 hε k N U hN hU fun n _ x _ G hG => ?_
  refine ((T G).norm_coe_le_norm x).trans ((T.le_opNorm G).trans ?_)
  have h2 : ‖G‖ ≤ 1 := (ContinuousMap.norm_le _ zero_le_one).mpr (hG.abs_le_one h1)
  have h3 := (div_le_iff₀ hε).mp hk
  exact (mul_le_of_le_one_right (norm_nonneg _) h2).trans h3

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
