/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockLemma

/-!
# The order of block sequences

One block sequence lies below another if almost all its blocks are finite unions of blocks of the
other one. Countable chains have lower bounds. Below a pair of block sequences there are pairs whose
unions do not almost contain a given infinite set, and pairs that separate a given family of
intervals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

/-- Almost all blocks of the first sequence are unions of blocks of the second one. -/
def Below (z' z : ℕ → Finset ℕ) : Prop := ∀ᶠ j in atTop, ∃ E : Finset ℕ, z' j = E.biUnion z

theorem Below.refl (z : ℕ → Finset ℕ) : Below z z :=
  .of_forall fun j ↦ ⟨{j}, Finset.singleton_biUnion.symm⟩

theorem below_of_subseq {z : ℕ → Finset ℕ} (φ : ℕ → ℕ) : Below (fun j ↦ z (φ j)) z :=
  .of_forall fun j ↦ ⟨{φ j}, Finset.singleton_biUnion.symm⟩

theorem Below.trans {z z' z'' : ℕ → Finset ℕ} (hz' : IsBlock z') (hz'' : IsBlock z'')
    (h : Below z'' z') (h' : Below z' z) : Below z'' z := by
  obtain ⟨J, hJ⟩ := eventually_atTop.mp h'
  choose! E hE using hJ
  filter_upwards [h, eventually_ge_atTop (lo z' J)] with j ⟨F, hF⟩ hj
  refine ⟨F.biUnion E, ?_⟩
  rw [hF, Finset.biUnion_biUnion]
  refine Finset.biUnion_congr rfl fun i hi ↦ hE i ?_
  obtain ⟨m, hm⟩ := hz'.nonempty i
  by_contra hc
  refine (hz'.lt_lo (not_le.mp hc) hm).not_ge (hj.trans (hz''.le_of_mem ?_))
  exact hF ▸ Finset.mem_biUnion.mpr ⟨i, hi, hm⟩

/-- Unions of infinitely many blocks of a lower sequence are almost equal to such unions for the
upper sequence. -/
theorem Below.exists_uni {z z' : ℕ → Finset ℕ} (hz : IsBlock z) (hz' : IsBlock z')
    (h : Below z' z) {s : Set ℕ} (hs : s.Infinite) :
    ∃ s₁ : Set ℕ, s₁.Infinite ∧ Same (uni z' s) (uni z s₁) := by
  obtain ⟨J, hJ⟩ := eventually_atTop.mp h
  choose! E hE using hJ
  refine ⟨{i | ∃ j ∈ s, J ≤ j ∧ i ∈ E j}, infinite_of_forall_exists_gt fun M ↦ ?_, ?_⟩
  · obtain ⟨j, hj, hjM⟩ := hs.exists_gt (max J (lo z (M + 1)))
    obtain ⟨m, hm⟩ := hz'.nonempty j
    have hJj : J ≤ j := (le_max_left _ _).trans hjM.le
    have hm' := hm
    rw [hE j hJj] at hm'
    obtain ⟨i, hi, hmi⟩ := Finset.mem_biUnion.mp hm'
    refine ⟨i, ⟨j, hj, hJj, hi⟩, ?_⟩
    by_contra hc
    refine (hz.lt_lo (k := M + 1) (by lia) hmi).not_ge ?_
    exact (le_max_right _ _).trans (hjM.le.trans (hz'.le_of_mem hm))
  · filter_upwards [eventually_ge_atTop (lo z' J)] with m hm
    constructor
    · rintro ⟨j, hj, hmj⟩
      have hJj : J ≤ j := by
        by_contra hc
        exact (hz'.lt_lo (not_le.mp hc) hmj).not_ge hm
      rw [hE j hJj] at hmj
      obtain ⟨i, hi, hmi⟩ := Finset.mem_biUnion.mp hmj
      exact ⟨i, ⟨j, hj, hJj, hi⟩, hmi⟩
    · rintro ⟨i, ⟨j, hj, hJj, hi⟩, hmi⟩
      exact ⟨j, hj, hE j hJj ▸ Finset.mem_biUnion.mpr ⟨i, hi, hmi⟩⟩

/-- The union of a lower sequence is almost contained in the union of the upper sequence. -/
theorem Below.tot {z z' : ℕ → Finset ℕ} (hz' : IsBlock z') (h : Below z' z) :
    ∀ᶠ m in atTop, m ∈ tot z' → m ∈ tot z := by
  obtain ⟨J, hJ⟩ := eventually_atTop.mp h
  filter_upwards [eventually_ge_atTop (lo z' J)] with m hm ⟨j, hj⟩
  have hJj : J ≤ j := by
    by_contra hc
    exact (hz'.lt_lo (not_le.mp hc) hj).not_ge hm
  obtain ⟨E, hE⟩ := hJ j hJj
  obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.mp (hE ▸ hj)
  exact ⟨i, hi⟩

/-- Consecutive choices from intervals form a block sequence. -/
theorem isBlock_of_bounds {z : ℕ → Finset ℕ} (N : ℕ → ℕ) (hn : ∀ j, (z j).Nonempty)
    (h : ∀ j, ∀ a ∈ z j, N j < a ∧ a < N (j + 1)) : IsBlock z := by
  have hN : Monotone N := monotone_nat_of_le_succ fun j ↦ by
    obtain ⟨a, ha⟩ := hn j
    exact ((h j a ha).1.trans (h j a ha).2).le
  exact ⟨hn, fun {i j} hij a ha b hb ↦ (h i a ha).2.trans_le ((hN hij).trans (h j b hb).1.le)⟩

/-- Every countable chain of block sequences has a lower bound. -/
theorem exists_below {ι : Type*} [Countable ι] (g : ι → ℕ → Finset ℕ) (hg : ∀ i, IsBlock (g i))
    (hc : ∀ i j, Below (g i) (g j) ∨ Below (g j) (g i)) :
    ∃ z, IsBlock z ∧ ∀ i, Below z (g i) := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨fun j ↦ {j}, ⟨fun j ↦ Finset.singleton_nonempty j, by simp⟩, fun i ↦ isEmptyElim i⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat ι
  have least (n : ℕ) : ∃ c, ∀ i ≤ n, Below (g c) (g (b i)) := by
    induction n with
    | zero => exact ⟨b 0, fun i hi ↦ by obtain rfl := Nat.le_zero.mp hi; exact .refl _⟩
    | succ n ih =>
      obtain ⟨c, hc'⟩ := ih
      rcases hc c (b (n + 1)) with h | h
      · refine ⟨c, fun i hi ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hi with hi | rfl
        · exact hc' i hi
        · exact h
      · refine ⟨b (n + 1), fun i hi ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hi with hi | rfl
        · exact h.trans (hg _) (hg _) (hc' i hi)
        · exact .refl _
  have step (n N : ℕ) : ∃ e : Finset ℕ, e.Nonempty ∧ (∀ a ∈ e, N < a) ∧
      ∀ i ≤ n, ∃ E : Finset ℕ, e = E.biUnion (g (b i)) := by
    obtain ⟨c, hc'⟩ := least n
    have h1 : ∀ᶠ j in atTop, ∀ i ∈ Iic n, ∃ E : Finset ℕ, g c j = E.biUnion (g (b i)) :=
      (eventually_all_finite (finite_Iic n)).mpr fun i hi ↦ hc' i hi
    obtain ⟨j, hj, hjN⟩ := (h1.and (eventually_gt_atTop N)).exists
    exact ⟨g c j, (hg c).nonempty j, fun a ha ↦ hjN.trans_le ((hg c).le_of_mem ha), hj⟩
  choose e he heN heE using step
  let N : ℕ → ℕ := Nat.rec 0 fun n N ↦ (e n N).sup id + 1
  refine ⟨fun n ↦ e n (N n), isBlock_of_bounds N (fun n ↦ he _ _) fun n a ha ↦
    ⟨heN _ _ a ha, Nat.lt_succ_of_le ((e n (N n)).le_sup (f := id) ha)⟩, fun i ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hb i
  filter_upwards [eventually_ge_atTop n] with j hj
  exact heE _ _ n hj

/-- Adjacent blocks can be merged. -/
def merge (z : ℕ → Finset ℕ) (j : ℕ) : Finset ℕ := z (2 * j) ∪ z (2 * j + 1)

theorem merge_eq (z : ℕ → Finset ℕ) (j : ℕ) :
    merge z j = ({2 * j, 2 * j + 1} : Finset ℕ).biUnion z := by
  simp [merge, Finset.biUnion_insert]

theorem IsBlock.merge {z : ℕ → Finset ℕ} (hz : IsBlock z) : IsBlock (merge z) := by
  refine ⟨fun j ↦ (hz.nonempty _).mono Finset.subset_union_left, fun {i j} hij a ha b hb ↦ ?_⟩
  rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hb with hb | hb <;>
    exact hz.lt (by lia) a ha b hb

theorem uni_merge (z : ℕ → Finset ℕ) (s : Set ℕ) : uni (merge z) s = uni z {j | j / 2 ∈ s} := by
  ext m
  constructor
  · rintro ⟨i, hi, hm⟩
    rcases Finset.mem_union.mp hm with hm | hm
    · exact ⟨2 * i, by simpa using hi, hm⟩
    · refine ⟨2 * i + 1, ?_, hm⟩
      change (2 * i + 1) / 2 ∈ s
      rwa [show (2 * i + 1) / 2 = i by lia]
  · rintro ⟨j, hj, hm⟩
    refine ⟨j / 2, hj, Finset.mem_union.mpr ?_⟩
    rcases Nat.even_or_odd' j with ⟨k, rfl | rfl⟩
    · exact .inl (by rwa [show 2 * (2 * k / 2) = 2 * k by lia])
    · exact .inr (by rwa [show 2 * ((2 * k + 1) / 2) + 1 = 2 * k + 1 by lia])

theorem IsBlock.subseq {z : ℕ → Finset ℕ} (hz : IsBlock z) {φ : ℕ → ℕ} (hφ : StrictMono φ) :
    IsBlock fun j ↦ z (φ j) :=
  ⟨fun _ ↦ hz.nonempty _, fun h ↦ hz.lt (hφ h)⟩

theorem IsBlock.index_unique {z : ℕ → Finset ℕ} (hz : IsBlock z) {i j m : ℕ} (hi : m ∈ z i)
    (hj : m ∈ z j) : i = j := by
  rcases lt_trichotomy i j with h | h | h
  · exact (hz.lt h m hi m hj).false.elim
  · exact h
  · exact (hz.lt h m hj m hi).false.elim

/-- Below every block sequence there is one the union of which does not almost contain a given
infinite set. -/
theorem exists_not_almost_contains {z : ℕ → Finset ℕ} (hz : IsBlock z) {P : Set ℕ}
    (hP : P.Infinite) :
    ∃ z', IsBlock z' ∧ Below z' z ∧ ¬∀ᶠ m in atTop, m ∈ P → m ∈ tot z' := by
  by_contra! h
  have h0 := h _ (hz.subseq (φ := fun j ↦ 2 * j) fun i j hij ↦ by lia) (below_of_subseq _)
  have h1 := h _ (hz.subseq (φ := fun j ↦ 2 * j + 1) fun i j hij ↦ by lia) (below_of_subseq _)
  obtain ⟨M, hM⟩ := eventually_atTop.mp (h0.and h1)
  obtain ⟨m, hm, hmM⟩ := hP.exists_gt M
  obtain ⟨i, hi⟩ := (hM m hmM.le).1 hm
  obtain ⟨j, hj⟩ := (hM m hmM.le).2 hm
  have := hz.index_unique hi hj
  lia

/-- A set of natural numbers meets an interval given by a pair. -/
def Meets (a : Set ℕ) (p : ℕ × ℕ) : Prop := ∃ m ∈ a, p.1 ≤ m ∧ m < p.2

/-- Below two block sequences the unions of which meet infinitely many intervals of a family with
finite sections, there are two block sequences the unions of which separate infinitely many of the
intervals, in both directions. -/
theorem exists_separated {z : Bool → ℕ → Finset ℕ} (hz : ∀ c, IsBlock (z c)) {W : Set (ℕ × ℕ)}
    (hW : ∀ m, {p ∈ W | p.1 = m}.Finite) (hi : ∀ c, {p ∈ W | Meets (tot (z c)) p}.Infinite) :
    ∃ z' : Bool → ℕ → Finset ℕ, (∀ c, IsBlock (z' c)) ∧ (∀ c, Below (z' c) (z c)) ∧
      ∀ c, {p ∈ W | Meets (tot (z' c)) p ∧ ¬Meets (tot (z' !c)) p}.Infinite := by
  have step (c : Bool) (N : ℕ) : ∃ p ∈ W, ∃ j, N < p.1 ∧ (∀ a ∈ z c j, N < a) ∧
      Meets (z c j) p := by
    have h1 : {p ∈ W | p.1 ≤ lo (z c) (N + 1)}.Finite := by
      refine ((finite_Iic (lo (z c) (N + 1))).biUnion fun m _ ↦ hW m).subset fun p hp ↦ ?_
      exact mem_iUnion₂.mpr ⟨p.1, hp.2, hp.1, rfl⟩
    obtain ⟨p, ⟨hp, m, ⟨j, hj⟩, hpm⟩, hpn⟩ := ((hi c).sdiff h1).nonempty
    have hpn' : lo (z c) (N + 1) < p.1 := not_le.mp fun h ↦ hpn ⟨hp, h⟩
    refine ⟨p, hp, j, ?_, fun a ha ↦ ?_, m, hj, hpm⟩
    · exact (Nat.lt_succ_self N).trans_le ((hz c).lo_strictMono.le_apply.trans hpn'.le)
    · have hNj : N + 1 ≤ j := by
        by_contra hc
        exact ((hz c).lt_lo (not_le.mp hc) hj).not_ge (hpn'.le.trans hpm.1)
      exact (Nat.lt_of_succ_le hNj).trans_le ((hz c).le_of_mem ha)
  choose p hp j hpN hjN hm using step
  let col (i : ℕ) : Bool := decide (i % 2 = 1)
  let N : ℕ → ℕ := Nat.rec 0 fun i N ↦
    max (p (col i) N).2 ((z (col i) (j (col i) N)).sup id) + 1
  let Y (i : ℕ) : Finset ℕ := z (col i) (j (col i) (N i))
  have hY1 (i a) (ha : a ∈ Y i) : N i < a ∧ a < N (i + 1) :=
    ⟨hjN _ _ a ha, Nat.lt_succ_of_le
      (((z (col i) (j (col i) (N i))).le_sup (f := id) ha).trans (le_max_right _ _))⟩
  have hY : IsBlock Y := isBlock_of_bounds N (fun i ↦ (hz _).nonempty _) hY1
  have hNm : StrictMono N := strictMono_nat_of_lt_succ fun i ↦ by
    obtain ⟨a, ha⟩ := hY.nonempty i
    exact (hY1 i a ha).1.trans (hY1 i a ha).2
  let q (i : ℕ) : ℕ × ℕ := p (col i) (N i)
  have hq1 (i) : N i < (q i).1 := hpN _ _
  have hq2 (i) : (q i).2 < N (i + 1) := Nat.lt_succ_of_le (le_max_left _ _)
  have hφ (c : Bool) : StrictMono fun n ↦ 2 * n + c.toNat := fun i j hij ↦ by
    change 2 * i + c.toNat < 2 * j + c.toNat
    lia
  have hcol (c : Bool) (n : ℕ) : col (2 * n + c.toNat) = c := by
    cases c
    · simp [col]
    · simp [col, show (2 * n + 1) % 2 = 1 by lia]
  refine ⟨fun c n ↦ Y (2 * n + c.toNat), fun c ↦ hY.subseq (hφ c), fun c ↦ .of_forall fun n ↦ ?_,
    fun c ↦ ?_⟩
  · refine ⟨{j c (N (2 * n + c.toNat))}, ?_⟩
    rw [Finset.singleton_biUnion]
    simp only [Y, hcol]
  · have h1 (n : ℕ) : q (2 * n + c.toNat) ∈ {p ∈ W | Meets (tot fun n ↦ Y (2 * n + c.toNat)) p ∧
        ¬Meets (tot fun n ↦ Y (2 * n + (!c).toNat)) p} := by
      refine ⟨hp _ _, ?_, ?_⟩
      · obtain ⟨m, hm, hqm⟩ := hm (col (2 * n + c.toNat)) (N (2 * n + c.toNat))
        exact ⟨m, ⟨n, hm⟩, hqm⟩
      · rintro ⟨m, ⟨n', hm⟩, hm1, hm2⟩
        obtain ⟨h3, h4⟩ := hY1 _ m hm
        have h5 : N (2 * n + c.toNat) < N (2 * n' + (!c).toNat + 1) :=
          (hq1 _).trans (hm1.trans_lt h4)
        have h6 : N (2 * n' + (!c).toNat) < N (2 * n + c.toNat + 1) :=
          h3.trans (hm2.trans (hq2 _))
        have h7 : ¬2 * n' + (!c).toNat + 1 ≤ 2 * n + c.toNat := fun h ↦ h5.not_ge (hNm.monotone h)
        have h8 : ¬2 * n + c.toNat + 1 ≤ 2 * n' + (!c).toNat := fun h ↦ h6.not_ge (hNm.monotone h)
        cases c <;> simp at h7 h8 <;> lia
    refine infinite_of_not_bddAbove (s := Prod.fst '' _) (fun ⟨M, hM⟩ ↦ ?_) |>.of_image _
    refine (hM (mem_image_of_mem _ (h1 (M + 1)))).not_gt ?_
    calc M < 2 * (M + 1) + c.toNat := by lia
      _ ≤ N (2 * (M + 1) + c.toNat) := hNm.le_apply
      _ < _ := hq1 _

end TopologyByExample.OpenProblems.Resolved.BlockSequences
