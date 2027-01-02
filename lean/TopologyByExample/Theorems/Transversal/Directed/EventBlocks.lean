/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Basic
public import TopologyByExample.Theorems.Transversal.Directed.EventCodes

/-!
# A common upper bound for shrinking sequences

An old interval partition puts each sequence below the requisite cost on
all late blocks. Localising one integer per block then gives a list of
possibilities short enough to take the union at every position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals.Events

open Cardinal Filter Encodable Set
open CardinalCharacteristics Forcing Forcing.PartitionTight Forcing.RandomGuess

variable {D : Set (Set ℕ)}

/-- An interval partition with the endpoints and the block index coded in `D`. -/
structure Blocks (D : Set (Set ℕ)) where
  /-- Left endpoints. -/
  start : ℕ → ℕ
  /-- The block of a given integer. -/
  index : ℕ → ℕ
  /-- Each block has positive length. -/
  strict : StrictMono start
  /-- The endpoints have an old graph. -/
  endpoints : Ar D (Graph start)
  /-- The block indices have an old graph. -/
  indices : Ar D (Graph index)
  /-- A point lies in its assigned block. -/
  mem : ∀ n, start (index n) ≤ n ∧ n < start (index n + 1)

/-- Block indices tend to infinity. -/
theorem Blocks.tendsto (P : Blocks D) : Tendsto P.index atTop atTop :=
  tendsto_atTop_atTop.mpr fun k ↦ ⟨P.start k, fun n hn ↦
    Nat.le_of_lt_succ (P.strict.lt_iff_lt.mp (hn.trans_lt (P.mem n).2))⟩

/-- The block containing a point is unique. -/
theorem Blocks.index_eq (P : Blocks D) {n k : ℕ} (hl : P.start k ≤ n)
    (hu : n < P.start (k + 1)) : P.index n = k :=
  le_antisymm (Nat.le_of_lt_succ (P.strict.lt_iff_lt.mp ((P.mem n).1.trans_lt hu)))
    (Nat.le_of_lt_succ (P.strict.lt_iff_lt.mp (hl.trans_lt (P.mem n).2)))

private theorem exists_index (h : ArithClosed D) {t : ℕ → ℕ} (ht : Ar D (Graph t))
    (ht0 : t 0 = 0) (hm : StrictMono t) :
    ∃ b : ℕ → ℕ, Ar D (Graph b) ∧ ∀ n, t (b n) ≤ n ∧ n < t (b n + 1) := by
  let R (n k : ℕ) := ∃ i j, Graph t (k, i) ∧ Graph t (k + 1, j) ∧ i ≤ n ∧ n < j
  have ha : Ar D fun p : ℕ × ℕ ↦ R p.1 p.2 := by
    unfold R
    arith h [ht]
  obtain ⟨b, hb, hb'⟩ := exists_choice h (R := R) ha fun n ↦ by
    have hex : ∃ k, n < t (k + 1) := ⟨n, hm.le_apply⟩
    refine ⟨Nat.find hex, t (Nat.find hex), t (Nat.find hex + 1), rfl, rfl, ?_,
      Nat.find_spec hex⟩
    cases he : Nat.find hex with
    | zero => exact ht0.trans_le (Nat.zero_le _)
    | succ k => exact le_of_not_gt (Nat.find_min hex (show k < Nat.find hex by omega))
  refine ⟨b, hb', fun n ↦ ?_⟩
  obtain ⟨i, j, hi, hj, h1, h2⟩ := hb n
  exact ⟨(show t (b n) = i from hi).trans_le h1, h2.trans_eq (show t (b n + 1) = j from hj).symm⟩

