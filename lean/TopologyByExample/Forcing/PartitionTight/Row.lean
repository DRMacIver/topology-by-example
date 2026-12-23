/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.PartitionTight.Labels
public import TopologyByExample.Forcing.PartitionTight.Pieces

/-!
# Lines met by countably many positive trees

Given countably many closed sets and countably many trees of finite sequences of labels, we
construct a line whose requirements concern the given closed sets and which is met by every positive
tree in the list. The marks on the line can be taken from any given infinite set. They exceed the
codes of the nodes on the line. The construction chooses at each step two sufficiently large
numbers, so it is arithmetical in the given data.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open Encodable

/-- The label has mark `m`, and none of its strings belongs to the set `c`. -/
def Avoids (c : Set Str) (m x : ℕ) : Prop :=
  mark x = m ∧ ∀ s ∈ strs x, ∀ t : Str, encode t = s → t ∉ c

/-- One step in the construction of the line. The previous bound is `H`; the new mark is `z` and the
new bound is `B`. -/
structure Advance (c : ℕ → Set Str) (t : ℕ → Set Node) (j H z B : ℕ) : Prop where
  lt_mark : H < z
  code_le : ∀ w : Node, w.length = j → (∀ x ∈ w, x ≤ H) → encode w ≤ z
  lt_bound : z < B
  le_bound : j ≤ B
  answer : ∀ i, i ≤ j → ∀ w : Node, w.length = j → encode w ≤ z → w ∈ t i →
    (∃ x, Avoids (c j) z x ∧ w ++ [x] ∈ t i) → ∃ x, x ≤ B ∧ Avoids (c j) z x ∧ w ++ [x] ∈ t i
  node : ∀ i, i ≤ j → (∃ w ∈ t i, w.length = j + 1) →
    ∃ w ∈ t i, w.length = j + 1 ∧ ∀ x ∈ w, x ≤ B

