/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.MengerPartition
import Mathlib.Tactic

/-!
# A set which meets the separators and avoids small partitions

Let `K` be a compact metrizable space of dimension at most `n + 2`. Under the continuum hypothesis
there is a set `N` which meets all closed sets of dimension at least `n + 1`, and such that each
closed set `L` of dimension `k ≤ n + 1` has partitions of dimension at most `k - 1` which do not
meet `N`. The points of `N` are chosen by a recursion of length `ω₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThresholdSet

open ClosedUnions GeneralPosition

variable {K : Type} [TopologicalSpace K]

theorem cut_singleton [T1Space K] (e : K) : Cut 1 ({e} : Set K) := fun A B _ _ hAB ↦ by
  classical
  by_cases he : e ∈ A
  · exact ⟨{e}, ∅, isClosed_singleton, isClosed_empty, subset_union_left,
      disjoint_singleton_left.2 (disjoint_left.1 hAB he), empty_disjoint _, by simp [Cut]⟩
  · exact ⟨∅, {e}, isClosed_empty, isClosed_singleton, subset_union_right, empty_disjoint _,
      disjoint_singleton_left.2 he, by simp [Cut]⟩

variable (K) in
/-- A stage of the recursion: countably many chosen points, and countably many small closed sets
which are not to be met. -/
structure State (n : ℕ) where
  /-- The chosen points. -/
  E : Set K
  /-- The closed sets to be avoided. -/
  F : Set (Set K)
  /-- There are countably many points. -/
  countable_E : E.Countable
  /-- There are countably many closed sets. -/
  countable_F : F.Countable
  /-- The sets are closed. -/
  closed : ∀ Z ∈ F, IsClosed Z
  /-- The sets are small. -/
  cut : ∀ Z ∈ F, Cut (n + 1) Z
  /-- The points are not in the sets. -/
  disj : ∀ Z ∈ F, Disjoint E Z

instance (n : ℕ) : Preorder (State K n) := Preorder.lift fun p ↦ (p.E, p.F)

theorem State.le_def {n : ℕ} {p q : State K n} : p ≤ q ↔ p.E ⊆ q.E ∧ p.F ⊆ q.F := Iff.rfl

theorem exists_bound {n : ℕ} (C : Set (State K n)) (hC : C.Countable) (h : IsChain (· ≤ ·) C) :
    ∃ p, ∀ q ∈ C, q ≤ p := by
  refine ⟨⟨⋃ q ∈ C, q.E, ⋃ q ∈ C, q.F, hC.biUnion fun q _ ↦ q.countable_E,
    hC.biUnion fun q _ ↦ q.countable_F, fun Z hZ ↦ ?_, fun Z hZ ↦ ?_, fun Z hZ ↦ ?_⟩,
    fun q hq ↦ State.le_def.2 ⟨subset_biUnion_of_mem (u := State.E) hq,
      subset_biUnion_of_mem (u := State.F) hq⟩⟩
  · obtain ⟨q, -, hZ⟩ := mem_iUnion₂.1 hZ
    exact q.closed Z hZ
  · obtain ⟨q, -, hZ⟩ := mem_iUnion₂.1 hZ
    exact q.cut Z hZ
  · obtain ⟨q, hq, hZ⟩ := mem_iUnion₂.1 hZ
    rw [Set.disjoint_left]
    intro x hx
    obtain ⟨r, hr, hx⟩ := mem_iUnion₂.1 hx
    rcases h.total hq hr with h' | h'
    · exact Set.disjoint_left.1 (r.disj Z ((State.le_def.1 h').2 hZ)) hx
    · exact Set.disjoint_left.1 (q.disj Z hZ) ((State.le_def.1 h').1 hx)

/-- The property required of the closed sets of small dimension. -/
def Good (F : Set (Set K)) (n : ℕ) (L : Set K) : Prop :=
  ∀ k ≤ n + 1, Cut (k + 1) L → ∀ A C : Set K, IsClosed A → IsClosed C → Disjoint A C →
    ∃ P Q : Set K, IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧ Disjoint P C ∧ Disjoint Q A ∧
      Cut k (L ∩ (P ∩ Q)) ∧ ∃ Z ∈ F, L ∩ (P ∩ Q) ⊆ Z

variable [CompactSpace K] [MetrizableSpace K]

theorem exists_point {n : ℕ} (p : State K n) {C : Set K} (hC : IsClosed C) (h : ¬ Cut (n + 1) C) :
    ∃ q : State K n, p ≤ q ∧ (C ∩ q.E).Nonempty := by
  obtain ⟨x, hxC, hx⟩ : ∃ x ∈ C, ∀ Z ∈ p.F, x ∉ Z := by
    by_contra! hcon
    obtain ⟨f, hf⟩ := (p.countable_F.insert ∅).exists_eq_range (insert_nonempty _ _)
    have hf' : ∀ i, f i = ∅ ∨ f i ∈ p.F := fun i ↦ by
      have : f i ∈ insert ∅ p.F := hf ▸ mem_range_self i
      simpa using this
    refine h (cut_of_iUnion hC (F := f) (fun i ↦ ?_) (fun i ↦ ?_) fun x hx ↦ ?_)
    · rcases hf' i with h | h
      · exact h ▸ isClosed_empty
      · exact p.closed _ h
    · rcases hf' i with h | h
      · exact cut_le (Nat.zero_le _) h
      · exact p.cut _ h
    · obtain ⟨Z, hZ, hxZ⟩ := hcon x hx
      obtain ⟨i, rfl⟩ : Z ∈ range f := hf ▸ mem_insert_of_mem _ hZ
      exact mem_iUnion.2 ⟨i, hxZ⟩
  refine ⟨⟨insert x p.E, p.F, p.countable_E.insert x, p.countable_F, p.closed, p.cut,
    fun Z hZ ↦ disjoint_insert_left.2 ⟨hx Z hZ, p.disj Z hZ⟩⟩,
    State.le_def.2 ⟨subset_insert _ _, Subset.rfl⟩, x, hxC, mem_insert _ _⟩

theorem exists_good {n : ℕ} (p : State K n) {L : Set K} (hL : IsClosed L) :
    ∃ q : State K n, p ≤ q ∧ Good q.F n L := by
  by_cases h : ∃ k ≤ n + 1, Cut (k + 1) L
  · obtain ⟨k₀, hk₀, hLk⟩ := h
    have : Countable p.E := p.countable_E.to_subtype
    let ι := {k : ℕ // k ≤ n + 1 ∧ Cut (k + 1) L} ⊕ p.E
    let Z : ι → Set K := Sum.elim (fun _ ↦ L) fun e ↦ {e.val}
    let d : ι → ℕ := Sum.elim (fun k ↦ k.val) fun _ ↦ 0
    obtain ⟨D, hD, hDZ, hDP⟩ := exists_family (Z := Z) (n := d)
      (by rintro (_ | _) <;> [exact hL; exact isClosed_singleton])
      (by rintro (k | e) <;> [exact k.property.2; exact cut_singleton e.val])
    refine ⟨⟨p.E, p.F ∪ range fun i ↦ L ∩ D i, p.countable_E,
      p.countable_F.union (countable_range _), ?_, ?_, ?_⟩,
      State.le_def.2 ⟨Subset.rfl, subset_union_left⟩, fun k hk hkL A C hA hC hAC ↦ ?_⟩
    · rintro Z (hZ | ⟨i, rfl⟩)
      · exact p.closed Z hZ
      · exact hL.inter (hD i)
    · rintro Z (hZ | ⟨i, rfl⟩)
      · exact p.cut Z hZ
      · exact cut_le hk₀ (hDZ i (Sum.inl ⟨k₀, hk₀, hLk⟩))
    · rintro Z (hZ | ⟨i, rfl⟩)
      · exact p.disj Z hZ
      · refine Set.disjoint_left.2 fun e he heD ↦ ?_
        have h0 : ({e} ∩ D i : Set K) = ∅ := hDZ i (Sum.inr ⟨e, he⟩)
        exact (h0 ▸ ⟨rfl, heD.2⟩ : e ∈ (∅ : Set K))
    · obtain ⟨P, Q, i, hP, hQ, hPQ, hPC, hQA, hPQD⟩ := hDP A C hA hC hAC
      have hsub : L ∩ (P ∩ Q) ⊆ L ∩ D i := inter_subset_inter_right _ hPQD
      exact ⟨P, Q, hP, hQ, hPQ, hPC, hQA, (hDZ i (Sum.inl ⟨k, hk, hkL⟩)).mono hsub, _,
        Or.inr ⟨i, rfl⟩, hsub⟩
  · exact ⟨p, le_rfl, fun k hk hkL ↦ (h ⟨k, hk, hkL⟩).elim⟩

omit [CompactSpace K] [MetrizableSpace K] in
/-- The open sets of a second countable space are described by sets of natural numbers. -/
theorem exists_code [SecondCountableTopology K] : ∃ B : ℕ → Set K, (∀ i, IsOpen (B i)) ∧
    ∀ U : Set K, IsOpen U → ∃ c : Set ℕ, U = ⋃ i ∈ c, B i := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis K
  obtain ⟨B, hB⟩ := (hbc.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨B, fun i ↦ ?_, fun U hU ↦ ⟨{i | B i ⊆ U}, Subset.antisymm (fun x hx ↦ ?_)
    (iUnion₂_subset fun i hi ↦ hi)⟩⟩
  · have : B i ∈ insert ∅ b := hB ▸ mem_range_self i
    rcases this with h | h
    · exact h ▸ isOpen_empty
    · exact hb.isOpen h
  · obtain ⟨V, hV, hxV, hVU⟩ := hb.exists_subset_of_mem_open hx hU
    obtain ⟨i, rfl⟩ : V ∈ range B := hB ▸ mem_insert_of_mem _ hV
    exact mem_biUnion hVU hxV

/-- Under the continuum hypothesis there is a set which meets all closed sets of dimension at least
`n + 1`, avoids countably many given smaller closed sets, and does not meet suitable small
partitions of smaller closed sets. -/
theorem exists_set (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) {n : ℕ} {R : Set (Set K)}
    (hRc : R.Countable) (hR : ∀ Z ∈ R, IsClosed Z ∧ Cut (n + 1) Z) :
    ∃ N : Set K, (∀ Z ∈ R, Disjoint N Z) ∧
      (∀ C : Set K, IsClosed C → ¬ Cut (n + 1) C → (C ∩ N).Nonempty) ∧
      ∀ L : Set K, IsClosed L → ∀ k ≤ n + 1, Cut (k + 1) L → ∀ A C : Set K, IsClosed A →
        IsClosed C → Disjoint A C → ∃ P Q : Set K, IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧
          Disjoint P C ∧ Disjoint Q A ∧ Cut k (L ∩ (P ∩ Q)) ∧ Disjoint N (L ∩ (P ∩ Q)) := by
  obtain ⟨B, hB, hBU⟩ := exists_code (K := K)
  let U : Set ℕ → Set K := fun c ↦ ⋃ i ∈ c, B i
  have hU : ∀ c, IsClosed (U c)ᶜ := fun c ↦ (isOpen_biUnion fun i _ ↦ hB i).isClosed_compl
  have hcode : ∀ C : Set K, IsClosed C → ∃ c, C = (U c)ᶜ := fun C hC ↦ by
    obtain ⟨c, hc⟩ := hBU Cᶜ hC.isOpen_compl
    exact ⟨c, by rw [← compl_compl C, hc]⟩
  let D : Set ℕ ⊕ Set ℕ → Set (State K n) := Sum.elim
    (fun c ↦ {p | ¬ Cut (n + 1) (U c)ᶜ → ((U c)ᶜ ∩ p.E).Nonempty}) fun c ↦ {p | Good p.F n (U c)ᶜ}
  have hD : ∀ t p, ∃ q ∈ D t, p ≤ q := by
    rintro (c | c) p
    · by_cases h : Cut (n + 1) (U c)ᶜ
      · exact ⟨p, fun h' ↦ (h' h).elim, le_rfl⟩
      · obtain ⟨q, hpq, hq⟩ := exists_point p (hU c) h
        exact ⟨q, fun _ ↦ hq, hpq⟩
    · obtain ⟨q, hpq, hq⟩ := exists_good p (hU c)
      exact ⟨q, hq, hpq⟩
  have hcard : #(Set ℕ ⊕ Set ℕ) ≤ ℵ₁ := by
    rw [← hCH, Cardinal.mk_sum, Cardinal.mk_set]
    simp
  let p₀ : State K n := ⟨∅, R, countable_empty, hRc, fun Z hZ ↦ (hR Z hZ).1,
    fun Z hZ ↦ (hR Z hZ).2, fun _ _ ↦ empty_disjoint _⟩
  obtain ⟨s, hs, hch⟩ := MengerPartition.exists_chain hcard p₀ exists_bound D hD
  have hav : ∀ t, ∀ Z ∈ (s t).F, Disjoint (⋃ t, (s t).E) Z := fun t Z hZ ↦ by
    rw [disjoint_iUnion_left]
    intro t'
    rcases hch t t' with h | h
    · exact (s t').disj Z ((State.le_def.1 h).2 hZ)
    · exact ((s t).disj Z hZ).mono_left (State.le_def.1 h).1
  refine ⟨⋃ t, (s t).E, fun Z hZ ↦ hav (Sum.inl ∅) Z ((State.le_def.1 (hs _).2).2 hZ),
    fun C hC h ↦ ?_, fun L hL k hk hkL A C hA hC hAC ↦ ?_⟩
  · obtain ⟨c, rfl⟩ := hcode C hC
    obtain ⟨x, hx, hxs⟩ := (hs (Sum.inl c)).1 h
    exact ⟨x, hx, mem_iUnion.2 ⟨_, hxs⟩⟩
  · obtain ⟨c, rfl⟩ := hcode L hL
    obtain ⟨P, Q, hP, hQ, hPQ, hPC, hQA, hcut, Z, hZ, hsub⟩ :=
      (hs (Sum.inr c)).1 k hk hkL A C hA hC hAC
    exact ⟨P, Q, hP, hQ, hPQ, hPC, hQA, hcut, (hav _ Z hZ).mono_right hsub⟩

end TopologyByExample.OpenProblems.Resolved.ThresholdSet
