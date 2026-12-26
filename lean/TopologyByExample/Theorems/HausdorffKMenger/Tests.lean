/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HausdorffKMenger.Histories
import Mathlib.Tactic.TypeStar

/-!
# Closed tests for compact sets in the k-cover game

A finite tuple passes the test at a history if every next move has a
response member whose closure contains the tuple. On a Hausdorff space
any sequence passing all tests at a fixed history is compactly bounded.
For countably many compact obstacles a countable tree of histories
suffices to detect simultaneous hits by compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

open CountableHistories

variable {X : Type*} [TopologicalSpace X]

private def test {n : ℕ} (F : Set (Set X)) : Set (Fin n → X) :=
  {v | ∃ W ∈ F, ∀ i, v i ∈ closure W}

private theorem test_closed {n : ℕ} {F : Set (Set X)} (hf : F.Finite) :
    IsClosed (test (n := n) F) := by
  have he : test F = ⋃ W ∈ F, ⋂ i : Fin n,
      (fun v : Fin n → X ↦ v i) ⁻¹' closure W := by
    ext v
    simp only [test, mem_ofPred_eq, mem_iUnion, mem_iInter, mem_preimage, exists_prop]
  rw [he]
  exact hf.isClosed_biUnion fun W _ ↦ isClosed_iInter fun i ↦
    isClosed_closure.preimage (continuous_apply i)

private theorem bounded_sequence [T2Space X]
    (F : Move .compact X → Set (Set X)) (hF : ∀ u, F u ⊆ u.val ∧ (F u).Finite)
    (f : ℕ → X) (h : ∀ n, (fun i : Fin n ↦ f i) ∈ ⋂ u, test (F u)) :
    ∃ K : Set X, IsCompact K ∧ ∀ i, f i ∈ K := by
  by_contra hn
  let u : Move .compact X :=
    ⟨_, miss_cover (A := range f) (fun ⟨K, hk, hs⟩ ↦ hn ⟨K, hk, range_subset_iff.mp hs⟩)⟩
  have : Finite (F u) := (hF u).2.to_subtype
  have hmiss (W : F u) : ∃ i, f i ∉ closure W.val := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((hF u).1 W.property).2
    exact ⟨i, hi⟩
  choose i hi using hmiss
  obtain ⟨b, hb⟩ := (finite_range i).bddAbove
  obtain ⟨W, hw, ht⟩ := mem_iInter.mp (h (b + 1)) u
  exact hi ⟨W, hw⟩ (ht ⟨_, Nat.lt_succ_of_le (hb (mem_range_self ⟨W, hw⟩))⟩)

-- If no choice of a point from each obstacle passes all tests, finitely
-- many next moves suffice to witness that failure on the whole product.
private theorem finite_refutation {n : ℕ} {A : Set (Set X)} (hc : ∀ B ∈ A, IsCompact B)
    (F : Move .compact X → Set (Set X)) (hf : ∀ u, (F u).Finite) (B : Fin n → A) :
    ∃ T : Set (Move .compact X), T.Countable ∧
      ∀ v : Fin n → X, (∀ i, v i ∈ (B i).val) → (∀ u ∈ T, v ∈ test (F u)) →
        ∃ w : Fin n → X, w ∈ ⋂ u, test (F u) ∧ ∀ i, w i ∈ (B i).val := by
  by_cases hh : ∃ w : Fin n → X, w ∈ ⋂ u, test (F u) ∧ ∀ i, w i ∈ (B i).val
  · exact ⟨∅, countable_empty, fun _ _ _ ↦ hh⟩
  let P : Set (Fin n → X) := {v | ∀ i, v i ∈ (B i).val}
  have hP : IsCompact P := isCompact_pi_infinite fun i ↦ hc _ (B i).property
  have hcov : P ⊆ ⋃ u, (test (F u))ᶜ := by
    intro v hv
    by_contra hn
    exact hh ⟨v, mem_iInter.mpr fun u ↦ by_contra fun hu ↦ hn (mem_iUnion.mpr ⟨u, hu⟩), hv⟩
  obtain ⟨T, ht⟩ := hP.elim_finite_subcover _ (fun u ↦ (test_closed (hf u)).isOpen_compl) hcov
  refine ⟨T, T.finite_toSet.countable, fun v hv h ↦ ?_⟩
  obtain ⟨u, hu, hbad⟩ := mem_iUnion₂.mp (ht hv)
  exact (hbad (h u hu)).elim

