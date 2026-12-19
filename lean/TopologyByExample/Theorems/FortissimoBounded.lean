/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoLookups
public import Mathlib.Data.Set.Card
import all TopologyByExample.Theorems.FortissimoPowers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Prescribed bounds and the eventual loss of access to covers

On a T₁ space, if TWO eventually loses access to each individual cover and
the number of choices in each inning has an a priori finite bound, then a
winning Menger strategy implies countability. Bound the number of covered
points in an ultrafilter limit, first in the current block, then in the
preceding one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {s : ℕ → Finset ℕ}

/-- A Menger win with prescribed visible covers and an a priori finite bound
on the number of choices in each inning. -/
def WinsBounded (s : ℕ → Finset ℕ) (m : ℕ → ℕ) (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X), Reads s F ∧
    ∀ U, (∀ n, Legal .point (U n)) →
      (∀ n, F U n ⊆ U n ∧ (F U n).encard ≤ m n) ∧ Covers .point (⋃ n, F U n)

omit [TopologicalSpace X] in
private theorem limit_bound {ι : Type*} (D : Ultrafilter ι) (R : ι → Set X)
    {m : ℕ} (h : ∀ b, (R b).encard ≤ m) :
    {x | ∀ᶠ b in D, x ∈ R b}.encard ≤ m := by
  by_contra! hlt
  have hn : ((m + 1 : ℕ) : ℕ∞) ≤ {x | ∀ᶠ b in D, x ∈ R b}.encard := by
    generalize {x | ∀ᶠ b in D, x ∈ R b}.encard = c at *
    cases c with
    | top => exact le_top
    | coe n => exact_mod_cast (show m + 1 ≤ n from Nat.succ_le_of_lt (by exact_mod_cast hlt))
  obtain ⟨T, hs, ht⟩ := exists_subset_encard_eq hn
  have he : ∀ᶠ b in D, ∀ x ∈ T, x ∈ R b :=
    ((finite_of_encard_eq_coe ht).eventually_all).mpr fun _ hx ↦ hs hx
  obtain ⟨b, hb⟩ := he.exists
  have hu := (encard_mono (show T ⊆ R b from fun _ hx ↦ hb _ hx)).trans (h b)
  rw [ht] at hu
  exact (Nat.not_succ_le_self m) (by exact_mod_cast hu)

private def testCover (b : Finset X) : Set (Set X) :=
  {u | ∃ x : X, u = (↑b \ ({x} : Set X))ᶜ}

private theorem test_legal [Nonempty X] [T1Space X] (b : Finset X) :
    Legal .point (testCover b) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨⟨_, x, rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (b.finite_toSet.sdiff).isClosed.isOpen_compl
  rintro _ ⟨y, rfl⟩
  exact ⟨_, ⟨y, rfl⟩, singleton_subset_iff.mpr fun h ↦ h.2 rfl⟩

omit [TopologicalSpace X] in
private theorem test_bound (b : Finset X) (U : Set (Set X)) (h : U ⊆ testCover b) :
    (↑b ∩ ⋃₀ U).encard ≤ U.encard := by
  classical
  choose! f hf hg using fun x (hx : x ∈ ↑b ∩ ⋃₀ U) ↦ mem_sUnion.mp hx.2
  refine encard_le_encard_of_injOn (show MapsTo f (↑b ∩ ⋃₀ U) U from fun _ hx ↦ hf _ hx) ?_
  intro x hx y hy he
  obtain ⟨z, hz⟩ := h (hf x hx)
  have hx' := hg x hx
  have hy' := hg y hy
  rw [hz] at hx'
  rw [← he, hz] at hy'
  have ex : x = z := by_contra fun hn ↦ hx' ⟨hx.1, hn⟩
  have ey : y = z := by_contra fun hn ↦ hy' ⟨hy.1, hn⟩
  exact ex.trans ey.symm

