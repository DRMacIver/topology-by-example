/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Tests
public import TopologyByExample.Forcing.PointKept.Lists
public import TopologyByExample.Forcing.PointKept.Cuts
import all TopologyByExample.Forcing.RandomGuess.Heavy
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# One level of a tree which reads a sequence of tests

A tree of finite sequences reads a sequence of tests if every test of the sequence is decided at the
nodes of some length. Let a string `z` be given. The state of a node of the length `i` consists of
the unions of the values at `z` for the levels `j < i`. We consider the measure, above the node, of
the event that no test with a small index meets `z` and that the values are the given ones. If this
measure is not too small, and if the next tests meet `z` only with a small measure, then there are
many labels for which the state can be continued such that the measure is not too small. The strings
which do not satisfy the condition on the next tests have a small weight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept Filter
open RandomGuess hiding Le
open scoped ENNReal

/-! ### Numbers -/

/-- The inverse of the measure which is kept at the level `i`. -/
def gro : ℕ → ℕ
  | 0 => 1
  | i + 1 => 4 * 2 ^ Num.P i * gro i

/-- The number of sequences of labels of length `i`. -/
def nod (i : ℕ) : ℕ := ∏ j ∈ Finset.range i, labels j

/-- The number of tests which are considered at the level `i`. -/
def bd (i : ℕ) : ℕ := nod i * gro i + 2 * i + 2

/-- The bounds are positive. -/
theorem gro_pos (i : ℕ) : 0 < gro i := by
  induction i with
  | zero => exact Nat.one_pos
  | succ i ih => exact Nat.mul_pos (by positivity) ih

/-- The bounds increase. -/
theorem gro_mono : Monotone gro := monotone_nat_of_le_succ fun i ↦
  Nat.le_mul_of_pos_left _ (by positivity)

/-- The number of sequences increases. -/
theorem nod_mono : Monotone nod := monotone_nat_of_le_succ fun i ↦ by
  rw [nod, nod, Finset.prod_range_succ]
  exact Nat.le_mul_of_pos_right _ (labels_pos i)

/-- The number of tests increases. -/
theorem bd_mono : Monotone bd := fun i j h ↦ by
  have := Nat.mul_le_mul (nod_mono h) (gro_mono h)
  unfold bd
  omega

/-- There are many tests. -/
theorem le_bd (i : ℕ) : i ≤ bd i := by unfold bd; omega

/-- The number of tests is large compared with the other bounds. -/
theorem le_two_pow_bd (i : ℕ) : nod i * gro i * 2 ^ (2 * i + 2) ≤ 2 ^ bd i := by
  rw [bd, add_assoc, pow_add 2 (nod i * gro i)]
  exact Nat.mul_le_mul_right _ Nat.lt_two_pow_self.le

/-- The losses are smaller than the number of colours. -/
theorem eventually_gro_le : ∀ᶠ i in atTop, gro i ≤ Num.C i := by
  have h1 (i : ℕ) : gro i = ∏ j ∈ Finset.range i, (4 * 2 ^ Num.P j) := by
    induction i with
    | zero => rfl
    | succ i ih => rw [Finset.prod_range_succ, ← ih, gro, mul_comm]
  simp only [h1]
  refine Num.prod_le_of_tower (a := 2) ?_
  filter_upwards [eventually_pow_le_k 2] with j hj
  have h2 : 4 ≤ Num.P j := by
    have h3 : Num.k j < Num.P j := Nat.lt_two_pow_self
    have h4 : 2 ^ 2 ≤ (j + 2) ^ 2 := Nat.pow_le_pow_left (by omega) 2
    omega
  rw [show 4 * 2 ^ Num.P j = 2 ^ (Num.P j + 2) by ring]
  refine Nat.pow_le_pow_right two_pos ?_
  have h3 : ∀ x : ℕ, 4 ≤ x → x + 2 ≤ 2 ^ x := fun x hx ↦ by
    induction x, hx using Nat.le_induction with
    | base => norm_num
    | succ x _ ih => rw [pow_succ]; omega
  exact h3 _ h2

