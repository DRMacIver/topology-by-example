/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionProbe
import TopologyByExample.OpenProblems.Resolved.MotionPeriod
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Data.Set.Finite.Lattice

/-!
# Countably many tests detecting an uncountable motion group

Each motion eventually has all its basis displacements in one finite
alphabet. Mark the first test for which the observed table lies in the
alphabet and differs from the identity. An observation recovers the
entire prefix, so two motions producing the same observation agree
on which earlier tests would have qualified.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {K : Type} [Field K]

/-- Displacement tables together with a vector that detects each table. -/
structure Tables (K : Type) [Field K] where
  /-- The allowed displacements at each level. -/
  E : ℕ → Set (X K)
  /-- Test vectors whose images determine the recorded displacements. -/
  s : ℕ → X K
  zero : ∀ n, 0 ∈ E n
  small : ∀ n x, x ∈ E n → rank x ≤ n
  fit : ∀ g : action K, ∀ᶠ n in atTop, Fits (E n) n g
  read : ∀ n (g : action K), Fits (E n) n g →
    rank (g • s n) = n + 1 ∧ (g • s n) n ≠ 1 ∧ (g • s n) n = s n n
  agree : ∀ n (g h : action K), Fits (E n) n g → Fits (E n) n h →
    g • s n = h • s n → Agree n g h

