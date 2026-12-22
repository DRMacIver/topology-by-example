/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Covering tuples by single choices

The Rothberger property lets us cover all tuples of a fixed length in
a compact set by single selections from finitely many prescribed ω-covers.
We then use the k-Rothberger property to cover all tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem choose_members {k : Kind} (hw : Wins k .one .sequence X)
    (U : ℕ → Set (Set X)) (hl : ∀ n, Legal k (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ K : Set X, k.target K → ∃ n, K ⊆ f n := by
  obtain ⟨R, -, hR⟩ := hw.out
  obtain ⟨hr, hcov⟩ := hR U hl
  choose f hf using fun n ↦ (hr n).2
  refine ⟨f, fun n ↦ (hr n).1 (by rw [hf]; exact rfl), fun K hk ↦ ?_⟩
  obtain ⟨v, hv, hs⟩ := hcov K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  rw [hf, mem_singleton_iff] at hn
  exact ⟨n, hn ▸ hs⟩

private theorem point_indices (hr : Wins .point .one .sequence X) (hne : Nonempty X)
    (V : ℕ → X → Set X) (ho : ∀ n x, IsOpen (V n x)) (hx : ∀ n x, x ∈ V n x) :
    ∃ x : ℕ → X, ∀ y, ∃ n, y ∈ V n (x n) := by
  have h (n : ℕ) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact ⟨_, mem_range_self y, singleton_subset_iff.mpr (hx _ _)⟩
  obtain ⟨f, hf, hcov⟩ := choose_members hr _ h
  choose x hx' using hf
  refine ⟨x, fun y ↦ ?_⟩
  obtain ⟨n, hn⟩ := hcov {y} ⟨y, rfl⟩
  exact ⟨n, (hx' n).symm ▸ hn (mem_singleton y)⟩

/-- In a Rothberger space, for each compact set and each tuple length,
single choices at finitely many indices suffice to cover all the tuples.
The choices at those indices may also be required to contain a fixed
finite set. -/
theorem select_compact_tuples (hr : Wins .point .one .sequence X)
    {K : Set X} (hk : IsCompact K) (r : ℕ) (U : ℕ → Set (Set X))
    (hl : ∀ n, Legal .omega (U n)) (E : Set X) (he : E.Finite) :
    ∃ (f : ℕ → Set X) (s : Set ℕ), (∀ j, f j ∈ U j) ∧ s.Finite ∧ (∀ j ∈ s, E ⊆ f j) ∧
      ∀ t : Fin r → X, (∀ i, t i ∈ K) → ∃ j ∈ s, ∀ i, t i ∈ f j := by
  classical
  induction r generalizing U E with
  | zero =>
    choose f hf hs using fun n ↦ (hl n).2.2.2 E he
    exact ⟨f, {0}, hf, finite_singleton _, fun j _ ↦ hs j,
      fun _ _ ↦ ⟨0, rfl, fun i ↦ Fin.elim0 i⟩⟩
  | succ r ih =>
    have hne : Nonempty X := by
      by_contra hn
      obtain ⟨u, hu⟩ := (hl 0).1
      have heq : u = univ := eq_univ_of_forall fun x ↦ (hn ⟨x⟩).elim
      exact (hl 0).2.2.1 (by intro h; cases h) (heq ▸ hu)
    choose f s hf hs hE ht using fun n x ↦
      ih (fun j ↦ U (Nat.pair n j)) (fun _ ↦ hl _) (insert x E) (he.insert x)
    let V (n : ℕ) (x : X) := ⋂ j ∈ s n x, f n x j
    have ho (n x) : IsOpen (V n x) :=
      (hs n x).isOpen_biInter fun j _ ↦ (hl _).2.1 _ (hf n x j)
    obtain ⟨a, ha⟩ := point_indices hr hne V ho fun n x ↦
      mem_iInter₂.mpr fun j hj ↦ hE n x j hj (mem_insert _ _)
    obtain ⟨I, hI⟩ := hk.elim_finite_subcover (fun n ↦ V n (a n)) (fun _ ↦ ho _ _)
      (fun x _ ↦ mem_iUnion.mpr (ha x))
    let g (i : ℕ) := f i.unpair.1 (a i.unpair.1) i.unpair.2
    let S := ⋃ n ∈ I, Nat.pair n '' s n (a n)
    have hg (n j) : g (Nat.pair n j) = f n (a n) j := by simp [g]
    refine ⟨g, S, fun i ↦ ?_, I.finite_toSet.biUnion fun n _ ↦ (hs n (a n)).image _,
      ?_, fun t htk ↦ ?_⟩
    · simpa only [g, Nat.pair_unpair] using hf i.unpair.1 (a i.unpair.1) i.unpair.2
    · intro i hi
      obtain ⟨n, -, j, hj, rfl⟩ := mem_iUnion₂.mp hi
      rw [hg]
      exact (subset_insert _ _).trans (hE n (a n) j hj)
    obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hI (htk 0))
    obtain ⟨j, hj, h⟩ := ht n (a n) (fun i ↦ t i.succ) fun i ↦ htk _
    refine ⟨Nat.pair n j, mem_iUnion₂.mpr ⟨n, hn, mem_image_of_mem _ hj⟩, ?_⟩
    rw [hg]
    exact Fin.cases (mem_iInter₂.mp hx _ hj) h

private def TupleSelection (r : ℕ) (U : ℕ → Set (Set X)) (V : Set X) : Prop :=
  ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧
    ∀ t : Fin r → X, (∀ i, t i ∈ V) → ∃ j, ∀ i, t i ∈ f j

private theorem tuple_neighbourhood (hr : Wins .point .one .sequence X)
    (r : ℕ) (U : ℕ → Set (Set X)) (hl : ∀ n, Legal .omega (U n))
    {K : Set X} (hk : IsCompact K) :
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ TupleSelection r U V := by
  classical
  obtain ⟨f, s, hf, hs, -, ht⟩ := select_compact_tuples hr hk r U hl ∅ finite_empty
  let W (x : X) := ⋂ j ∈ {j ∈ s | x ∈ f j}, f j
  have ho (x) : IsOpen (W x) :=
    (hs.sep _).isOpen_biInter fun j _ ↦ (hl j).2.1 _ (hf j)
  refine ⟨⋃ x ∈ K, W x, isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ ho x,
    fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_iInter₂.mpr fun _ h ↦ h.2⟩,
    f, hf, fun t h ↦ ?_⟩
  choose x hx hw using fun i ↦ mem_iUnion₂.mp (h i)
  obtain ⟨j, hj, hm⟩ := ht x hx
  exact ⟨j, fun i ↦ mem_iInter₂.mp (hw i) j ⟨hj, hm i⟩⟩

private theorem all_tuples (hr : Wins .point .one .sequence X)
    (hk : Wins .compact .one .sequence X) (r : ℕ)
    (U : ℕ → Set (Set X)) (hl : ∀ n, Legal .omega (U n)) :
    TupleSelection r U univ := by
  classical
  let B (n j : ℕ) := U (Nat.pair n j)
  let V (n : ℕ) := {v : Set X | IsOpen v ∧ TupleSelection r (B n) v}
  have hc (n : ℕ) : Covers .compact (V n) := by
    intro K h
    obtain ⟨v, ho, hs, ht⟩ := tuple_neighbourhood hr r (B n) (fun _ ↦ hl _) h
    exact ⟨v, ⟨ho, ht⟩, hs⟩
  have sel : ∃ v : ℕ → Set X, (∀ n, v n ∈ V n) ∧
      ∀ K : Set X, IsCompact K → ∃ n, K ⊆ v n := by
    by_cases h : ∃ n, univ ∈ V n
    · obtain ⟨m, hm⟩ := h
      choose v hv _ using fun n ↦ hc n ∅ isCompact_empty
      refine ⟨fun n ↦ if n = m then univ else v n, fun n ↦ ?_, fun K _ ↦ ⟨m, by simp⟩⟩
      by_cases he : n = m
      · simpa [he] using hm
      · simpa [he] using hv n
    apply choose_members hk V
    intro n
    obtain ⟨v, hv, -⟩ := hc n ∅ isCompact_empty
    exact ⟨⟨v, hv⟩, fun _ h ↦ h.1, fun _ hn ↦ h ⟨n, hn⟩, hc n⟩
  obtain ⟨v, hv, hcover⟩ := sel
  choose f hf ht using fun n ↦ (hv n).2
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, fun i ↦ ?_, fun t _ ↦ ?_⟩
  · simpa only [B, Nat.pair_unpair] using hf i.unpair.1 i.unpair.2
  obtain ⟨n, hn⟩ := hcover _ (finite_range t).isCompact
  obtain ⟨j, hj⟩ := ht n t fun i ↦ hn (mem_range_self i)
  exact ⟨Nat.pair n j, by simpa using hj⟩

private theorem select_finite (hr : Wins .point .one .sequence X)
    (hk : Wins .compact .one .sequence X)
    (U : ℕ → Set (Set X)) (hl : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ Covers .omega (range f) := by
  choose f hf ht using fun r ↦
    all_tuples hr hk r (fun n ↦ U (Nat.pair r n)) (fun _ ↦ hl _)
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, fun i ↦ ?_, fun K hK ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hf i.unpair.1 i.unpair.2
  change K.Finite at hK
  let := hK.fintype
  let e := Fintype.equivFin K
  obtain ⟨j, hj⟩ := ht _ (fun i ↦ (e.symm i).val) fun _ ↦ trivial
  refine ⟨_, mem_range_self (Nat.pair (Fintype.card K) j), fun x hx ↦ ?_⟩
  simpa using hj (e ⟨x, hx⟩)

/-- A Rothberger space with the k-Rothberger property is ω-Rothberger. -/
theorem omegaRothberger_of_rothberger_kRothberger
    (hr : Wins .point .one .sequence X) (hk : Wins .compact .one .sequence X) :
    Wins .omega .one .sequence X := by
  classical
  choose! f hf hc using select_finite hr hk
  refine ⟨fun U n ↦ {f U n}, ?_, fun U hu ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun K hK ↦ ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hc U hu K hK
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_singleton _⟩, hn⟩

end TopologyByExample.CoverGames
