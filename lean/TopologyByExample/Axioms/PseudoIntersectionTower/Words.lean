/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Constraints

/-!
# A branch of finite words

Enumerate a family of subsets of the integers with the finite intersection property. Starting
a word at stage `i` commits all subsequent letters to the `i`th set. Words grow to the left,
so a common extension records the requirements that hold on an interval of positions.
This is the finite-row version of the type-to-cut construction in D. Ulrich, *A streamlined
proof of `𝔭 = 𝔱`*, §2.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics.TowerArgument

/-- Any finite list of requirements admits a common letter. -/
def Compatible (F : Stage → Set ℕ) : Prop :=
  ∀ s : Set Stage, s.Finite → ∃ v, ∀ i ∈ s, v ∈ F i

namespace Words

private abbrev Word (n : ℕ) := Fin (n + 1) × Table n

private abbrev Family := Stage → ∀ n, Word n

variable {F : Stage → Set ℕ} {n : ℕ} {i : Stage}

/-- A larger word retains the old letters and meets an old requirement from the point
where it was imposed all the way to the new left endpoint. -/
private def Keeps (s : Set ℕ) (u v : Word n) : Prop :=
  v.1.val ≤ u.1.val ∧ (∀ r, u.1.val ≤ r → v.2 r = u.2 r) ∧
    ∀ r, v.1.val ≤ r → r ≤ u.1.val → v.2 r ∈ s

private def Fits (F : Stage → Set ℕ) (w : Family) (i : Stage) (s : Set Stage)
    (k n : ℕ) (v : Word n) : Prop :=
  k < v.1.val ∧ Keeps (F i) v v ∧
    ∀ j ∈ s, v.1.val < (w j n).1.val ∧ Keeps (F j) (w j n) v

private theorem self_keeps {v : Word n} {s : Set ℕ} (hv : v.2 v.1.val ∈ s) :
    Keeps s v v :=
  ⟨le_rfl, fun _ _ ↦ rfl, fun _ h hX ↦ (le_antisymm h hX) ▸ hv⟩

private def prepend (u : Word n) (x : Fin (n + 1)) : Word n :=
  (⟨u.1.val - 1, by omega⟩, Table.ofFun n (Function.update u.2 (u.1.val - 1) x.val))

private theorem prepend_apply (u : Word n) (x : Fin (n + 1)) {r : ℕ} (hr : r ≤ n) :
    (prepend u x).2 r = Function.update u.2 (u.1.val - 1) x.val r := by
  apply Table.ofFun_apply hr
  by_cases he : r = u.1.val - 1
  · rw [he, Function.update_self]
    exact Nat.le_of_lt_succ x.isLt
  rw [Function.update_of_ne he]
  exact u.2.le _

private theorem prepend_new (u : Word n) (x : Fin (n + 1)) :
    (prepend u x).2 (prepend u x).1.val = x.val := by
  rw [prepend_apply _ _ (Nat.le_of_lt_succ (prepend u x).1.isLt)]
  exact Function.update_self _ _ _

private theorem prepend_keeps {s : Set ℕ} {u v : Word n} (h : Keeps s u v)
    (hv : 0 < v.1.val) {x : Fin (n + 1)} (hx : x.val ∈ s) :
    (prepend v x).1.val < u.1.val ∧ Keeps s u (prepend v x) := by
  have hlt : (prepend v x).1.val < v.1.val := Nat.sub_lt hv Nat.one_pos
  have he (r) (hr : v.1.val ≤ r) : (prepend v x).2 r = v.2 r := by
    by_cases hn : r ≤ n
    · rw [prepend_apply _ _ hn, Function.update_of_ne (show r ≠ v.1.val - 1 by omega)]
    exact (((prepend v x).2.property r).2 (lt_of_not_ge hn)).trans
      (((v.2.property r).2 (lt_of_not_ge hn)).symm)
  have hu := hlt.trans_le h.1
  refine ⟨hu, hu.le, fun r hr ↦ (he r (h.1.trans hr)).trans (h.2.1 r hr), ?_⟩
  intro r h₁ h₂
  rcases h₁.eq_or_lt with rfl | ht
  · rwa [prepend_new]
  have hr : v.1.val ≤ r := by
    change v.1.val - 1 < r at ht
    omega
  rw [he r hr]
  exact h.2.2 r hr h₂

