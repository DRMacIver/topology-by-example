/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Stages
public import Mathlib.Data.Set.Card
public import Mathlib.Order.Filter.AtTopBot.Basic
import TopologyByExample.Theorems.FanGuessing.Colouring
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Levels at which the members of a fan leave a point

Let a fan be announced at the stage `d`. The *levels* of the fan at a point `p` are the numbers `n`
such that some trace of the fan agrees with `p` on the finite set `n` of the stage `d` and not on
the next one. At a later stage `b` we count only those levels for which all points with the given
trace agree with `p` on the part of a finite set of the stage `b` which lies above `d`.

A sequence of fans is *kept* at the stage `b` if every point which has at least `k ^ k` levels in
the fan `k` at the stage `d` has at least `k ^ m` levels at the stage `b`, for all large `k`, and
this for each `m`. We show that the colouring of a stage can be chosen such that countably many
sequences of fans remain kept at the next stage. The base of the stage must have few traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (AgreeBelow)

/-- The point `q` of `X` has a trace in the fan and leaves the point `p` at the level `n`, and all
points of `X` with the same trace agree with `p` on the new part of a finite set. -/
structure Meets (X : Set Point) (D L : ℕ → Finset OmegaOne) (F : Fan) (p : Point) (n : ℕ)
    (q : Point) : Prop where
  mem : q ∈ X
  fan : trace (D F.1) q ∈ F.2
  agree : Agree (D n) q p
  not_agree : ¬ Agree (D (n + 1)) q p
  above : ∀ r ∈ X, Agree (D F.1) r q → Agree (L F.1 \ D F.1) r p

/-- The levels of the fan at the point `p`, from `k` on. -/
@[expose] def levels (X : Set Point) (D L : ℕ → Finset OmegaOne) (F : Fan) (k : ℕ) (p : Point) :
    Set ℕ :=
  {n | k ≤ n ∧ n < F.1 ∧ ∃ q, Meets X D L F p n q}

/-- The traces of the members of `Z` on a finite set. -/
@[expose] def traces (Z : Set Point) (t : Finset OmegaOne) : Finset (Finset OmegaOne) :=
  open Classical in t.powerset.filter fun s ↦ ∃ z ∈ Z, trace t z = s

/-- Almost all finite sets of the stage `d` are the parts below `d` of those of a later stage. -/
@[expose] def Coheres (d : OmegaOne) (D L : ℕ → Finset OmegaOne) : Prop :=
  ∀ᶠ n in atTop, ∀ x, x ∈ D n ↔ x ∈ L n ∧ x < d

/-- The fans are kept at a later stage. -/
@[expose] def Keeps (Y X : Set Point) (D L : ℕ → Finset OmegaOne) (F : ℕ → Fan) : Prop :=
  ∀ m, ∀ᶠ k in atTop, ∀ p ∈ X, k ^ k ≤ (levels Y D D (F k) k p).ncard →
    k ^ m ≤ (levels X D L (F k) k p).ncard

/-- The finite sets of a later stage have few new elements in comparison with the fans. -/
@[expose] def Thin (D L : ℕ → Finset OmegaOne) (F : ℕ → Fan) : Prop :=
  ∀ m, ∀ᶠ k in atTop, k ≤ (F k).1 → (2 ^ #(L (F k).1 \ D (F k).1)) ^ m ≤ k

/-- The set has few traces in comparison with the fans. -/
@[expose] def Slim (Z : Set Point) (L : ℕ → Finset OmegaOne) (F : ℕ → Fan) : Prop :=
  ∀ m, ∀ᶠ k in atTop, k ≤ (F k).1 → #(traces Z (L (F k).1)) ^ m ≤ k

variable {X Y Z : Set Point} {D L : ℕ → Finset OmegaOne} {F : Fan} {p q r z : Point} {k n : ℕ}
  {a d : OmegaOne}

theorem finite_levels : (levels X D L F k p).Finite :=
  (finite_Iio F.1).subset fun _ h ↦ h.2.1

theorem trace_mem_traces (hz : z ∈ Z) (t : Finset OmegaOne) : trace t z ∈ traces Z t := by
  classical
  exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr trace_subset, z, hz, rfl⟩

private theorem agree_of_parts (hc : ∀ n, k ≤ n → ∀ x, x ∈ D n ↔ x ∈ L n ∧ x < d) (hL : Monotone L)
    {N : ℕ} (hkn : k ≤ n) (hn : n ≤ N) (h₁ : Agree (D n) q p) (h₂ : Agree (L N \ D N) q p) :
    Agree (L n) q p := by
  intro x hx
  by_cases h : x < d
  · exact h₁ x ((hc n hkn x).mpr ⟨hx, h⟩)
  · exact h₂ x (Finset.mem_sdiff.mpr
      ⟨hL hn hx, fun h' ↦ h ((hc N (hkn.trans hn) x).mp h').2⟩)