omit [TopologicalSpace X] in
private theorem miss_blocks {m : ℕ → ℕ} (p : ℕ → ℕ) (hp : ∀ j, {n | p n = j}.Finite)
    (R : ℕ → Finset X → Finset X → Set X) (hr : ∀ n a b, (R n a b).encard ≤ m n)
    [Uncountable X] :
    ∃ (x : X) (t : ℕ → Finset X), ∀ n, x ∈ t (p n + 1) ∧ x ∉ R n (t (p n)) (t (p n + 1)) := by
  classical
  let D := Ultrafilter.of (atTop : Filter (Finset X))
  let E (n : ℕ) (a : Finset X) := {x | ∀ᶠ b in D, x ∈ R n a b}
  let L (n : ℕ) := {x | ∀ᶠ a in D, x ∈ E n a}
  have hl (n : ℕ) : (L n).Finite :=
    finite_of_encard_le_coe (limit_bound D (E n) fun a ↦ limit_bound D (R n a) (hr n a))
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ n, L n := by
    by_contra! h
    have hc := countable_iUnion fun n ↦ (hl n).countable
    rw [eq_univ_of_forall h, countable_univ_iff] at hc
    exact not_countable hc
  let P (j : ℕ) (a : Finset X) := ∀ n, p n = j → x ∉ E n a
  have good (j : ℕ) : ∀ᶠ a in D, P j a :=
    ((hp j).eventually_all).mpr fun n _ ↦ Ultrafilter.eventually_not.mpr fun h ↦
      hx (mem_iUnion.mpr ⟨n, h⟩)
  have step (j : ℕ) (a : Finset X) (ha : P j a) :
      ∃ b, P (j + 1) b ∧ x ∈ b ∧ ∀ n, p n = j → x ∉ R n a b := by
    have ht : ∀ᶠ b in (D : Filter (Finset X)), x ∈ b := by
      apply Filter.Eventually.filter_mono (show (D : Filter (Finset X)) ≤ atTop from
        Ultrafilter.of_le _)
      exact (eventually_ge_atTop ({x} : Finset X)).mono fun _ hb ↦ hb (Finset.mem_singleton_self x)
    exact ((good _).and (ht.and (((hp j).eventually_all).mpr fun n hn ↦
      Ultrafilter.eventually_not.mpr (ha n hn)))).exists
  choose! next hn hm ho using step
  obtain ⟨a, ha⟩ := (good 0).exists
  let t (j : ℕ) : Finset X := Nat.rec a next j
  have ok (j : ℕ) : P j (t j) := by
    induction j with
    | zero => exact ha
    | succ j ih => exact hn _ _ ih
  exact ⟨x, t, fun n ↦ ⟨hm _ _ (ok _), ho _ _ (ok _) n rfl⟩⟩

/-- With a finite response bound at each inning, a winning Menger strategy
eventually losing access to every individual cover forces countability on T₁ spaces. -/
theorem WinsBounded.countable [T1Space X] {m : ℕ → ℕ} (h : WinsBounded s m X)
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) (hf : ∀ i, {n | i ∈ s n}.Finite) : Countable X := by
  classical
  by_contra hunc
  let : Uncountable X := ⟨hunc⟩
  obtain ⟨p, hp, he⟩ := blocks hs hf
  obtain ⟨F, hd, hw⟩ := h
  let V (n : ℕ) (a b : Finset X) (i : ℕ) := testCover (if p i = p n then b else a)
  let R (n : ℕ) (a b : Finset X) := ↑b ∩ ⋃₀ F (V n a b) n
  have hr (n : ℕ) (a b : Finset X) : (R n a b).encard ≤ m n := by
    obtain ⟨hc, hb⟩ := (hw _ (fun _ ↦ test_legal _) |>.1 n :
      F (V n a b) n ⊆ V n a b n ∧ (F (V n a b) n).encard ≤ m n)
    exact (test_bound b _ (by simpa [V] using hc)).trans hb
  obtain ⟨x, t, ht⟩ := miss_blocks p hp R hr
  let U (i : ℕ) := testCover (t (p i + 1))
  obtain ⟨u, hu, hx⟩ := (hw U (fun _ ↦ test_legal _)).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have eq : F U n = F (V n (t (p n)) (t (p n + 1))) n := by
    apply hd
    intro i hi
    rcases he n i hi with he | he
    · simp [U, V, he]
    simp [U, V, he, show p i ≠ p n by omega]
  rw [eq] at hn
  exact (ht n).2 ⟨(ht n).1, mem_sUnion.mpr ⟨u, hn, hx rfl⟩⟩