/-- A bounded number of statements have a common bound. -/
private theorem exists_bound {P : ℕ → ℕ → Prop} (hP : ∀ i B B', B ≤ B' → P i B → P i B') (n : ℕ)
    (h : ∀ i, i ≤ n → ∃ B, P i B) : ∃ B, ∀ i, i ≤ n → P i B := by
  classical
  choose! g hg using h
  exact ⟨(Finset.range (n + 1)).sup g, fun i hi ↦ hP i _ _
    (Finset.le_sup (f := g) (Finset.mem_range.mpr (by omega))) (hg i hi)⟩

/-- The elements of a list have a common bound. -/
theorem exists_forall_le (l : List ℕ) : ∃ B, ∀ x ∈ l, x ≤ B :=
  ⟨l.sum, fun _ h ↦ List.le_sum_of_mem h⟩

/-- Nodes of a given length with bounded labels have bounded codes. -/
private theorem exists_code_bound (H j : ℕ) :
    ∃ z, ∀ w : Node, w.length = j → (∀ x ∈ w, x ≤ H) → encode w ≤ z := by
  induction j with
  | zero => exact ⟨0, fun w hw _ ↦ by rw [List.length_eq_zero_iff.mp hw]; exact le_rfl⟩
  | succ j ih =>
    obtain ⟨z, hz⟩ := ih
    refine ⟨Nat.pair (max H z) (max H z) + 1, fun w hw hH ↦ ?_⟩
    match w, hw with
    | a :: w, hw =>
      rw [encode_list_cons]
      have ha : encode a ≤ max H z := (hH a (by simp)).trans (le_max_left _ _)
      have hw' := (hz w (by simpa using hw) fun x hx ↦ hH x (by simp [hx])).trans (le_max_right H z)
      refine Nat.succ_le_succ ?_
      rcases ha.lt_or_eq with h | h <;> rcases hw'.lt_or_eq with h' | h'
      · exact ((Nat.pair_lt_pair_left _ h).trans (Nat.pair_lt_pair_right _ h')).le
      · rw [h']
        exact (Nat.pair_lt_pair_left _ h).le
      · rw [h]
        exact (Nat.pair_lt_pair_right _ h').le
      · exact (congrArg₂ Nat.pair h h').le

/-- The step is always possible, with a mark from any given infinite set. -/
theorem exists_advance (c : ℕ → Set Str) (t : ℕ → Set Node) {y : Set ℕ}
    (hy : ∀ m, ∃ k ∈ y, m ≤ k) (j H : ℕ) : ∃ z B, z ∈ y ∧ Advance c t j H z B := by
  obtain ⟨z₀, hz₀⟩ := exists_code_bound H j
  obtain ⟨z, hzy, hz⟩ := hy (max (H + 1) z₀)
  have h₁ : ∃ B, ∀ i, i ≤ j → ∀ e, e ≤ z → ∀ w : Node, w.length = j → encode w = e → w ∈ t i →
      (∃ x, Avoids (c j) z x ∧ w ++ [x] ∈ t i) →
        ∃ x, x ≤ B ∧ Avoids (c j) z x ∧ w ++ [x] ∈ t i := by
    refine exists_bound (fun i B B' hB h e he w hl hw hwt hx ↦ ?_) j fun i _ ↦
      exists_bound (fun e B B' hB h w hl hw hwt hx ↦ ?_) z fun e _ ↦ ?_
    · obtain ⟨x, hx, h⟩ := h e he w hl hw hwt hx
      exact ⟨x, hx.trans hB, h⟩
    · obtain ⟨x, hx, h⟩ := h w hl hw hwt hx
      exact ⟨x, hx.trans hB, h⟩
    · by_cases h : ∃ w : Node, encode w = e ∧ ∃ x, Avoids (c j) z x ∧ w ++ [x] ∈ t i
      · obtain ⟨w, hw, x, hx⟩ := h
        exact ⟨x, fun w' _ hw' _ _ ↦ ⟨x, le_rfl, encode_injective (hw'.trans hw.symm) ▸ hx⟩⟩
      · exact ⟨0, fun w _ hw _ hx ↦ (h ⟨w, hw, hx⟩).elim⟩
  have h₂ : ∃ B, ∀ i, i ≤ j → (∃ w ∈ t i, w.length = j + 1) →
      ∃ w ∈ t i, w.length = j + 1 ∧ ∀ x ∈ w, x ≤ B := by
    refine exists_bound (fun i B B' hB h hw ↦ ?_) j fun i _ ↦ ?_
    · obtain ⟨w, hw, hl, h⟩ := h hw
      exact ⟨w, hw, hl, fun x hx ↦ (h x hx).trans hB⟩
    · by_cases h : ∃ w ∈ t i, w.length = j + 1
      · obtain ⟨w, hw, hl⟩ := h
        obtain ⟨B, hB⟩ := exists_forall_le w
        exact ⟨B, fun _ ↦ ⟨w, hw, hl, hB⟩⟩
      · exact ⟨0, fun h' ↦ (h h').elim⟩
  obtain ⟨B₁, hB₁⟩ := h₁
  obtain ⟨B₂, hB₂⟩ := h₂
  refine ⟨z, B₁ + B₂ + z + j + 1, hzy, by omega, fun w hw h ↦ (hz₀ w hw h).trans (by omega),
    by omega, by omega, fun i hi w hl hw hwt hx ↦ ?_, fun i hi hw ↦ ?_⟩
  · obtain ⟨x, hx, h⟩ := hB₁ i hi _ hw w hl rfl hwt hx
    exact ⟨x, by omega, h⟩
  · obtain ⟨w, hw, hl, h⟩ := hB₂ i hi hw
    exact ⟨w, hw, hl, fun x hx ↦ (h x hx).trans (by omega)⟩

/-- **Dependent choice.** For an arithmetical total relation there is an arithmetical sequence. -/
theorem Ar.exists_seq {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {R : ℕ → ℕ → ℕ → Prop}
    (hR : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2) (h : ∀ j v, ∃ v', R j v v') :
    ∃ f : ℕ → ℕ, f 0 = 0 ∧ (∀ j, R j (f j) (f (j + 1))) ∧
      Ar 𝒩 fun p : ℕ × ℕ ↦ f p.1 = p.2 := by
  classical
  let f (j : ℕ) : ℕ := j.rec 0 fun j v ↦ Nat.find (h j v)
  have hf (j : ℕ) : f (j + 1) = Nat.find (h j (f j)) := rfl
  refine ⟨f, rfl, fun j ↦ hf j ▸ Nat.find_spec (h j (f j)), ?_⟩
  have h₁ : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ l : List ℕ, l[0]? = some 0 ∧ l[p.1]? = some p.2 ∧
      ∀ i v v' : ℕ, i < p.1 → l[i]? = some v → l[i + 1]? = some v' →
        R i v v' ∧ ∀ u, u < v' → ¬ R i v u := by
    obtain ⟨Q, hQ, hQR⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i v v', R i v v' ↔ Q (i, v, v') :=
      ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
    simp only [hQR]
    arith h𝒩 [hQ]
  refine h₁.of_iff fun ⟨j, v⟩ ↦ ⟨?_, ?_⟩
  · rintro ⟨l, h0, hl, hs⟩
    have key (i : ℕ) : i ≤ j → l[i]? = some (f i) := by
      induction i with
      | zero => exact fun _ ↦ h0
      | succ i ih =>
        intro hi
        have hlen := (List.getElem?_eq_some_iff.mp hl).1
        obtain ⟨v', hv'⟩ : ∃ v', l[i + 1]? = some v' :=
          ⟨_, List.getElem?_eq_getElem (show i + 1 < l.length by dsimp at hlen; omega)⟩
        obtain ⟨h₁, h₂⟩ := hs i _ _ (by dsimp; omega) (ih (by omega)) hv'
        rw [hv', hf]
        exact congrArg some ((Nat.find_eq_iff _).mpr ⟨h₁, fun u hu ↦ h₂ u hu⟩).symm
    exact Option.some.inj ((key j le_rfl).symm.trans hl)
  · intro hv
    obtain rfl : f j = v := hv
    have hg {i : ℕ} (hi : i < j + 1) : ((List.range (j + 1)).map f)[i]? = some (f i) := by
      simp [hi]
    refine ⟨(List.range (j + 1)).map f, hg (by omega), hg (by omega), fun i v v' hi hv hv' ↦ ?_⟩
    dsimp at hi
    rw [hg (by omega)] at hv hv'
    obtain rfl := Option.some.inj hv
    obtain rfl := Option.some.inj hv'
    rw [hf]
    exact ⟨Nat.find_spec (h i (f i)), fun u hu ↦ Nat.find_min (h i (f i)) hu⟩

variable {C Ω : ZFSet.{u}} {ℓ : Line.{u}} {c : ℕ → Set Str} {t : ℕ → Set Node}

/-- The line is obtained by such steps. -/
structure Built (C : ZFSet.{u}) (ℓ : Line.{u}) (c : ℕ → Set Str) (t : ℕ → Set Node) : Prop where
  good : ∀ j m x, Good C (ℓ.idx j) m x ↔ Avoids (c j) m x
  zero : ∃ H, Advance c t 0 H (ℓ.num 0) (ℓ.bd 0)
  succ : ∀ j, Advance c t (j + 1) (ℓ.bd j) (ℓ.num (j + 1)) (ℓ.bd (j + 1))

/-- There is a step at every level. -/
theorem Built.advance (h : Built C ℓ c t) (j : ℕ) :
    ∃ H, Advance c t j H (ℓ.num j) (ℓ.bd j) := by
  cases j with
  | zero => exact h.zero
  | succ j => exact ⟨_, h.succ j⟩

/-- The bounds increase. -/
theorem Built.bd_mono (h : Built C ℓ c t) : StrictMono ℓ.bd :=
  strictMono_nat_of_lt_succ fun j ↦ (h.succ j).lt_mark.trans (h.succ j).lt_bound

/-- The marks increase. -/
theorem Built.num_mono (h : Built C ℓ c t) : StrictMono ℓ.num :=
  strictMono_nat_of_lt_succ fun j ↦
    let ⟨_, h'⟩ := h.advance j
    h'.lt_bound.trans (h.succ j).lt_mark

/-- The marks exceed the codes of nodes on the line. -/
theorem Built.code_le (h : Built C ℓ c t) {n j : ℕ} {w : Node} (hw : On C ℓ n w)
    (hl : w.length = j + 1) (hs : ∀ i x, i < n → w[i]? = some x → x ≤ ℓ.bd j) :
    encode w ≤ ℓ.num (j + 1) := by
  refine (h.succ j).code_le w hl fun x hx ↦ ?_
  obtain ⟨i, hi, hx⟩ := List.getElem_of_mem hx
  have hx' : w[i]? = some x := by rw [List.getElem?_eq_getElem hi, hx]
  rcases Nat.lt_or_ge i n with hin | hin
  · exact hs i x hin hx'
  · exact (hw i x hin hx').2.trans (h.bd_mono.monotone (by omega))

/-- The line is steep. -/
theorem Built.steep (h : Built C ℓ c t) : ℓ.Steep C := by
  intro w₀
  obtain ⟨B, hB⟩ := exists_forall_le w₀
  refine ⟨B + 1, fun w hl hw hon ↦ ?_⟩
  obtain ⟨j, hj⟩ : ∃ j, w.length = j + 1 := ⟨w.length - 1, by omega⟩
  rw [hj]
  refine h.code_le hon hj fun i x hi hx ↦ ?_
  obtain ⟨r, rfl⟩ := hw
  rw [List.getElem?_append_left hi] at hx
  obtain ⟨H, h'⟩ := h.advance j
  exact ((hB x (List.mem_of_getElem? hx)).trans (by omega)).trans h'.le_bound

/-- Positive trees contain nodes of any length. -/
theorem Positive.exists_length {S : Set Node} (hS : Positive C Ω S []) (hΩ : ∃ b, b ∈ Ω) (n : ℕ) :
    ∃ w ∈ S, w.length = n := by
  obtain ⟨b, hb⟩ := hΩ
  induction n with
  | zero => exact ⟨[], hS.root, rfl⟩
  | succ n ih =>
    obtain ⟨w, hw, hl⟩ := ih
    obtain ⟨x, -, hx⟩ := hS.ext w hw (List.nil_prefix) b hb 0
    exact ⟨_, hx, by simp [hl]⟩

/-- **The line meets all positive trees in the list.** -/
theorem Built.meets (h : Built C ℓ c t) (hidx : ∀ j, ℓ.idx j ∈ Ω) {n : ℕ}
    (hS : Positive C Ω (t n) []) : ∃ w₀ ∈ t n, Meets C ℓ (t n) w₀ := by
  obtain ⟨H, hH⟩ := h.advance n
  obtain ⟨w₀, hw₀, hl₀, hb⟩ := hH.node n le_rfl (hS.exists_length ⟨_, hidx 0⟩ (n + 1))
  refine ⟨w₀, hw₀, fun l ↦ ?_⟩
  induction l with
  | zero =>
    refine ⟨w₀, hw₀, List.prefix_rfl, Nat.zero_le _, fun j x hj hx ↦ ?_⟩
    exact absurd (List.getElem?_eq_some_iff.mp hx).1 (by omega)
  | succ l ih =>
    obtain ⟨w, hw, hw₀w, hl, hon⟩ := ih
    have hlen := hw₀w.length_le
    obtain ⟨j, hj⟩ : ∃ j, w.length = j + 1 := ⟨w.length - 1, by omega⟩
    have hcode : encode w ≤ ℓ.num (j + 1) := h.code_le hon hj fun i x hi hx ↦ by
      obtain ⟨r, rfl⟩ := hw₀w
      rw [List.getElem?_append_left hi] at hx
      exact (hb x (List.mem_of_getElem? hx)).trans (h.bd_mono.monotone (by omega))
    obtain ⟨x, hx, hxt⟩ := hS.ext w hw List.nil_prefix _ (hidx (j + 1)) (ℓ.num (j + 1))
    obtain ⟨x, hxB, hx, hxt⟩ := (h.succ j).answer n (by omega) w hj hcode hw
      ⟨x, (h.good _ _ _).mp hx, hxt⟩
    refine ⟨_, hxt, hw₀w.trans (List.prefix_append _ _), by simp; omega, fun i x' hi hx' ↦ ?_⟩
    rcases Nat.lt_trichotomy i w.length with hiw | rfl | hiw
    · rw [List.getElem?_append_left hiw] at hx'
      exact hon i x' hi hx'
    · rw [List.getElem?_concat_length] at hx'
      obtain rfl := Option.some.inj hx'
      rw [hj]
      exact ⟨(h.good _ _ _).mpr hx, hxB⟩
    · rw [List.getElem?_eq_none (by simp; omega)] at hx'
      cases hx'

end TopologyByExample.Forcing.PartitionTight
