/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Cofinite

/-!
# Generalized towers and cofinite scales

The definition follows Szewczak and Włudecka, Unbounded towers and
products, Definition 2.2 for κ = ℵ₁. In the indexed version the
exceptional indices must be countable even when there are repetitions.
The argument of Lemma 6.3 also bounds their multiplicities.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics RowGraphs

/-- Infinitely many of the intervals can be omitted simultaneously,
up to finitely many points for each of the remaining indices. -/
def OmitsIntervals {I : Type} (x : I → ℕ → ℕ) : Prop :=
  ∀ a : ℕ → ℕ, StrictMono a → ∃ U : Set ℕ, U.Infinite ∧
    ∃ C : Set I, C.Countable ∧ ∀ i ∉ C, (range (x i) ∩ ⋃ n ∈ U, Ico (a n) (a (n + 1))).Finite

/-- An ℵ₁-generalized tower, written using increasing enumerations. -/
def GeneralizedTower (X : Set (ℕ → ℕ)) : Prop :=
  ℵ₁ ≤ #X ∧ (∀ x ∈ X, StrictMono x) ∧ OmitsIntervals (fun i : X ↦ i.val)

variable {I : Type} {x : I → ℕ → ℕ} {X : Set (ℕ → ℕ)}

/-- View the distinct members as the new index set. -/
theorem OmitsIntervals.range (h : OmitsIntervals x) (hx : ∀ i, StrictMono (x i))
    (hc : ℵ₁ ≤ #(Set.range x)) : GeneralizedTower (Set.range x) := by
  refine ⟨hc, by rintro _ ⟨i, rfl⟩; exact hx i, fun a ha ↦ ?_⟩
  obtain ⟨U, hu, C, hC, h⟩ := h a ha
  refine ⟨U, hu, _, hC.image (Set.rangeFactorization x), ?_⟩
  rintro ⟨_, i, rfl⟩ hi
  exact h i fun he ↦ hi ⟨i, he, rfl⟩

/-- Each test is exceeded infinitely often by a single increasing function
which in turn is eventually dominated off a countable set of indices. -/
theorem OmitsIntervals.lower (h : OmitsIntervals x) (hx : ∀ i, StrictMono (x i))
    {z : ℕ → ℕ} (hz : StrictMono z) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ {n | z n < t n}.Infinite ∧
      {i | ¬ t ≤ᶠ[atTop] x i}.Countable := by
  classical
  let a : ℕ → ℕ := Nat.rec 0 fun _ k ↦ k + z k + 1
  have he (n) : a (n + 1) = a n + z (a n) + 1 := rfl
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ by rw [he]; omega
  obtain ⟨U, hu, C, hc, h⟩ := h a ha
  let w := (a '' U).indicator fun k ↦ z k + 1
  refine ⟨rising w, rising_strict w, (hu.image ha.injective.injOn).mono ?_, hc.mono ?_⟩
  · intro k hk
    exact lt_of_lt_of_le (show z k < w k by
      rw [show w k = z k + 1 from indicator_of_mem hk _]
      exact Nat.lt_succ_self _) (le_rising w k)
  intro i hi
  by_contra h'
  obtain ⟨M, hM⟩ := (h i h').bddAbove
  have good (k : ℕ) (hk : k ∈ a '' U) (hbig : M < k) (m : ℕ) (hm : k ≤ m) :
      m + (z k + 1) ≤ x i m := by
    obtain ⟨n, hn, rfl⟩ := hk
    have hki := (hx i).id_le (a n)
    have hle : a (n + 1) ≤ x i (a n) := by
      by_contra! hl
      exact (hbig.trans_le hki).not_ge (hM ⟨mem_range_self _, mem_iUnion₂.mpr
        ⟨n, hn, hki, hl⟩⟩)
    rw [he] at hle
    induction m, hm using Nat.le_induction with
    | base => omega
    | succ m _ ih =>
      have : x i m < x i (m + 1) := hx i (Nat.lt_succ_self m)
      omega
  obtain ⟨r, hr, hr'⟩ := (hu.image ha.injective.injOn).exists_gt M
  apply hi
  filter_upwards [eventually_ge_atTop r] with m hm
  change m + (Finset.range (m + 1)).sup w ≤ x i m
  rw [← Nat.le_sub_iff_add_le' (show m ≤ x i m from (hx i).id_le m)]
  apply Finset.sup_le
  intro k hk
  by_cases hmem : k ∈ a '' U
  · rw [show w k = z k + 1 from indicator_of_mem hmem _]
    apply Nat.le_sub_of_add_le'
    rcases le_total k r with hkr | hrk
    · exact (Nat.add_le_add_left (Nat.succ_le_succ (hz.monotone hkr)) _).trans (good r hr hr' m hm)
    exact good k hmem (hr'.trans_le hrk) m (Nat.le_of_lt_succ (Finset.mem_range.mp hk))
  rw [show w k = 0 from indicator_of_notMem hmem _]
  exact Nat.zero_le _

/-- Repetitions of any given increasing enumeration occur at most countably often. -/
theorem OmitsIntervals.countable_fibre (h : OmitsIntervals x) (hx : ∀ i, StrictMono (x i))
    (i : I) : {j | x j = x i}.Countable := by
  obtain ⟨t, -, hu, hc⟩ := h.lower hx (hx i)
  apply hc.mono
  intro j hj he
  rw [show x j = x i from hj] at he
  obtain ⟨r, hr⟩ := eventually_atTop.mp he
  exact hu ((finite_Iio r).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn.not_ge (hr n h))

/-- The cofinite scale implication at the minimum value of 𝔟. -/
theorem GeneralizedTower.cofiniteScale (h : GeneralizedTower X) (hb : boundingNumber = ℵ₁) :
    CofiniteScale X := by
  refine ⟨hb.trans_le h.1, h.2.1, fun _ hz ↦ ?_⟩
  obtain ⟨t, ht, hu, hc⟩ := h.2.2.lower (fun i ↦ h.2.1 _ i.property) hz
  refine ⟨t, ht, hu, ?_⟩
  have hs : {y ∈ X | ¬ t ≤ᶠ[atTop] y}.Countable := by
    apply (hc.image (Subtype.val : X → ℕ → ℕ)).mono
    intro y hy
    exact ⟨⟨y, hy.1⟩, hy.2, rfl⟩
  exact hs.le_aleph0.trans_lt aleph0_lt_boundingNumber

end TopologyByExample.Alpha