/-! ### The colouring -/

/-- The point `q` leaves the member `z` of the base and at the same time all other members. -/
private structure Selects (X Z : Set Point) (D L : ℕ → Finset OmegaOne) (F : Fan) (z p : Point)
    (n : ℕ) (q : Point) : Prop where
  mem : q ∈ X
  fan : trace (D F.1) q ∈ F.2
  agree : Agree (D n) q z
  not_agree : ¬ Agree (D (n + 1)) q z
  above : ∀ r ∈ X, Agree (D F.1) r q → Agree (L F.1 \ D F.1) r p
  leaves : ∀ z' ∈ Z, ¬ Agree (L (n + 1)) q z'

private theorem Selects.congr {z' p' : Point} (h : Selects X Z D L F z p n q)
    (hD : Monotone D) (hn : n < F.1) (hz : Agree (D F.1) z z')
    (hp : Agree (L F.1 \ D F.1) p p') : Selects X Z D L F z' p' n q :=
  ⟨h.mem, h.fan, h.agree.trans (hz.mono (hD hn.le)),
    fun h' ↦ h.not_agree (h'.trans (hz.symm.mono (hD hn))),
    fun r hr hrq ↦ (h.above r hr hrq).trans hp, h.leaves⟩

private theorem size_bound {k m : ℕ} (hk : 2 ≤ k) :
    2 * ((k + 1) * (k ^ 3 * k ^ m)) ≤ k ^ (m + 6) := by
  have h : 2 * (k + 1) ≤ k ^ 3 := by nlinarith [Nat.mul_le_mul hk hk]
  calc 2 * ((k + 1) * (k ^ 3 * k ^ m)) = 2 * (k + 1) * (k ^ 3 * k ^ m) := by ring
    _ ≤ k ^ 3 * (k ^ 3 * k ^ m) := Nat.mul_le_mul_right _ h
    _ = k ^ (m + 6) := by ring

open Classical in
/-- The numbers at which some point is selected. -/
private def sel (X Z : Set Point) (D L : ℕ → Finset OmegaOne) (F : Fan) (k : ℕ) (z p : Point) :
    Finset ℕ :=
  {n ∈ Finset.Ico k F.1 | ∃ q, Selects X Z D L F z p n q}

/-- Large sets of selected numbers contain many numbers of each colour. -/
private theorem exists_colour {D : ℕ → ℕ → Finset OmegaOne}
    (hD : ∀ i, Monotone (D i)) {d : ℕ → OmegaOne} {F : ℕ → ℕ → Fan}
    (hc : ∀ i, Coheres (d i) (D i) L) (ht : ∀ i, Thin (D i) L (F i))
    (hs : ∀ i, Slim Z L (F i)) {E : ℕ → ℕ → Prop} (hE : ∀ m, ∀ᶠ k in atTop, E m k) :
    ∃ μ : ℕ → ℕ, Tendsto μ atTop atTop ∧ ∃ c : ℕ → Finset OmegaOne → Bool, ∀ᶠ k in atTop,
      2 ≤ k ∧ E (μ k) k ∧ ∀ i ≤ μ k, k ≤ (F i k).1 →
        #(traces Z (L (F i k).1)) ≤ k ∧
        (∀ n, k ≤ n → ∀ x, x ∈ D i n ↔ x ∈ L n ∧ x < d i) ∧
        ∀ z ∈ Z, ∀ p x, k ^ (μ k + 6) ≤ #{n ∈ sel X Z (D i) L (F i k) k z p | n < x} → ∀ j,
          k ^ μ k ≤ {n | n < x ∧ k ≤ n ∧ n < (F i k).1 ∧ ∃ q,
            Selects X Z (D i) L (F i k) z p n q ∧ c (n + 1) (trace (L (n + 1)) q) = j}.ncard := by
  classical
  let P (m k : ℕ) : Prop := 2 ≤ k ∧ m + 1 ≤ k ∧ E m k ∧ ∀ i ∈ Finset.range (m + 1),
    k ≤ (F i k).1 → (#(traces Z (L (F i k).1)) ≤ k ∧
      2 ^ #(L (F i k).1 \ D i (F i k).1) ≤ k) ∧
      ∀ n, k ≤ n → ∀ x, x ∈ D i n ↔ x ∈ L n ∧ x < d i
  have hP (m : ℕ) : ∀ᶠ k in atTop, P m k := by
    refine (eventually_ge_atTop 2).and ((eventually_ge_atTop (m + 1)).and ((hE m).and
      ((eventually_all_finset _).mpr fun i _ ↦ ?_)))
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp (hc i)
    filter_upwards [ht i 1, hs i 1, eventually_ge_atTop n₀] with k h₁ h₂ h₃ hk
    exact ⟨⟨by simpa using h₂ hk, by simpa using h₁ hk⟩, fun n hn ↦ hn₀ n (h₃.trans hn)⟩
  obtain ⟨μ, hm, hμ, hPμ⟩ := exists_slow hP
  obtain ⟨k₀, hk₀⟩ := eventually_atTop.mp hPμ
  -- the numbers, the points and the coloured sets
  let S (i k : ℕ) (t : Finset OmegaOne × Finset OmegaOne) : Finset ℕ :=
    sel X Z (D i) L (F i k) k (ofTrace t.1) (ofTrace t.2)
  have hq (i k t) (n : ℕ) : ∃ q, n ∈ S i k t →
      Selects X Z (D i) L (F i k) (ofTrace t.1) (ofTrace t.2) n q := by
    by_cases h : n ∈ S i k t
    · exact (Finset.mem_filter.mp h).2.imp fun q hq _ ↦ hq
    · exact ⟨ofTrace ∅, fun h' ↦ (h h').elim⟩
  choose q hq using hq
  let cell (i k t) (n : ℕ) : ℕ × Finset OmegaOne := (n + 1, trace (L (n + 1)) (q i k t n))
  have hcell (i k t) : Function.Injective (cell i k t) := fun n m h ↦
    Nat.succ_injective (Prod.ext_iff.mp h).1
  let Large (i k t) : Prop := ∃ x, k ^ (μ k + 6) ≤ #{n ∈ S i k t | n < x}
  let V (i k t) : Finset ℕ := if h : Large i k t then {n ∈ S i k t | n < Nat.find h} else ∅
  let C (i k : ℕ) : Finset (Finset (ℕ × Finset OmegaOne)) :=
    if k ≤ (F i k).1 then
      ((traces Z (L (F i k).1) ×ˢ (L (F i k).1 \ D i (F i k).1).powerset).filter
        (Large i k)).image fun t ↦ (V i k t).image (cell i k t)
    else ∅
  let Q (k : ℕ) : Finset (Finset (ℕ × Finset OmegaOne)) :=
    if k₀ ≤ k then (Finset.range (μ k + 1)).biUnion fun i ↦ C i k else ∅
  have hQc (k : ℕ) : #(Q k) ≤ k ^ 3 := by
    by_cases hk : k₀ ≤ k
    · obtain ⟨-, h₂, -, h₄⟩ := hk₀ k hk
      simp only [Q, ite_eq_left hk]
      refine Finset.card_biUnion_le.trans
        ((Finset.sum_le_card_nsmul _ _ (k * k) fun i hi ↦ ?_).trans ?_)
      · by_cases h : k ≤ (F i k).1
        · simp only [C, ite_eq_left h]
          refine Finset.card_image_le.trans ((Finset.card_filter_le _ _).trans ?_)
          rw [Finset.card_product, Finset.card_powerset]
          exact Nat.mul_le_mul (h₄ i hi h).1.1 (h₄ i hi h).1.2
        · simp [C, h]
      · rw [Finset.card_range, smul_eq_mul]
        exact (Nat.mul_le_mul_right _ h₂).trans_eq (by ring)
    · simp [Q, hk]
  obtain ⟨c, hcol⟩ := exists_colouring Q (fun k ↦ k ^ μ k) (by
    intro k A hA
    by_cases hk : k₀ ≤ k
    swap
    · simp [Q, hk] at hA
    have hk2 := (hk₀ k hk).1
    simp only [Q, ite_eq_left hk, Finset.mem_biUnion] at hA
    obtain ⟨i, -, hA⟩ := hA
    by_cases h : k ≤ (F i k).1
    swap
    · simp [C, h] at hA
    simp only [C, ite_eq_left h, Finset.mem_image, Finset.mem_filter] at hA
    obtain ⟨t, ⟨-, hl⟩, rfl⟩ := hA
    rw [Finset.card_image_of_injective _ (hcell i k t)]
    refine le_trans ?_ (show k ^ (μ k + 6) ≤ #(V i k t) by
      simp only [V, dite_eq_left hl]
      exact Nat.find_spec hl)
    refine le_trans (Nat.mul_le_mul_left 2 ((Finset.sum_le_card_nsmul _ _ (k ^ 3 * k ^ μ k)
      fun j hj ↦ ?_).trans_eq (by rw [Finset.card_range, smul_eq_mul]))) (size_bound hk2)
    have hjk : j ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
    exact Nat.mul_le_mul ((hQc j).trans (Nat.pow_le_pow_left hjk 3))
      ((Nat.pow_le_pow_left hjk _).trans (Nat.pow_le_pow_right (by omega) (hm hjk))))
  refine ⟨μ, hμ, fun n s ↦ c (n, s), eventually_atTop.mpr ⟨k₀, fun k hk ↦ ?_⟩⟩
  obtain ⟨h₁, -, h₃, h₄⟩ := hk₀ k hk
  refine ⟨h₁, h₃, fun i hi hF ↦ ?_⟩
  have hir : i ∈ Finset.range (μ k + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hi)
  obtain ⟨⟨h₅, -⟩, h₆⟩ := h₄ i hir hF
  refine ⟨h₅, h₆, fun z hz p x hx j ↦ ?_⟩
  -- replace the points by their traces
  let t : Finset OmegaOne × Finset OmegaOne :=
    (trace (L (F i k).1) z, trace (L (F i k).1 \ D i (F i k).1) p)
  have hDL : D i (F i k).1 ⊆ L (F i k).1 := fun x hx ↦ ((h₆ _ hF x).mp hx).1
  have hz' : Agree (D i (F i k).1) (ofTrace t.1) z := (agree_ofTrace _ z).mono hDL
  have hp' : Agree (L (F i k).1 \ D i (F i k).1) (ofTrace t.2) p := agree_ofTrace _ p
  have hS : sel X Z (D i) L (F i k) k z p ⊆ S i k t := fun n hn ↦ by
    obtain ⟨hn, q, hq⟩ := Finset.mem_filter.mp hn
    exact Finset.mem_filter.mpr ⟨hn, q, hq.congr (hD i) (Finset.mem_Ico.mp hn).2 hz'.symm hp'.symm⟩
  have hx' : k ^ (μ k + 6) ≤ #{n ∈ S i k t | n < x} :=
    hx.trans (Finset.card_le_card (Finset.filter_subset_filter _ hS))
  have hl : Large i k t := ⟨x, hx'⟩
  have hmem : (V i k t).image (cell i k t) ∈ Q k := by
    simp only [Q, ite_eq_left hk, Finset.mem_biUnion]
    refine ⟨i, hir, ?_⟩
    simp only [C, ite_eq_left hF]
    exact Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨Finset.mem_product.mpr
      ⟨trace_mem_traces hz _, Finset.mem_powerset.mpr trace_subset⟩, hl⟩)
  refine (hcol k _ hmem j).trans ?_
  rw [Finset.filter_image, Finset.card_image_of_injective _ (hcell i k t),
    ← Set.ncard_coe_finset]
  refine Set.ncard_le_ncard (fun n hn ↦ ?_) ((finite_Iio x).subset fun n hn ↦ hn.1)
  obtain ⟨hnV, hnc⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hn)
  simp only [V, dite_eq_left hl] at hnV
  obtain ⟨hnS, hnx⟩ := Finset.mem_filter.mp hnV
  have hnI := Finset.mem_Ico.mp (Finset.mem_filter.mp hnS).1
  exact ⟨hnx.trans_le (Nat.find_min' hl hx'), hnI.1, hnI.2, q i k t n,
    (hq i k t n hnS).congr (hD i) hnI.2 hz' hp', hnc⟩

