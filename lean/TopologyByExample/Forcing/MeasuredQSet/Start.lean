/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.StageArith
public import TopologyByExample.Forcing.MeasuredQSet.Fuse
import all TopologyByExample.Forcing.RandomGuess.Heavy
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# The first stage

The first stage begins at the level `j` with a single node. The tests with an index below `j` are
empty. Apart from the tests of the stage itself we need one more test: it contains the strings which
meet one of the first tests with a large measure above the given node. If this test is not bad for
a point, then the state of the node is good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept Encodable
open RandomGuess hiding Le
open scoped ENNReal

/-! ### Few strings -/

private theorem weight_level {k : ℕ} {T : Finset Str} (hT : ∀ z ∈ T, z.length = k) :
    weight {z | z ∈ T} = T.card * 2⁻¹ ^ k := by
  classical
  unfold weight
  refine (tsum_eq_sum (s := T) fun z hz ↦ Set.indicator_of_notMem hz _).trans ?_
  rw [Finset.sum_congr rfl fun z hz ↦ (Set.indicator_of_mem (s := (T : Set Str)) hz _).trans
    (by rw [hT z hz]), Finset.sum_const, nsmul_eq_mul]

/-- **Few strings meet the first tests** above a node. -/
theorem ReadsT.weight_new_le {O : List ℕ → Finset ℕ} {dec : List ℕ → ℕ → Test → Prop}
    {κ E c n n' e k : ℕ} (h : ReadsT O dec κ E) (hκ : κ ≤ 2 ^ c) (hn : c + 2 ≤ n) (hk : n ≤ k)
    (u : List ℕ) : weight {z | z.length = k ∧ (1 : ℝ) ≤ 2 * mass O (New dec n n' z) e u} ≤
      2⁻¹ ^ (n - (c + 2)) := by
  classical
  have hf : {z : Str | z.length = k}.Finite := List.finite_length_eq _ _
  let Z : Finset Str := hf.toFinset.filter fun z ↦ (1 : ℝ) ≤ 2 * mass O (New dec n n' z) e u
  -- the strings which meet the tests of one node
  have h1 (w : List ℕ) : {z : Str | z.length = k ∧ New dec n n' z w}.encard ≤
      (2 ^ (k + c + 1 - n) : ℕ) := by
    have hf' := hf.subset (t := {z : Str | z.length = k ∧ New dec n n' z w}) fun z hz ↦ hz.1
    have h2 : weight {z : Str | z.length = k ∧ New dec n n' z w} ≤ 2 ^ c * (2 * 2⁻¹ ^ n) := by
      have h3 : {z : Str | z.length = k ∧ New dec n n' z w} ⊆
          ⋃ m : ℕ, {z | z.length = k ∧ ∃ s ∈ {s | ∃ t, dec w (m + n) t ∧ s ∈ t.1}, s <+: z} := by
        rintro z ⟨hz, m, h1, -, t, ht, s, hs, hsz⟩
        exact Set.mem_iUnion.mpr ⟨m - n, hz, s, ⟨t, by rwa [Nat.sub_add_cancel h1], hs⟩, hsz⟩
      refine (weight_mono h3).trans ((weight_iUnion_le _).trans ?_)
      calc _ ≤ ∑' m : ℕ, (κ : ℝ≥0∞) * 2⁻¹ ^ (m + n) := by
            refine tsum_le_tsum fun m ↦ (weight_cone_le k _).trans ?_
            by_cases ht : ∃ t, dec w (m + n) t
            · obtain ⟨t, ht⟩ := ht
              refine (weight_mono ?_).trans (h.light ht)
              rintro s ⟨t', ht', hs⟩
              exact h.unique ht' ht ▸ hs
            · have : {s : Str | ∃ t, dec w (m + n) t ∧ s ∈ t.1} = ∅ :=
                Set.eq_empty_iff_forall_notMem.mpr fun v ⟨t, h', _⟩ ↦ ht ⟨t, h'⟩
              rw [this]
              simp [weight]
        _ = κ * (2 * 2⁻¹ ^ n) := by
            simp only [pow_add]
            rw [ENNReal.tsum_mul_left, ENNReal.tsum_mul_right, ENNReal.tsum_geometric,
              ENNReal.one_sub_inv_two, inv_inv]
        _ ≤ _ := by gcongr; exact_mod_cast hκ
    have h4 : {z | z ∈ hf'.toFinset} = {z : Str | z.length = k ∧ New dec n n' z w} := by simp
    rw [← h4, weight_level (k := k) fun z hz ↦ (hf'.mem_toFinset.mp hz).1] at h2
    rw [hf'.encard_eq_coe_toFinset_card, Nat.cast_le]
    have h5 : (hf'.toFinset.card : ℝ≥0∞) ≤ 2 ^ (k + c + 1 - n) := by
      have h6 := mul_le_mul_left h2 ((2 : ℝ≥0∞) ^ k)
      rw [mul_assoc, ← mul_pow, ENNReal.inv_mul_cancel (by simp) (by simp), one_pow, mul_one] at h6
      refine h6.trans_eq ?_
      have h7 : (2 : ℝ≥0∞) ^ k = 2 ^ (k - n) * 2 ^ n := by rw [← pow_add]; congr 1; omega
      calc (2 : ℝ≥0∞) ^ c * (2 * 2⁻¹ ^ n) * 2 ^ k
          = 2 ^ c * 2 * 2 ^ (k - n) * (2⁻¹ * 2) ^ n := by rw [h7, mul_pow]; ring
        _ = _ := by
          rw [ENNReal.inv_mul_cancel (by simp) (by simp), one_pow, mul_one, ← pow_succ, ← pow_add]
          congr 1
          omega
    exact_mod_cast h5
  have h2 : Z.card ≤ 2 ^ (k + c + 2 - n) := by
    have h3 := sum_mass_le (O := O) h1 h.ne Z e u
    have h4 : (Z.card : ℝ) ≤ 2 * ∑ z ∈ Z,
        mass O (fun v ↦ z ∈ {z : Str | z.length = k ∧ New dec n n' z v}) e u := by
      rw [Finset.mul_sum, ← nsmul_one, ← Finset.sum_const]
      refine Finset.sum_le_sum fun z hz ↦ ?_
      obtain ⟨h5, h6⟩ := Finset.mem_filter.mp hz
      have h5 : z.length = k := hf.mem_toFinset.mp h5
      simpa [h5] using h6
    have h5 := h4.trans (mul_le_mul_of_nonneg_left h3 (by positivity))
    have h6 : Z.card ≤ 2 * 2 ^ (k + c + 1 - n) := by exact_mod_cast h5
    refine h6.trans_eq ?_
    rw [← pow_succ']
    congr 1
    omega
  have h3 : {z : Str | z.length = k ∧ (1 : ℝ) ≤ 2 * mass O (New dec n n' z) e u} ⊆
      {z | z ∈ Z} := fun z hz ↦ Finset.mem_filter.mpr ⟨hf.mem_toFinset.mpr hz.1, hz.2⟩
  refine (weight_mono h3).trans ?_
  rw [weight_level (k := k) fun z hz ↦ hf.mem_toFinset.mp (Finset.mem_filter.mp hz).1]
  calc (Z.card : ℝ≥0∞) * 2⁻¹ ^ k ≤ 2 ^ (k + c + 2 - n) * 2⁻¹ ^ k := by
        gcongr
        exact_mod_cast h2
    _ = (2 * 2⁻¹) ^ (k + c + 2 - n) * 2⁻¹ ^ (n - (c + 2)) := by
        rw [mul_pow, mul_assoc, ← pow_add]
        congr 2
        omega
    _ = _ := by rw [ENNReal.mul_inv_cancel (by simp) (by simp), one_pow, one_mul]

/-! ### The stage -/

namespace Stage

/-- A stage with the given tree and tests, without a first level. -/
def bare (S : List ℕ → Prop) (dec : List ℕ → ℕ → Test → Prop) : Stage where
  S := S
  dec := dec
  l := 0
  lv₀ := 0
  ht₀ := 0
  St _ _ _ := False

/-- A node of the length `j`. -/
noncomputable def top (S : List ℕ → Prop) (j : ℕ) : List ℕ := pick (fun u ↦ S u ∧ u.length = j) []

/-- The stage which begins at the level `j` with a single node. -/
noncomputable def start (S : List ℕ → Prop) (dec : List ℕ → ℕ → Test → Prop) (j : ℕ) : Stage where
  S := S
  dec := dec
  l := j
  lv₀ := (bare S dec).lv j
  ht₀ := (bare S dec).ht j
  St _ u s := u = top S j ∧ s = List.replicate j []

/-- The test which contains the strings which meet one of the first tests with a large measure. -/
def IsExtra (S : List ℕ → Prop) (dec : List ℕ → ℕ → Test → Prop) (j : ℕ) (t : Test) : Prop :=
  (∀ z, z ∈ t.1 ↔ z.length = (start S dec j).ht₀ ∧ (1 : ℝ) ≤ (2 : ℕ) *
    mass (lbls S) (New (bare S dec).rd j (bd j) z) (start S dec j).lv₀ (top S j)) ∧ t.2 = []

variable {S : List ℕ → Prop} {dec : List ℕ → ℕ → Test → Prop} {κ E j c : ℕ} {t : Test}

/-- There are nodes of every length. -/
theorem IsTree.top_mem (h : (bare S dec).IsTree κ E) (h0 : S []) (j : ℕ) :
    S (top S j) ∧ (top S j).length = j := by
  refine pick_spec (Q := fun u ↦ S u ∧ u.length = j) ?_ []
  induction j with
  | zero => exact ⟨[], h0, rfl⟩
  | succ j ih =>
    obtain ⟨u, hu, rfl⟩ := ih
    obtain ⟨d, hd⟩ := h.next hu
    exact ⟨_, hd, length_app u d⟩

private theorem lv_mem (h : (bare S dec).IsTree κ E) (hj : 1 ≤ j) :
    j ≤ (start S dec j).lv₀ ∧ Decided (bare S dec).rd (bd j) (start S dec j).lv₀ := by
  have h1 := Nat.sInf_mem (h.lvs_nonempty j)
  have h2 : (start S dec j).lv₀ = sInf ((bare S dec).lvs j) := by
    change (bare S dec).lv j = _
    rw [lv, ite_eq_right (show ¬ j ≤ (bare S dec).l from not_le.mpr hj)]
  rw [h2]
  exact h1.2

private theorem ht_mem (h : (bare S dec).IsTree κ E) (hj : 1 ≤ j) :
    bd j ≤ (start S dec j).ht₀ ∧
      ShortAt (bare S dec).rd (bd j) (start S dec j).lv₀ (start S dec j).ht₀ := by
  obtain ⟨k, hk, h0⟩ := h.exists_short (bd j) ((bare S dec).lv j) (bd j)
  have h1 := Nat.sInf_mem (s := (bare S dec).hts j) ⟨k, Nat.zero_le _, hk, h0⟩
  have h2 : (start S dec j).ht₀ = sInf ((bare S dec).hts j) := by
    change (bare S dec).ht j = _
    rw [ht, ite_eq_right (show ¬ j ≤ (bare S dec).l from not_le.mpr hj)]
  rw [h2]
  exact h1.2

/-- **The first stage satisfies the requirements.** -/
theorem ok_start (h : (bare S dec).IsTree κ E) (h0 : S []) (hj : 1 ≤ j) (hκ : κ ≤ 2 ^ j)
    (hg : ∀ i ≥ j, gro i ≤ Num.C i) : (start S dec j).Ok κ E where
  down := h.down
  next := h.next
  lt := h.lt
  mono := h.mono
  unique := h.unique
  light := h.light
  level := h.level
  width := h.width
  total := h.total
  one_le := hj
  le_pow := hκ
  gro_le := hg
  le_lv₀ := (lv_mem h hj).1
  decided := (lv_mem h hj).2
  bd_le := (ht_mem h hj).1
  short := (ht_mem h hj).2
  start {z u s} hs := by
    obtain ⟨rfl, rfl⟩ := hs
    obtain ⟨h1, h2⟩ := h.top_mem h0 j
    exact ⟨h1, h.full h1, h2, List.length_replicate⟩
  start_unique hs hs' := hs.2.trans hs'.2.symm
  start_congr _ _ := Iff.rfl

/-- The additional test exists. -/
theorem exists_isExtra (S : List ℕ → Prop) (dec : List ℕ → ℕ → Test → Prop) (j : ℕ) :
    ∃ t, IsExtra S dec j t := by
  classical
  have hf : {z : Str | z.length = (start S dec j).ht₀ ∧ (1 : ℝ) ≤ (2 : ℕ) *
      mass (lbls S) (New (bare S dec).rd j (bd j) z) (start S dec j).lv₀ (top S j)}.Finite :=
    (List.finite_length_eq _ _).subset fun z hz ↦ hz.1
  exact ⟨(hf.toFinset.toList, []), fun z ↦ by simp, rfl⟩

/-- **The additional test is small.** -/
theorem IsExtra.small (ht : IsExtra S dec j t) (h : (bare S dec).IsTree κ E) (hκ : κ ≤ 2 ^ c)
    (hj : c + 2 ≤ j) (E' : ℕ) : Small E' (j - (c + 2)) t := by
  refine ⟨?_, fun q s v hq ↦ by simp [ht.2] at hq, fun q _ w ↦ by simp [fib, ht.2]⟩
  have h1 : {z | z ∈ t.1} = {z : Str | z.length = (start S dec j).ht₀ ∧ (1 : ℝ) ≤ 2 *
      mass (lbls S) (New (bare S dec).rd j (bd j) z) (start S dec j).lv₀ (top S j)} := by
    ext z
    simpa using ht.1 z
  rw [h1]
  exact h.reads.weight_new_le hκ hj ((le_bd j).trans (ht_mem h (by omega)).1) _

variable {B : ℕ → ℕ → Finset ℕ → Prop} {y : ℕ → Bool} {W : ℕ → Set ℕ}

/-- **The state of the first node is good** if the additional test is not bad. -/
theorem start_pos (h : (bare S dec).IsTree κ E) (h0 : S []) (hj : 1 ≤ j) (hκ : κ ≤ 2 ^ j)
    (hg : ∀ i ≥ j, gro i ≤ Num.C i) (hd : ∀ u, ∀ m < j, ∀ t, dec u m t → t = ([], []))
    (ht : IsExtra S dec j t) (hb : ¬ Bad y W t) :
    (∃ s, ((start S dec j).run B).KeptAt y (top S j) s) ∧
      ∀ u s, u.length = j → ((start S dec j).run B).KeptAt y u s →
        u = top S j ∧ ((start S dec j).run B).Pos y u s ∧ Caught W s := by
  have hv := (ok_start h h0 hj hκ hg).valid (B := B)
  have htop := h.top_mem h0 j
  have hK {u s} (hu : u.length = j) : ((start S dec j).run B).KeptAt y u s ↔
      u = top S j ∧ s = List.replicate j [] := hv.kept_start hu
  refine ⟨⟨_, (hK htop.2).mpr ⟨rfl, rfl⟩⟩, fun u s hu hk ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := (hK hu).mp hk
  refine ⟨rfl, ?_, fun i hi v hv ↦ ?_⟩
  swap
  · rw [List.length_replicate] at hi
    simp [hi] at hv
  have hht : ((start S dec j).run B).ht (top S j).length = (start S dec j).ht₀ := by
    rw [hu]
    change (start S dec j).ht j = _
    rw [Stage.ht, ite_eq_left (show j ≤ (start S dec j).l from le_rfl)]
  have hlv : ((start S dec j).run B).lv (top S j).length = (start S dec j).lv₀ := by
    rw [hu]
    change (start S dec j).lv j = _
    rw [Stage.lv, ite_eq_left (show j ≤ (start S dec j).l from le_rfl)]
  rw [Run.Pos, hht, hlv, hu]
  change (1 : ℝ) ≤ gro j * mass (lbls S) (Fits (bare S dec).rd (bd j) (List.replicate j [])
    (seg y (start S dec j).ht₀)) (start S dec j).lv₀ (top S j)
  set e := (start S dec j).lv₀ with he
  set z := seg y (start S dec j).ht₀ with hz
  obtain ⟨he1, he2⟩ := lv_mem h hj
  have hempty {v : List ℕ} {m : ℕ} {t : Test} (hm : m < j) (ht : (bare S dec).rd v m t) :
      t = ([], []) := by
    rcases ht with ⟨-, ht⟩ | ⟨-, ht⟩
    exacts [hd v m hm t ht, ht]
  -- the measure of the event that a test meets the point is small
  have h1 : 2 * mass (lbls S) (New (bare S dec).rd j (bd j) z) e (top S j) < 1 := by
    by_contra hc
    refine hb (.inl ⟨z, (ht.1 z).mpr ⟨length_seg _ _, ?_⟩, by rw [hz, length_seg]⟩)
    rw [Nat.cast_ofNat]
    exact not_lt.mp hc
  have h2 : mass (lbls S) (fun v ↦ e ≤ v.length) e (top S j) = 1 := by
    rw [mass_congr_level (H := fun _ ↦ True) (hu.trans_le he1) fun v hv ↦
        iff_of_true hv.ge trivial,
      mass_eq_of_le (e := 0) (fun _ _ _ _ ↦ Iff.rfl) (lbls_nonempty S) (Nat.zero_le _),
      mass_of_decided (Nat.zero_le _), ite_eq_left trivial]
  have h3 := mass_le_add (O := lbls S) (G := fun v ↦ e ≤ v.length)
    (H := Fits (bare S dec).rd (bd j) (List.replicate j []) z) (s := {()})
    (K := fun _ ↦ New (bare S dec).rd j (bd j) z) (fun v hv ↦ by
      by_cases hn : New (bare S dec).rd j (bd j) z v
      · exact .inr ⟨(), by simp, hn⟩
      · refine .inl ⟨fun m hm ↦ ?_, fun i hi x ↦ ?_⟩
        · obtain ⟨t', ht'⟩ := he2 v hv m hm
          refine ⟨t', ht', fun hmt ↦ ?_⟩
          rcases Nat.lt_or_ge m j with hmj | hmj
          · obtain rfl := hempty hmj ht'
            obtain ⟨r, hr, -⟩ := hmt
            exact absurd hr List.not_mem_nil
          · exact hn ⟨m, hmj, hm, t', ht', hmt⟩
        · rw [List.length_replicate] at hi
          simp only [List.getElem?_replicate, hi, ite_true, Option.getD_some, List.not_mem_nil,
            false_iff]
          rintro ⟨m, hm, t', ht', hx⟩
          obtain rfl := hempty (hm.trans_lt hi) ht'
          simp [fib] at hx) e (top S j)
  rw [h2, Finset.sum_singleton] at h3
  have h4 : (2 : ℝ) ≤ gro j := by
    have h5 (i : ℕ) : 2 ≤ gro (i + 1) := by
      have h6 : 1 ≤ 2 ^ Num.P i := Nat.one_le_two_pow
      have h7 := gro_pos i
      rw [gro, mul_assoc]
      have := Nat.mul_le_mul h6 h7
      omega
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hj
    exact_mod_cast h5 i
  nlinarith

end Stage

/-! ### The first stages are arithmetical -/

section Arithmetic

variable {ι β : Type*} [Primcodable ι] [Primcodable β] {𝒜 : Set (Set ℕ)} {S : ι → List ℕ → Prop}
  {dec : ι → List ℕ → ℕ → Test → Prop}

private theorem arStage_bare (h𝒜 : ArithClosed 𝒜) (hS : Ar 𝒜 fun p : ι × List ℕ ↦ S p.1 p.2)
    (hd : Ar 𝒜 fun p : ι × List ℕ × ℕ × Test ↦ dec p.1 p.2.1 p.2.2.1 p.2.2.2) :
    ArStage 𝒜 fun i ↦ Stage.bare (S i) (dec i) where
  S := hS
  dec := hd
  l := by simp only [Stage.bare]; arith h𝒜
  lv₀ := by simp only [Stage.bare]; arith h𝒜
  ht₀ := by simp only [Stage.bare]; arith h𝒜
  St := by
    have : Ar 𝒜 fun _ : ι × Str × List ℕ × List (List ℕ) ↦ ¬ (0 : ℕ) = 0 := by arith h𝒜
    exact this.of_iff fun _ ↦ iff_of_false (fun h ↦ h rfl) id

private theorem ar_top (h𝒜 : ArithClosed 𝒜) (hS : Ar 𝒜 fun p : ι × List ℕ ↦ S p.1 p.2)
    {j : ι → ℕ} (hj : Primrec j) : Ar 𝒜 fun p : ι × List ℕ ↦ Stage.top (S p.1) (j p.1) = p.2 := by
  obtain ⟨A, hA, hAi⟩ : ∃ A : ι × List ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, S i u ↔ A (i, u) :=
    ⟨_, hS, fun _ _ ↦ Iff.rfl⟩
  refine ar_pick h𝒜 (Q := fun i u ↦ S i u ∧ u.length = j i) ?_ []
  simp only [hAi]
  arith h𝒜 [hA, hj]

private theorem ar_replicate (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : ℕ × List (List ℕ) ↦ p.2 = List.replicate p.1 [] := by
  have : Ar 𝒜 fun p : ℕ × List (List ℕ) ↦ p.2.length = p.1 ∧ ∀ x : List ℕ, x ∈ p.2 → x = [] := by
    arith h𝒜
  exact this.of_iff fun p ↦ List.eq_replicate_iff.symm

/-- **The first stages are arithmetical.** -/
theorem arStage_start (h𝒜 : ArithClosed 𝒜) (hS : Ar 𝒜 fun p : ι × List ℕ ↦ S p.1 p.2)
    (hd : Ar 𝒜 fun p : ι × List ℕ × ℕ × Test ↦ dec p.1 p.2.1 p.2.2.1 p.2.2.2)
    {j : ι → ℕ} (hj : Primrec j) : ArStage 𝒜 fun i ↦ Stage.start (S i) (dec i) (j i) where
  S := hS
  dec := hd
  l := by simp only [Stage.start]; arith h𝒜 [hj]
  lv₀ := ((arStage_bare h𝒜 hS hd).ar_lv h𝒜).comp h𝒜 (f := fun p : ι × ℕ ↦ ((p.1, j p.1), p.2))
    (by arith h𝒜 [hj])
  ht₀ := ((arStage_bare h𝒜 hS hd).ar_ht h𝒜).comp h𝒜 (f := fun p : ι × ℕ ↦ ((p.1, j p.1), p.2))
    (by arith h𝒜 [hj])
  St := by
    obtain ⟨A, hA, hAi⟩ : ∃ A : ι × List ℕ → Prop, Ar 𝒜 A ∧ ∀ i u,
      Stage.top (S i) (j i) = u ↔ A (i, u) := ⟨_, ar_top h𝒜 hS hj, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨R, hR, hRi⟩ : ∃ R : ℕ × List (List ℕ) → Prop, Ar 𝒜 R ∧ ∀ n s,
      s = List.replicate n [] ↔ R (n, s) := ⟨_, ar_replicate h𝒜, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒜 fun p : ι × Str × List ℕ × List (List ℕ) ↦
        A (p.1, p.2.2.1) ∧ R (j p.1, p.2.2.2) := by arith h𝒜 [hA, hR, hj]
    refine this.of_iff fun p ↦ ?_
    simp only [← hAi, ← hRi]
    exact and_congr_left fun _ ↦ eq_comm

/-- The additional tests are arithmetical. -/
theorem ar_isExtra (h𝒜 : ArithClosed 𝒜) (hS : Ar 𝒜 fun p : ι × List ℕ ↦ S p.1 p.2)
    (hd : Ar 𝒜 fun p : ι × List ℕ × ℕ × Test ↦ dec p.1 p.2.1 p.2.2.1 p.2.2.2)
    {j : ι → ℕ} (hj : Primrec j) :
    Ar 𝒜 fun p : ι × Test ↦ Stage.IsExtra (S p.1) (dec p.1) (j p.1) p.2 := by
  have h := arStage_bare h𝒜 hS hd
  have h' := arStage_start h𝒜 hS hd hj
  obtain ⟨A, hA, hAi⟩ : ∃ A : ι × List ℕ → Prop, Ar 𝒜 A ∧ ∀ i u,
    Stage.top (S i) (j i) = u ↔ A (i, u) := ⟨_, ar_top h𝒜 hS hj, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hLi⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u,
    (Stage.start (S i) (dec i) (j i)).lv₀ = u ↔ A (i, u) := ⟨_, h'.lv₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨K, hK, hKi⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u,
    (Stage.start (S i) (dec i) (j i)).ht₀ = u ↔ A (i, u) := ⟨_, h'.ht₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
    ∀ i u m t, (Stage.bare (S i) (dec i)).rd u m t ↔ T (i, u, m, t) :=
      ⟨_, h.ar_rd h𝒜, fun _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒜 fun p : (ι × Str) × List ℕ ↦
      New (Stage.bare (S p.1.1) (dec p.1.1)).rd (j p.1.1) (bd (j p.1.1)) p.1.2 p.2 := by
    have : Ar 𝒜 fun p : (ι × Str) × List ℕ ↦ ∃ m : ℕ, j p.1.1 ≤ m ∧ m < bd (j p.1.1) ∧
        ∃ t : Test, T (p.1.1, p.2, m, t) ∧ ∃ r : Str, r ∈ t.1 ∧ r <+: p.1.2 := by
      arith h𝒜 [hT, primrec_bd, hj]
    refine this.of_iff fun p ↦ ?_
    simp only [← hTi]
    exact Iff.rfl
  obtain ⟨Q, hQ, hQi⟩ : ∃ Q : (ι × Str) × (ℕ × ℕ × List ℕ) → Prop, Ar 𝒜 Q ∧
      ∀ (i : ι) z (g e : ℕ) u, (1 : ℝ) ≤ g * mass (lbls (S i))
        (New (Stage.bare (S i) (dec i)).rd (j i) (bd (j i)) z) e u ↔ Q ((i, z), (g, e, u)) :=
    ⟨_, h.ar_mass h𝒜 (α := ι × Str) (k := fun a ↦ a.1) .fst
      (G := fun a ↦ New (Stage.bare (S a.1) (dec a.1)).rd (j a.1) (bd (j a.1)) a.2) h1,
        fun _ _ _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒜 fun p : ι × Test ↦ (∀ z : Str,
      (z ∈ p.2.1 → K (p.1, z.length) ∧ ∃ (e : ℕ) (u : List ℕ), L (p.1, e) ∧ A (p.1, u) ∧
        Q ((p.1, z), (2, e, u))) ∧
      ((K (p.1, z.length) ∧ ∃ (e : ℕ) (u : List ℕ), L (p.1, e) ∧ A (p.1, u) ∧
        Q ((p.1, z), (2, e, u))) → z ∈ p.2.1)) ∧ p.2.2 = [] := by arith h𝒜 [hA, hL, hK, hQ]
  refine this.of_iff fun p ↦ ?_
  simp only [← hAi, ← hLi, ← hKi, ← hQi, ← iff_def, exists_and_left, exists_eq_left']
  exact and_congr_left fun _ ↦ forall_congr' fun z ↦ iff_congr Iff.rfl (and_congr_left fun _ ↦
    eq_comm)

end Arithmetic

end TopologyByExample.Forcing.MeasuredQSet
