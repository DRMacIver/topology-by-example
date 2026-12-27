/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Range
import Mathlib.Data.Finset.Filter

/-!
# A reversible pebble game on a hereditary family

A move removes or adds a pebble at an index `q` when a larger occupied
index lies at most `B q`. The allowed positions form a hereditary family
of finite sets with no infinite increasing chain. Any fixed target index
can be detected by a predicate depending on finitely many indices,
invariant under all moves and false at the empty position.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Finset

namespace TopologyByExample.Gate

/-- A hereditary family of finite sets with no infinite increasing chain,
in the form of a maximality principle for arbitrary subfamilies. -/
structure PebbleFamily (K : Finset ℕ → Prop) : Prop where
  subset : ∀ ⦃A D⦄, K A → D ⊆ A → K D
  maximal : ∀ P : Finset ℕ → Prop, (∃ A, K A ∧ P A) →
    ∃ A, K A ∧ P A ∧ ∀ q ∉ A, K (insert q A) → ¬ P (insert q A)

/-- An invariant of the reversible moves depending on a finite initial segment. -/
structure PebbleInvariant (K : Finset ℕ → Prop) (B : ℕ → ℕ) (g : Finset ℕ → Prop) : Prop where
  empty : ¬ g ∅
  finite : ∃ n : ℕ, ∀ A q, n ≤ q → (g A ↔ g (A.erase q))
  move : ∀ A q r, K A → q ∈ A → r ∈ A → q < r → r ≤ B q → (g A ↔ g (A.erase q))

namespace PebbleInvariant

variable {K : Finset ℕ → Prop} {B : ℕ → ℕ} {g f : Finset ℕ → Prop}

private theorem union (hg : PebbleInvariant K B g) (hf : PebbleInvariant K B f) :
    PebbleInvariant K B (fun A ↦ g A ∨ f A) := by
  obtain ⟨n, hn⟩ := hg.finite
  obtain ⟨m, hm⟩ := hf.finite
  exact ⟨fun h ↦ h.elim hg.empty hf.empty, ⟨max n m, fun A q h ↦
    or_congr (hn A q (le_of_max_le_left h)) (hm A q (le_of_max_le_right h))⟩,
    fun A q r h hq hr l u ↦ or_congr (hg.move A q r h hq hr l u) (hf.move A q r h hq hr l u)⟩

private theorem collect (s : Finset ℕ) (P : ℕ → Finset ℕ → Prop)
    (h : ∀ i ∈ s, ∃ g, PebbleInvariant K B g ∧ ∀ A, K A → P i A → g A) :
    ∃ g, PebbleInvariant K B g ∧ ∀ A, K A → ∀ i ∈ s, P i A → g A := by
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨fun _ ↦ False, ⟨id, ⟨0, fun _ _ _ ↦ Iff.rfl⟩, fun _ _ _ _ _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
    simp
  | @insert i s _ ih =>
    obtain ⟨f, hf, hfi⟩ := h i (mem_insert_self ..)
    obtain ⟨g, hg, hgs⟩ := ih (fun j hj ↦ h j (mem_insert_of_mem hj))
    refine ⟨_, hf.union hg, fun A hA j hj hP ↦ ?_⟩
    rcases mem_insert.mp hj with rfl | hjs
    · exact Or.inl (hfi A hA hP)
    · exact Or.inr (hgs A hA j hjs hP)

private theorem erase_above {n : ℕ} (h : ∀ A q, n ≤ q → (g A ↔ g (A.erase q)))
    {s A : Finset ℕ} (hs : s ⊆ A) (ha : ∀ q ∈ A, q < n → q ∈ s) : g A ↔ g s := by
  by_cases he : A = s
  · rw [he]
  obtain ⟨q, hq, hqs⟩ := not_subset.mp (show ¬ A ⊆ s from fun t ↦ he (Subset.antisymm t hs))
  exact (h A q (le_of_not_gt fun u ↦ hqs (ha q hq u))).trans
    (erase_above h (subset_erase.mpr ⟨hs, hqs⟩)
      (fun j hj ↦ ha j (mem_of_mem_erase hj)))
