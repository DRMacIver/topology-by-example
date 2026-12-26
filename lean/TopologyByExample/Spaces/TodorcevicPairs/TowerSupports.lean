/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import Mathlib.Data.Set.Card

/-!
# Allowed supports in the Cantor cube on a tower

A finite collection of different prefixes requests a common member of the corresponding
tower sets, with a bound on how far one needs to search. Every allowed support is bounded
in the tower order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.TodorcevicPairs.Tower

/-- The initial ordinal of the tower number. -/
abbrev Index := towerLength.ToType

/-- The code for the first k membership decisions of a tower member. -/
def stamp (k : ℕ) (i : Index) (j : Fin k) : Bool := by
  classical
  exact decide (j.val ∈ tower i)

theorem stamp_mem {k : ℕ} {i j : Index} (h : stamp k i = stamp k j)
    {m : ℕ} (hm : m < k) : m ∈ tower i ↔ m ∈ tower j := by
  simpa only [stamp, decide_eq_decide] using congrFun h ⟨m, hm⟩

theorem stamp_shorter {k L : ℕ} {i j : Index} (h : stamp L i = stamp L j) (hk : k ≤ L) :
    stamp k i = stamp k j :=
  funext fun m ↦ congrFun h ⟨m, m.isLt.trans_le hk⟩

/-- A sufficiently long prefix distinguishes the members of a finite set of indices. -/
theorem separate {F : Set Index} (hF : F.Finite) (m : ℕ) :
    ∃ L > m, InjOn (stamp L) F := by
  classical
  have := hF.to_subtype
  have he (i j : F) (h : i.val ≠ j.val) : ∃ n, ¬ (n ∈ tower i ↔ n ∈ tower j) :=
    not_forall.mp fun e ↦ h (isTower_tower.injective (Set.ext e))
  choose! n hn using he
  obtain ⟨N, hN⟩ := (finite_range fun p : F × F ↦ n p.1 p.2).bddAbove
  refine ⟨max m N + 1, Nat.lt_succ_of_le (le_max_left _ _), fun i hi j hj h ↦ ?_⟩
  by_contra hne
  apply hn ⟨i, hi⟩ ⟨j, hj⟩ hne
  exact stamp_mem h (Nat.lt_succ_of_le
    ((hN (mem_range_self (⟨i, hi⟩, ⟨j, hj⟩))).trans (le_max_right _ _)))

/-- All prefixes of the given length on the support. -/
def traces (k : ℕ) (S : Set Index) : Set (Fin k → Bool) := stamp k '' S

/-- A support is allowed when each n+2 different length-k prefixes have a witness in
the interval [n,k] belonging to every member of the support. -/
def Allowed (S : Set Index) : Prop :=
  ∀ k n : ℕ, n + 2 ≤ (traces k S).ncard → ∃ m ∈ Icc n k, ∀ i ∈ S, m ∈ tower i

variable {S T : Set Index}

theorem Allowed.mono (h : Allowed S) (ht : T ⊆ S) : Allowed T := by
  intro k n hn
  have hle : (traces k T).ncard ≤ (traces k S).ncard := ncard_le_ncard (image_mono ht)
  obtain ⟨m, hm, h'⟩ := h k n (hn.trans hle)
  exact ⟨m, hm, fun i hi ↦ h' i (ht hi)⟩

theorem allowed_singleton (i : Index) : Allowed {i} := by
  intro k n h
  simp only [traces, image_singleton, ncard_singleton] at h
  omega

theorem finite_common (h : S.Finite) : (⋂ i ∈ S, tower i).Infinite := by
  obtain ⟨j, hj⟩ := exists_forall_lt_of_countable_towerLength h.countable
  exact (almostSubset_biInter h fun i hi ↦ isTower_tower.almostSubset_of_le
    (hj i hi).le).infinite (isTower_tower.infinite j)

/-- Any infinite allowed support has an infinite common intersection. -/
theorem Allowed.infinite_common (h : Allowed S) : (⋂ i ∈ S, tower i).Infinite := by
  rcases S.finite_or_infinite with hs | hs
  · exact finite_common hs
  apply infinite_of_forall_exists_gt
  intro n
  obtain ⟨F, hfs, hf, he⟩ := hs.exists_subset_ncard_eq (n + 1 + 2)
  obtain ⟨k, _, hk⟩ := separate hf 0
  have hle : n + 1 + 2 ≤ (traces k S).ncard := by
    rw [← he, ← hk.ncard_image]
    exact ncard_le_ncard (image_mono hfs)
  obtain ⟨m, hm, h'⟩ := h k (n + 1) hle
  exact ⟨m, mem_iInter₂.mpr h', hm.1⟩

/-- The lack of an infinite pseudointersection forces all supports to be bounded. -/
theorem Allowed.bounded (h : Allowed S) : ∃ i, ∀ j ∈ S, j < i := by
  obtain ⟨i, hi⟩ := isTower_tower.exists_not_almostSubset _ h.infinite_common
  exact ⟨i, fun j hj ↦ lt_of_not_ge fun hji ↦ hi (AlmostSubset.subset_trans
    (fun _ hm ↦ mem_iInter₂.mp hm j hj) (isTower_tower.almostSubset_of_le hji))⟩

end TopologyByExample.TodorcevicPairs.Tower