/-! ### Reading tests -/

variable {O : List ℕ → Finset ℕ} {dec : List ℕ → ℕ → Test → Prop} {κ E : ℕ}

/-- The tree `O` reads a sequence of tests: `dec u m t` says that the node `u` decides that the
test with the index `m` is `t`. The tests are small for the rate `E`, up to a factor in the weight
of the first lists. -/
structure ReadsT (O : List ℕ → Finset ℕ) (dec : List ℕ → ℕ → Test → Prop) (κ E : ℕ) : Prop where
  ne : ∀ t, (O t).Nonempty
  mono : ∀ {u m t d}, dec u m t → d ∈ O u → dec (app u d) m t
  unique : ∀ {u m t t'}, dec u m t → dec u m t' → t = t'
  light : ∀ {u m t}, dec u m t → weight {s | s ∈ t.1} ≤ κ * 2⁻¹ ^ m
  level : ∀ {u m t q s v}, dec u m t → (q, s, v) ∈ t.2 → m ≤ q ∧ v < Num.P q
  width : ∀ {u m t}, dec u m t → ∀ q ≥ E, ∀ w, (fib t q w).encard ≤ width E q
  total : ∀ m, ∃ e, ∀ u, e ≤ u.length → ∃ t, dec u m t

/-- The tests with an index below `n` are decided at the nodes of length at least `e`. -/
def Decided (dec : List ℕ → ℕ → Test → Prop) (n e : ℕ) : Prop :=
  ∀ u, e ≤ u.length → ∀ m < n, ∃ t, dec u m t

/-- The string has an initial segment in the first list. -/
def Meet (t : Test) (z : Str) : Prop := ∃ s ∈ t.1, s <+: z

/-- The union of the values at the level `j`. -/
def vals (dec : List ℕ → ℕ → Test → Prop) (z : Str) (j : ℕ) (w : List ℕ) : Set ℕ :=
  {v | ∃ m ≤ j, ∃ t, dec w m t ∧ v ∈ fib t j z}

/-- The first `n` tests are decided, do not meet `z`, and the values are the given ones. -/
def Fits (dec : List ℕ → ℕ → Test → Prop) (n : ℕ) (s : List (List ℕ)) (z : Str) (w : List ℕ) :
    Prop :=
  (∀ m < n, ∃ t, dec w m t ∧ ¬ Meet t z) ∧
    ∀ j < s.length, ∀ v : ℕ, v ∈ s[j]?.getD [] ↔ v ∈ vals dec z j w

/-- Some test with an index between `n` and `n'` meets `z`. -/
def New (dec : List ℕ → ℕ → Test → Prop) (n n' : ℕ) (z : Str) (w : List ℕ) : Prop :=
  ∃ m, n ≤ m ∧ m < n' ∧ ∃ t, dec w m t ∧ Meet t z

/-- Fewer tests are decided at later levels. -/
theorem Decided.mono {n n' e e' : ℕ} (h : Decided dec n e) (hn : n' ≤ n) (he : e ≤ e') :
    Decided dec n' e' := fun u hu m hm ↦ h u (he.trans hu) m (hm.trans_le hn)

variable {n n' e e' i : ℕ} {s : List (List ℕ)} {z : Str} {u w : List ℕ}

/-- Decided tests are not changed at longer nodes. -/
theorem ReadsT.dec_app_iff (h : ReadsT O dec κ E) {d m : ℕ} {t : Test} (hd : d ∈ O u)
    (hu : ∃ t, dec u m t) : dec (app u d) m t ↔ dec u m t := by
  obtain ⟨t', ht'⟩ := hu
  exact ⟨fun ht ↦ h.unique (h.mono ht' hd) ht ▸ ht', fun ht ↦ h.mono ht hd⟩

/-- Decided values are not changed at longer nodes. -/
theorem ReadsT.vals_app (h : ReadsT O dec κ E) {d j : ℕ} (hd : d ∈ O u)
    (hu : ∀ m ≤ j, ∃ t, dec u m t) : vals dec z j (app u d) = vals dec z j u :=
  Set.ext fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ exists_congr fun _ ↦
    and_congr_left fun _ ↦ h.dec_app_iff hd (hu m hm)

/-- The conditions are decided. -/
theorem ReadsT.stable_fits (h : ReadsT O dec κ E) (he : Decided dec n e) (hs : s.length ≤ n) :
    Stable O (Fits dec n s z) e := fun u hu d hd ↦ by
  refine and_congr (forall₂_congr fun m hm ↦ exists_congr fun t ↦ and_congr_left fun _ ↦
    h.dec_app_iff hd (he u hu m hm)) (forall₂_congr fun j hj ↦ forall_congr' fun v ↦ ?_)
  rw [h.vals_app hd fun m hm ↦ he u hu m (by omega)]

/-- Measures at a level depend only on the nodes of this level. -/
theorem mass_congr_level {G H : List ℕ → Prop} (hu : u.length ≤ e)
    (h : ∀ v, v.length = e → (G v ↔ H v)) : mass O G e u = mass O H e u := by
  unfold mass
  obtain ⟨n, hn⟩ : ∃ n, e - u.length = n := ⟨_, rfl⟩
  rw [hn]
  have h' : ∀ v : List ℕ, v.length = u.length + n → (G v ↔ H v) := fun v hv ↦ h v (by omega)
  clear hn h hu
  induction n generalizing u with
  | zero =>
    have := h' u rfl
    simp only [meas]
    split_ifs <;> tauto
  | succ n ih =>
    rw [meas_succ, meas_succ]
    congr 1
    refine Finset.sum_congr rfl fun d _ ↦ ih fun v hv ↦ h' v ?_
    rw [hv, length_app]
    omega

/-- Strings of the length `e` decide the conditions at longer strings. -/
theorem fits_congr {z z' : Str} {k : ℕ} (hz : z <+: z') (hk : k ≤ z.length) (hs : s.length ≤ n)
    (h : ∀ m < n, ∀ t, dec w m t → (∀ s ∈ t.1, s.length ≤ k) ∧
      ∀ q s v, (q, s, v) ∈ t.2 → s.length ≤ k) : Fits dec n s z w ↔ Fits dec n s z' w := by
  have h1 {s : Str} (hs : s.length ≤ k) : s <+: z ↔ s <+: z' :=
    ⟨fun h ↦ h.trans hz, fun h ↦ List.prefix_of_prefix_length_le h hz (hs.trans hk)⟩
  refine and_congr (forall₂_congr fun m hm ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
    not_congr (exists_congr fun s ↦ and_congr_right fun hs ↦ h1 ((h m hm t ht).1 s hs)))
    (forall₂_congr fun j hj ↦ forall_congr' fun v ↦ iff_congr Iff.rfl (exists_congr fun m ↦
      and_congr_right fun hm ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun s ↦
        and_congr_right fun hs ↦ h1 ((h m (by omega) t ht).2 j s v hs)))

/-! ### The next level -/

/-- The list `c` of pairs of a label and a set of values is a good choice of successors of the node
`u` at the level `i`, for the values `s` and the string `z`. -/
structure IsNext (B : ℕ → ℕ → Finset ℕ → Prop) (O : List ℕ → Finset ℕ)
    (dec : List ℕ → ℕ → Test → Prop) (e' i : ℕ) (z : Str) (u : List ℕ) (s : List (List ℕ))
    (c : List (ℕ × List ℕ)) : Prop where
  ne : c ≠ []
  nodup : (c.map Prod.fst).Nodup
  sub : ∀ p ∈ c, p.1 ∈ O u
  state : ∀ p ∈ c, (1 : ℝ) ≤ gro (i + 1) *
    mass O (Fits dec (bd (i + 1)) (s ++ [p.2]) z) e' (app u p.1)
  big : ∀ n, B i (n + 1) (O u) → B i n (c.map Prod.fst).toFinset

private theorem vals_subset (h : ReadsT O dec κ E) (j : ℕ) (w : List ℕ) :
    vals dec z j w ⊆ {v | v < Num.P j} := by
  rintro v ⟨m, -, t, ht, s, hs, -⟩
  exact (h.level ht hs).2

/-- **The next level.** -/
theorem ReadsT.exists_isNext (h : ReadsT O dec κ E) {B : ℕ → ℕ → Finset ℕ → Prop} (hB : Thins B)
    (hi : 1 ≤ i) (hC : gro i ≤ Num.C i) (hee : e ≤ e') (he : Decided dec (bd i) e)
    (he' : Decided dec (bd (i + 1)) e') (hie : i ≤ e) (hu : u.length = i) (hs : s.length = i)
    (h1 : (1 : ℝ) ≤ gro i * mass O (Fits dec (bd i) s z) e u)
    (h2 : ¬ (1 : ℝ) ≤ 2 * gro i * mass O (New dec (bd i) (bd (i + 1)) z) e' u) :
    ∃ c, IsNext B O dec e' i z u s c := by
  classical
  have hg : (0 : ℝ) < gro i := by exact_mod_cast gro_pos i
  have hib := le_bd i
  have hib' := le_bd (i + 1)
  have hbb := bd_mono (Nat.le_succ i)
  have hst := h.stable_fits (z := z) he (s := s) (by omega)
  have hst' := h.stable_fits (z := z) he' (s := s) (by omega)
  -- the event without the new tests
  have h3 : 1 ≤ 2 * gro i * mass O (Fits dec (bd (i + 1)) s z) e' u := by
    have h4 := mass_le_add (O := O) (G := fun v ↦ Fits dec (bd i) s z v ∧ e' ≤ v.length)
      (H := Fits dec (bd (i + 1)) s z) (s := {()}) (K := fun _ ↦ New dec (bd i) (bd (i + 1)) z)
      (fun v ⟨hv, hl⟩ ↦ by
        by_cases hn : New dec (bd i) (bd (i + 1)) z v
        · exact .inr ⟨(), by simp, hn⟩
        · refine .inl ⟨fun m hm ↦ ?_, hv.2⟩
          rcases Nat.lt_or_ge m (bd i) with hm' | hm'
          · exact hv.1 m hm'
          · obtain ⟨t, ht⟩ := he' v hl m hm
            exact ⟨t, ht, fun ht' ↦ hn ⟨m, hm', hm, t, ht, ht'⟩⟩) e' u
    rw [Finset.sum_singleton, mass_congr_level (H := Fits dec (bd i) s z) (by omega)
      (fun _ hv ↦ and_iff_left hv.ge), mass_eq_of_le hst h.ne hee] at h4
    have h5 := mul_le_mul_of_nonneg_left h4 hg.le
    rw [not_le] at h2
    nlinarith
  -- many labels
  have hcard : (0 : ℝ) < (O u).card := by exact_mod_cast (h.ne u).card_pos
  have hsum := sum_mass hst' h.ne u
  set μ := fun d ↦ mass O (Fits dec (bd (i + 1)) s z) e' (app u d) with hμ
  have h4 := card_large_values (A := O u) (g := μ) (C := 2) (c := 1 / (2 * gro i)) (by norm_num)
    (by positivity) (fun d _ ↦ mass_le_one) (by
      rw [hsum]
      refine mul_le_mul_of_nonneg_right ?_ hcard.le
      rw [div_le_iff₀ (by positivity)]
      linarith)
  set A := (O u).filter fun d ↦ 1 / (2 * (gro i : ℝ)) * (1 - 1 / 2) ≤ μ d with hA
  have h5 : (O u).card ≤ 16 * Num.C i * A.card := by
    have h6 : ((O u).card : ℝ) ≤ 4 * gro i * A.card := by
      have h7 := mul_le_mul_of_nonneg_left h4 (show (0 : ℝ) ≤ 2 * gro i by positivity)
      have h8 : 2 * (gro i : ℝ) * (1 / (2 * gro i) * (O u).card) = (O u).card := by field_simp
      rw [h8] at h7
      linarith
    have h7 : (O u).card ≤ 4 * gro i * A.card := by exact_mod_cast h6
    exact h7.trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul (by norm_num) hC))
  have hAne : A.Nonempty := by
    rw [← Finset.card_pos]
    by_contra h0
    rw [Nat.eq_zero_of_not_pos h0, mul_zero] at h5
    exact absurd (h.ne u).card_pos (not_lt.mpr h5)
  -- the values at the next level
  have key (d : ℕ) (hd : d ∈ A) : ∃ v : List ℕ, (1 : ℝ) ≤ gro (i + 1) *
      mass O (Fits dec (bd (i + 1)) (s ++ [v]) z) e' (app u d) := by
    have hd := (Finset.mem_filter.mp hd).2
    have h6 := mass_le_add (O := O) (G := Fits dec (bd (i + 1)) s z) (H := fun _ ↦ False)
      (s := (Finset.range (Num.P i)).powerset)
      (K := fun U ↦ Fits dec (bd (i + 1)) (s ++ [U.toList]) z) (fun v hv ↦ .inr (by
        have hf : (vals dec z i v).Finite :=
          (Set.finite_lt_nat (Num.P i)).subset (vals_subset h i v)
        refine ⟨hf.toFinset, Finset.mem_powerset.mpr fun x hx ↦ ?_, hv.1, fun j hj x ↦ ?_⟩
        · exact Finset.mem_range.mpr (vals_subset h i v (hf.mem_toFinset.mp hx))
        · rw [List.length_append, List.length_singleton] at hj
          rcases Nat.lt_or_ge j s.length with hj' | hj'
          · rw [List.getElem?_append_left hj']
            exact hv.2 j hj' x
          · obtain rfl : j = s.length := by omega
            simp [hs])) e' (app u d)
    have h7 : mass O (fun _ ↦ False) e' (app u d) = 0 := by
      refine le_antisymm ?_ mass_nonneg
      have := sum_mass_le (O := O) (R := fun _ ↦ (∅ : Set Unit)) (w := 0) (by simp) h.ne {()} e'
        (app u d)
      simpa using this
    rw [h7, zero_add] at h6
    by_contra hc
    push Not at hc
    have h8 : ∑ U ∈ (Finset.range (Num.P i)).powerset,
        mass O (Fits dec (bd (i + 1)) (s ++ [U.toList]) z) e' (app u d) <
          ∑ _U ∈ (Finset.range (Num.P i)).powerset, 1 / (gro (i + 1) : ℝ) := by
      refine Finset.sum_lt_sum_of_nonempty ⟨∅, by simp⟩ fun U _ ↦ ?_
      rw [lt_div_iff₀ (by exact_mod_cast gro_pos _), mul_comm]
      exact hc U.toList
    rw [Finset.sum_const, Finset.card_powerset, Finset.card_range, nsmul_eq_mul, gro] at h8
    have h9 : ((2 ^ Num.P i : ℕ) : ℝ) * (1 / ((4 * 2 ^ Num.P i * gro i : ℕ) : ℝ)) =
        1 / (2 * (gro i : ℝ)) * (1 - 1 / 2) := by
      push_cast
      field_simp
      norm_num
    rw [h9] at h8
    linarith
  choose! v hv using key
  obtain ⟨O₁, hO₁, hne, hb⟩ := hB i hi (O u) A (Finset.filter_subset _ _) hAne h5
  have hmap : (O₁.toList.map fun d ↦ (d, v d)).map Prod.fst = O₁.toList := by
    rw [List.map_map]
    exact List.map_id _
  refine ⟨O₁.toList.map fun d ↦ (d, v d), ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨d, hd⟩ := hne
    exact List.ne_nil_of_mem (List.mem_map.mpr ⟨d, Finset.mem_toList.mpr hd, rfl⟩)
  · rw [hmap]
    exact O₁.nodup_toList
  · intro p hp
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hp
    exact (Finset.mem_filter.mp (hO₁ (Finset.mem_toList.mp hd))).1
  · intro p hp
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hp
    exact hv d (hO₁ (Finset.mem_toList.mp hd))
  · intro n hn
    rw [hmap, Finset.toList_toFinset]
    exact hb n hn

/-- Some node fits the chosen values. -/
theorem IsNext.exists_fits (h : ReadsT O dec κ E) {B : ℕ → ℕ → Finset ℕ → Prop}
    {c : List (ℕ × List ℕ)} (hc : IsNext B O dec e' i z u s c) {p : ℕ × List ℕ} (hp : p ∈ c) :
    ∃ w, Fits dec (bd (i + 1)) (s ++ [p.2]) z w := by
  by_contra hc'
  push Not at hc'
  have h2 := sum_mass_le (O := O) (R := fun w ↦ {_x : Unit | Fits dec (bd (i + 1)) (s ++ [p.2]) z
    w}) (w := 0) (fun w ↦ by simp [hc' w]) h.ne {()} e' (app u p.1)
  rw [Finset.sum_singleton] at h2
  have h3 : mass O (Fits dec (bd (i + 1)) (s ++ [p.2]) z) e' (app u p.1) = 0 :=
    le_antisymm (by exact_mod_cast h2) mass_nonneg
  have h4 := hc.state p hp
  rw [h3, mul_zero] at h4
  norm_num at h4

/-- The values which are chosen are values of a node, so there are few of them. -/
theorem IsNext.encard_le (h : ReadsT O dec κ E) {B : ℕ → ℕ → Finset ℕ → Prop}
    {c : List (ℕ × List ℕ)} (hc : IsNext B O dec e' i z u s c) (hs : s.length = i) (hi : E ≤ i)
    {p : ℕ × List ℕ} (hp : p ∈ c) :
    {v | v ∈ p.2}.encard ≤ ((i + 1) * width E i : ℕ) := by
  obtain ⟨w, hw⟩ := hc.exists_fits h hp
  have h2 : {v | v ∈ p.2} ⊆ ⋃ m ∈ Finset.range (i + 1), {v | ∃ t, dec w m t ∧ v ∈ fib t i z} := by
    intro v hv
    obtain ⟨m, hm, t, ht, h'⟩ := (hw.2 i (by simp [hs]) v).mp (by
      rw [← hs, List.getElem?_concat_length]
      exact hv)
    exact Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega))) ⟨t, ht, h'⟩
  refine (Set.encard_le_encard h2).trans ((Finset.set_encard_biUnion_le _ _).trans ?_)
  refine (Finset.sum_le_card_nsmul _ _ (width E i : ℕ∞) fun m _ ↦ ?_).trans_eq (by simp)
  by_cases ht : ∃ t, dec w m t
  · obtain ⟨t, ht⟩ := ht
    refine (Set.encard_le_encard ?_).trans (h.width ht i hi z)
    rintro v ⟨t', ht', hv⟩
    exact h.unique ht' ht ▸ hv
  · have : {v | ∃ t, dec w m t ∧ v ∈ fib t i z} = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun v ⟨t, h', _⟩ ↦ ht ⟨t, h'⟩
    rw [this, Set.encard_empty]
    exact zero_le

/-! ### The strings which meet the next tests -/

/-- The next tests meet `z` with a measure which is not small, above some node. -/
def Meets (O : List ℕ → Finset ℕ) (dec : List ℕ → ℕ → Test → Prop) (e' i : ℕ) (z : Str) : Prop :=
  ∃ u, Full u ∧ u.length = i ∧ (1 : ℝ) ≤ 2 * gro i * mass O (New dec (bd i) (bd (i + 1)) z) e' u

private theorem weight_level_eq {k : ℕ} {T : Finset Str} (hT : ∀ z ∈ T, z.length = k) :
    weight {z | z ∈ T} = T.card * 2⁻¹ ^ k := by
  classical
  unfold weight
  refine (tsum_eq_sum (s := T) fun z hz ↦ Set.indicator_of_notMem hz _).trans ?_
  rw [Finset.sum_congr rfl fun z hz ↦ (Set.indicator_of_mem (s := (T : Set Str)) hz _).trans
    (by rw [hT z hz]), Finset.sum_const, nsmul_eq_mul]

/-- **Few strings meet the next tests.** -/
theorem ReadsT.weight_meets_le (h : ReadsT O dec κ E) (hκ : κ ≤ 2 ^ i) {k : ℕ}
    (hk : bd i ≤ k) : weight {z | z.length = k ∧ Meets O dec e' i z} ≤ 2⁻¹ ^ i := by
  classical
  have hib := le_bd i
  have hf : {z : Str | z.length = k}.Finite := List.finite_length_eq _ _
  let Z (u : List ℕ) : Finset Str := hf.toFinset.filter fun z ↦
    (1 : ℝ) ≤ 2 * gro i * mass O (New dec (bd i) (bd (i + 1)) z) e' u
  -- the strings which meet the tests of one node
  have h1 (w : List ℕ) : {z : Str | z.length = k ∧ New dec (bd i) (bd (i + 1)) z w}.encard ≤
      (2 ^ (k + i + 1 - bd i) : ℕ) := by
    have hf' := hf.subset (t := {z : Str | z.length = k ∧ New dec (bd i) (bd (i + 1)) z w})
      fun z hz ↦ hz.1
    have h2 : weight {z : Str | z.length = k ∧ New dec (bd i) (bd (i + 1)) z w} ≤
        2 ^ i * (2 * 2⁻¹ ^ bd i) := by
      have h3 : {z : Str | z.length = k ∧ New dec (bd i) (bd (i + 1)) z w} ⊆
          ⋃ m : ℕ, {z | z.length = k ∧ ∃ s ∈ {s | ∃ t, dec w (m + bd i) t ∧ s ∈ t.1}, s <+: z} := by
        rintro z ⟨hz, m, h1, -, t, ht, s, hs, hsz⟩
        exact Set.mem_iUnion.mpr ⟨m - bd i, hz, s, ⟨t, by rwa [Nat.sub_add_cancel h1], hs⟩, hsz⟩
      refine (weight_mono h3).trans ((weight_iUnion_le _).trans ?_)
      calc _ ≤ ∑' m : ℕ, (κ : ℝ≥0∞) * 2⁻¹ ^ (m + bd i) := by
            refine tsum_le_tsum fun m ↦ (weight_cone_le k _).trans ?_
            by_cases ht : ∃ t, dec w (m + bd i) t
            · obtain ⟨t, ht⟩ := ht
              refine (weight_mono ?_).trans (h.light ht)
              rintro s ⟨t', ht', hs⟩
              exact h.unique ht' ht ▸ hs
            · have : {s : Str | ∃ t, dec w (m + bd i) t ∧ s ∈ t.1} = ∅ :=
                Set.eq_empty_iff_forall_notMem.mpr fun v ⟨t, h', _⟩ ↦ ht ⟨t, h'⟩
              rw [this]
              simp [weight]
        _ = κ * (2 * 2⁻¹ ^ bd i) := by
            simp only [pow_add]
            rw [ENNReal.tsum_mul_left, ENNReal.tsum_mul_right, ENNReal.tsum_geometric,
              ENNReal.one_sub_inv_two, inv_inv]
        _ ≤ _ := by gcongr; exact_mod_cast hκ
    have h4 : {z | z ∈ hf'.toFinset} = {z : Str | z.length = k ∧
      New dec (bd i) (bd (i + 1)) z w} := by simp
    rw [← h4, weight_level_eq (k := k) fun z hz ↦ (hf'.mem_toFinset.mp hz).1] at h2
    rw [hf'.encard_eq_coe_toFinset_card, Nat.cast_le]
    have h5 : (hf'.toFinset.card : ℝ≥0∞) ≤ 2 ^ (k + i + 1 - bd i) := by
      have h6 := mul_le_mul_left h2 ((2 : ℝ≥0∞) ^ k)
      rw [mul_assoc, ← mul_pow, ENNReal.inv_mul_cancel (by simp) (by simp), one_pow, mul_one] at h6
      refine h6.trans_eq ?_
      have h7 : (2 : ℝ≥0∞) ^ k = 2 ^ (k - bd i) * 2 ^ bd i := by rw [← pow_add]; congr 1; omega
      calc (2 : ℝ≥0∞) ^ i * (2 * 2⁻¹ ^ bd i) * 2 ^ k
          = 2 ^ i * 2 * 2 ^ (k - bd i) * (2⁻¹ * 2) ^ bd i := by rw [h7, mul_pow]; ring
        _ = _ := by
          rw [ENNReal.inv_mul_cancel (by simp) (by simp), one_pow, mul_one, ← pow_succ, ← pow_add]
          congr 1
          omega
    exact_mod_cast h5
  -- the strings with a large measure above one node
  have h2 (u : List ℕ) : (Z u).card ≤ 2 * gro i * 2 ^ (k + i + 1 - bd i) := by
    have h3 := sum_mass_le (O := O) h1 h.ne (Z u) e' u
    have h4 : ((Z u).card : ℝ) ≤ 2 * gro i * ∑ z ∈ Z u,
        mass O (fun v ↦ z ∈ {z : Str | z.length = k ∧ New dec (bd i) (bd (i + 1)) z v}) e' u := by
      rw [Finset.mul_sum, ← nsmul_one, ← Finset.sum_const]
      refine Finset.sum_le_sum fun z hz ↦ ?_
      obtain ⟨h5, h6⟩ := Finset.mem_filter.mp hz
      have h5 : z.length = k := hf.mem_toFinset.mp h5
      simpa [h5] using h6
    have h5 := h4.trans (mul_le_mul_of_nonneg_left h3 (by positivity))
    exact_mod_cast h5
  -- all nodes
  have hfu : {u : List ℕ | Full u ∧ u.length = i}.Finite := Set.encard_ne_top_iff.mp
    (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (encard_full_le i))
  have h3 : {z : Str | z.length = k ∧ Meets O dec e' i z} ⊆ {z | z ∈ hfu.toFinset.biUnion Z} := by
    rintro z ⟨hz, u, hu, hl, h'⟩
    exact Finset.mem_biUnion.mpr ⟨u, hfu.mem_toFinset.mpr ⟨hu, hl⟩, Finset.mem_filter.mpr
      ⟨hf.mem_toFinset.mpr hz, h'⟩⟩
  refine (weight_mono h3).trans ?_
  rw [weight_level_eq (k := k) fun z hz ↦ by
    obtain ⟨u, -, hz⟩ := Finset.mem_biUnion.mp hz
    exact hf.mem_toFinset.mp (Finset.mem_filter.mp hz).1]
  have h4 : (hfu.toFinset.biUnion Z).card ≤ 2 ^ (k - i) := by
    have h5 : hfu.toFinset.card ≤ nod i := by
      have := encard_full_le i
      rw [hfu.encard_eq_coe_toFinset_card, Nat.cast_le] at this
      exact this
    refine Finset.card_biUnion_le.trans ((Finset.sum_le_card_nsmul _ _ _ fun u _ ↦ h2 u).trans ?_)
    rw [smul_eq_mul]
    refine (Nat.mul_le_mul_right _ h5).trans ?_
    have h6 := Nat.mul_le_mul_right (2 ^ (k + i + 1 - bd i)) (le_two_pow_bd i)
    have h7 : 2 ^ bd i * 2 ^ (k + i + 1 - bd i) = 2 ^ (k - i) * 2 ^ (2 * i + 1) := by
      rw [← pow_add, ← pow_add]
      congr 1
      omega
    rw [h7] at h6
    refine Nat.le_of_mul_le_mul_right (c := 2 ^ (2 * i + 1)) (le_trans (le_of_eq ?_) h6)
      (by positivity)
    ring
  calc ((hfu.toFinset.biUnion Z).card : ℝ≥0∞) * 2⁻¹ ^ k ≤ 2 ^ (k - i) * 2⁻¹ ^ k := by
        gcongr
        exact_mod_cast h4
    _ = (2 * 2⁻¹) ^ (k - i) * 2⁻¹ ^ i := by
        rw [mul_pow, mul_assoc, ← pow_add]
        congr 2
        omega
    _ = _ := by rw [ENNReal.mul_inv_cancel (by simp) (by simp), one_pow, one_mul]

end TopologyByExample.Forcing.MeasuredQSet