/-- A single-choice winning strategy on an uncountable T₁ space must retain
access to some cover infinitely often. -/
theorem WinsWith.countable [T1Space X] (h : WinsWith .point .one s X)
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) (hf : ∀ i, {n | i ∈ s n}.Finite) : Countable X := by
  apply WinsBounded.countable (m := fun _ ↦ 1) _ hs hf
  obtain ⟨F, he, hw⟩ := h
  refine ⟨F, he, fun U hu ↦ ⟨fun n ↦ ?_, (hw U hu).2⟩⟩
  obtain ⟨hc, u, ht⟩ := (hw U hu).1 n
  exact ⟨hc, by simp [ht]⟩

/-- On T₁ spaces a Rothberger win on a fixed schedule that eventually forgets
each cover is equivalent to countability. -/
theorem winsWith_iff_countable [T1Space X] (hc : ∀ n, n ∈ s n)
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) (hf : ∀ i, {n | i ∈ s n}.Finite) :
    WinsWith .point .one s X ↔ Countable X := by
  refine ⟨fun h ↦ h.countable hs hf, fun h ↦ ?_⟩
  obtain ⟨F, he, hw⟩ := (markov_of_countable (X := X)).out
  exact ⟨F, fun U V n hd ↦ he _ _ _ fun i hi ↦ hd i ((show i = n from hi).symm ▸ hc n), hw⟩

/-- On an uncountable Fortissimo space a successful 2-Markov Menger strategy
must allow unbounded response sizes in some inning. -/
theorem _root_.TopologyByExample.Fortissimo.not_bounded_two {A : Type*} [Uncountable A]
    (m : ℕ → ℕ) : ¬ WinsBounded (fun n ↦ {n, n - 1}) m (Fortissimo A) := by
  intro h
  apply Fortissimo.not_countable (X := A)
  apply h.countable
  · intro n i hi
    simp only [Finset.mem_insert, Finset.mem_singleton] at hi
    omega
  intro i
  refine (finite_Iic (i + 1)).subset fun n hn ↦ ?_
  change i ∈ ({n, n - 1} : Finset ℕ) at hn
  simp only [Finset.mem_insert, Finset.mem_singleton] at hn
  change n ≤ i + 1
  omega

/-- A single-choice win gives a finite-choice win with precisely the same schedule. -/
theorem WinsWith.finite {k : Kind} (h : WinsWith k .one s X) : WinsWith k .fin s X := by
  obtain ⟨F, he, hw⟩ := h
  refine ⟨F, he, fun U hu ↦ ⟨fun n ↦ ?_, (hw U hu).2⟩⟩
  obtain ⟨hc, u, ht⟩ := (hw U hu).1 n
  exact ⟨hc, ht.symm ▸ finite_singleton u⟩

end TopologyByExample.CoverGames

namespace TopologyByExample.Fortissimo

open CoverGames

variable {A ι : Type*} [Uncountable A] {s : ℕ → Finset ℕ} {k : Kind}

/-- None of the three Menger games admits eventual loss of access to every
cover on a power of an uncountable Fortissimo space with at least two factors. -/
theorem power_reuses [Nontrivial ι] (h : WinsWith k .fin s (ι → Fortissimo A))
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) : ∃ i, {n | i ∈ s n}.Infinite := by
  by_contra! hf
  exact power_not_twoMarkov_of_uncountable (h.two hs hf).points

/-- With finite or compact targets the same conclusion holds on the single factor. -/
theorem reuses_for_targets (hk : k ≠ .point) (h : WinsWith k .fin s (Fortissimo A))
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) : ∃ i, {n | i ∈ s n}.Infinite := by
  by_contra! hf
  exact not_twoMarkov_targets hk (h.two hs hf)

end TopologyByExample.Fortissimo