/-- An old partition growing fast enough both at the block number and at
the block's left endpoint. -/
theorem exists_blocks (h : OldReals.Basis D) (g : ℕ → ℕ) :
    ∃ P : Blocks D, (∀ᶠ k in atTop, g k ≤ P.start k) ∧
      ∀ᶠ k in atTop, g (P.start k) ≤ P.start (k + 1) := by
  obtain ⟨w, hw, hgw⟩ := h.dominates g
  have hd := h.closed
  have hwa : Ar D (Graph w) := hw
  let R (k x y : ℕ) := x < y ∧ (∃ a, Graph w (k + 1, a) ∧ a ≤ y) ∧
    ∃ b, Graph w (x, b) ∧ b ≤ y
  have ha : Ar D fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2 := by
    unfold R
    arith hd [hwa]
  obtain ⟨t, ht0, ht, hta⟩ := Ar.exists_seq hd (R := R) ha fun k x ↦
    ⟨x + w (k + 1) + w x + 1, by omega, ⟨w (k + 1), rfl, by omega⟩, w x, rfl, by omega⟩
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun k ↦ (ht k).1
  obtain ⟨b, hb, hn⟩ := exists_index hd hta ht0 hm
  refine ⟨⟨t, b, hm, hta, hb, hn⟩, ?_, ?_⟩
  · change ∀ᶠ k in atTop, g k ≤ t k
    filter_upwards [hgw, eventually_gt_atTop 0] with k hk hk'
    cases k with
    | zero => exact (lt_irrefl _ hk').elim
    | succ k =>
      obtain ⟨a, ha, hay⟩ := (ht k).2.1
      exact hk.trans ((show w (k + 1) = a from ha).trans_le hay)
  · change ∀ᶠ k in atTop, g (t k) ≤ t (k + 1)
    filter_upwards [hm.tendsto_atTop.eventually hgw] with k hk
    obtain ⟨b, hb, hby⟩ := (ht k).2.2
    exact hk.trans ((show w (t k) = b from hb).trans_le hby)

/-- Read the indicated entry of a coded list, defaulting to an empty event. -/
private def entry (p : ℕ × ℕ) : Code :=
  (((decode p.1 : Option (List Code)).getD [])[p.2]?).getD []

private theorem primrec_entry : Primrec entry :=
  Primrec.option_getD.comp
    (Primrec.list_getElem?.comp
      (Primrec.option_getD.comp (Primrec.decode.comp .fst) (.const [])) .snd)
    (.const [])

private theorem exists_codes (h : ArithClosed D) (P : Blocks D) {u : ℕ → Code}
    (hu : Shrinking D u) : ∃ f : ℕ → ℕ, Ar D (Graph f) ∧
      ∀ k n, n < P.start (k + 1) → u n = entry (f k, n) := by
  let R (k v : ℕ) := ∃ m, Graph P.start (k + 1, m) ∧
    ∀ n, n < m → Graph u (n, entry (v, n))
  have ha : Ar D fun p : ℕ × ℕ ↦ R p.1 p.2 := by
    unfold R
    arith h [P.endpoints, hu.old, primrec_entry]
  obtain ⟨f, hf, ha'⟩ := exists_choice h (R := R) ha fun k ↦ by
    refine ⟨encode ((List.range (P.start (k + 1))).map u), P.start (k + 1), rfl, fun n hn ↦ ?_⟩
    simp only [Graph, entry, encodek, Option.getD_some, List.getElem?_map,
      List.getElem?_range hn, Option.map_some]
  refine ⟨f, ha', fun k n hn ↦ ?_⟩
  obtain ⟨m, hm, hf'⟩ := hf k
  exact hf' n (hn.trans_eq (show P.start (k + 1) = m from hm))

private def Candidate (S : ℕ → Finset ℕ) (p : ℕ × ℕ) : Prop := p.2 ∈ S p.1

private def Within (p : ℕ × Code) : Prop := Cheap p.1 p.2

/-- Take affordable entries of the candidates in each block. -/
private theorem exists_cover (h : ArithClosed D) (P : Blocks D) {S : ℕ → Finset ℕ}
    (ha : Ar D (Candidate S)) (hS : ∀ k, (S k).card ≤ k + 1) :
    ∃ v, Shrinking D v ∧ ∀ n r, r ∈ S (P.index n) →
      Cheap ((P.index n + 1) * (P.index n + 1)) (entry (r, n)) → entry (r, n) ⊆ v n := by
  let R (n : ℕ) (e : Code) := ∃ k, Graph P.index (n, k) ∧ Within (k + 1, e) ∧
    ∀ r, Candidate S (k, r) → Within ((k + 1) * (k + 1), entry (r, n)) → entry (r, n) ⊆ e
  have har : Ar D fun p : ℕ × Code ↦ R p.1 p.2 := by
    have hw : Ar D Within := ar_cheap h
    unfold R
    arith h [P.indices, hw, ha, primrec_entry, Primrec.nat_mul]
  obtain ⟨v, hv, hv'⟩ := exists_choice h (R := R) har fun n ↦ by
    obtain ⟨e, he, hsub⟩ := merge (Nat.succ_pos _) (hS (P.index n)) fun r ↦ entry (r, n)
    exact ⟨e, P.index n, rfl, he, hsub⟩
  have hs (n : ℕ) : Cheap (P.index n + 1) (v n) ∧ ∀ r ∈ S (P.index n),
      Cheap ((P.index n + 1) * (P.index n + 1)) (entry (r, n)) → entry (r, n) ⊆ v n := by
    obtain ⟨k, hk, hc, he⟩ := hv n
    obtain rfl : P.index n = k := hk
    exact ⟨hc, he⟩
  refine ⟨v, ⟨hv', fun q ↦ ?_⟩, fun n ↦ (hs n).2⟩
  filter_upwards [P.tendsto.eventually (eventually_ge_atTop q)] with n hn
  exact (hs n).1.mono (hn.trans (Nat.le_succ _))

/-- A family of at most `ℵ₁` shrinking sequences has a single shrinking
upper bound for eventual entrywise inclusion. -/
theorem exists_upper (h : OldReals.Basis D) (hb : ℵ₁ < boundingNumber)
    {ι : Type} (hi : #ι ≤ ℵ₁) {u : ι → ℕ → Code} (hu : ∀ i, Shrinking D (u i)) :
    ∃ v, Shrinking D v ∧ ∀ i, ∀ᶠ n in atTop, u i n ⊆ v n := by
  choose a ha using fun i k ↦ eventually_atTop.mp ((hu i).small ((k + 1) * (k + 1)))
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (show #(range a) < boundingNumber from mk_range_le.trans_lt (hi.trans_lt hb))
  obtain ⟨P, hp, -⟩ := exists_blocks h g
  choose f hf he using fun i ↦ exists_codes h.closed P (hu i)
  obtain ⟨S, hs, hc, hl⟩ := h.localizes (range f) (mk_range_le.trans hi) (by
    rintro _ ⟨i, rfl⟩
    exact hf i)
  obtain ⟨v, hv, hsub⟩ := exists_cover h.closed P (S := S) hs hc
  refine ⟨v, hv, fun i ↦ ?_⟩
  have hg' : ∀ᶠ k in atTop, a i k ≤ P.start k := by
    filter_upwards [hg _ (mem_range_self i), hp] with k hk hk'
    exact hk.trans hk'
  filter_upwards [P.tendsto.eventually hg', P.tendsto.eventually (hl _ (mem_range_self i))]
    with n hn hmem
  have eq := he i (P.index n) n (P.mem n).2
  rw [eq]
  apply hsub n _ hmem
  rw [← eq]
  exact ha i _ n (hn.trans (P.mem n).1)

end TopologyByExample.Alpha.Transversal.DirectedIdeals.Events
