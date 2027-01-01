/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Basic
public import TopologyByExample.Theorems.Transversal.Levels.Levels

/-!
# Eventually different choices from omitted intervals

Partition the natural numbers so that interval j supplies more than j
choices from each of the first j + 1 rows. An infinite union of these
intervals meets the range of each nonexceptional function finitely.
The extra choices allow us to avoid the exceptional functions in turn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.OmitsIntervals

open CardinalCharacteristics RowGraphs TransversalLevels

variable {I : Type} {x : I → ℕ → ℕ}

/-- In interval j every row through j supplies a point even after j exclusions. -/
private theorem partition {M : ℕ → Set ℕ} (hM : ∀ n, (M n).Infinite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ j n, n ≤ j → ∀ F : Finset ℕ, F.card ≤ j →
      ∃ m ∈ M n, m ∈ Ico (a j) (a (j + 1)) ∧ m ∉ F := by
  let e (n : ℕ) := Nat.nth (fun k ↦ k ∈ M n)
  have he (n) : StrictMono (e n) := Nat.nth_strictMono (hM n)
  let a : ℕ → ℕ := Nat.rec 0 fun j b ↦
    max b ((Finset.range (j + 1)).sup fun n ↦ e n (b + j)) + 1
  refine ⟨a, strictMono_nat_of_lt_succ fun j ↦ Nat.lt_succ_of_le (le_max_left _ _),
    fun j n hn F hF ↦ ?_⟩
  let v (k : ℕ) := e n (a j + k)
  have hv : Function.Injective v := fun _ _ h ↦ Nat.add_left_cancel ((he n).injective h)
  have hcard : F.card < ((Finset.range (j + 1)).image v).card := by
    rw [Finset.card_image_of_injective _ hv, Finset.card_range]
    exact Nat.lt_succ_of_le hF
  obtain ⟨m, hm, hmF⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hm
  refine ⟨v k, Nat.nth_mem_of_infinite (p := fun b ↦ b ∈ M n) (hM n) _,
    ⟨(Nat.le_add_right _ _).trans ((he n).id_le _), ?_⟩, hmF⟩
  have hle : v k ≤ e n (a j + j) :=
    (he n).monotone (Nat.add_le_add_left (Nat.le_of_lt_succ (Finset.mem_range.mp hk)) _)
  exact Nat.lt_succ_of_le (hle.trans ((Finset.le_sup (f := fun i ↦ e i (a j + j))
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))).trans (le_max_right _ _)))

/-- Interval omission suffices for choices eventually different from each
indexed function, even when the functions need not be increasing. -/
theorem differentSelections (h : OmitsIntervals x) : DifferentSelections x := by
  intro M hM
  obtain ⟨a, ha, hp⟩ := partition hM
  obtain ⟨U, hu, C, hC, ho⟩ := h a ha
  obtain ⟨c, hc⟩ := countable_iff_exists_subset_range.mp (hC.image x)
  choose j hj hn using fun n ↦ hu.exists_gt n
  let F (n : ℕ) := (Finset.range n).image fun k ↦ c k n
  have hF (n) : (F n).card ≤ j n :=
    Finset.card_image_le.trans ((Finset.card_range n).le.trans (hn n).le)
  choose m hm hi hd using fun n ↦ hp (j n) n (hn n).le (F n) (hF n)
  refine ⟨m, hm, fun i ↦ ?_⟩
  by_cases hmem : i ∈ C
  · obtain ⟨k, hk⟩ := hc (mem_image_of_mem x hmem)
    filter_upwards [eventually_gt_atTop k] with n hkn
    exact fun he ↦ hd n (Finset.mem_image.mpr
      ⟨k, Finset.mem_range.mpr hkn, (congrFun hk n).trans he.symm⟩)
  obtain ⟨b, hb⟩ := (ho i hmem).bddAbove
  filter_upwards [eventually_gt_atTop b] with n hnb
  intro he
  have hle : m n ≤ b := hb ⟨⟨n, he.symm⟩, mem_iUnion₂.mpr ⟨j n, hj n, hi n⟩⟩
  exact hnb.not_ge ((hn n).le.trans ((ha.id_le _).trans ((hi n).1.trans hle)))

/-- An uncountable indexed family of increasing functions omitting intervals
has no common eventual bound. -/
theorem unbounded (h : OmitsIntervals x) (hx : ∀ i, StrictMono (x i)) (hi : ℵ₁ ≤ #I) :
    IsUnbounded (Set.range x) := by
  rintro ⟨g, hg⟩
  obtain ⟨t, -, hu, hc⟩ := h.lower hx (rising_strict g)
  have hcount : (univ : Set I).Countable := by
    apply hc.mono
    intro i _ he
    obtain ⟨N, hN⟩ := eventually_atTop.mp (he.and (hg _ (mem_range_self i)))
    exact hu ((finite_Iio N).subset fun n hn ↦ lt_of_not_ge fun h' ↦
      hn.not_ge ((hN n h').1.trans ((hN n h').2.trans (le_rising g n))))
  have hle := hcount.le_aleph0
  rw [mk_univ] at hle
  exact aleph0_lt_aleph_one.not_ge (hi.trans hle)

end TopologyByExample.Alpha.OmitsIntervals
