/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp1756.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Set.Card
import Mathlib.Logic.Encodable.Basic
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Topology.Baire.Lemmas

/-!
# TBE-OP-1685: ZFC disproof of `max{𝔟, 𝔰, cov(𝒩)} < ∆ < Σ < non(ℳ)`

We disprove `QagtPartQ3.BanakhProtasovStrictInequalitiesDeltaSigma` (Banakh–Protasov,
*Questions and Answers in General Topology* 40(2), Problem 2.3) by formalizing the ZFC inequality
`non(ℳ) ≤ ∆` of Brech, Brendle, and Telles (*The coarse weight of indiscrete coarse structures*,
Theorem 13).

The proof proceeds in three steps:
1. Eventually different reals: every family `F ⊆ ℕ → ℕ` of size `< non(ℳ)` admits `t : ℕ → ℕ`
   eventually different from every `f ∈ F`.
2. Slalom avoidance: for any `h : ℕ → ℕ` with `1 ≤ h n`, every family `Φ` of `h`-bounded
   slaloms on `ℕ` of size `< non(ℳ)` is eventually avoided by some `g : ℕ → ℕ`.
3. Combinatorial core: if an indiscrete finitary coarse structure `ℰ` on `ℕ` had a base `ℬ` of
   size `< non(ℳ)`, a function `g : ℕ → ℕ` avoiding the section-union slaloms of `ℬ` and
   `n ↦ {0, …, n}` would generate via iteration an infinite `ℰ`-discrete subset of `ℕ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1685

open Set Filter Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-! ### Basic cardinality bounds for `nonMeagre` -/

private lemma isNowhereDense_singleton_real (x : ℝ) : IsNowhereDense ({x} : Set ℝ) := by
  rw [isClosed_singleton.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro y hy
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior y hy
  have h1 : y + ε / 2 ∈ Metric.ball y ε := by
    rw [Metric.mem_ball, Real.dist_eq]
    have : y + ε / 2 - y = ε / 2 := by ring
    rw [this, abs_of_pos (half_pos hε)]
    linarith
  have h2 : y + ε / 2 = x := by simpa using interior_subset (hball h1)
  have h3 : y = x := by simpa using interior_subset hy
  linarith

private lemma isMeagre_of_countable_real {A : Set ℝ} (hA : A.Countable) : IsMeagre A := by
  have hsub : A ⊆ ⋃ x ∈ A, ({x} : Set ℝ) := fun x hx => mem_biUnion hx rfl
  exact IsMeagre.mono hsub
    (isMeagre_biUnion hA fun x _ => (isNowhereDense_singleton_real x).isMeagre)

private lemma not_isMeagre_univ_real : ¬ IsMeagre (univ : Set ℝ) := by
  intro hm
  have h0 : (∅ : Set ℝ) ∈ residual ℝ := by simpa [IsMeagre] using hm
  obtain ⟨x, hx⟩ := (dense_of_mem_residual h0).nonempty
  exact hx

private lemma aleph0_le_nonMeagre : ℵ₀ ≤ nonMeagre := by
  unfold nonMeagre
  refine le_csInf ⟨#(univ : Set ℝ), univ, not_isMeagre_univ_real, rfl⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  by_contra hlt
  push Not at hlt
  exact hA (isMeagre_of_countable_real (Cardinal.mk_le_aleph0_iff.mp (le_of_lt hlt)))

private lemma add_one_lt_nonMeagre {κ : Cardinal.{0}} (hκ : κ < nonMeagre) :
    κ + 1 < nonMeagre := by
  rcases lt_or_ge κ ℵ₀ with h | h
  · exact lt_of_lt_of_le (Cardinal.add_lt_aleph0 h Cardinal.one_lt_aleph0) aleph0_le_nonMeagre
  · rwa [Cardinal.add_one_eq h]

/-! ### Interval index for a strictly increasing sequence starting at `0` -/

private lemma exists_lt_succ {s : ℕ → ℕ} (hs : StrictMono s) (n : ℕ) : ∃ j, n < s (j + 1) :=
  ⟨n, lt_of_lt_of_le (Nat.lt_succ_self n) (hs.id_le (n + 1))⟩

private noncomputable def blockIdx {s : ℕ → ℕ} (hs : StrictMono s) (n : ℕ) : ℕ :=
  Nat.find (exists_lt_succ hs n)

private lemma blockIdx_spec {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) (n : ℕ) :
    s (blockIdx hs n) ≤ n ∧ n < s (blockIdx hs n + 1) := by
  refine ⟨?_, Nat.find_spec (exists_lt_succ hs n)⟩
  rcases Nat.eq_zero_or_pos (blockIdx hs n) with h | h
  · rw [h, hs0]; exact Nat.zero_le _
  · have hmin := Nat.find_min (exists_lt_succ hs n)
      (show blockIdx hs n - 1 < blockIdx hs n by omega)
    rw [Nat.sub_add_cancel h] at hmin
    omega

private lemma blockIdx_eq {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) {n j : ℕ}
    (h₁ : s j ≤ n) (h₂ : n < s (j + 1)) : blockIdx hs n = j := by
  obtain ⟨h₃, h₄⟩ := blockIdx_spec hs hs0 n
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := hs.monotone (show blockIdx hs n + 1 ≤ j by omega); omega
  · have := hs.monotone (show j + 1 ≤ blockIdx hs n by omega); omega

private lemma blockIdx_mono {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) :
    Monotone (blockIdx hs) := by
  intro a b hab
  obtain ⟨ha, _⟩ := blockIdx_spec hs hs0 a
  obtain ⟨_, hb⟩ := blockIdx_spec hs hs0 b
  have hlt : s (blockIdx hs a) < s (blockIdx hs b + 1) := lt_of_le_of_lt (le_trans ha hab) hb
  have := hs.lt_iff_lt.mp hlt
  omega

/-! ### Step 1: Eventually different reals from cardinality `< non(ℳ)` -/

/-- Cumulative maximum of `f` up to `n`. -/
private def fHat (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  (Finset.range (n + 1)).sup f

private lemma le_fHat (f : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) : f m ≤ fHat f n :=
  Finset.le_sup (f := f) (Finset.mem_range.mpr (by omega))

/-- Interval partition endpoints associated to `f : ℕ → ℕ`. -/
private def theta (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => max (theta f k) (fHat f (theta f k)) + 1

private lemma theta_zero (f : ℕ → ℕ) : theta f 0 = 0 := rfl

private lemma strictMono_theta (f : ℕ → ℕ) : StrictMono (theta f) :=
  strictMono_nat_of_lt_succ fun k => by
    simp only [theta]
    omega

private lemma fHat_lt_theta_succ (f : ℕ → ℕ) (k : ℕ) :
    fHat f (theta f k) < theta f (k + 1) := by
  simp only [theta]
  omega

/-- If no function in `ℕ → ℕ` is eventually different from `F`, then for every interval partition
`s` there is `f' ∈ F` whose `theta`-intervals contain infinitely many `s`-intervals. -/
private lemma exists_covering_theta {F : Set (ℕ → ℕ)}
    (hcov : ∀ t : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | t n = f n}.Infinite)
    {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) :
    ∃ f' ∈ F, ∀ N : ℕ, ∃ k ≥ N, ∃ r : ℕ,
      theta f' k ≤ s r ∧ s (r + 1) ≤ theta f' (k + 1) := by
  let H : ℕ → ℕ := fun n => s (blockIdx hs n + 2)
  have hH_mono : Monotone H := fun a b hab =>
    hs.monotone (Nat.add_le_add_right (blockIdx_mono hs hs0 hab) 2)
  obtain ⟨f', hf'F, hinf⟩ := hcov (fun n => H (H n))
  refine ⟨f', hf'F, fun N => ?_⟩
  obtain ⟨n, hn, hge⟩ := hinf.exists_gt (theta f' N)
  have hfn : H (H n) = f' n := hn
  set k := blockIdx (strictMono_theta f') n with hk_def
  obtain ⟨hk₁, hk₂⟩ := blockIdx_spec (strictMono_theta f') (theta_zero f') n
  rw [← hk_def] at hk₁ hk₂
  have hNk : N ≤ k := by
    have : theta f' N < theta f' (k + 1) := lt_trans hge hk₂
    have := (strictMono_theta f').lt_iff_lt.mp this
    omega
  by_cases hcmp : H n ≤ theta f' (k + 1)
  · refine ⟨k, hNk, blockIdx hs n + 1, ?_, hcmp⟩
    have hn_lt := (blockIdx_spec hs hs0 n).2
    omega
  · push Not at hcmp
    let p := theta f' (k + 1)
    have hnp : n ≤ p := le_of_lt hk₂
    have hHp : H p < theta f' (k + 2) := by
      calc H p ≤ H (H n) := hH_mono (le_of_lt hcmp)
        _ = f' n := hfn
        _ ≤ fHat f' p := le_fHat f' hnp
        _ < theta f' (k + 2) := fHat_lt_theta_succ f' (k + 1)
    refine ⟨k + 1, by omega, blockIdx hs p + 1, ?_, le_of_lt hHp⟩
    have hp_lt := (blockIdx_spec hs hs0 p).2
    omega

/-- At stage `n`, decode `f n` as a list of `(intervalIndex, word)` pairs and pick the first
entry whose interval index has not yet been used. -/
private def pickFrom (f : ℕ → ℕ) (U : Finset ℕ) (n : ℕ) : Option (ℕ × List Bool) :=
  match Encodable.decode (α := List (ℕ × List Bool)) (f n) with
  | none => none
  | some L => L.find? (fun p => decide (p.1 ∉ U))

/-- Set of `theta`-interval indices already claimed before stage `n`. -/
private def used (f : ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 =>
    match pickFrom f (used f n) n with
    | none => used f n
    | some p => insert p.1 (used f n)

/-- The `(intervalIndex, word)` pair chosen at stage `n`, if any. -/
private def choice (f : ℕ → ℕ) (n : ℕ) : Option (ℕ × List Bool) :=
  pickFrom f (used f n) n

private lemma card_used_le (f : ℕ → ℕ) (n : ℕ) : (used f n).card ≤ n := by
  induction n with
  | zero => simp [used]
  | succ n ih =>
    simp only [used]
    cases hpick : pickFrom f (used f n) n with
    | none => simpa [hpick] using Nat.le_succ_of_le ih
    | some p =>
      exact le_trans (Finset.card_insert_le _ _) (by omega)

private lemma used_subset_succ (f : ℕ → ℕ) (n : ℕ) : used f n ⊆ used f (n + 1) := by
  simp only [used]
  cases hpick : pickFrom f (used f n) n with
  | none => exact Subset.rfl
  | some p => exact Finset.subset_insert _ _

private lemma used_mono (f : ℕ → ℕ) : Monotone (used f) :=
  monotone_nat_of_le_succ (used_subset_succ f)

private lemma choice_notMem_used {f : ℕ → ℕ} {n : ℕ} {p : ℕ × List Bool}
    (h : choice f n = some p) : p.1 ∉ used f n := by
  simp only [choice, pickFrom] at h
  cases hd : Encodable.decode (α := List (ℕ × List Bool)) (f n) with
  | none => simp [hd] at h
  | some L =>
    simp only [hd] at h
    have hsat := List.find?_some h
    simpa using hsat

private lemma choice_mem_used_succ {f : ℕ → ℕ} {n : ℕ} {p : ℕ × List Bool}
    (h : choice f n = some p) : p.1 ∈ used f (n + 1) := by
  simp only [used]
  change (match choice f n with | none => used f n | some q => insert q.1 (used f n)) |> (p.1 ∈ ·)
  rw [h]
  exact Finset.mem_insert_self _ _

private lemma choice_fst_inj {f : ℕ → ℕ} {n₁ n₂ : ℕ} {p₁ p₂ : ℕ × List Bool}
    (h₁ : choice f n₁ = some p₁) (h₂ : choice f n₂ = some p₂) (heq : p₁.1 = p₂.1) :
    n₁ = n₂ := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hmem : p₁.1 ∈ used f n₂ := used_mono f (by omega) (choice_mem_used_succ h₁)
    rw [heq] at hmem
    exact choice_notMem_used h₂ hmem
  · have hmem : p₂.1 ∈ used f n₁ := used_mono f (by omega) (choice_mem_used_succ h₂)
    rw [← heq] at hmem
    exact choice_notMem_used h₁ hmem

/-- The Cantor-space sequence `y_{f, f'}` assembled from the non-overlapping choices of `f`
placed on the `theta f'` intervals. -/
private noncomputable def ySeq (f f' : ℕ → ℕ) (i : ℕ) : Bool :=
  open Classical in
  let k := blockIdx (strictMono_theta f') i
  if h : ∃ n w, choice f n = some (k, w) then
    ((Classical.choose (Classical.choose_spec h))[i - theta f' k]?).getD false
  else false

private lemma ySeq_eq_of_choice (f f' : ℕ → ℕ) {n k : ℕ} {w : List Bool}
    (hc : choice f n = some (k, w)) {i : ℕ}
    (hi₁ : theta f' k ≤ i) (hi₂ : i < theta f' (k + 1)) :
    ySeq f f' i = (w[i - theta f' k]?).getD false := by
  have hk : blockIdx (strictMono_theta f') i = k :=
    blockIdx_eq (strictMono_theta f') (theta_zero f') hi₁ hi₂
  have hex : ∃ n' w', choice f n' = some (k, w') := ⟨n, w, hc⟩
  simp only [ySeq, hk, hex, ↓reduceDIte]
  have hspec := Classical.choose_spec (Classical.choose_spec hex)
  have hn : Classical.choose hex = n := choice_fst_inj hspec hc rfl
  have hopt : some (k, Classical.choose (Classical.choose_spec hex)) = some (k, w) := by
    rw [← hspec, hn, hc]
  have hw : Classical.choose (Classical.choose_spec hex) = w :=
    (Prod.mk.inj (Option.some.inj hopt)).2
  rw [hw]

/-- Dual of Blass Theorem 5.9 (eventually different reals): any family `F ⊆ ℕ → ℕ` of
cardinality strictly below `non(ℳ)` admits a function eventually different from every member. -/
private lemma exists_eventually_ne_of_mk_lt_nonMeagre {F : Set (ℕ → ℕ)} (hF : #F < nonMeagre) :
    ∃ t : ℕ → ℕ, ∀ f ∈ F, ∀ᶠ n in atTop, t n ≠ f n := by
  by_contra hno
  push Not at hno
  have hcov : ∀ t : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | t n = f n}.Infinite := by
    intro t
    obtain ⟨f, hf, hfreq⟩ := hno t
    refine ⟨f, hf, ?_⟩
    rw [Set.infinite_iff_exists_gt]
    intro N
    obtain ⟨n, hn, hnt⟩ := Filter.frequently_atTop.mp hfreq (N + 1)
    exact ⟨n, hnt, by omega⟩
  have hF_inf : F.Infinite := by
    intro hfin
    let t : ℕ → ℕ := fun n => 1 + hfin.toFinset.sup (fun f => f n)
    obtain ⟨f, hf, hinf⟩ := hcov t
    obtain ⟨n, hn⟩ := hinf.nonempty
    have hle : f n ≤ hfin.toFinset.sup (fun g => g n) :=
      Finset.le_sup (f := fun g : ℕ → ℕ => g n) (hfin.mem_toFinset.mpr hf)
    have : t n = f n := hn
    dsimp only [t] at this
    omega
  have haleph : ℵ₀ ≤ #F := Cardinal.infinite_iff.mp hF_inf.to_subtype
  let Y : Set (ℕ → Bool) := range (fun p : F × F => ySeq p.1.val p.2.val)
  have hY_not_meagre : ¬ IsMeagre Y := by
    intro hYm
    obtain ⟨s, hs, hs0, q, hYB⟩ := exists_B_of_isMeagre hYm
    obtain ⟨f', hf'F, hcover⟩ := exists_covering_theta hcov hs hs0
    -- Build a strictly increasing sequence `K` of `theta f'`-interval indices covering `s`-blocks.
    choose nextK hnextK_ge hnextK_r using hcover
    let K : ℕ → ℕ := fun m => Nat.rec (nextK 0) (fun _ prev => nextK (prev + 1)) m
    have hK_mono : StrictMono K := strictMono_nat_of_lt_succ fun m => by
      change K m < nextK (K m + 1)
      have := hnextK_ge (K m + 1)
      omega
    have hK_cover : ∀ m, ∃ r, theta f' (K m) ≤ s r ∧ s (r + 1) ≤ theta f' (K m + 1) := by
      intro m
      cases m with
      | zero => exact hnextK_r 0
      | succ m => exact hnextK_r (K m + 1)
    let wordQ : ℕ → List Bool := fun k =>
      List.ofFn (fun a : Fin (theta f' (k + 1) - theta f' k) => q (theta f' k + a.val))
    let L : ℕ → List (ℕ × List Bool) := fun n =>
      List.ofFn (fun j : Fin (n + 1) => (K j.val, wordQ (K j.val)))
    let t : ℕ → ℕ := fun n => Encodable.encode (L n)
    obtain ⟨f, hfF, hinf⟩ := hcov t
    have hyY : ySeq f f' ∈ Y := ⟨⟨⟨f, hfF⟩, ⟨f', hf'F⟩⟩, rfl⟩
    obtain ⟨R, hR⟩ := eventually_atTop.mp (hYB hyY)
    -- At every stage `n` with `t n = f n`, `choice f n` picks some `(K j, wordQ (K j))`.
    have hstage : ∀ n, t n = f n →
        ∃ k w, choice f n = some (k, w) ∧
          ∃ r, theta f' k ≤ s r ∧ s (r + 1) ≤ theta f' (k + 1) ∧
            ∀ i, s r ≤ i → i < s (r + 1) → ySeq f f' i = q i := by
      intro n hn
      have hcard_lt : (used f n).card < ((Finset.univ : Finset (Fin (n + 1))).image
          (fun j : Fin (n + 1) => K j.val)).card := by
        rw [Finset.card_image_of_injective _ (fun a b hab => Fin.ext (hK_mono.injective hab)),
          Finset.card_univ, Fintype.card_fin]
        have := card_used_le f n
        omega
      obtain ⟨k₀, hk₀_mem, hk₀_not⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard_lt
      obtain ⟨j₀, -, rfl⟩ := Finset.mem_image.mp hk₀_mem
      have hex_mem : ∃ p ∈ L n, decide (p.1 ∉ used f n) = true := by
        refine ⟨(K j₀.val, wordQ (K j₀.val)), ?_, by simpa using hk₀_not⟩
        simp only [L, List.mem_ofFn]
        exact ⟨j₀, rfl⟩
      have hne_none : (L n).find? (fun p => decide (p.1 ∉ used f n)) ≠ none := by
        rw [ne_eq, List.find?_eq_none]
        push Not
        obtain ⟨p, hpL, hpsat⟩ := hex_mem
        exact ⟨p, hpL, by simp [hpsat]⟩
      obtain ⟨⟨k, w⟩, hfind⟩ := Option.ne_none_iff_exists'.mp hne_none
      have hch : choice f n = some (k, w) := by
        simp only [choice, pickFrom, ← hn, t, Encodable.encodek]
        exact hfind
      have hmemL : (k, w) ∈ L n := List.mem_of_find?_eq_some hfind
      simp only [L, List.mem_ofFn] at hmemL
      obtain ⟨j, hj⟩ := hmemL
      have hk_eq : K j.val = k := (Prod.mk.inj hj).1
      have hw_eq : wordQ (K j.val) = w := (Prod.mk.inj hj).2
      obtain ⟨r, hr₁, hr₂⟩ := hK_cover j.val
      rw [hk_eq] at hr₁ hr₂ hw_eq
      refine ⟨k, w, hch, r, hr₁, hr₂, fun i hi₁ hi₂ => ?_⟩
      have hi_lo : theta f' k ≤ i := le_trans hr₁ hi₁
      have hi_hi : i < theta f' (k + 1) := lt_of_lt_of_le hi₂ hr₂
      rw [ySeq_eq_of_choice f f' hch hi_lo hi_hi, ← hw_eq]
      have hsub : i - theta f' k < (wordQ k).length := by
        simp only [wordQ, List.length_ofFn]
        omega
      rw [List.getElem?_eq_getElem hsub]
      simp only [Option.getD_some, wordQ, List.getElem_ofFn]
      congr 1
      omega
    -- Map each `n` with `t n = f n` to the corresponding `r < R`; this map is injective.
    have hmap : ∀ n ∈ {n : ℕ | t n = f n},
        ∃ r < R, ∃ k w, choice f n = some (k, w) ∧
          theta f' k ≤ s r ∧ s (r + 1) ≤ theta f' (k + 1) := by
      intro n hn
      obtain ⟨k, w, hch, r, hr₁, hr₂, hag⟩ := hstage n hn
      refine ⟨r, ?_, k, w, hch, hr₁, hr₂⟩
      by_contra hge
      push Not at hge
      obtain ⟨i, hi₁, hi₂, hne⟩ := hR r hge
      exact hne (hag i hi₁ hi₂)
    choose rOf hrOf_lt kOf wOf hchOf hrOf_lo hrOf_hi using hmap
    let g : {n : ℕ | t n = f n} → ℕ := fun x => rOf x.val x.property
    have hg_inj : Function.Injective g := by
      rintro ⟨nx, hx⟩ ⟨ny, hy⟩ hxy
      have hsr_lt : s (rOf nx hx) < s (rOf nx hx + 1) := hs (Nat.lt_succ_self _)
      have hx_in₁ : theta f' (kOf nx hx) ≤ s (rOf nx hx) := hrOf_lo nx hx
      have hx_in₂ : s (rOf nx hx) < theta f' (kOf nx hx + 1) :=
        lt_of_lt_of_le hsr_lt (hrOf_hi nx hx)
      have hy_in₁ : theta f' (kOf ny hy) ≤ s (rOf nx hx) := by
        simpa [g, hxy] using hrOf_lo ny hy
      have hy_in₂ : s (rOf nx hx) < theta f' (kOf ny hy + 1) := by
        have h' : s (rOf ny hy) < theta f' (kOf ny hy + 1) :=
          lt_of_lt_of_le (hs (Nat.lt_succ_self _)) (hrOf_hi ny hy)
        simpa [g, hxy] using h'
      have hk_eq : kOf nx hx = kOf ny hy := by
        have h1 := blockIdx_eq (strictMono_theta f') (theta_zero f') hx_in₁ hx_in₂
        have h2 := blockIdx_eq (strictMono_theta f') (theta_zero f') hy_in₁ hy_in₂
        exact h1.symm.trans h2
      exact Subtype.ext (choice_fst_inj (hchOf nx hx) (hchOf ny hy) hk_eq)
    have : Infinite {n : ℕ | t n = f n} := hinf.to_subtype
    have hrange_inf : (range g).Infinite := Set.infinite_range_of_injective hg_inj
    have hrange_fin : (range g).Finite := (Set.finite_lt_nat R).subset <| by
      rintro _ ⟨⟨nx, hx⟩, rfl⟩
      exact hrOf_lt nx hx
    exact hrange_inf hrange_fin
  -- Transfer non-meagreness from `Y ⊆ ℕ → Bool` to `val '' Y ⊆ ℝ`.
  let Z : Set ℝ := val '' Y
  have hZ_not_meagre : ¬ IsMeagre Z := by
    intro hZm
    have hpre : IsMeagre (val ⁻¹' Z) := isMeagre_preimage_val hZm
    exact hY_not_meagre (hpre.mono (subset_preimage_image val Y))
  have hZ_le_F : #Z ≤ #F := by
    calc #Z ≤ #Y := Cardinal.mk_image_le
      _ ≤ #(F × F) := Cardinal.mk_range_le
      _ = #F * #F := by simp
      _ = #F := Cardinal.mul_eq_self haleph
  have hnon_le_Z : nonMeagre ≤ #Z :=
    csInf_le (OrderBot.bddBelow _) ⟨Z, hZ_not_meagre, rfl⟩
  exact not_lt_of_ge (le_trans hnon_le_Z hZ_le_F) hF

/-! ### Step 2: Slalom avoidance from eventually different reals -/

private def blockStart (h : ℕ → ℕ) (n : ℕ) : ℕ :=
  (Finset.range n).sum h

private lemma blockStart_zero (h : ℕ → ℕ) : blockStart h 0 = 0 := by
  simp [blockStart]

private lemma blockStart_succ (h : ℕ → ℕ) (n : ℕ) :
    blockStart h (n + 1) = blockStart h n + h n := by
  simp [blockStart, Finset.sum_range_succ]

private lemma strictMono_blockStart {h : ℕ → ℕ} (hh : ∀ n, 1 ≤ h n) :
    StrictMono (blockStart h) :=
  strictMono_nat_of_lt_succ fun n => by
    rw [blockStart_succ]
    have := hh n
    omega

/-- Convert an `h`-bounded slalom `φ : ℕ → Finset ℕ` into a function `ℕ → ℕ` by diagonalizing
across the `j`-th coordinate of the `j`-th element of `φ n` on the `n`-th block. -/
private noncomputable def slalomToFn {h : ℕ → ℕ} (hh : ∀ n, 1 ≤ h n)
    (φ : ℕ → Finset ℕ) (m : ℕ) : ℕ :=
  let hs := strictMono_blockStart hh
  let n := blockIdx hs m
  let j := m - blockStart h n
  let L := (φ n).sort (· ≤ ·)
  match L[j]? with
  | none => 0
  | some code =>
    match Encodable.decode (α := List ℕ) code with
    | none => 0
    | some w => (w[j]?).getD 0

/-- Any family of `h`-bounded slaloms of cardinality `< non(ℳ)` is eventually avoided by some
`g : ℕ → ℕ`. -/
private lemma exists_avoid_slaloms {h : ℕ → ℕ} (hh : ∀ n, 1 ≤ h n)
    {Φ : Set (ℕ → Finset ℕ)} (hΦ_card : ∀ φ ∈ Φ, ∀ n, (φ n).card ≤ h n)
    (hΦ_mk : #Φ < nonMeagre) :
    ∃ g : ℕ → ℕ, ∀ φ ∈ Φ, ∀ᶠ n in atTop, g n ∉ φ n := by
  let F : Set (ℕ → ℕ) := (slalomToFn hh) '' Φ
  have hF_mk : #F < nonMeagre := lt_of_le_of_lt Cardinal.mk_image_le hΦ_mk
  obtain ⟨t, ht⟩ := exists_eventually_ne_of_mk_lt_nonMeagre hF_mk
  let g : ℕ → ℕ := fun n =>
    Encodable.encode (List.ofFn (fun j : Fin (h n) => t (blockStart h n + j.val)))
  refine ⟨g, fun φ hφ => ?_⟩
  obtain ⟨M, hM⟩ := eventually_atTop.mp (ht (slalomToFn hh φ) ⟨φ, hφ, rfl⟩)
  refine eventually_atTop.mpr ⟨M, fun n hn hmem => ?_⟩
  let L := (φ n).sort (· ≤ ·)
  have hmemL : g n ∈ L := (Finset.mem_sort (· ≤ ·)).mpr hmem
  obtain ⟨j, hjL, hj_eq⟩ := List.mem_iff_getElem.mp hmemL
  have hL_len : L.length = (φ n).card := Finset.length_sort (· ≤ ·)
  have hj_lt : j < h n := lt_of_lt_of_le (hL_len ▸ hjL) (hΦ_card φ hφ n)
  let m := blockStart h n + j
  have hs := strictMono_blockStart hh
  have hm_ge : M ≤ m := le_trans hn (le_trans (hs.id_le n) (Nat.le_add_right _ _))
  have hm_idx : blockIdx hs m = n := by
    refine blockIdx_eq hs (blockStart_zero h) (Nat.le_add_right _ _) ?_
    rw [blockStart_succ]
    omega
  have hm_sub : m - blockStart h n = j := Nat.add_sub_cancel_left _ _
  have heq : slalomToFn hh φ m = t m := by
    simp only [slalomToFn, hm_idx, hm_sub]
    change (match L[j]? with
      | none => 0
      | some code => match Encodable.decode (α := List ℕ) code with
        | none => 0
        | some w => (w[j]?).getD 0) = t m
    rw [List.getElem?_eq_getElem hjL, hj_eq]
    simp only [g, Encodable.encodek]
    have hj_len : j < (List.ofFn (fun j' : Fin (h n) => t (blockStart h n + j'.val))).length := by
      simpa using hj_lt
    rw [List.getElem?_eq_getElem hj_len]
    simp only [Option.getD_some, List.getElem_ofFn]
    rfl
  exact hM m hm_ge heq.symm

/-! ### Step 3: Combinatorial core and disproof of TBE-OP-1685 -/

/-- No indiscrete finitary coarse structure on `ℕ` has a base of cardinality `< non(ℳ)`. -/
private lemma nonMeagre_le_base_mk {ℰ ℬ : Set (Set (ℕ × ℕ))}
    (hFin : IsFinitaryCoarseNat ℰ) (hInd : IsIndiscreteCoarseNat ℰ)
    (hℬ_sub : ℬ ⊆ ℰ) (hBase : ∀ E ∈ ℰ, ∃ B ∈ ℬ, E ⊆ B) :
    nonMeagre ≤ #ℬ := by
  by_contra hlt
  push Not at hlt
  -- Extract uniform section bounds for each entourage `B ∈ ℬ`.
  have hBfin : ∀ B : ℬ, IsFinitaryEntourage B.val := fun B => hFin.2 B.val (hℬ_sub B.property)
  choose bound hbound using hBfin
  let rowFin : ∀ (B : ℬ) (k : ℕ), Finset ℕ := fun B k => (hbound B k).1.toFinset
  let colFin : ∀ (B : ℬ) (k : ℕ), Finset ℕ := fun B k => (hbound B k).2.2.1.toFinset
  have hrow_card : ∀ (B : ℬ) (k : ℕ), (rowFin B k).card ≤ bound B := fun B k => by
    have hnc := (hbound B k).2.1
    rw [Set.ncard_eq_toFinset_card _ (hbound B k).1] at hnc
    exact hnc
  have hcol_card : ∀ (B : ℬ) (k : ℕ), (colFin B k).card ≤ bound B := fun B k => by
    have hnc := (hbound B k).2.2.2
    rw [Set.ncard_eq_toFinset_card _ (hbound B k).2.2.1] at hnc
    exact hnc
  let h : ℕ → ℕ := fun n => (n + 1) ^ 2
  have hh : ∀ n, 1 ≤ h n := fun n => Nat.one_le_pow 2 (n + 1) (Nat.succ_pos n)
  let slalom : ℬ → ℕ → Finset ℕ := fun B n =>
    if 2 * bound B ≤ n then
      (Finset.range (n + 1)).biUnion (fun k => rowFin B k ∪ colFin B k)
    else ∅
  have hslalom_card : ∀ (B : ℬ) (n : ℕ), (slalom B n).card ≤ h n := by
    intro B n
    dsimp only [slalom, h]
    split_ifs with hcond
    · calc ((Finset.range (n + 1)).biUnion (fun k => rowFin B k ∪ colFin B k)).card
          ≤ ∑ k ∈ Finset.range (n + 1), (rowFin B k ∪ colFin B k).card := Finset.card_biUnion_le
        _ ≤ ∑ k ∈ Finset.range (n + 1), ((rowFin B k).card + (colFin B k).card) :=
            Finset.sum_le_sum fun k _ => Finset.card_union_le _ _
        _ ≤ ∑ _k ∈ Finset.range (n + 1), (2 * bound B) :=
            Finset.sum_le_sum fun k _ => by
              have := hrow_card B k
              have := hcol_card B k
              omega
        _ = (n + 1) * (2 * bound B) := by simp
        _ ≤ (n + 1) ^ 2 := by nlinarith
    · simp
  let ψ : ℕ → Finset ℕ := fun n => Finset.range (n + 1)
  have hψ_card : ∀ n, (ψ n).card ≤ h n := fun n => by
    simp only [ψ, h, Finset.card_range]
    nlinarith
  let Φ : Set (ℕ → Finset ℕ) := insert ψ (range slalom)
  have hΦ_card : ∀ φ ∈ Φ, ∀ n, (φ n).card ≤ h n := by
    rintro φ (rfl | ⟨B, rfl⟩) n
    · exact hψ_card n
    · exact hslalom_card B n
  have hΦ_mk : #Φ < nonMeagre := by
    have hle : #Φ ≤ #ℬ + 1 := by
      calc #Φ ≤ #(range slalom) + 1 := Cardinal.mk_insert_le
        _ ≤ #ℬ + 1 := add_le_add Cardinal.mk_range_le le_rfl
    exact lt_of_le_of_lt hle (add_one_lt_nonMeagre hlt)
  obtain ⟨g, hg⟩ := exists_avoid_slaloms hh hΦ_card hΦ_mk
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp (hg ψ (mem_insert _ _))
  -- Iterate `g` from `n₀` to form a strictly increasing sequence `a`.
  let a : ℕ → ℕ := fun k => Nat.rec n₀ (fun _ prev => g prev) k
  have ha_ge : ∀ k, n₀ ≤ a k := by
    intro k
    induction k with
    | zero => exact le_rfl
    | succ k ih =>
      have hgt : a k < g (a k) := by
        have hnot := hn₀ (a k) ih
        simp only [ψ, Finset.mem_range, not_lt] at hnot
        omega
      exact le_trans ih (le_of_lt hgt)
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun k => by
    change a k < g (a k)
    have hnot := hn₀ (a k) (ha_ge k)
    simp only [ψ, Finset.mem_range, not_lt] at hnot
    omega
  have hA_inf : (range a).Infinite := Set.infinite_range_of_injective ha_mono.injective
  obtain ⟨E, hE, hnotDisc⟩ := hInd (range a) hA_inf
  obtain ⟨B, hB, hEB⟩ := hBase E hE
  let B' : ℬ := ⟨B, hB⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (slalom B') (mem_insert_of_mem _ ⟨B', rfl⟩))
  let K := max N (2 * bound B')
  -- Show `{x ∈ range a | ∃ y ∈ range a, y ≠ x ∧ (x, y) ∈ E} ⊆ a '' (Finset.range (K + 1))`.
  have hsub : {x ∈ range a | ∃ y ∈ range a, y ≠ x ∧ (x, y) ∈ E} ⊆
      a '' (Finset.range (K + 1) : Set ℕ) := by
    rintro x ⟨⟨i, rfl⟩, ⟨y, ⟨j, rfl⟩, hne, hxyE⟩⟩
    have hxyB : (a i, a j) ∈ B := hEB hxyE
    have hij : i ≠ j := fun h => hne (by rw [h])
    have hi_le : i ≤ K := by
      rcases lt_or_gt_of_ne hij with hlt_ij | hlt_ji
      · obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
        by_contra hi_gt
        have hKj' : K ≤ j' := by omega
        have haj'_N : N ≤ a j' := le_trans (le_max_left _ _) (le_trans hKj' (ha_mono.id_le j'))
        have haj'_b : 2 * bound B' ≤ a j' :=
          le_trans (le_max_right _ _) (le_trans hKj' (ha_mono.id_le j'))
        have hai_le : a i ≤ a j' := ha_mono.monotone (by omega)
        have hmem : g (a j') ∈ slalom B' (a j') := by
          simp only [slalom, haj'_b, ↓reduceIte, Finset.mem_biUnion, Finset.mem_range,
            Finset.mem_union]
          refine ⟨a i, by omega, Or.inl ?_⟩
          simpa [rowFin] using hxyB
        exact hN (a j') haj'_N hmem
      · obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
        by_contra hi_gt
        have hKi' : K ≤ i' := by omega
        have hai'_N : N ≤ a i' := le_trans (le_max_left _ _) (le_trans hKi' (ha_mono.id_le i'))
        have hai'_b : 2 * bound B' ≤ a i' :=
          le_trans (le_max_right _ _) (le_trans hKi' (ha_mono.id_le i'))
        have haj_le : a j ≤ a i' := ha_mono.monotone (by omega)
        have hmem : g (a i') ∈ slalom B' (a i') := by
          simp only [slalom, hai'_b, ↓reduceIte, Finset.mem_biUnion, Finset.mem_range,
            Finset.mem_union]
          refine ⟨a j, by omega, Or.inr ?_⟩
          simpa [colFin] using hxyB
        exact hN (a i') hai'_N hmem
    exact ⟨i, by simp only [Finset.coe_range, mem_Iio]; omega, rfl⟩
  have hfin : {x ∈ range a | ∃ y ∈ range a, y ≠ x ∧ (x, y) ∈ E}.Finite :=
    ((Finset.range (K + 1)).finite_toSet.image a).subset hsub
  exact hnotDisc hfin

/-- Every indiscrete finitary coarse structure on `ℕ` has coarse weight at least `non(ℳ)`. -/
private lemma nonMeagre_le_coarseWeightNat {ℰ : Set (Set (ℕ × ℕ))}
    (hFin : IsFinitaryCoarseNat ℰ) (hInd : IsIndiscreteCoarseNat ℰ) :
    nonMeagre ≤ coarseWeightNat ℰ := by
  unfold coarseWeightNat
  refine le_csInf ⟨#ℰ, ℰ, Subset.rfl, rfl, fun E hE => ⟨E, hE, Subset.rfl⟩⟩ ?_
  rintro κ ⟨ℬ, hℬ_sub, rfl, hBase⟩
  exact nonMeagre_le_base_mk hFin hInd hℬ_sub hBase

/-- Verified resolution of TBE-OP-1685: the ZFC inequality `non(ℳ) ≤ ∆` refutes
`max{𝔟, 𝔰, cov(𝒩)} < ∆ < Σ < non(ℳ)`. -/
public theorem disproved : ¬ BanakhProtasovStrictInequalitiesDeltaSigma := by
  rintro ⟨hlow, hds, hsn⟩
  have hpos : 0 < deltaCoarseCard := lt_of_le_of_lt zero_le hlow
  have hlt : deltaCoarseCard < nonMeagre := lt_trans hds hsn
  let S : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ ℰ, IsFinitaryCoarseNat ℰ ∧ IsIndiscreteCoarseNat ℰ ∧
      coarseWeightNat ℰ = κ}
  rcases S.eq_empty_or_nonempty with hEmpty | hNonempty
  · have hzero : deltaCoarseCard = 0 := by
      change sInf S = 0
      simp [hEmpty]
    rw [hzero] at hpos
    exact lt_irrefl 0 hpos
  · have hge : nonMeagre ≤ deltaCoarseCard := by
      refine le_csInf hNonempty ?_
      rintro κ ⟨ℰ, hFin, hInd, rfl⟩
      exact nonMeagre_le_coarseWeightNat hFin hInd
    exact not_lt_of_ge hge hlt

end TopologyByExample.OpenProblems.Solutions.TbeOp1685
