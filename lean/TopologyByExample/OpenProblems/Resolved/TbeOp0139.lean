/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import Mathlib.Combinatorics.Hindman
public import Mathlib.Topology.Algebra.Semigroup

/-!
# A continuous homomorphism from `βℕ` into `ℕ*` that is nonconstant on the positive integers

We disprove the catalogue statement
`VanDouwenStraussNontrivialContinuousHomBetaNatToRemainder` (TBE-OP-0139) in a strong form:
there is a continuous homomorphism `φ` from `βℕ` into `ℕ*` with `φ (pure 1) ≠ φ (pure 2)`, so it
is not constant even on the positive integers. The image of `pure 1` is a free ultrafilter `a`
with `a ≠ a + a = (a + a) + a`.

The construction adapts the null semigroups of Y. Zelenyuk and Yu. Zelenyuk, *Direct products of
null semigroups and rectangular bands in `βℕ`*. One finds free ultrafilters `r`, `a`, `b` such
that `r` is an identity on `{r, a, b}` and every sum of two elements of `{a, b}` equals `b`. The
map sends `pure 0` to `r`, `pure 1` to `a` and every other point to `b`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0139

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.SetTheory

attribute [local instance] Ultrafilter.add Ultrafilter.addSemigroup

/-! ### Binary supports -/

/-- Every binary digit of `n` sits at a position satisfying `P`. -/
private def Supp (P : ℕ → Prop) : Set ℕ := {n | ∀ i, n.testBit i = true → P i}

/-- Some binary digit of `n` sits at an odd position. -/
private def Odds : Set ℕ := {n | ∃ i, Odd i ∧ n.testBit i = true}

/-- Positive multiples of `2 ^ k`. -/
private def Tail (k : ℕ) : Set ℕ := {n | 2 ^ k ∣ n ∧ 0 < n}

/-- The highest binary digit of `n` at a position `≡ 2 (mod 4)` exists and belongs to the `i`-th
block of such positions. -/
private def Top (i n : ℕ) : Prop :=
  ∃ k, n.testBit k = true ∧ k % 4 = 2 ∧ (Nat.unpair (k / 4)).1 = i ∧
    ∀ l, n.testBit l = true → l % 4 = 2 → l ≤ k

private theorem testBit_add_of_dvd {m n k : ℕ} (hm : m < 2 ^ k) (hn : 2 ^ k ∣ n) (i : ℕ) :
    (m + n).testBit i = (m.testBit i || n.testBit i) := by
  obtain ⟨a, rfl⟩ := hn
  rw [add_comm, Nat.testBit_two_pow_mul_add a hm, Nat.testBit_two_pow_mul]
  by_cases h : i < k
  · simp [h, Nat.not_le.2 h]
  · have : m.testBit i = false :=
      Nat.testBit_lt_two_pow (hm.trans_le (Nat.pow_le_pow_right two_pos (not_lt.1 h)))
    simp [h, not_lt.1 h, this]

private theorem le_of_testBit_of_dvd {n k i : ℕ} (hn : 2 ^ k ∣ n) (hi : n.testBit i = true) :
    k ≤ i := by
  obtain ⟨a, rfl⟩ := hn
  rw [Nat.testBit_two_pow_mul, Bool.and_eq_true, decide_eq_true_eq] at hi
  exact hi.1

private theorem lt_of_testBit_of_lt {m k i : ℕ} (hm : m < 2 ^ k) (hi : m.testBit i = true) :
    i < k :=
  (Nat.pow_lt_pow_iff_right one_lt_two).1 ((Nat.ge_two_pow_of_testBit hi).trans_lt hm)

private theorem Top.unique {i j n : ℕ} (hi : Top i n) (hj : Top j n) : i = j := by
  obtain ⟨k, hk, hk4, hki, hkmax⟩ := hi
  obtain ⟨l, hl, hl4, hlj, hlmax⟩ := hj
  obtain rfl : k = l := le_antisymm (hlmax k hk hk4) (hkmax l hl hl4)
  exact hki.symm.trans hlj