theorem tables (K : Type) [Field K] [Countable K] [Infinite K] :
    Nonempty (Tables K) := by
  classical
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat (X K)
  let E (n : ℕ) := insert (0 : X K) ((i ⁻¹' Iic n) ∩ {x | rank x ≤ n})
  have he (n : ℕ) : (E n).Finite :=
    (((finite_Iic n).preimage hi.injOn).inter_of_left _).insert _
  have hl (n : ℕ) (x : X K) (hx : x ∈ E n) : rank x ≤ n := by
    rcases mem_insert_iff.mp hx with rfl | h
    · simp [rank]
    · exact h.2
  have ht (x : X K) : ∀ᶠ n in atTop, x ∈ E n := by
    filter_upwards [eventually_ge_atTop (i x), eventually_ge_atTop (rank x)] with n hn hr
    exact mem_insert_of_mem _ ⟨hn, hr⟩
  choose s hs ha using fun n ↦ probe n (he n) (hl n)
  refine ⟨E, s, fun n ↦ mem_insert _ _, hl, fun g ↦ ?_, hs, ha⟩
  have hd : ∀ᶠ n in atTop, ∀ x ∈ range (fun j ↦ delta g (basis K j)), x ∈ E n :=
    (eventually_all_finite (delta_finite g)).mpr fun x _ ↦ ht x
  filter_upwards [hd, ht (g • (0 : X K))] with n hn h
  exact ⟨h, fun j _ ↦ hn _ (mem_range_self j)⟩

namespace Tables

variable (P : Tables K)

theorem fits_one (n : ℕ) : Fits (P.E n) n 1 := by
  refine ⟨P.zero n, fun i _ ↦ ?_⟩
  rw [delta_apply]
  change basis K i - basis K i ∈ P.E n
  rw [sub_self]
  exact P.zero n

end Tables

/-- The same recorded tables can be observed in several actions, with
different test schedules. Reading a table also recovers the translated
limit point. The points used to realize finite patterns must eventually
avoid all encodings. -/
structure Scheme (K G Y : Type) [Field K] [Group G] [MulAction G Y]
    (p : Y) (r : Y → ℕ) (pat : X K → ℕ → Y) where
  /-- The underlying displacement tables. -/
  tab : Tables K
  /-- Each transformation expressed as an affine motion. -/
  π : G → action K
  inj : Function.Injective π
  one : π 1 = 1
  /-- The increasing sequence of levels used for the tests. -/
  j : ℕ → ℕ
  mono : StrictMono j
  /-- The test points for this action. -/
  s : ℕ → Y
  read : ∀ n (g : G), Fits (tab.E (j n)) (j n) (π g) →
    r (g • s n) = j n + 1 ∧ r (g • p) ≤ j n
  agree : ∀ n (g h : G), Fits (tab.E (j n)) (j n) (π g) →
    Fits (tab.E (j n)) (j n) (π h) →
    g • s n = h • s n → Agree (j n) (π g) (π h) ∧ g • p = h • p
  escape : ∀ x, ∀ᶠ n in atTop, ∀ m (g : G), Fits (tab.E (j m)) (j m) (π g) →
    g • s m ≠ pat x n

namespace Scheme

variable {G Y : Type} [Group G] [MulAction G Y] {p : Y} {r : Y → ℕ}
    {pat : X K → ℕ → Y} (P : Scheme K G Y p r pat)

private def fits (n : ℕ) (g : G) : Prop := Fits (P.tab.E (P.j n)) (P.j n) (P.π g)

private theorem fits_one (n : ℕ) : P.fits n 1 := by
  rw [fits, P.one]
  exact P.tab.fits_one _

private theorem fit (g : G) : ∀ᶠ n in atTop, P.fits n g :=
  P.mono.tendsto_atTop.eventually (P.tab.fit (P.π g))

private def sees (g : G) (n : ℕ) : Prop :=
  P.fits n g ∧ ¬ Agree (P.j n) (P.π g) (P.π 1)

private theorem detected {g : G} (hg : g ≠ 1) : ∃ n, P.sees g n := by
  by_contra! h
  have he (j : ℕ) : ∃ n ≥ j, Agree (P.j n) (P.π g) (P.π 1) := by
    obtain ⟨n, hn, hf⟩ := ((eventually_ge_atTop j).and (P.fit g)).exists
    exact ⟨n, hn, by_contra fun hn' ↦ h n ⟨hf, hn'⟩⟩
  obtain ⟨n, _, hn⟩ := he 0
  refine hg (P.inj (determined hn.1 fun i ↦ ?_))
  obtain ⟨m, hm, h⟩ := he i
  exact h.2 i (hm.trans (P.mono.id_le m))

private def first (g : G) (n : ℕ) : Prop :=
  P.sees g n ∧ ∀ m < n, ¬ P.sees g m

private def marked : Set Y := {x | ∃ (n : ℕ) (g : G), P.first g n ∧ g • P.s n = x}

private theorem first_of_marked {g : G} {n : ℕ} (hfit : P.fits n g)
    (hx : g • P.s n ∈ P.marked) : P.first g n := by
  obtain ⟨m, h, hh, he⟩ := hx
  have he' := (P.read m h hh.1.1).1.symm.trans ((congrArg r he).trans (P.read n g hfit).1)
  obtain rfl := P.mono.injective (Nat.succ.inj he')
  have a := (P.agree m h g hh.1.1 hfit he).1
  refine ⟨⟨hfit, fun hg ↦ hh.1.2 ⟨a.1.trans hg.1, fun i hi ↦
    (a.2 i hi).trans (hg.2 i hi)⟩⟩, fun j hj hj' ↦ hh.2 j hj ?_⟩
  have b (i : ℕ) (hi : i ≤ P.j j) := a.2 i (hi.trans (P.mono hj).le)
  refine ⟨⟨?_, fun i hi ↦ ?_⟩, fun h' ↦ hj'.2 ⟨a.1.symm.trans h'.1,
    fun i hi ↦ (b i hi).symm.trans (h'.2 i hi)⟩⟩
  · rw [a.1]
    exact hj'.1.1
  · rw [b i hi]
    exact hj'.1.2 i hi

private theorem unmarked (n : ℕ) : P.s n ∉ P.marked := by
  intro h
  have hf := P.first_of_marked (P.fits_one n) (by rwa [one_smul])
  exact hf.1.2 ⟨rfl, fun _ _ ↦ rfl⟩

private theorem finite_marks (g : G) : {x ∈ range P.s | g • x ∈ P.marked}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (P.fit g)
  have hf : {n | P.first g n}.Finite := by
    refine Set.Subsingleton.finite fun a ha b hb ↦ le_antisymm ?_ ?_
    · exact le_of_not_gt fun h ↦ ha.2 b h hb.1
    · exact le_of_not_gt fun h ↦ hb.2 a h ha.1
  apply (((finite_Iio N).union hf).image P.s).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, (lt_or_ge n N).imp_right (fun h ↦ P.first_of_marked (hN n h) hn), rfl⟩

private def encoded (x : Y) : Prop :=
  ∃ (n : ℕ) (g : G), P.fits n g ∧ g • P.s n = x

private def lower (x : Y) : Y := by
  classical
  exact if h : P.encoded x then h.choose_spec.choose • p else x

private theorem read_lower {g : G} {n : ℕ} (hf : P.fits n g) :
    P.lower (g • P.s n) = g • p := by
  have hex : P.encoded (g • P.s n) := ⟨n, g, hf, rfl⟩
  rw [lower, dite_eq_left hex]
  let m := hex.choose
  let u := hex.choose_spec.choose
  have hu : P.fits m u ∧ u • P.s m = g • P.s n := hex.choose_spec.choose_spec
  have eq := P.mono.injective (Nat.succ.inj ((P.read m u hu.1).1.symm.trans
    ((congrArg r hu.2).trans (P.read n g hf).1)))
  change u • p = g • p
  rw [eq] at hu
  exact (P.agree n u g hu.1 hf hu.2).2

private theorem lower_rank {g : G} {n : ℕ} (hf : P.fits n g) :
    r (P.lower (g • P.s n)) < r (g • P.s n) := by
  rw [P.read_lower hf, (P.read n g hf).1]
  exact Nat.lt_succ_of_le (P.read n g hf).2

private theorem stable (x : X K) : ∀ᶠ n in atTop, P.lower (pat x n) =
    pat x n ∧ pat x n ∉ P.marked := by
  filter_upwards [P.escape x] with n hn
  have no : ¬ P.encoded (pat x n) := by
    rintro ⟨m, g, hg, he⟩
    exact hn m g hg he
  refine ⟨?_, ?_⟩
  · unfold lower
    exact dite_eq_right no
  · rintro ⟨m, g, hg, he⟩
    exact no ⟨m, g, hg.1.1, he⟩

include P in
/-- The test vectors and their translated observations. The first map
strictly lowers support rank on encodings. The marked observations detect
every nonidentity motion, but occur only finitely often for each motion. -/
theorem tests :
    ∃ (S : Set Y) (T : Y → Y) (M : Set Y),
      (∀ x, T x = x ∨ r (T x) < r x) ∧
      (∀ x, ∀ᶠ n in atTop, T (pat x n) = pat x n ∧ pat x n ∉ M) ∧
      (∀ g : G, (S \ {x | T (g • x) = g • p}).Finite) ∧
      (∀ g : G, {x ∈ S | g • x ∈ M}.Finite) ∧
      (∀ y ∈ insert p S, y ∉ M) ∧ (∀ g : G, g ≠ 1 → ∃ y ∈ S, g • y ∈ M) ∧
      (∀ g : G, (S \ {x | T (g • x) ≠ g • x}).Finite) ∧
      ∀ y ∈ S, T y ≠ y := by
  classical
  refine ⟨range P.s, P.lower, P.marked, ?_, P.stable, ?_, P.finite_marks, ?_, ?_, ?_, ?_⟩
  · intro x
    by_cases h : P.encoded x
    · obtain ⟨n, g, hf, rfl⟩ := h
      exact Or.inr (P.lower_rank hf)
    · left
      rw [Scheme.lower, dite_eq_right h]
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.mp (P.fit g)
    apply ((finite_Iio N).image P.s).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hn (P.read_lower (hN n h)), rfl⟩
  · intro y hy
    rcases mem_insert_iff.mp hy with rfl | ⟨n, rfl⟩
    · rintro ⟨n, g, hg, he⟩
      have hr := (P.read n g hg.1.1).1
      rw [he] at hr
      have hp := (P.read n 1 (P.fits_one n)).2
      rw [one_smul] at hp
      omega
    · exact P.unmarked n
  · intro g hg
    have h := P.detected hg
    let n := Nat.find h
    exact ⟨P.s n, mem_range_self n, n, g, ⟨Nat.find_spec h,
      fun _ hm ↦ Nat.find_min h hm⟩, rfl⟩
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.mp (P.fit g)
    apply ((finite_Iio N).image P.s).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, show n < N from lt_of_not_ge fun h ↦ hn ?_, rfl⟩
    exact fun e ↦ (P.lower_rank (hN n h)).ne (congrArg r e)
  · rintro _ ⟨n, rfl⟩
    have hr := P.lower_rank (P.fits_one n)
    rw [one_smul] at hr
    exact fun e ↦ hr.ne (congrArg r e)

end Scheme

end TopologyByExample.OpenProblems.Resolved.Motion