/-! ### The next stage -/

/-- A level is kept at the next stage if the colour of the traces of the points is the value of
`p`. -/
private theorem mem_levels_of_colour {S : Stage} (hS : S.IsGood a)
    (hc : ∀ n, k ≤ n → ∀ x, x ∈ D n ↔ x ∈ S.level n ∧ x < d) (hda : d ≤ a)
    (hX : ∀ q ∈ X, ∀ r, AgreeBelow q r a → r ∈ X) (hk : k ≤ n) (hn : n < F.1)
    (hq : Meets X D S.level F p n q) {m : ℕ} (hm : m ≤ F.1) (hl : S.Leaves q m)
    (hcol : S.colour m (trace (S.level m) q) = p a) :
    n ∈ levels {q ∈ X | S.Allows a q} D (fun n ↦ insert a (S.level n)) F k p := by
  classical
  have hN := hk.trans hn.le
  have hDa (i : ℕ) (hi : k ≤ i) : ∀ x ∈ D i, x < a := fun x hx ↦
    ((hc i hi x).mp hx).2.trans_le hda
  let q' : Point := Function.update q a (p a)
  have hqa : q' a = p a := Function.update_self _ _ _
  have hq' : AgreeBelow q q' a := fun x hx ↦ (Function.update_of_ne hx.ne _ _).symm
  have hD {i : ℕ} (hi : k ≤ i) : Agree (D i) q' q := agree_of_agreeBelow hq'.symm (hDa i hi)
  have hL (i : ℕ) : Agree (S.level i) q' q := agree_of_agreeBelow hq'.symm (hS.isLevel.lt i)
  refine ⟨hk, hn, q', ⟨hX q hq.mem q' hq', .inr ⟨m, hS.leaves_congr (hL m).symm hl, ?_⟩⟩, ?_,
    (hD hk).trans hq.agree, fun h ↦ hq.not_agree ((hD (hk.trans n.le_succ)).symm.trans h), ?_⟩
  · rw [hqa, ← hcol, trace_eq_iff.mpr (hL m)]
  · rw [trace_eq_iff.mpr (hD hN)]
    exact hq.fan
  · rintro r ⟨hrX, hrS⟩ hrq
    have hrq' := hrq.trans (hD hN)
    have hrp := hq.above r hrX hrq'
    have hrL : Agree (S.level F.1) r q := agree_of_parts hc hS.isLevel.mono hN le_rfl hrq'
      (hrp.trans (hq.above q hq.mem (.refl _ _)).symm)
    have hra : r a = p a := by
      have hrl := hS.leaves_congr (hrL.symm.mono (hS.isLevel.mono hm)) hl
      rcases hrS with hr | ⟨i, hi, hri⟩
      · exact (hrl.1 r hr (.refl _ _)).elim
      · obtain rfl := hi.unique hrl
        rw [hri, ← hcol, trace_eq_iff.mpr (hrL.mono (hS.isLevel.mono hm))]
    intro x hx
    obtain ⟨hx, hxD⟩ := Finset.mem_sdiff.mp hx
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact hra
    · exact hrp x (Finset.mem_sdiff.mpr ⟨hx, hxD⟩)

