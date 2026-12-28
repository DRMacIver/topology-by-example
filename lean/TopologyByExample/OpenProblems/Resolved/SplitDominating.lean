/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CofiniteTrees
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.OpenProblems.Resolved.SplitConstruction
import TopologyByExample.OpenProblems.Resolved.TowerCH

/-!
# A dominating set of sequences the open covers of which split

Under the continuum hypothesis there is a set `Y` of sequences of natural numbers with two
properties. For every infinite set `A` of natural numbers, almost all intervals of the interval
partition given by some member of `Y` meet `A`. For every sequence of open sets such that each
member of `Y` is in infinitely many of them, some set of indices splits the index sets of all
members of `Y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal PiNat

namespace TopologyByExample.OpenProblems.Resolved.CofiniteTrees

/-- The left ends of the consecutive intervals of lengths `y 0 + 1`, `y 1 + 1`, …. -/
def edge (y : ℕ → ℕ) (n : ℕ) : ℕ := (res y n).sum + n

theorem edge_zero (y : ℕ → ℕ) : edge y 0 = 0 := rfl

theorem edge_succ (y : ℕ → ℕ) (n : ℕ) : edge y (n + 1) = edge y n + y n + 1 := by
  simp only [edge, res_succ, List.sum_cons]
  lia

theorem edge_strictMono (y : ℕ → ℕ) : StrictMono (edge y) :=
  strictMono_nat_of_lt_succ fun n ↦ by rw [edge_succ]; lia

/-- Almost all intervals given by `y` meet `A`. -/
def Follows (A : Set ℕ) (y : ℕ → ℕ) : Prop :=
  ∀ᶠ n in atTop, ∃ a ∈ A, edge y n ≤ a ∧ a < edge y (n + 1)

/-- The set `B` splits the hits of all trees. -/
def Splits (U : ℕ → Set (ℕ → ℕ)) (B : Set ℕ) : Prop :=
  ∀ s g m, (∃ k ∈ B, m < k ∧ Hit U g s k) ∧ ∃ k ∈ Bᶜ, m < k ∧ Hit U g s k

/-- One step of the recursion. -/
theorem exists_step {ι : Type} [Countable ι] {U : ℕ → Set (ℕ → ℕ)} {A : Set ℕ}
    (hA : A.Infinite) (N : ℕ) {V : ι → ℕ → Set (ℕ → ℕ)} (hV : ∀ i k, IsOpen (V i k))
    (z : ι → ℕ → ℕ) (B : ι → Set ℕ) :
    ∃ p : (ℕ → ℕ) × Set ℕ, Follows A p.1 ∧
      (∀ i, Splits (V i) (B i) →
        {k ∈ B i | p.1 ∈ V i k}.Infinite ∧ {k ∈ (B i)ᶜ | p.1 ∈ V i k}.Infinite) ∧
      ((∀ m s, Good U m s) → p.1 0 = N) ∧
      ({k | p.1 ∈ U k}.Infinite → (∀ i, {k | z i ∈ U k}.Infinite) → Splits U p.2 ∧
        ({k ∈ p.2 | p.1 ∈ U k}.Infinite ∧ {k ∈ p.2ᶜ | p.1 ∈ U k}.Infinite) ∧
        ∀ i, {k ∈ p.2 | z i ∈ U k}.Infinite ∧ {k ∈ p.2ᶜ | z i ∈ U k}.Infinite) := by
  classical
  choose a haA ha using hA.exists_gt
  have main (g : List ℕ → ℕ) (s : List ℕ) : ∃ y, Through g s y ∧ Follows A y ∧
      ∀ i, Splits (V i) (B i) →
        {k ∈ B i | y ∈ V i k}.Infinite ∧ {k ∈ (B i)ᶜ | y ∈ V i k}.Infinite := by
    let J := {i // Splits (V i) (B i)} × ℕ × Bool
    let R (q : J) : Set (ℕ → ℕ) := ⋃ k, ⋃ _ : q.2.1 < k ∧ (k ∈ B q.1 ↔ q.2.2 = true), V q.1 k
    obtain ⟨y, hy, hyR⟩ := exists_through_mem (R := R)
      (fun q ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hV _ k)
      (fun ⟨i, m, c⟩ g s ↦ by
        cases c
        · obtain ⟨k, hk, hm, y, hy, hyt⟩ := (i.property s g m).2
          exact ⟨y, mem_iUnion₂.mpr ⟨k, ⟨hm, by simpa using hk⟩, hy⟩, hyt⟩
        · obtain ⟨k, hk, hm, y, hy, hyt⟩ := (i.property s g m).1
          exact ⟨y, mem_iUnion₂.mpr ⟨k, ⟨hm, by simpa using hk⟩, hy⟩, hyt⟩)
      (fun t ↦ max (g t) (a (t.sum + t.length))) s
    refine ⟨y, hy.mono fun t ↦ le_max_left _ _, ?_, fun i hi ↦ ⟨?_, ?_⟩⟩
    · filter_upwards [eventually_ge_atTop s.length] with n hn
      have h1 := (le_max_right _ _).trans (hy.2 n hn)
      rw [res_length] at h1
      refine ⟨_, haA _, (ha (edge y n)).le, ?_⟩
      rw [edge_succ]
      exact Nat.lt_succ_of_le (h1.trans (Nat.le_add_left _ _))
    · refine infinite_of_forall_exists_gt fun m ↦ ?_
      obtain ⟨k, ⟨hm, hk⟩, hyk⟩ := mem_iUnion₂.mp (hyR (⟨i, hi⟩, m, true))
      exact ⟨k, ⟨hk.mpr rfl, hyk⟩, hm⟩
    · refine infinite_of_forall_exists_gt fun m ↦ ?_
      obtain ⟨k, ⟨hm, hk⟩, hyk⟩ := mem_iUnion₂.mp (hyR (⟨i, hi⟩, m, false))
      exact ⟨k, ⟨fun h ↦ Bool.false_ne_true (hk.mp h), hyk⟩, hm⟩
  by_cases hU : ∀ m s, Good U m s
  · obtain ⟨y, hyt, hyA, hy⟩ := main (fun _ ↦ 0) [N]
    have h0 : y 0 = N := by simpa using hyt.1
    by_cases hz : {k | y ∈ U k}.Infinite ∧ ∀ i, {k | z i ∈ U k}.Infinite
    · obtain ⟨C, hC, hCz⟩ := exists_splitting hU
        (A := fun i : Option ι ↦ {k | i.elim y z ∈ U k}) (by
          rintro (_ | i)
          exacts [hz.1, hz.2 i])
      exact ⟨(y, C), hyA, hy, fun _ ↦ h0, fun _ _ ↦ ⟨hC, hCz none, fun i ↦ hCz (some i)⟩⟩
    · exact ⟨(y, ∅), hyA, hy, fun _ ↦ h0, fun h1 h2 ↦ (hz ⟨h1, h2⟩).elim⟩
  · push Not at hU
    obtain ⟨m, s, hms⟩ := hU
    obtain ⟨g, hg⟩ := exists_tree_of_not_good hms
    obtain ⟨y, hyt, hyA, hy⟩ := main g s
    exact ⟨(y, ∅), hyA, hy, fun h ↦ (hms (h m s)).elim,
      fun h ↦ (h ((finite_Iic m).subset fun k hk ↦ hg y hyt k hk)).elim⟩

theorem good_univ (m : ℕ) (s : List ℕ) : Good (fun _ ↦ univ) m s := by
  by_contra h
  obtain ⟨g, hg⟩ := exists_tree_of_not_good h
  obtain ⟨y, hy⟩ := exists_through g s
  exact absurd (hg y hy (m + 1) (mem_univ y)) (by lia)

/-- The set of sequences. -/
theorem exists_split_dominating (hCH : continuum.{0} = aleph 1) :
    ∃ Y : Set (ℕ → ℕ), (∀ A : Set ℕ, A.Infinite → ∃ y ∈ Y, Follows A y) ∧
      (∀ N, ∃ y ∈ Y, y 0 = N) ∧
      ∀ U : ℕ → Set (ℕ → ℕ), (∀ k, IsOpen (U k)) → (∀ y ∈ Y, {k | y ∈ U k}.Infinite) →
        ∃ B : Set ℕ, ∀ y ∈ Y, {k ∈ B | y ∈ U k}.Infinite ∧ {k ∈ Bᶜ | y ∈ U k}.Infinite := by
  classical
  let P := (ℕ → TopologicalSpace.Opens (ℕ → ℕ)) × {A : Set ℕ // A.Infinite} × ℕ
  have : Nonempty P := ⟨fun _ ↦ ⊤, ⟨Set.univ, infinite_univ⟩, 0⟩
  obtain ⟨e, he⟩ : ∃ e : OmegaOne → P, Function.Surjective e := by
    have h1 : #OmegaOne = continuum.{0} := by simp [OmegaOne, hCH]
    have h2 : #(ℕ → TopologicalSpace.Opens (ℕ → ℕ)) ≤ continuum := by
      rw [← power_def, mk_nat, ← continuum_power_aleph0]
      exact power_le_power_right SplitPowers.mk_opens_le
    have h3 : #{A : Set ℕ // A.Infinite} ≤ continuum := (mk_subtype_le _).trans (by simp)
    have h : #P ≤ #OmegaOne := by
      rw [h1, mk_prod, mk_prod]
      simp only [lift_id, mk_nat]
      exact mul_le_of_le aleph0_le_continuum h2
        (mul_le_of_le aleph0_le_continuum h3 aleph0_le_continuum)
    obtain ⟨g⟩ := h
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  let W (a : OmegaOne) (k : ℕ) : Set (ℕ → ℕ) := (e a).1 k
  have hW (a k) : IsOpen (W a k) := ((e a).1 k).isOpen
  obtain ⟨f, hf⟩ := TowerRecursion.exists_transfinite
    (fun (a : OmegaOne) (prev : Iio a → (ℕ → ℕ) × Set ℕ) (p : (ℕ → ℕ) × Set ℕ) ↦
      Follows (e a).2.1 p.1 ∧
      (∀ i : Iio a, Splits (W i) (prev i).2 →
        {k ∈ (prev i).2 | p.1 ∈ W i k}.Infinite ∧ {k ∈ (prev i).2ᶜ | p.1 ∈ W i k}.Infinite) ∧
      ((∀ m s, Good (W a) m s) → p.1 0 = (e a).2.2) ∧
      ({k | p.1 ∈ W a k}.Infinite → (∀ i, {k | (prev i).1 ∈ W a k}.Infinite) →
        Splits (W a) p.2 ∧
        ({k ∈ p.2 | p.1 ∈ W a k}.Infinite ∧ {k ∈ p.2ᶜ | p.1 ∈ W a k}.Infinite) ∧
        ∀ i, {k ∈ p.2 | (prev i).1 ∈ W a k}.Infinite ∧
          {k ∈ p.2ᶜ | (prev i).1 ∈ W a k}.Infinite)) fun a prev _ ↦ by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact exists_step (e a).2.1.property (e a).2.2 (fun i : Iio a ↦ hW i)
      (fun i ↦ (prev i).1)
      fun i ↦ (prev i).2
  refine ⟨range fun a ↦ (f a).1, fun A hA ↦ ?_, fun N ↦ ?_, fun U hU hY ↦ ?_⟩
  · obtain ⟨a, ha⟩ := he (fun _ ↦ ⊤, ⟨A, hA⟩, 0)
    refine ⟨_, mem_range_self a, ?_⟩
    have := (hf a).1
    rwa [ha] at this
  · obtain ⟨a, ha⟩ := he (fun _ ↦ ⊤, ⟨Set.univ, infinite_univ⟩, N)
    refine ⟨_, mem_range_self a, ?_⟩
    have hWa : W a = fun _ ↦ Set.univ := by
      funext k
      simp only [W, ha]
      rfl
    have := (hf a).2.2.1 (hWa ▸ good_univ)
    rwa [ha] at this
  · obtain ⟨a, ha⟩ := he (fun k ↦ ⟨U k, hU k⟩, ⟨Set.univ, infinite_univ⟩, 0)
    have hWa : W a = U := by
      funext k
      simp only [W, ha]
      rfl
    obtain ⟨h1, h2, h3⟩ := (hf a).2.2.2 (hWa ▸ hY _ (mem_range_self a))
      fun i ↦ hWa ▸ hY _ (mem_range_self i.val)
    rw [hWa] at h1 h2 h3
    refine ⟨(f a).2, ?_⟩
    rintro _ ⟨b, rfl⟩
    rcases lt_trichotomy b a with hb | rfl | hb
    · exact h3 ⟨b, hb⟩
    · exact h2
    · have := (hf b).2.1 ⟨a, hb⟩ (hWa ▸ h1)
      exact hWa ▸ this

end TopologyByExample.OpenProblems.Resolved.CofiniteTrees
