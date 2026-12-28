/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Data.Nat.Find

/-!
# Selection principles for spaces smaller than the bounding number

A space with fewer than `𝔟` points satisfies `S₁(Γ, Γ)` for open covers and for countable Borel
covers, and every sequence of continuous functions that converges to zero on it converges
quasi-normally.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LaverSelections

open SelectionPrinciples CardinalCharacteristics

variable {X : Type}

/-- The bounding number. -/
local notation "𝔟" => CardinalCharacteristics.boundingNumber

/-- Fewer than `𝔟` functions, indexed by the points of a small space, have a common bound. -/
theorem exists_common_bound (hX : #X < 𝔟) (f : X → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᶠ n in atTop, f x n ≤ g n := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range f) (mk_range_le.trans_lt hX)
  exact ⟨g, fun x ↦ hg _ (mem_range_self x)⟩

/-- On a small space one can choose from each of countably many γ-covers so that the chosen sets
form a γ-cover. -/
theorem exists_gamma_selection (hX : #X < 𝔟) (𝒰 : ℕ → Set (Set X))
    (h : ∀ n, IsGammaCover (𝒰 n)) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ IsGammaCover (range U) := by
  classical
  let e (n : ℕ) : ℕ ↪ 𝒰 n := (h n).infinite.natEmbedding
  have hev (x : X) (n : ℕ) : ∃ N, ∀ m, N ≤ m → x ∈ (e n m).val := by
    have hf : {m | x ∉ (e n m).val}.Finite := by
      refine (((h n).finite_missing x).preimage (f := fun m ↦ (e n m).val)
        (Subtype.val_injective.comp (e n).injective).injOn).subset fun m hm ↦ ?_
      exact ⟨(e n m).property, hm⟩
    obtain ⟨N, hN⟩ := hf.bddAbove
    exact ⟨N + 1, fun m hm ↦ by_contra fun hc ↦ by
      have : m ≤ N := hN hc
      omega⟩
  choose N hN using hev
  obtain ⟨g, hg⟩ := exists_common_bound hX N
  have hfresh (n : ℕ) (F : Finset (Set X)) : ∃ m, g n ≤ m ∧ (e n m).val ∉ F := by
    have hf : {m | (e n m).val ∈ F}.Finite :=
      F.finite_toSet.preimage (f := fun m ↦ (e n m).val)
        (Subtype.val_injective.comp (e n).injective).injOn
    obtain ⟨m, hm, hm'⟩ := ((Ici_infinite (g n)).sdiff hf).nonempty
    exact ⟨m, hm, hm'⟩
  choose c hc hc' using hfresh
  let S : ℕ → Finset (Set X) := fun n ↦
    Nat.rec ∅ (fun n F ↦ insert (e n (c n F)).val F) n
  let U (n : ℕ) : Set X := (e n (c n (S n))).val
  have hS (n : ℕ) : S (n + 1) = insert (U n) (S n) := rfl
  have hmem {i j : ℕ} (hij : i < j) : U i ∈ S j := by
    induction j, hij using Nat.le_induction with
    | base => rw [hS]; exact Finset.mem_insert_self _ _
    | succ j _ ih => rw [hS]; exact Finset.mem_insert_of_mem ih
  have hinj : Function.Injective U := by
    have key {i j : ℕ} (hij : i < j) : U i ≠ U j := fun he ↦
      hc' j (S j) (show U j ∈ S j from he ▸ hmem hij)
    intro i j he
    rcases lt_trichotomy i j with hl | hl | hl
    · exact (key hl he).elim
    · exact hl
    · exact (key hl he.symm).elim
  have hmiss (x : X) : {n | x ∉ U n}.Finite := by
    obtain ⟨M, hM⟩ := eventually_atTop.mp (hg x)
    refine (finite_Iio M).subset fun n hn ↦ ?_
    by_contra hc2
    exact hn (hN x n _ ((hM n (not_lt.mp hc2)).trans (hc n (S n))))
  have hU (n : ℕ) : U n ∈ 𝒰 n := (e n (c n (S n))).property
  refine ⟨U, hU, ⟨⟨U 0, mem_range_self 0⟩, fun x ↦ ?_, ?_⟩, infinite_range_of_injective hinj,
    fun x ↦ ((hmiss x).image U).subset ?_⟩
  · obtain ⟨n, hn⟩ := (hmiss x).infinite_compl.nonempty
    exact ⟨U n, mem_range_self n, not_not.mp hn⟩
  · rintro ⟨n, hn⟩
    exact (h n).not_univ (hn ▸ hU n)
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, hn, rfl⟩

variable [TopologicalSpace X]

/-- A space with fewer than `𝔟` points satisfies `S₁(Γ, Γ)`. -/
theorem s1_gamma_of_card_lt (hX : #X < 𝔟) :
    SelectionS1 (gammaCovers X) (gammaCovers X) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hg⟩ := exists_gamma_selection hX 𝒰 fun n ↦ (h𝒰 n).2
  refine ⟨U, hU, ⟨hg.toIsCover, ?_⟩, hg⟩
  rintro _ ⟨n, rfl⟩
  exact (h𝒰 n).1.isOpen _ (hU n)

/-- A space with fewer than `𝔟` points satisfies the Borel version of `S₁(Γ, Γ)`. -/
theorem s1_borel_of_card_lt (hX : #X < 𝔟) :
    SelectionS1 (SpmAndArxivSurveys.borelGammaCovers X)
      (SpmAndArxivSurveys.borelGammaCovers X) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hg⟩ := exists_gamma_selection hX 𝒰 fun n ↦ (h𝒰 n).1
  refine ⟨U, hU, hg, countable_range U, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (h𝒰 n).2.2 _ (hU n)

/-- On a space with fewer than `𝔟` points, pointwise convergence to zero is quasi-normal. -/
theorem qn_of_card_lt (hX : #X < 𝔟) : SpmAndArxivSurveys.IsQNSpace X := by
  intro f hf
  have hr : Tendsto (fun k : ℕ ↦ (1 : ℝ) / (k + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hev (x : X) (k : ℕ) : ∃ N, ∀ n, N ≤ n → |f n x| ≤ 1 / (k + 1) := by
    have h1 : Tendsto (fun n ↦ |f n x|) atTop (𝓝 0) := by simpa using (hf x).abs
    have h2 : (0 : ℝ) < 1 / (k + 1) := by positivity
    exact eventually_atTop.mp ((h1.eventually (gt_mem_nhds h2)).mono fun _ hn ↦ le_of_lt hn)
  choose N hN using hev
  obtain ⟨g, hg⟩ := exists_common_bound hX N
  let k (n : ℕ) : ℕ := Nat.findGreatest (fun j ↦ g j ≤ n) n
  have hk (K : ℕ) : ∀ᶠ n in atTop, K ≤ k n ∧ g (k n) ≤ n := by
    filter_upwards [eventually_ge_atTop K, eventually_ge_atTop (g K)] with n h1 h2
    exact ⟨Nat.le_findGreatest h1 h2, Nat.findGreatest_spec (P := fun j ↦ g j ≤ n) h1 h2⟩
  have hlim : Tendsto k atTop atTop := tendsto_atTop.mpr fun K ↦ (hk K).mono fun _ h ↦ h.1
  refine ⟨fun n ↦ 1 / (k n + 1), fun n ↦ by positivity, hr.comp hlim, fun x ↦ ?_⟩
  obtain ⟨K, hK⟩ := eventually_atTop.mp (hg x)
  filter_upwards [hk K] with n hn
  exact hN x (k n) n ((hK _ hn.1).trans hn.2)

end TopologyByExample.OpenProblems.Resolved.LaverSelections