termination_by A.card
decreasing_by exact card_erase_lt_of_mem hq

end PebbleInvariant

namespace PebbleFamily

variable {K : Finset ℕ → Prop} {B : ℕ → ℕ}

private def tail (m : ℕ) (A : Finset ℕ) : Finset ℕ := A.filter (m < ·)

private def link (K : Finset ℕ → Prop) (s A : Finset ℕ) : Prop :=
  K (s ∪ A) ∧ ∀ m ∈ s, ∀ q ∈ A, m < q

private def detects (K : Finset ℕ → Prop) (B : ℕ → ℕ) (s : Finset ℕ) : Prop :=
  ∃ g, PebbleInvariant K B g ∧ ∀ A, K A → s ⊆ A → g A

private theorem links (hK : PebbleFamily K) (s A : Finset ℕ) (hA : link K s A)
    (m : ℕ) (hm : m ∈ A) : link K (insert m s) (tail m A) := by
  refine ⟨hK.subset hA.1 ?_, ?_⟩
  · intro q hq
    rcases mem_union.mp hq with u | v
    · rcases mem_insert.mp u with rfl | w
      · exact mem_union_right _ hm
      · exact mem_union_left _ w
    · exact mem_union_right _ (mem_filter.mp v).1
  · intro i hi q hq
    rcases mem_insert.mp hi with rfl | u
    · exact (mem_filter.mp hq).2
    · exact hA.2 i u q (mem_filter.mp hq).1