/-- Adding smaller digits does not change the highest marked digit. -/
private theorem Top.add_low {i m n k : ℕ} (h : Top i n) (hm : m < 2 ^ k) (hn : 2 ^ k ∣ n) :
    Top i (m + n) := by
  obtain ⟨p, hp, hp4, hpi, hmax⟩ := h
  refine ⟨p, by rw [testBit_add_of_dvd hm hn, hp, Bool.or_true], hp4, hpi, fun l hl hl4 ↦ ?_⟩
  rw [testBit_add_of_dvd hm hn, Bool.or_eq_true] at hl
  rcases hl with hl | hl
  · exact (lt_of_testBit_of_lt hm hl).le.trans (le_of_testBit_of_dvd hn hp)
  · exact hmax l hl hl4

/-- Adding digits at positions divisible by four does not change the highest marked digit. -/
private theorem Top.add_high {i m n k : ℕ} (h : Top i m) (hm : m < 2 ^ k) (hn : 2 ^ k ∣ n)
    (hn4 : n ∈ Supp fun j ↦ j % 4 = 0) : Top i (m + n) := by
  obtain ⟨p, hp, hp4, hpi, hmax⟩ := h
  refine ⟨p, by rw [testBit_add_of_dvd hm hn, hp, Bool.true_or], hp4, hpi, fun l hl hl4 ↦ ?_⟩
  rw [testBit_add_of_dvd hm hn, Bool.or_eq_true] at hl
  rcases hl with hl | hl
  · exact hmax l hl hl4
  · have := hn4 l hl
    lia

/-! ### The semigroup of ultrafilters -/

/-- The ultrafilters concentrating on every `Tail k`. -/
private def H : Set (Ultrafilter ℕ) := {p | ∀ k, Tail k ∈ p}

private theorem mem_add_iff (p q : Ultrafilter ℕ) (A : Set ℕ) :
    A ∈ p + q ↔ ∀ᶠ m in (p : Filter ℕ), ∀ᶠ n in (q : Filter ℕ), m + n ∈ A :=
  Ultrafilter.eventually_add p q (· ∈ A)

private theorem add_mem_H {p q : Ultrafilter ℕ} (hp : p ∈ H) (hq : q ∈ H) : p + q ∈ H := by
  intro k
  rw [mem_add_iff]
  filter_upwards [hp k] with m hm
  filter_upwards [hq k] with n hn
  exact ⟨dvd_add hm.1 hn.1, Nat.add_pos_left hm.2 _⟩