private def Valid (F : Stage → Set ℕ) (i : Stage) (w : Family) (I : Set ℕ) : Prop :=
  ∀ s : Set Stage, s.Finite → s ⊆ Iio i → ∀ k, ∀ᶠ n in along I, Fits F w i s k n (w i n)

private theorem next_word {w : Family} (hF : Compatible F) {I : Set ℕ}
    (hw : ∀ j, j < i → Valid F j w I) (s : Set Stage) (hs : s.Finite)
    (hi : s ⊆ Iio i) (k : ℕ) :
    ∀ᶠ n in along I, ∃ v, ∀ t ⊆ s, ∀ l ≤ k, Fits F w i t l n v := by
  obtain ⟨x, hx⟩ := hF _ (hs.insert i)
  rcases s.eq_empty_or_nonempty with rfl | hne
  · filter_upwards [along_gt I x, along_gt I k] with n hxn hkn
    let v : Word n := (⟨n, Nat.lt_succ_self _⟩, Table.ofFun n (fun _ ↦ x))
    have he : v.2 v.1.val = x := Table.ofFun_apply le_rfl hxn.le
    exact ⟨v, fun _ ht _ hl ↦ ⟨hl.trans_lt hkn, self_keeps (he.symm ▸ hx i (mem_insert _ _)),
      fun j hj ↦ (ht hj).elim⟩⟩
  obtain ⟨d, hd, hmax⟩ := hs.exists_maximalFor id s hne
  have hd' (j) (hj : j ∈ s) : j ≤ d := le_of_not_gt fun hg ↦
    hg.not_ge (hmax hj hg.le)
  filter_upwards [along_gt I x, hw d (hi hd) _ (hs.inter_of_left (Iio d))
    inter_subset_right (k + 1)] with n hxn h
  let y : Fin (n + 1) := ⟨x, by omega⟩
  let u := w d n
  have hpos : k + 1 < u.1.val := h.1
  refine ⟨prepend u y, fun t ht l hl ↦ ⟨?_, self_keeps ?_, fun j hj ↦ ?_⟩⟩
  · change l < u.1.val - 1
    omega
  · rw [prepend_new]
    exact hx i (mem_insert _ _)
  · refine prepend_keeps (x := y) ?_ (by omega) (hx j (mem_insert_of_mem _ (ht hj)))
    rcases (hd' j (ht hj)).eq_or_lt with rfl | hlt
    · exact h.2.1
    exact (h.2.2 j ⟨ht hj, hlt⟩).2

private theorem word_chain (hp : pseudoIntersectionNumber < 𝔱) (hF : Compatible F) :
    ∃ w : Family, ∃ I : Set ℕ, I.Infinite ∧ ∀ i, Valid F i w I := by
  have hstep (i : Stage) (w : Family) (I : Set ℕ) (hI : I.Infinite)
      (hw : ∀ j, j < i → Valid F j w I) :
      ∃ x C, C.Infinite ∧ C ⊆* I ∧ Valid F i (Function.update w i x) C := by
    obtain ⟨x, C, hC, hCI, hx⟩ := select_initial hI i (Fits F w i) (next_word hF hw)
    refine ⟨x, C, hC, hCI, fun s hs hi k ↦ ?_⟩
    rw [Function.update_self]
    filter_upwards [hx s hs hi k] with n hn
    refine ⟨hn.1, hn.2.1, fun j hj ↦ ?_⟩
    rw [Function.update_of_ne (mem_Iio.1 (hi hj)).ne]
    exact hn.2.2 j hj
  obtain ⟨w, I, hI, _, hw⟩ := fusion (I := univ) infinite_univ (mk_stage.trans_lt hp)
    (Valid F) (by
      intro i u v A he hu s hs hi k
      rw [← he i le_rfl]
      filter_upwards [hu s hs hi k] with n hn
      refine ⟨hn.1, hn.2.1, fun j hj ↦ ?_⟩
      rw [← he j (mem_Iio.1 (hi hj)).le]
      exact hn.2.2 j hj) (fun _ _ _ _ h p s hs hi k ↦
        (p s hs hi k).filter_mono (along_mono h))
    (fun i f B hB _ ↦ hstep i f B hB)
  exact ⟨w, I, hI, hw⟩

private theorem keep_le {I : Set ℕ} {w : Family} (h : Valid F i w I) {j : Stage}
    (hj : j ≤ i) : ∀ᶠ n in along I, Keeps (F j) (w j n) (w i n) := by
  rcases hj.eq_or_lt with rfl | hlt
  · exact (h ∅ finite_empty (empty_subset _) 0).mono fun _ hn ↦ hn.2.1
  exact (h {j} (finite_singleton _) (singleton_subset_iff.2 hlt) 0).mono fun _ hn ↦
    (hn.2.2 j (mem_singleton _)).2

/-- A common branch on an infinite set of rows. The thresholds decrease strictly,
and all letters between two thresholds meet the requirement at the earlier stage. -/
theorem branch (hp : pseudoIntersectionNumber < 𝔱) (hF : Compatible F) :
    ∃ (I : Set ℕ) (b : Stage → ℕ → ℕ) (t : ∀ n, Table n), I.Infinite ∧
      (∀ i n, b i n ≤ n) ∧ (∀ i, ∀ᶠ n in along I, 0 < b i n) ∧
      (∀ i j, i < j → ∀ᶠ n in along I, b j n < b i n) ∧
      ∀ i j, i ≤ j → ∀ᶠ n in along I, ∀ r, b j n ≤ r → r ≤ b i n → t n r ∈ F i := by
  obtain ⟨w, A, hA, hw⟩ := word_chain hp hF
  let P (i : Stage) (n : ℕ) (v : Table n) := ∀ r, (w i n).1.val ≤ r → v r = (w i n).2 r
  have hd (i j : Stage) (hij : i < j) :
      ∀ᶠ n in along A, ∀ v, P j n v → P i n v := by
    filter_upwards [keep_le (hw j) hij.le] with n hn
    exact fun _ hv r hr ↦ (hv r (hn.1.trans hr)).trans (hn.2.1 r hr)
  obtain ⟨t, I, hI, hIA, ht⟩ := select_chain hA (mk_stage.trans_lt hp) P
    (fun i ↦ Eventually.of_forall fun n ↦ ⟨(w i n).2, fun _ _ ↦ rfl⟩) hd
  refine ⟨I, fun i n ↦ (w i n).1.val, t, hI, fun i n ↦ Nat.le_of_lt_succ (w i n).1.isLt,
    fun i ↦ ?_, fun i j hij ↦ ?_, fun i j hij ↦ ?_⟩
  · exact ((hw i ∅ finite_empty (empty_subset _) 0).mono fun _ hn ↦ hn.1).filter_mono
      (along_mono hIA)
  · filter_upwards [(hw j {i} (finite_singleton _) (singleton_subset_iff.2 hij) 0).filter_mono
      (along_mono hIA)] with n hn
    exact (hn.2.2 i (mem_singleton _)).1
  · filter_upwards [(keep_le (hw j) hij).filter_mono (along_mono hIA), ht j] with n hn he
    intro r hr hr'
    rw [he r hr]
    exact hn.2.2 r hr hr'

end Words
end TopologyByExample.CardinalCharacteristics.TowerArgument