private theorem countable_tree {S : Type*} (a : S) (next : S → Set S)
    (hn : ∀ s, (next s).Countable) :
    ∃ e : ℕ → S, a ∈ range e ∧ ∀ s ∈ range e, next s ⊆ range e := by
  let C : ℕ → Set S := Nat.rec {a} fun _ Y ↦ ⋃ s ∈ Y, next s
  have hc (n : ℕ) : (C n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun s _ ↦ hn s
  have ha : a ∈ ⋃ n, C n := mem_iUnion.mpr ⟨0, rfl⟩
  obtain ⟨e, he⟩ := (countable_iUnion hc).exists_eq_range ⟨a, ha⟩
  refine ⟨e, he ▸ ha, ?_⟩
  rw [← he]
  intro s hs t ht
  obtain ⟨n, h⟩ := mem_iUnion.mp hs
  exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨s, h, ht⟩⟩

/-- On countably many compact obstacles, there are countably many closed tests
on finite tuples. The obstacles hit by any compact set admit simultaneous choices
passing one common test. Conversely, passing a common test bounds a sequence by
a compact set. -/
theorem obstacle_tests [T2Space X] (hm : Wins .compact .fin .history X)
    {A : Set (Set X)} (ha : A.Countable) (hc : ∀ B ∈ A, IsCompact B) :
    ∃ D : ℕ → (n : ℕ) → Set (Fin n → X),
      (∀ h n, IsClosed (D h n)) ∧
      (∀ h (f : ℕ → X), (∀ n, (fun i : Fin n ↦ f i) ∈ D h n) →
        ∃ K : Set X, IsCompact K ∧ ∀ i, f i ∈ K) ∧
      (∀ K : Set X, IsCompact K → ∃ h, ∀ (n : ℕ) (B : Fin n → Set X),
        (∀ i, B i ∈ A) → (∀ i, (B i ∩ K).Nonempty) →
        ∃ v ∈ D h n, ∀ i, v i ∈ B i) ∧
      ∀ h n m (e : Fin n → Fin m), ∀ v ∈ D h m, v ∘ e ∈ D h n := by
  classical
  by_cases hX : IsCompact (univ : Set X)
  · refine ⟨fun _ _ ↦ univ, fun _ _ ↦ isClosed_univ,
      fun _ _ _ ↦ ⟨_, hX, fun _ ↦ trivial⟩, fun K _ ↦ ⟨0, fun n B _ hh ↦ ?_⟩,
      fun _ _ _ _ _ _ ↦ trivial⟩
    choose v hv using hh
    exact ⟨v, trivial, fun i ↦ (hv i).1⟩
  let u₀ : Move .compact X := ⟨_, miss_cover (A := univ) (by
    rintro ⟨K, hk, hs⟩
    exact hX ((subset_univ K).antisymm hs ▸ hk))⟩
  obtain ⟨a, F, hl, hw⟩ := barrier hm u₀
  have hf (s u) : (F s u).Finite := (hl s u).2
  choose T ht htest using fun s (n : ℕ) (B : Fin n → A) ↦ finite_refutation hc (F s) (hf s) B
  have : Countable A := ha.to_subtype
  let next (s : State .compact X) := ⋃ n, ⋃ B : Fin n → A, step s '' T s n B
  obtain ⟨e, he, hn⟩ := countable_tree a next fun s ↦ countable_iUnion fun n ↦
    countable_iUnion fun B ↦ (ht s n B).image _
  let D (h n : ℕ) : Set (Fin n → X) := ⋂ u, test (F (e h) u)
  refine ⟨D, fun h _ ↦ isClosed_iInter fun u ↦ test_closed (hf (e h) u),
    fun h ↦ bounded_sequence _ (hl (e h)), fun K hk ↦ ?_, ?_⟩
  · obtain ⟨_, ⟨h, rfl⟩, hh⟩ := hw _ he K hk
    refine ⟨h, fun n B hb hbk ↦ ?_⟩
    choose v hv using hbk
    let b (i) : A := ⟨B i, hb i⟩
    refine htest (e h) n b v (fun i ↦ (hv i).1) fun u hu ↦ ?_
    have hm : step (e h) u ∈ next (e h) :=
      mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨b, mem_image_of_mem _ hu⟩⟩
    obtain ⟨W, hW, hw⟩ := hh u (hn _ (mem_range_self h) hm)
    exact ⟨W, hW, fun i ↦ subset_closure (hw (hv i).2)⟩
  intro h n m p v hv
  refine mem_iInter.mpr fun u ↦ ?_
  obtain ⟨W, hw, hs⟩ := mem_iInter.mp hv u
  exact ⟨W, hw, fun i ↦ hs (p i)⟩

end TopologyByExample.CoverGames.Hausdorff