private theorem marker (hK : PebbleFamily K) (s : Finset ℕ) (m : ℕ)
    (h : ∀ i, detects (link K (insert m s)) B {i}) :
    ∃ f, PebbleInvariant (link K s) B f ∧
      ∀ A, m ∈ A → (∀ q ∈ A, q ≤ m) → f A := by
  obtain ⟨g, hg, hgi⟩ := PebbleInvariant.collect (range (B m + 1)) (fun i A ↦ ({i} : Finset ℕ) ⊆ A)
    (fun i _ ↦ h i)
  obtain ⟨n, hn⟩ := hg.finite
  refine ⟨fun A ↦ m ∈ A ∧ ¬ g (tail m A), ⟨fun h ↦ notMem_empty m h.1, ?_, ?_⟩, ?_⟩
  · refine ⟨max n (m+1), fun A q hq ↦ ?_⟩
    have he : m ≠ q := Nat.ne_of_lt (le_of_max_le_right hq)
    simp only [mem_erase, he, ne_eq, not_false_eq_true, true_and]
    have ht : tail m (A.erase q) = (tail m A).erase q := by
      ext
      simp [tail, and_assoc]
    rw [ht, hn (tail m A) q (le_of_max_le_left hq)]
  · intro A q r hA hq hr hqr hu
    rcases lt_trichotomy q m with l | rfl | l
    · have ht : tail m (A.erase q) = tail m A := by
        ext i
        simp only [tail, mem_filter, mem_erase]
        exact ⟨fun h ↦ ⟨h.1.2, h.2⟩, fun h ↦ ⟨⟨(l.trans h.2).ne', h.1⟩, h.2⟩⟩
      simp [ht, l.ne']
    · have hp : g (tail q A) :=
        hgi _ (hK.links _ _ hA _ hq) r (mem_range.mpr (Nat.lt_succ_of_le hu))
          (singleton_subset_iff.mpr (mem_filter.mpr ⟨hr, hqr⟩))
      simp [hp]
    · have ht : tail m (A.erase q) = (tail m A).erase q := by
        ext
        simp [tail, and_assoc]
      simp only [mem_erase, l.ne, ne_eq, not_false_eq_true, true_and, ht]
      exact and_congr_right fun hm ↦ not_congr (hg.move _ q r (hK.links _ _ hA _ hm)
        (mem_filter.mpr ⟨hq, l⟩) (mem_filter.mpr ⟨hr, l.trans hqr⟩) hqr hu)
  · intro A hm he
    have ht : tail m A = ∅ := eq_empty_iff_forall_notMem.mpr fun q h ↦
      (not_lt_of_ge (he q (mem_filter.mp h).1)) (mem_filter.mp h).2
    exact ⟨hm, ht ▸ hg.empty⟩

private theorem undetected {s : Finset ℕ} (hK : PebbleFamily K) (A : Finset ℕ)
    (h : ¬ detects (link K s) B A) : link K s A := by
  by_contra he
  apply h
  refine ⟨fun _ ↦ False, ⟨id, ⟨0, fun _ _ _ ↦ Iff.rfl⟩, fun _ _ _ _ _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
  intro D hD hAD
  exact he ⟨hK.subset hD.1 (union_subset_union_right hAD),
    fun m hm q hq ↦ hD.2 m hm q (hAD hq)⟩

private theorem extend_detector {s : Finset ℕ}
    (h : ∀ q ∉ s, detects K B (insert q s)) {g : Finset ℕ → Prop}
    (hg : PebbleInvariant K B g) (hs : g s) : detects K B s := by
  obtain ⟨n, hn⟩ := hg.finite
  obtain ⟨f, hf, hfi⟩ := PebbleInvariant.collect ((range n).filter (· ∉ s))
    (fun i A ↦ insert i s ⊆ A) (fun i hi ↦ h i (mem_filter.mp hi).2)
  refine ⟨_, hg.union hf, fun A hA hsub ↦ ?_⟩
  by_cases ha : ∀ q ∈ A, q < n → q ∈ s
  · exact Or.inl ((PebbleInvariant.erase_above hn hsub ha).mpr hs)
  · push Not at ha
    obtain ⟨q, hq, hlt, hqs⟩ := ha
    exact Or.inr (hfi A hA q (mem_filter.mpr ⟨mem_range.mpr hlt, hqs⟩)
      (insert_subset hq hsub))

/-- On a hereditary family without infinite ascending chains, the empty
position can be separated from all positions containing a given pebble
by an invariant depending on only finitely many coordinates. -/
theorem detector (hK : PebbleFamily K) (B : ℕ → ℕ) (i : ℕ) :
    ∃ g, PebbleInvariant K B g ∧ ∀ A, K A → i ∈ A → g A := by
  suffices h : detects (link K ∅) B {i} by
    have he : link K ∅ = K := by funext A; simp [link]
    simpa [detects, he] using h
  by_contra h
  let P (s : Finset ℕ) := ∃ j, ¬ detects (link K s) B {j}
  have hk : K ∅ := hK.subset (hK.undetected _ h).1 (empty_subset _)
  obtain ⟨s, _, ⟨j, hj⟩, hm⟩ := hK.maximal P ⟨∅, hk, i, h⟩
  let Q (A : Finset ℕ) := A.Nonempty ∧ ¬ detects (link K s) B A
  have hs {A : Finset ℕ} (ha : ¬ detects (link K s) B A) : K A :=
    hK.subset (hK.undetected _ ha).1 (subset_union_right)
  obtain ⟨A, _, ⟨ha, hd⟩, hmax⟩ :=
    hK.maximal Q ⟨{j}, hs hj, singleton_nonempty _, hj⟩
  let m := A.max' ha
  have hma : m ∈ A := max'_mem A ha
  have hA := hK.undetected _ hd
  have hms : m ∉ s := fun h ↦ (lt_irrefl m) (hA.2 m h m hma)
  have hkm : K (insert m s) := hK.subset hA.1
    (insert_subset (mem_union_right _ hma) subset_union_left)
  obtain ⟨f, hf, hmf⟩ := hK.marker s m (B := B)
    (fun k ↦ by_contradiction fun hk ↦ hm m hms hkm ⟨k, hk⟩)
  apply hd
  refine extend_detector ?_ hf (hmf A hma (fun q hq ↦ le_max' A q hq))
  exact fun q hq ↦ by_contradiction fun hn ↦
    hmax q hq (hs hn) ⟨insert_nonempty .., hn⟩

end PebbleFamily

end TopologyByExample.Gate
