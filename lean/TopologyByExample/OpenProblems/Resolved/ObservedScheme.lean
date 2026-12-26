/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedProbe
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# A compact test in both actions

A translated test point decodes the translated limit. The decoding is
defined using the entire ambient group, so it commutes with permutations
of the spare labels. Detection of nonidentity motions is required only in
the subgroup determined by the test axes.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {K : Type} [Field K]

/-- A finite alphabet of coefficients per stage, with a test on the corresponding axes. -/
structure Schedule (K : Type) [Field K] where
  /-- The scalar alphabet. -/
  B : ℕ → Set K
  /-- The probe vector. -/
  s : ℕ → V I K
  zero : ∀ n, 0 ∈ B n
  fit : ∀ g : actionOn high K, ∀ᶠ n in atTop, fits (allowed (B n) n) n g
  read : ∀ n (g : actionOn high K), fits (allowed (B n) n) n g →
    top (g • s n) n ∧ (g • s n) (n, 0) = s n (n, 0)
  recover : ∀ n (g h : actionOn high K), fits (allowed (B n) n) n g →
    fits (allowed (B n) n) n h → g • s n = h • s n → agree n g h

theorem schedule (K : Type) [Field K] [Countable K] [Infinite K] : Nonempty (Schedule K) := by
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat K
  let B (n : ℕ) := insert (0 : K) (i ⁻¹' Iic n)
  have hb (n : ℕ) : (B n).Finite := ((finite_Iic n).preimage hi.injOn).insert _
  choose s hs ha using fun n ↦ probe n (hb n)
  refine ⟨B, s, fun n ↦ mem_insert _ _, fun g ↦ ?_, hs, ha⟩
  have ht (x : V I K) : ∀ᶠ n in atTop, x ∈ allowed (B n) n := by
    filter_upwards [eventually_ge_atTop (height x),
      eventually_ge_atTop (x.support.sup (fun j ↦ i (x j)))] with n hn h
    refine ⟨hn, fun j ↦ ?_⟩
    by_cases hj : j ∈ x.support
    · exact mem_insert_of_mem _ ((Finset.le_sup (f := fun j ↦ i (x j)) hj).trans h)
    · rw [Finsupp.notMem_support_iff.mp hj]
      exact mem_insert _ _
  have hd := (eventually_all_finite (delta_finite g)).mpr fun x _ ↦ ht x
  filter_upwards [hd, ht (g • (0 : V I K))] with n hn h
  exact ⟨h, fun j _ ↦ hn _ (mem_range_self _)⟩

theorem Schedule.fits_one (P : Schedule K) (n : ℕ) : fits (allowed (P.B n) n) n 1 := by
  have hz : (0 : V I K) ∈ allowed (P.B n) n := ⟨by simp [height], fun _ ↦ P.zero n⟩
  refine ⟨hz, fun i _ ↦ ?_⟩
  rw [delta_apply]
  change basis K (i, (0 : ℝ)) - basis K (i, (0 : ℝ)) ∈ _
  rwa [sub_self]

/-- Interpretation of vector tests as points of the given space. -/
structure View (K H Y : Type) [Field K] [Group H] [MulAction H Y] (p : Y) where
  /-- The action before passage to points. -/
  π : H →* actionOn high K
  inj : Function.Injective π
  /-- Vector to point map. -/
  j : V I K → Y
  /-- Rank on points. -/
  r : Y → ℕ
  act : ∀ g x, x ≠ 0 → g • j x = j (π g • x)
  rank : ∀ x, x ≠ 0 → r (j x) = height x
  read : ∀ {x y : V I K} {i : I}, x i ≠ 0 → x i = y i → j x = j y → x = y
  supp : ∀ {x y : V I K}, x ≠ 0 → y ≠ 0 → j x = j y → x.support = y.support
  low : ∀ {n B} (g : H), fits (allowed B (n + 1)) (n + 1) (π g) → r (g • p) ≤ n + 1
  recover : ∀ {n} (g h : H), agree n (π g) (π h) → g • p = h • p

namespace View

variable {H Y : Type} [Group H] [MulAction H Y] {p : Y}
    (A : View K H Y p) (P : Schedule K)

private def ok (n : ℕ) (g : H) : Prop :=
  fits (allowed (P.B (n + 1)) (n + 1)) (n + 1) (A.π g)

private def sample (n : ℕ) := A.j (P.s (n + 1))

private theorem ok_one (n : ℕ) : A.ok P n 1 := by
  rw [ok, map_one]
  exact P.fits_one _

private theorem fits_late (g : H) : ∀ᶠ n in atTop, A.ok P n g := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp (P.fit (A.π g))
  filter_upwards [eventually_ge_atTop n] with m hm
  exact hn (m + 1) (Nat.le_succ_of_le hm)

private theorem sample_eq (n : ℕ) (g : H) :
    g • A.sample P n = A.j (A.π g • P.s (n + 1)) := by
  have ht := (P.read (n + 1) 1 (P.fits_one _)).1.nonzero
  rw [one_smul] at ht
  exact A.act g _ ht

private theorem sample_height (n : ℕ) (g : H) (hg : A.ok P n g) :
    A.r (g • A.sample P n) = n + 1 + 1 := by
  have ht := (P.read _ _ hg).1
  rw [A.sample_eq, A.rank _ ht.nonzero, ht.height_eq]

private theorem decode (n : ℕ) (g h : H) (hg : A.ok P n g) (hh : A.ok P n h)
    (he : g • A.sample P n = h • A.sample P n) : agree (n + 1) (A.π g) (A.π h) := by
  rw [A.sample_eq, A.sample_eq] at he
  exact P.recover _ _ _ hg hh (A.read (P.read _ _ hg).1.1
    ((P.read _ _ hg).2.trans (P.read _ _ hh).2.symm) he)

private def sees (g : H) (n : ℕ) : Prop :=
  A.ok P n g ∧ ¬ agree (n + 1) (A.π g) (A.π 1)

private theorem detected {g : H} (mem : A.π g ∈ affine K) (hg : g ≠ 1) :
    ∃ n, A.sees P g n := by
  by_contra! h
  have he (j : ℕ) : ∃ n ≥ j, agree (n + 1) (A.π g) (A.π 1) := by
    obtain ⟨n, hn, hf⟩ := ((eventually_ge_atTop j).and (A.fits_late P g)).exists
    exact ⟨n, hn, by_contra fun hn' ↦ h n ⟨hf, hn'⟩⟩
  obtain ⟨n, _, hn⟩ := he 0
  refine hg (A.inj (axes_determine mem (by rw [map_one]; exact (affine K).one_mem)
    hn.1 fun i ↦ ?_))
  obtain ⟨m, hm, h⟩ := he i
  exact h.2 i (Nat.le_succ_of_le hm)

private def first (g : H) (n : ℕ) : Prop :=
  A.sees P g n ∧ ∀ m < n, ¬ A.sees P g m

private def marked : Set Y := {x | ∃ (n : ℕ) (g : H), A.first P g n ∧ g • A.sample P n = x}

private theorem first_of_marked {g : H} {n : ℕ} (hfit : A.ok P n g)
    (hx : g • A.sample P n ∈ A.marked P) : A.first P g n := by
  obtain ⟨m, h, hh, he⟩ := hx
  have he' := (A.sample_height P m h hh.1.1).symm.trans
    ((congrArg A.r he).trans (A.sample_height P n g hfit))
  obtain rfl := Nat.succ.inj (Nat.succ.inj he')
  have a := A.decode P m h g hh.1.1 hfit he
  refine ⟨⟨hfit, fun hg ↦ hh.1.2 ⟨a.1.trans hg.1, fun i hi ↦
    (a.2 i hi).trans (hg.2 i hi)⟩⟩, fun j hj hj' ↦ hh.2 j hj ?_⟩
  have b (i : ℕ) (hi : i ≤ j + 1) := a.2 i (hi.trans (Nat.succ_le_succ hj.le))
  refine ⟨⟨?_, fun i hi ↦ ?_⟩, fun h' ↦ hj'.2 ⟨a.1.symm.trans h'.1,
    fun i hi ↦ (b i hi).symm.trans (h'.2 i hi)⟩⟩
  · rw [a.1]
    exact hj'.1.1
  · rw [b i hi]
    exact hj'.1.2 i hi

private def encoded (x : Y) : Prop := ∃ (n : ℕ) (g : H), A.ok P n g ∧ g • A.sample P n = x

private def lower (x : Y) : Y := by
  classical
  exact if h : A.encoded P x then h.choose_spec.choose • p else x

private theorem read_lower {g : H} {n : ℕ} (hf : A.ok P n g) :
    A.lower P (g • A.sample P n) = g • p := by
  have hex : A.encoded P (g • A.sample P n) := ⟨n, g, hf, rfl⟩
  rw [lower, dite_eq_left hex]
  let m := hex.choose
  let u := hex.choose_spec.choose
  have hu : A.ok P m u ∧ u • A.sample P m = g • A.sample P n := hex.choose_spec.choose_spec
  have eq := Nat.succ.inj (Nat.succ.inj ((A.sample_height P m u hu.1).symm.trans
    ((congrArg A.r hu.2).trans (A.sample_height P n g hf))))
  change u • p = g • p
  rw [eq] at hu
  exact A.recover _ _ (A.decode P n u g hu.1 hf hu.2)

private theorem lower_rank {g : H} {n : ℕ} (hf : A.ok P n g) :
    A.r (A.lower P (g • A.sample P n)) < A.r (g • A.sample P n) := by
  rw [A.read_lower P hf, A.sample_height P _ _ hf]
  exact Nat.lt_succ_of_le (A.low _ hf)

private theorem commute (h : H) (hh : ∀ n g, A.ok P n g → A.ok P n (h * g))
    (hin : h * h = 1) (x : Y) : A.lower P (h • x) = h • A.lower P x := by
  by_cases hx : A.encoded P x
  · obtain ⟨n, g, hg, rfl⟩ := hx
    rw [A.read_lower P hg, ← mul_smul, A.read_lower P (hh _ _ hg), mul_smul]
  have hy : ¬ A.encoded P (h • x) := by
    rintro ⟨n, g, hg, he⟩
    exact hx ⟨n, h * g, hh _ _ hg, by rw [mul_smul, he, ← mul_smul, hin, one_smul]⟩
  rw [lower, dite_eq_right hy, lower, dite_eq_right hx]

include P in
/-- Tests and their decoder. The last condition concerns symmetries in the
ambient group, outside the smaller group being detected. -/
theorem tests :
    ∃ (S : Set Y) (T : Y → Y) (M : Set Y),
      (∀ x, T x = x ∨ A.r (T x) < A.r x) ∧
      (∀ x : V I K, x ≠ 0 → (∀ n, ¬ top x n) → T (A.j x) = A.j x ∧ A.j x ∉ M) ∧
      (∀ g : H, (S \ {x | T (g • x) = g • p}).Finite) ∧
      (∀ g : H, {x ∈ S | g • x ∈ M}.Finite) ∧
      (∀ y ∈ insert p S, y ∉ M) ∧
      (∀ g : H, A.π g ∈ affine K → g ≠ 1 → ∃ y ∈ S, g • y ∈ M) ∧
      (∀ g : H, (S \ {x | T (g • x) ≠ g • x}).Finite) ∧
      (∀ y ∈ S, T y ≠ y) ∧
      ∀ h : H, (∀ n B g, fits (allowed B n) n g → fits (allowed B n) n (A.π h * g)) →
        h * h = 1 → ∀ x, T (h • x) = h • T x := by
  classical
  refine ⟨range (A.sample P), A.lower P, A.marked P, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    by_cases h : A.encoded P x
    · obtain ⟨n, g, hg, rfl⟩ := h
      exact Or.inr (A.lower_rank P hg)
    left
    rw [lower, dite_eq_right h]
  · intro x hx no
    have nh : ¬ A.encoded P (A.j x) := by
      rintro ⟨n, g, hg, he⟩
      rw [A.sample_eq] at he
      have ht := (P.read _ _ hg).1
      have hs := A.supp ht.nonzero hx he
      have hne : x (n + 1, 0) ≠ 0 := Finsupp.mem_support_iff.mp
        (hs ▸ Finsupp.mem_support_iff.mpr ht.1)
      refine no _ ⟨hne, fun j hj e ↦ Finsupp.notMem_support_iff.mp ?_⟩
      rw [← hs, Finsupp.mem_support_iff]
      exact not_not.mpr (ht.2 _ hj e)
    refine ⟨?_, ?_⟩
    · rw [lower, dite_eq_right nh]
    · rintro ⟨n, g, hg, he⟩
      exact nh ⟨n, g, hg.1.1, he⟩
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.mp (A.fits_late P g)
    apply ((finite_Iio N).image (A.sample P)).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hn (A.read_lower P (hN n h)), rfl⟩
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.mp (A.fits_late P g)
    have hf : {n | A.first P g n}.Finite := by
      refine Set.Subsingleton.finite fun a ha b hb ↦ le_antisymm ?_ ?_
      · exact le_of_not_gt fun h ↦ ha.2 b h hb.1
      · exact le_of_not_gt fun h ↦ hb.2 a h ha.1
    apply (((finite_Iio N).union hf).image (A.sample P)).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, (lt_or_ge n N).imp_right (fun h ↦ A.first_of_marked P (hN n h) hn), rfl⟩
  · intro y hy
    rcases mem_insert_iff.mp hy with rfl | ⟨n, rfl⟩
    · rintro ⟨n, g, hg, he⟩
      have hr := A.sample_height P n g hg.1.1
      rw [he] at hr
      have hp := A.low _ (A.ok_one P n)
      rw [one_smul] at hp
      omega
    · intro h
      have hf := A.first_of_marked P (A.ok_one P n) (by rwa [one_smul])
      exact hf.1.2 ⟨rfl, fun _ _ ↦ rfl⟩
  · intro g mem hg
    let n := Nat.find (A.detected P mem hg)
    exact ⟨A.sample P n, mem_range_self n, n, g, ⟨Nat.find_spec (A.detected P mem hg),
      fun _ hm ↦ Nat.find_min (A.detected P mem hg) hm⟩, rfl⟩
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.mp (A.fits_late P g)
    apply ((finite_Iio N).image (A.sample P)).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, show n < N from lt_of_not_ge fun h ↦ hn ?_, rfl⟩
    exact fun e ↦ (A.lower_rank P (hN n h)).ne (congrArg A.r e)
  · rintro _ ⟨n, rfl⟩
    have hr := A.lower_rank P (A.ok_one P n)
    rw [one_smul] at hr
    exact fun e ↦ hr.ne (congrArg A.r e)
  intro h hh
  exact A.commute P h fun n g hg ↦ by
    unfold ok
    rw [map_mul]
    exact hh _ _ _ hg

end View

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