private theorem add_mem_Supp {P : ℕ → Prop} {p q : Ultrafilter ℕ} (hp : Supp P ∈ p) (hq : q ∈ H)
    (hq' : Supp P ∈ q) : Supp P ∈ p + q := by
  rw [mem_add_iff]
  filter_upwards [hp] with m hm
  filter_upwards [hq m, hq'] with n hn hn' i hi
  rw [testBit_add_of_dvd Nat.lt_two_pow_self hn.1, Bool.or_eq_true] at hi
  exact hi.elim (hm i) (hn' i)

private theorem add_mem_Odds_right {p q : Ultrafilter ℕ} (hq : q ∈ H) (hq' : Odds ∈ q) :
    Odds ∈ p + q := by
  rw [mem_add_iff]
  refine Eventually.of_forall fun m ↦ ?_
  filter_upwards [hq m, hq'] with n hn hn'
  obtain ⟨i, hi, hb⟩ := hn'
  exact ⟨i, hi, by rw [testBit_add_of_dvd Nat.lt_two_pow_self hn.1, hb, Bool.or_true]⟩

private theorem add_mem_Odds_left {p q : Ultrafilter ℕ} (hp : Odds ∈ p) (hq : q ∈ H) :
    Odds ∈ p + q := by
  rw [mem_add_iff]
  filter_upwards [hp] with m hm
  filter_upwards [hq m] with n hn
  obtain ⟨i, hi, hb⟩ := hm
  exact ⟨i, hi, by rw [testBit_add_of_dvd Nat.lt_two_pow_self hn.1, hb, Bool.true_or]⟩

private theorem add_mem_Top_right {i : ℕ} {p q : Ultrafilter ℕ} (hq : q ∈ H)
    (hq' : {n | Top i n} ∈ q) : {n | Top i n} ∈ p + q := by
  rw [mem_add_iff]
  refine Eventually.of_forall fun m ↦ ?_
  filter_upwards [hq m, hq'] with n hn hn'
  exact Top.add_low hn' Nat.lt_two_pow_self hn.1

private theorem add_mem_Top_left {i : ℕ} {p q : Ultrafilter ℕ} (hp : {n | Top i n} ∈ p)
    (hq : q ∈ H) (hq' : Supp (fun j ↦ j % 4 = 0) ∈ q) : {n | Top i n} ∈ p + q := by
  rw [mem_add_iff]
  filter_upwards [hp] with m hm
  filter_upwards [hq m, hq'] with n hn hn'
  exact Top.add_high hm Nat.lt_two_pow_self hn.1 hn'

private theorem isClosed_H : IsClosed H := by
  have : H = ⋂ k, {p : Ultrafilter ℕ | Tail k ∈ p} := by
    ext p
    simp [H]
  rw [this]
  exact isClosed_iInter fun k ↦ ultrafilter_isClosed_basic _

/-- The members of `H` supported on positions satisfying `P`. -/
private def HS (P : ℕ → Prop) : Set (Ultrafilter ℕ) := H ∩ {p | Supp P ∈ p}

private theorem isCompact_HS (P : ℕ → Prop) : IsCompact (HS P) :=
  (isClosed_H.inter (ultrafilter_isClosed_basic _)).isCompact

private theorem add_mem_HS {P : ℕ → Prop} {p q : Ultrafilter ℕ} (hp : p ∈ HS P) (hq : q ∈ HS P) :
    p + q ∈ HS P :=
  ⟨add_mem_H hp.1 hq.1, add_mem_Supp hp.2 hq.1 hq.2⟩

/-- A sequence tending to infinity in the 2-adic sense yields a point of `H`. -/
private theorem exists_mem_H (s : ℕ → ℕ) (hs : ∀ k j, k ≤ j → s j ∈ Tail k) (A : Set ℕ)
    (hA : ∀ j, s j ∈ A) : ∃ p ∈ H, A ∈ p := by
  refine ⟨Ultrafilter.of (map s atTop), fun k ↦ ?_, ?_⟩
  · apply Ultrafilter.of_le
    exact mem_map.2 (mem_atTop_sets.2 ⟨k, fun j hj ↦ hs k j hj⟩)
  · apply Ultrafilter.of_le
    exact mem_map.2 (univ_mem' hA)

private theorem two_pow_mem_Tail {k j : ℕ} (h : k ≤ j) : 2 ^ j ∈ Tail k :=
  ⟨pow_dvd_pow 2 h, Nat.two_pow_pos j⟩

private theorem two_pow_mem_Supp {P : ℕ → Prop} {j : ℕ} (h : P j) : 2 ^ j ∈ Supp P := by
  intro i hi
  rw [Nat.testBit_two_pow, decide_eq_true_eq] at hi
  exact hi ▸ h

private theorem exists_idempotent_fours :
    ∃ r ∈ HS (fun j ↦ j % 4 = 0), r + r = r := by
  have hne : (HS fun j ↦ j % 4 = 0).Nonempty := by
    obtain ⟨p, hp, hp'⟩ := exists_mem_H (fun j ↦ 2 ^ (4 * j))
      (fun k j h ↦ two_pow_mem_Tail (by lia)) (Supp fun j ↦ j % 4 = 0)
      (fun j ↦ two_pow_mem_Supp (by lia))
    exact ⟨p, hp, hp'⟩
  exact exists_idempotent_in_compact_add_subsemigroup Ultrafilter.continuous_add_left _ hne
    (isCompact_HS _) fun p hp q hq ↦ add_mem_HS hp hq

/-- The `i`-th sequence of marked powers of two. -/
private theorem exists_marker (i : ℕ) : ∃ u ∈ HS Even, {n | Top i n} ∈ u := by
  have hmark : ∀ t, Top i (2 ^ (4 * Nat.pair i t + 2)) := by
    intro t
    refine ⟨_, Nat.testBit_two_pow_self, by lia, ?_, fun l hl _ ↦ ?_⟩
    · have : (4 * Nat.pair i t + 2) / 4 = Nat.pair i t := by lia
      rw [this, Nat.unpair_pair]
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at hl
      exact hl.ge
  obtain ⟨u, hu, hu'⟩ := exists_mem_H (fun t ↦ 2 ^ (4 * Nat.pair i t + 2))
    (fun k t h ↦ two_pow_mem_Tail (by have := Nat.right_le_pair i t; lia))
    (Supp Even ∩ {n | Top i n})
    (fun t ↦ ⟨two_pow_mem_Supp ⟨2 * Nat.pair i t + 1, by lia⟩, hmark t⟩)
  exact ⟨u, ⟨hu, mem_of_superset hu' Set.inter_subset_left⟩,
    mem_of_superset hu' Set.inter_subset_right⟩

/-- A minimal closed left ideal yields an idempotent `e` absorbing `r` such that every `u` has a
left multiplier `s` with `s + u + e = e`. -/
private theorem exists_minimal_idempotent {r : Ultrafilter ℕ} (hr : r ∈ HS Even)
    (hrr : r + r = r) : ∃ e ∈ HS Even, e + e = e ∧ r + e = e ∧ e + r = e ∧
      ∀ u ∈ HS Even, ∃ s ∈ HS Even, s + u + e = e := by
  set E := HS Even with hE
  set J : Set (Ultrafilter ℕ) := (· + r) '' E with hJ
  set 𝒮 : Set (Set (Ultrafilter ℕ)) :=
    {L | L ⊆ J ∧ IsClosed L ∧ L.Nonempty ∧ ∀ a ∈ E, ∀ b ∈ L, a + b ∈ L} with h𝒮
  have hJE : J ⊆ E := by
    rintro _ ⟨a, ha, rfl⟩
    exact add_mem_HS ha hr
  have hideal : ∀ x ∈ E, (· + x) '' E ∈ 𝒮 ↔ (· + x) '' E ⊆ J := by
    intro x _
    refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, ?_, ⟨_, r, hr, rfl⟩, ?_⟩⟩
    · exact ((isCompact_HS _).image (Ultrafilter.continuous_add_left x)).isClosed
    · rintro a ha _ ⟨b, hb, rfl⟩
      exact ⟨a + b, add_mem_HS ha hb, add_assoc a b x⟩
  have hJ𝒮 : J ∈ 𝒮 := (hideal r hr).2 subset_rfl
  obtain ⟨L, -, hL⟩ := zorn_superset_nonempty 𝒮 (fun c hc hchain hcne ↦ by
    have : Nonempty c := hcne.to_subtype
    refine ⟨⋂₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs ↦ Set.sInter_subset_of_mem hs⟩
    · obtain ⟨s, hs⟩ := hcne
      exact (Set.sInter_subset_of_mem hs).trans (hc hs).1
    · exact isClosed_sInter fun s hs ↦ (hc hs).2.1
    · have hdir : Directed (· ⊇ ·) ((↑) : c → Set (Ultrafilter ℕ)) := fun x y ↦
        (hchain.total x.property y.property).elim (fun h ↦ ⟨x, subset_rfl, h⟩)
          fun h ↦ ⟨y, h, subset_rfl⟩
      rw [Set.sInter_eq_iInter]
      exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hdir
        (fun s ↦ (hc s.property).2.2.1) (fun s ↦ (hc s.property).2.1.isCompact)
        fun s ↦ (hc s.property).2.1
    · exact fun a ha b hb s hs ↦ (hc hs).2.2.2 a ha b (hb s hs)) J hJ𝒮
  obtain ⟨hLJ, hLc, hLne, hLid⟩ := hL.prop
  obtain ⟨d, hdL, hdd⟩ := exists_idempotent_in_compact_add_subsemigroup
    Ultrafilter.continuous_add_left L hLne hLc.isCompact
    fun a ha b hb ↦ hLid a (hJE (hLJ ha)) b hb
  have hdr : d + r = d := by
    obtain ⟨h, -, rfl⟩ := hLJ hdL
    change h + r + r = h + r
    rw [add_assoc, hrr]
  have heL : r + d ∈ L := hLid r hr d hdL
  have hee : r + d + (r + d) = r + d := by
    rw [add_assoc, ← add_assoc d, hdr, hdd]
  refine ⟨r + d, hJE (hLJ heL), hee, by rw [← add_assoc, hrr], by rw [add_assoc, hdr],
    fun u hu ↦ ?_⟩
  have huL : u + (r + d) ∈ L := hLid u hu _ heL
  have hsub : (· + (u + (r + d))) '' E ⊆ L := by
    rintro _ ⟨a, ha, rfl⟩
    exact hLid a ha _ huL
  have hmem := (hideal _ (hJE (hLJ huL))).2 (hsub.trans hLJ)
  obtain ⟨s, hs, hse⟩ := hL.le_of_le hmem hsub heL
  exact ⟨s, hs, by rw [add_assoc]; exact hse⟩

/-! ### The sequence of translates -/

private theorem mem_bind_iff (F : Ultrafilter ℕ) (g : ℕ → Ultrafilter ℕ) (A : Set ℕ) :
    A ∈ F.bind g ↔ ∀ᶠ i in (F : Filter ℕ), A ∈ g i :=
  Iff.rfl

private theorem bind_add (F : Ultrafilter ℕ) (g : ℕ → Ultrafilter ℕ) (p : Ultrafilter ℕ) :
    F.bind g + p = F.bind fun i ↦ g i + p := by
  ext A
  rw [mem_bind_iff, mem_add_iff]
  simp only [mem_add_iff]
  exact Filter.eventually_bind

private theorem bind_const (F g : Ultrafilter ℕ) : F.bind (fun _ ↦ g) = g := by
  ext A
  rw [mem_bind_iff]
  exact eventually_const

open Classical in
/-- The block containing the highest marked digit, with default value `0`. -/
private noncomputable def block (n : ℕ) : ℕ := if h : ∃ i, Top i n then h.choose else 0

private theorem block_eq {i n : ℕ} (h : Top i n) : block n = i := by
  have h' : ∃ i, Top i n := ⟨i, h⟩
  rw [block, dite_eq_left h']
  exact h'.choose_spec.unique h

/-- The retraction reading off the digits below the position given by `block`. -/
private noncomputable def retract (n : ℕ) : ℕ := n % 2 ^ block n

/-- If `q` concentrates, for large `i`, on the `i`-th block and on multiples of `2 ^ i`, then
`p ↦ p + q` has a left inverse. -/
private theorem map_retract_add (p : Ultrafilter ℕ) (g : ℕ → Ultrafilter ℕ) (hg : ∀ i, g i ∈ H)
    (hg' : ∀ i, {n | Top i n} ∈ g i) :
    (p + (hyperfilter ℕ).bind g).map retract = p := by
  have key : ∀ m, ∀ᶠ n in ((hyperfilter ℕ).bind g : Filter ℕ), retract (m + n) = m := by
    intro m
    change {n | retract (m + n) = m} ∈ (hyperfilter ℕ).bind g
    rw [mem_bind_iff]
    refine Nat.hyperfilter_le_atTop ((eventually_ge_atTop m).mono fun i hi ↦ ?_)
    have hm : m < 2 ^ i := Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_right two_pos hi)
    filter_upwards [hg i i, hg' i] with n hn hn'
    change (m + n) % 2 ^ block (m + n) = m
    rw [block_eq (Top.add_low hn' hm hn.1), Nat.add_mod, Nat.mod_eq_zero_of_dvd hn.1,
      add_zero, Nat.mod_mod, Nat.mod_eq_of_lt hm]
  ext A
  rw [Ultrafilter.mem_map, mem_add_iff]
  have : ∀ m, (∀ᶠ n in ((hyperfilter ℕ).bind g : Filter ℕ), m + n ∈ retract ⁻¹' A) ↔ m ∈ A := by
    intro m
    rw [← eventually_const (f := ((hyperfilter ℕ).bind g : Filter ℕ)) (p := m ∈ A)]
    refine eventually_congr ((key m).mono fun n hn ↦ ?_)
    rw [Set.mem_preimage, hn]
  simp only [this]
  rfl

/-- The three-element semigroup: an identity `r` adjoined to a two-element null semigroup. -/
private theorem exists_triple : ∃ r a b : Ultrafilter ℕ, r ∈ H ∧ a ∈ H ∧ b ∈ H ∧
    a ≠ b ∧ r + r = r ∧ r + a = a ∧ a + r = a ∧ r + b = b ∧ b + r = b ∧
    a + a = b ∧ a + b = b ∧ b + a = b ∧ b + b = b := by
  obtain ⟨r, hr4, hrr⟩ := exists_idempotent_fours
  have hrE : r ∈ HS Even := ⟨hr4.1, mem_of_superset hr4.2 fun n hn i hi ↦
    Nat.even_iff.2 (by have := hn i hi; lia)⟩
  obtain ⟨e, heE, hee, hre, her, hmin⟩ := exists_minimal_idempotent hrE hrr
  choose u huE huT using exists_marker
  choose s hsE hse using fun i ↦ hmin (u i) (huE i)
  set v : ℕ → Ultrafilter ℕ := fun i ↦ s i + u i + r with hv
  have hvH : ∀ i, v i ∈ H := fun i ↦ add_mem_H (add_mem_H (hsE i).1 (huE i).1) hr4.1
  have hvT : ∀ i, {n | Top i n} ∈ v i := fun i ↦
    add_mem_Top_left (add_mem_Top_right (huE i).1 (huT i)) hr4.1 hr4.2
  have hve : ∀ i, v i + e = e := fun i ↦ by
    change s i + u i + r + e = e
    rw [add_assoc, hre, hse]
  have hvr : ∀ i, v i + r = v i := fun i ↦ by
    change s i + u i + r + r = s i + u i + r
    rw [add_assoc, hrr]
  obtain ⟨w, hwH, hwO⟩ := exists_mem_H (fun j ↦ 2 ^ (2 * j + 1))
    (fun k j h ↦ two_pow_mem_Tail (by lia)) Odds
    (fun j ↦ ⟨2 * j + 1, odd_two_mul_add_one j, Nat.testBit_two_pow_self⟩)
  set I : Set (Ultrafilter ℕ) := (· + (w + e)) '' H with hI
  have hIne : I.Nonempty := ⟨_, e, heE.1, rfl⟩
  have hIc : IsCompact I := isClosed_H.isCompact.image (Ultrafilter.continuous_add_left _)
  obtain ⟨g, ⟨h, hhH, rfl⟩, hgg⟩ := exists_idempotent_in_compact_add_subsemigroup
    Ultrafilter.continuous_add_left I hIne hIc (by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      refine ⟨a + (w + e) + b, add_mem_H (add_mem_H ha (add_mem_H hwH heE.1)) hb, ?_⟩
      simp only [add_assoc])
  set g := h + (w + e) with hg
  have hge : g + e = g := by rw [hg, add_assoc, add_assoc, hee]
  have hgr : g + r = g := by rw [hg, add_assoc, add_assoc, her]
  have hgH : g ∈ H := add_mem_H hhH (add_mem_H hwH heE.1)
  set f := e + g with hf
  have hfH : f ∈ H := add_mem_H heE.1 hgH
  have hff : f + f = f := by rw [hf, add_assoc, ← add_assoc g, hge, hgg]
  have hef : e + f = f := by rw [hf, ← add_assoc, hee]
  have hfe : f + e = f := by rw [hf, add_assoc, hge]
  have hrf : r + f = f := by rw [hf, ← add_assoc, hre]
  have hfr : f + r = f := by rw [hf, add_assoc, hgr]
  have hne : e ≠ f := by
    intro heq
    have hO : Odds ∈ f := by
      have : f = e + h + w + e := by simp only [hf, hg, add_assoc]
      rw [this]
      exact add_mem_Odds_left (add_mem_Odds_right hwH hwO) heE.1
    rw [← heq] at hO
    obtain ⟨n, hn, i, hi, hb⟩ := Ultrafilter.nonempty_of_mem (inter_mem heE.2 hO)
    exact Nat.not_even_iff_odd.2 hi (hn i hb)
  set q := (hyperfilter ℕ).bind fun i ↦ f + v i with hq
  have hqH : q ∈ H := fun k ↦ by
    rw [hq, mem_bind_iff]
    exact Eventually.of_forall fun i ↦ add_mem_H hfH (hvH i) k
  have hqr : q + r = q := by
    rw [hq, bind_add]
    simp only [add_assoc, hvr]
  have hqe : q + e = f := by
    rw [hq, bind_add]
    simp only [add_assoc, hve, hfe]
    exact bind_const _ _
  have hqf : q + f = f := by rw [← hef, ← add_assoc, hqe, hef, hff]
  have hinj : ∀ p : Ultrafilter ℕ, (p + q).map retract = p := fun p ↦
    map_retract_add p _ (fun i ↦ add_mem_H hfH (hvH i))
      fun i ↦ add_mem_Top_right (hvH i) (hvT i)
  have hmul : ∀ x y : Ultrafilter ℕ, q + y = f → x + f = f → x + q + (y + q) = f + q := by
    intro x y hy hx
    rw [add_assoc, ← add_assoc q, hy, ← add_assoc, hx]
  refine ⟨r, e + q, f + q, hr4.1, add_mem_H heE.1 hqH, add_mem_H hfH hqH, ?_, hrr,
    by rw [← add_assoc, hre], by rw [add_assoc, hqr], by rw [← add_assoc, hrf],
    by rw [add_assoc, hqr], hmul e e hqe hef, hmul e f hqf hef, hmul f e hqe hff,
    hmul f f hqf hff⟩
  intro heq
  apply hne
  rw [← hinj e, ← hinj f, heq]

/-! ### The homomorphism -/

private theorem isFree_of_mem_H {p : Ultrafilter ℕ} (hp : p ∈ H) : IsFreeUltrafilter p := by
  change (p : Filter ℕ) ≤ cofinite
  rw [Nat.cofinite_eq_atTop]
  intro A hA
  obtain ⟨a, ha⟩ := mem_atTop_sets.1 hA
  refine mem_of_superset (hp a) fun n hn ↦ ha n ?_
  exact (Nat.lt_two_pow_self.trans_le (Nat.le_of_dvd hn.2 hn.1)).le

private theorem pure_zero_add (q : Ultrafilter ℕ) : pure 0 + q = q := by
  ext A
  rw [mem_add_iff]
  simp

private theorem add_pure_zero (p : Ultrafilter ℕ) : p + pure 0 = p := by
  ext A
  rw [mem_add_iff]
  simp

private theorem eventually_ne_zero {p : Ultrafilter ℕ} (hp : p ≠ pure 0) :
    ∀ᶠ m in (p : Filter ℕ), m ≠ 0 := by
  refine Ultrafilter.eventually_not.2 fun h ↦ hp ?_
  obtain ⟨x, hx, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (Set.finite_singleton 0) h
  rw [Set.mem_singleton_iff.1 hx]

private theorem add_ne_pure {p q : Ultrafilter ℕ} (hp : p ≠ pure 0) (hq : q ≠ pure 0) {k : ℕ}
    (hk : k < 2) : p + q ≠ pure k := by
  intro h
  have h2 : {n : ℕ | 2 ≤ n} ∈ p + q := by
    rw [mem_add_iff]
    filter_upwards [eventually_ne_zero hp] with m hm
    filter_upwards [eventually_ne_zero hq] with n hn
    exact (by lia : 2 ≤ m + n)
  rw [h, Ultrafilter.mem_pure] at h2
  exact hk.not_ge h2

private theorem isClopen_singleton_pure (k : ℕ) : IsClopen ({pure k} : Set (Ultrafilter ℕ)) := by
  have : ({pure k} : Set (Ultrafilter ℕ)) = {p | ({k} : Set ℕ) ∈ p} := by
    ext p
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.2 rfl
    · intro hp
      obtain ⟨x, hx, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (Set.finite_singleton k) hp
      rw [Set.mem_singleton_iff.1 hx]
      rfl
  rw [this]
  exact ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩

/-- There is a continuous homomorphism from `βℕ` into `ℕ*` separating `1` from `2`; the image `a`
of `1` satisfies `a ≠ a + a = (a + a) + a`. -/
theorem strong : ∃ (add : Ultrafilter ℕ → Ultrafilter ℕ → Ultrafilter ℕ)
    (φ : Ultrafilter ℕ → BetaNatRemainder),
    (∀ p q : Ultrafilter ℕ, IsUltrafilterNatAdd p q (add p q)) ∧
    Continuous φ ∧
    (∀ p q : Ultrafilter ℕ, (φ (add p q)).val = add (φ p).val (φ q).val) ∧
    φ (pure 1) ≠ φ (pure 2) ∧
    ∃ a : BetaNatRemainder, a = φ (pure 1) ∧ a.val ≠ add a.val a.val ∧
      add a.val a.val = add (add a.val a.val) a.val := by
  classical
  obtain ⟨r, a, b, hrH, haH, hbH, hab, hrr, hra, har, hrb, hbr, haa, hab', hba, hbb⟩ :=
    exists_triple
  set R : BetaNatRemainder := ⟨r, isFree_of_mem_H hrH⟩ with hR
  set A : BetaNatRemainder := ⟨a, isFree_of_mem_H haH⟩ with hA
  set B : BetaNatRemainder := ⟨b, isFree_of_mem_H hbH⟩ with hB
  set φ : Ultrafilter ℕ → BetaNatRemainder := fun p ↦
    if p = pure 0 then R else if p = pure 1 then A else B with hφ
  have h10 : (pure 1 : Ultrafilter ℕ) ≠ pure 0 := fun h ↦
    one_ne_zero (Ultrafilter.pure_injective h)
  have h20 : (pure 2 : Ultrafilter ℕ) ≠ pure 0 := fun h ↦
    two_ne_zero (Ultrafilter.pure_injective h)
  have h21 : (pure 2 : Ultrafilter ℕ) ≠ pure 1 := fun h ↦
    absurd (Ultrafilter.pure_injective h) (by decide)
  have hφ1 : φ (pure 1) = A := by
    simp only [hφ, ite_eq_right h10, ite_true]
  have hφ2 : φ (pure 2) = B := by
    simp only [hφ, ite_eq_right h20, ite_eq_right h21]
  have hcont : Continuous φ := by
    refine continuous_if (fun x hx ↦ ?_) continuous_const.continuousOn
      (Continuous.continuousOn (continuous_if (fun x hx ↦ ?_) continuous_const.continuousOn
        continuous_const.continuousOn))
    · change x ∈ frontier ({pure 0} : Set (Ultrafilter ℕ)) at hx
      rw [(isClopen_singleton_pure 0).frontier_eq] at hx
      exact hx.elim
    · change x ∈ frontier ({pure 1} : Set (Ultrafilter ℕ)) at hx
      rw [(isClopen_singleton_pure 1).frontier_eq] at hx
      exact hx.elim
  have hvals : ∀ p : Ultrafilter ℕ, p ≠ pure 0 → (φ p).val = a ∨ (φ p).val = b := by
    intro p hp
    by_cases h1 : p = pure 1
    · exact Or.inl (by simp only [h1, hφ1, hA])
    · exact Or.inr (by simp only [hφ, ite_eq_right hp, ite_eq_right h1, hB])
  have hunit : ∀ p : Ultrafilter ℕ, r + (φ p).val = (φ p).val ∧ (φ p).val + r = (φ p).val := by
    intro p
    by_cases hp : p = pure 0
    · have : (φ p).val = r := by simp only [hφ, ite_eq_left hp, hR]
      rw [this]
      exact ⟨hrr, hrr⟩
    · rcases hvals p hp with h | h <;> rw [h]
      exacts [⟨hra, har⟩, ⟨hrb, hbr⟩]
  have hzero : (φ (pure 0)).val = r := by simp only [hφ, ite_true, hR]
  have hhom : ∀ p q : Ultrafilter ℕ, (φ (p + q)).val = (φ p).val + (φ q).val := by
    intro p q
    by_cases hp : p = pure 0
    · rw [hp, pure_zero_add, hzero, (hunit q).1]
    by_cases hq : q = pure 0
    · rw [hq, add_pure_zero, hzero, (hunit p).2]
    have hb : (φ (p + q)).val = b := by
      have h0 : p + q ≠ pure 0 := add_ne_pure hp hq two_pos
      have h1 : p + q ≠ pure 1 := add_ne_pure hp hq one_lt_two
      simp only [hφ, ite_eq_right h0, ite_eq_right h1, hB]
    rw [hb]
    rcases hvals p hp with h | h <;> rcases hvals q hq with h' | h' <;> rw [h, h']
    exacts [haa.symm, hab'.symm, hba.symm, hbb.symm]
  refine ⟨(· + ·), φ, fun p q C ↦ mem_add_iff p q C, hcont, hhom, ?_, A, hφ1.symm, ?_, ?_⟩
  · rw [hφ1, hφ2]
    exact fun h ↦ hab (congrArg Subtype.val h)
  · change a ≠ a + a
    rw [haa]
    exact hab
  · change a + a = a + a + a
    rw [haa, hba]

theorem disproved : ¬ VanDouwenStraussNontrivialContinuousHomBetaNatToRemainder := by
  intro hyp
  obtain ⟨add, φ, hadd, hcont, hhom, hne, -⟩ := strong
  exact hne (hyp add hadd φ hcont hhom (pure 1) (pure 2))

end TopologyByExample.OpenProblems.Resolved.TbeOp0139