/-- Many levels below the place where `p` leaves the base give many levels at the next stage. -/
private theorem many_low {S : Stage} (hS : S.IsGood a)
    (hc : ∀ n, k ≤ n → ∀ x, x ∈ D n ↔ x ∈ S.level n ∧ x < d) (hda : d ≤ a)
    (hX : ∀ q ∈ X, ∀ r, AgreeBelow q r a → r ∈ X) {x u v : ℕ}
    (hz : z ∈ S.base) (hpz : ∀ n < x, Agree (S.level (n + 1)) p z)
    (hT : #(traces S.base (S.level F.1)) ≤ k)
    (hcol : ∀ y, v ≤ #{n ∈ sel X S.base D S.level F k z p | n < y} → ∀ j,
      u ≤ {n | n < y ∧ k ≤ n ∧ n < F.1 ∧ ∃ q, Selects X S.base D S.level F z p n q ∧
        S.colour (n + 1) (trace (S.level (n + 1)) q) = j}.ncard)
    (hA : v + k ≤ {n ∈ levels X D S.level F k p | n < x}.ncard) :
    u ≤ (levels {q ∈ X | S.Allows a q} D (fun n ↦ insert a (S.level n)) F k p).ncard := by
  classical
  have hsub (n : ℕ) (hn : k ≤ n) : D n ⊆ S.level n := fun x hx ↦ ((hc n hn x).mp hx).1
  have hqL {n : ℕ} (hk : k ≤ n) (hn : n < F.1) {q : Point} (hq : Meets X D S.level F p n q) :
      Agree (S.level n) q p :=
    agree_of_parts hc hS.isLevel.mono hk hn.le hq.agree (hq.above q hq.mem (.refl _ _))
  -- levels at which a point stays near the base
  let C : Set ℕ := {n ∈ levels X D S.level F k p | n < x ∧ ∃ z' ∈ S.base,
    Agree (S.level n) z' z ∧ ¬ Agree (S.level (n + 1)) z' z}
  have hCf : C.Finite := finite_levels.subset (sep_subset _ _)
  have hC : C.ncard ≤ k := by
    have h (n : ℕ) : ∃ z', n ∈ C → z' ∈ S.base ∧ Agree (S.level n) z' z ∧
        ¬ Agree (S.level (n + 1)) z' z := by
      by_cases h : n ∈ C
      · obtain ⟨-, -, z', hz', h⟩ := h
        exact ⟨z', fun _ ↦ ⟨hz', h⟩⟩
      · exact ⟨z, fun h' ↦ (h h').elim⟩
    choose f hf using h
    refine le_trans ?_ hT
    rw [← Set.ncard_coe_finset]
    refine Set.ncard_le_ncard_of_injOn (fun n ↦ trace (S.level F.1) (f n))
      (fun n hn ↦ trace_mem_traces (hf n hn).1 _) (fun n hn m hm h ↦ ?_) (Finset.finite_toSet _)
    have h := trace_eq_iff.mp h
    have hnN := hn.1.2.1
    have hmN := hm.1.2.1
    rcases lt_trichotomy n m with hl | hl | hl
    · exact ((hf n hn).2.2 ((h.mono (hS.isLevel.mono hnN)).trans
        ((hf m hm).2.1.mono (hS.isLevel.mono hl)))).elim
    · exact hl
    · exact ((hf m hm).2.2 ((h.symm.mono (hS.isLevel.mono hmN)).trans
        ((hf n hn).2.1.mono (hS.isLevel.mono hl)))).elim
  have hsel : v ≤ #{n ∈ sel X S.base D S.level F k z p | n < x} := by
    have h : {n ∈ levels X D S.level F k p | n < x} ⊆
        C ∪ ↑{n ∈ sel X S.base D S.level F k z p | n < x} := by
      rintro n ⟨hn, hnx⟩
      refine or_iff_not_imp_left.mpr fun hnC ↦ ?_
      obtain ⟨hkn, hnN, q, hq⟩ := id hn
      have hpzn := (hpz n hnx).mono (hS.isLevel.mono n.le_succ)
      refine Finset.mem_coe.mpr (Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
        ⟨Finset.mem_Ico.mpr ⟨hkn, hnN⟩, q, hq.mem, hq.fan, hq.agree.trans (hpzn.mono
          (hsub n hkn)), fun h ↦ hq.not_agree (h.trans ((hpz n hnx).symm.mono
            (hsub _ (hkn.trans n.le_succ)))), hq.above, fun z' hz' h ↦ hnC ?_⟩, hnx⟩)
      refine ⟨hn, hnx, z', hz', (h.symm.mono (hS.isLevel.mono n.le_succ)).trans
        ((hqL hkn hnN hq).trans hpzn), fun h' ↦ hq.not_agree ?_⟩
      exact (h.trans (h'.trans (hpz n hnx).symm)).mono (hsub _ (hkn.trans n.le_succ))
    have h₁ := (Set.ncard_le_ncard h (hCf.union (Finset.finite_toSet _))).trans
      (Set.ncard_union_le _ _)
    rw [Set.ncard_coe_finset] at h₁
    omega
  refine (hcol x hsel (p a)).trans (Set.ncard_le_ncard ?_ finite_levels)
  rintro n ⟨hnx, hkn, hnN, q, hq, hqc⟩
  have hpzn := (hpz n hnx).mono (hS.isLevel.mono n.le_succ)
  have hqm : Meets X D S.level F p n q := ⟨hq.mem, hq.fan,
    hq.agree.trans (hpzn.symm.mono (hsub n hkn)), fun h ↦ hq.not_agree (h.trans ((hpz n hnx).mono
      (hsub _ (hkn.trans n.le_succ)))), hq.above⟩
  refine mem_levels_of_colour hS hc hda hX hkn hnN hqm (Nat.succ_le_of_lt hnN)
    ⟨hq.leaves, fun m hm ↦ ⟨z, hz, ?_⟩⟩ hqc
  exact ((hqL hkn hnN hqm).trans hpzn).mono (hS.isLevel.mono (Nat.lt_succ_iff.mp hm))

/-- **The colouring of a stage can be chosen such that the fans are kept at the next stage.** -/
theorem exists_keeps {L : ℕ → Finset OmegaOne} (hL : IsLevel a L) (fan : ℕ → Fan)
    (hZ : ∀ q, (∀ n, ∃ z ∈ Z, Agree (L n) q z) → q ∈ Z)
    (hX : ∀ q ∈ X, ∀ r, AgreeBelow q r a → r ∈ X) {Y : ℕ → Set Point}
    {D : ℕ → ℕ → Finset OmegaOne} (hD : ∀ i, Monotone (D i)) {d : ℕ → OmegaOne} (hda : ∀ i, d i ≤ a)
    {F : ℕ → ℕ → Fan} (hc : ∀ i, Coheres (d i) (D i) L) (ht : ∀ i, Thin (D i) L (F i))
    (hs : ∀ i, Slim Z L (F i)) (hk : ∀ i, Keeps (Y i) X (D i) L (F i)) :
    ∃ c, ∀ i, Keeps (Y i) {q ∈ X | (Stage.mk L fan Z c).Allows a q} (D i)
      (fun n ↦ insert a (L n)) (F i) := by
  classical
  obtain ⟨μ, hμ, c, hcol⟩ := exists_colour (X := X) hD hc ht hs
    (E := fun m k ↦ ∀ i ∈ Finset.range (m + 1), ∀ p ∈ X,
      k ^ k ≤ (levels (Y i) (D i) (D i) (F i k) k p).ncard →
      k ^ (m + 9) ≤ (levels X (D i) L (F i k) k p).ncard) fun m ↦
        (eventually_all_finset _).mpr fun i _ ↦ hk i (m + 9)
  refine ⟨c, fun i m ↦ ?_⟩
  let S : Stage := ⟨L, fan, Z, c⟩
  have hS : S.IsGood a := ⟨hL, hZ⟩
  filter_upwards [hcol, hμ.eventually_ge_atTop i, hμ.eventually_ge_atTop m]
    with k ⟨hk2, hE, hcol⟩ hi hm p ⟨hpX, hpS⟩ hp
  have hA := hE i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)) p hpX hp
  refine (Nat.pow_le_pow_right (by omega) hm).trans ?_
  have hF : k ≤ (F i k).1 := by
    obtain ⟨n, hn⟩ := (Set.ncard_pos (finite_levels (k := k))).mp
      ((Nat.pow_pos (n := μ k + 9) (by omega : 0 < k)).trans_le hA)
    exact hn.1.trans hn.2.1.le
  obtain ⟨hT, hck, hcol⟩ := hcol i hi hF
  have hv : 2 * (k ^ (μ k + 6) + k) + 2 ≤ k ^ (μ k + 9) := by
    have h₁ : k ≤ k ^ (μ k + 6) := Nat.le_self_pow (by omega) k
    have h₂ : k ^ (μ k + 9) = k ^ 3 * k ^ (μ k + 6) := by ring
    have h₃ : 8 ≤ k ^ 3 := Nat.pow_le_pow_left hk2 3
    have h₄ := Nat.mul_le_mul_right (k ^ (μ k + 6)) h₃
    omega
  have hu : k ^ μ k ≤ k ^ (μ k + 6) := Nat.pow_le_pow_right (by omega) (by omega)
  let A : Set ℕ := levels X (D i) L (F i k) k p
  have hlow {z x} (hz : z ∈ Z) (hpz : ∀ n < x, Agree (L (n + 1)) p z)
      (h : k ^ (μ k + 6) + k ≤ {n ∈ A | n < x}.ncard) : k ^ μ k ≤
        (levels {q ∈ X | S.Allows a q} (D i) (fun n ↦ insert a (L n)) (F i k) k p).ncard :=
    many_low hS hck (hda i) hX hz hpz hT (hcol z hz p) h
  rcases hpS with hpZ | ⟨e, he, hpe⟩
  · refine hlow (x := (F i k).1) hpZ (fun _ _ ↦ .refl _ _) (le_trans (by omega) (hA.trans
      (Set.ncard_le_ncard (fun n hn ↦ ⟨hn, hn.2.1⟩) (finite_levels.subset (sep_subset _ _)))))
  by_cases hl : k ^ (μ k + 6) + k ≤ {n ∈ A | n < e - 1}.ncard
  · have he0 : e - 1 < e := by
      by_contra h
      have h0 : {n ∈ A | n < e - 1} = ∅ := by
        ext n
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        omega
      rw [h0, Set.ncard_empty] at hl
      omega
    obtain ⟨z, hz, hpz⟩ := he.2 _ he0
    exact hlow hz (fun n hn ↦ hpz.mono (hL.mono (by omega))) hl
  · have h : A ⊆ {n ∈ A | n < e - 1} ∪ ({e - 1} ∪ {n ∈ A | e ≤ n}) := fun n hn ↦ by
      rcases lt_trichotomy n (e - 1) with h | h | h
      · exact .inl ⟨hn, h⟩
      · exact .inr (.inl h)
      · exact .inr (.inr ⟨hn, by omega⟩)
    have hf : A.Finite := finite_levels
    have h₁ := (Set.ncard_le_ncard h ((hf.subset (sep_subset _ _)).union
      ((finite_singleton _).union (hf.subset (sep_subset _ _))))).trans (Set.ncard_union_le _ _)
    have h₂ := Set.ncard_union_le {e - 1} {n ∈ A | e ≤ n}
    rw [Set.ncard_singleton] at h₂
    change _ ≤ A.ncard at hA
    refine le_trans (by omega : k ^ μ k ≤ {n ∈ A | e ≤ n}.ncard)
      (Set.ncard_le_ncard ?_ finite_levels)
    rintro n ⟨⟨hkn, hnN, q, hq⟩, hen⟩
    have hqp : Agree (L e) q p := (agree_of_parts hck hL.mono hkn hnN.le hq.agree
      (hq.above q hq.mem (.refl _ _))).mono (hL.mono hen)
    refine mem_levels_of_colour hS hck (hda i) hX hkn hnN hq (hen.trans hnN.le)
      (hS.leaves_congr hqp.symm he) ?_
    rw [hpe, trace_eq_iff.mpr hqp]

end TopologyByExample.Capturing
