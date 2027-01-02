/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottPieces
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.SparseTwin047

/-!
# Colouring points by common predecessors

In an increasing union of sets way below that union, put finitely many
requirements on countably many colours.
For each colour its points must admit a common predecessor in the union.
This forcing is a countable union of sets with no infinite antichain,
by the Scott sequence lemma of He and Zhang applied one coordinate at a time.
The points of the ambient space can live in any universe. Only the indices
of the family to be covered appear in the conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal
open TopologyByExample.SetTheory TopologyByExample.FirstCountableScott
open TopologyByExample.ScottDenseLower TopologyByExample.CoherentScott

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X] {ι : Type}

/-- An open set as the increasing union of countably many sets way below
it. This is all that the Scott sequence lemma needs. -/
structure Exhaustion (X : Type*) [TopologicalSpace X] where
  /-- The open union. -/
  region : Set X
  /-- The Scott sequence lemma is applied in this open set. -/
  isOpen : IsOpen region
  /-- Countably many sets can hold the witnesses for the colours. -/
  level : ℕ → Set X
  /-- We can use one common level for finitely many witnesses. -/
  increasing : Monotone level
  /-- No compactness of a single level is required. -/
  below : ∀ n, WayBelowOpen (level n) region
  /-- Every point in the region is included. -/
  exhausts : ∀ x ∈ region, ∃ n, x ∈ level n

/-- A family of finite requirements, with colours in ℕ. -/
@[expose] def Allowed (W : Exhaustion X) (f : ι → X) (s : Finset (ℕ × ι)) : Prop :=
  ∀ n : ℕ, ∃ z ∈ W.region, ∀ i, (n, i) ∈ s → SpecLE z (f i)

/-- Stronger conditions impose more requirements. A point may have many colours. -/
abbrev Colouring (W : Exhaustion X) (f : ι → X) := {s : Finset (ℕ × ι) // Allowed W f s}

namespace Colouring

variable {W : Exhaustion X} {f : ι → X}

/-- For prescribed bounds on colours and compact levels. -/
@[expose] def bounded (m k : ℕ) : Set (Colouring W f) :=
  {p | (∀ a ∈ p.val, a.1 < m) ∧
    ∀ n < m, ∃ z ∈ W.level k, ∀ i, (n, i) ∈ p.val → SpecLE z (f i)}

theorem cover (p : Colouring W f) : ∃ m k, p ∈ bounded m k := by
  obtain ⟨m, hm⟩ := (p.val.image Prod.fst).exists_le
  choose z hz he using p.property
  choose r hr using fun n ↦ W.exhausts _ (hz n)
  obtain ⟨k, hk⟩ := ((Finset.range (m + 1)).image r).exists_le
  refine ⟨m + 1, k, fun a ha ↦ Nat.lt_succ_of_le
    (hm _ (Finset.mem_image_of_mem _ ha)), fun n hn ↦ ?_⟩
  exact ⟨z n,
    W.increasing (hk _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn))) (hr n), he n⟩

private theorem thin [ScottTopologySpace X] (W : Exhaustion X) (k : ℕ)
    {Y : Type*} {A : Set Y} (ha : A.Infinite) (z : A → X) (hz : ∀ p, z p ∈ W.level k) :
    ∃ B ⊆ A, B.Infinite ∧ ∃ d ∈ W.region, ∀ p : A, p.val ∈ B → SpecLE d (z p) := by
  let e := ha.natEmbedding _
  obtain ⟨d, hd, he⟩ := exists_lower_bound W.isOpen (W.below k)
    (fun i ↦ z (e i)) (fun i ↦ hz _)
  let I := {i | SpecLE d (z (e i))}
  have hi : I.Infinite := infinite_of_forall_exists_gt fun n ↦ by
    obtain ⟨j, hj, h⟩ := he (n + 1)
    exact ⟨j, h, hj⟩
  refine ⟨(Subtype.val ∘ e) '' I, image_subset_iff.mpr fun i _ ↦ (e i).property,
    hi.image (Subtype.val_injective.comp e.injective).injOn, d, hd, ?_⟩
  rintro p ⟨j, hj, h⟩
  have hp : e j = p := Subtype.ext h
  exact hp ▸ (show SpecLE d (z (e j)) from hj)

private theorem pair [ScottTopologySpace X] (m k : ℕ) {A : Set (Colouring W f)}
    (ha : A.Infinite)
    (hb : ∀ p ∈ A, ∀ n < m, ∃ z ∈ W.level k, ∀ i, (n, i) ∈ p.val → SpecLE z (f i)) :
    ∃ p ∈ A, ∃ q ∈ A, p ≠ q ∧ ∀ n < m, ∃ z ∈ W.region,
      ∀ i, (n, i) ∈ p.val ∨ (n, i) ∈ q.val → SpecLE z (f i) := by
  induction m generalizing A with
  | zero =>
    let e := ha.natEmbedding _
    exact ⟨_, (e 0).property, _, (e 1).property, fun h ↦
      Nat.zero_ne_one (e.injective (Subtype.ext h)), fun n hn ↦ (Nat.not_lt_zero n hn).elim⟩
  | succ m ih =>
    choose z hz he using fun p : A ↦ hb _ p.property m (Nat.lt_succ_self _)
    obtain ⟨B, hB, hi, d, hd, h⟩ := thin W k ha z hz
    obtain ⟨p, hp, q, hq, hne, hn⟩ := ih hi fun p h n hn ↦
      hb p (hB h) n (Nat.lt_succ_of_lt hn)
    refine ⟨p, hB hp, q, hB hq, hne, fun n hnm ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hnm with hlt | rfl
    · exact hn n hlt
    refine ⟨d, hd, fun i h' ↦ ?_⟩
    rcases h' with h' | h'
    · exact (h ⟨p, hB hp⟩ hp).trans (he _ i h')
    exact (h ⟨q, hB hq⟩ hq).trans (he _ i h')

/-- Inside a bounded part of the forcing even an infinite antichain is impossible. -/
theorem finite_part [ScottTopologySpace X] {A : Set (Colouring W f)}
    (ha : IsForcingAntichain A) (m k : ℕ) : (A ∩ bounded m k).Finite := by
  classical
  by_contra hi
  obtain ⟨p, hp, q, hq, hne, h⟩ := pair m k hi fun _ h' ↦ h'.2.2
  have hu : Allowed W f (p.val ∪ q.val) := by
    intro n
    by_cases hn : n < m
    · obtain ⟨z, hz, he⟩ := h n hn
      exact ⟨z, hz, fun i hi ↦ he i (Finset.mem_union.mp hi)⟩
    obtain ⟨z, hz, -⟩ := p.property n
    refine ⟨z, hz, fun i hi ↦ False.elim (hn ?_)⟩
    exact (Finset.mem_union.mp hi).elim (hp.2.1 _) (hq.2.1 _)
  exact ha p hp.1 q hq.1 hne ⟨⟨_, hu⟩, Finset.subset_union_left, Finset.subset_union_right⟩

theorem ccc [ScottTopologySpace X] (W : Exhaustion X) (f : ι → X) :
    CCC (Colouring W f) := by
  intro A ha
  refine (countable_iUnion fun m ↦ countable_iUnion fun k ↦ finite_part ha m k |>.countable).mono
    fun p hp ↦ ?_
  obtain ⟨m, k, h⟩ := cover p
  exact mem_iUnion₂.mpr ⟨m, k, hp, h⟩

/-- Requiring one index to have a colour is open and dense. -/
theorem dense (hf : ∀ i, f i ∈ W.region) (i : ι) :
    IsUpperSet {p : Colouring W f | ∃ n, (n, i) ∈ p.val} ∧
    IsCofinal {p : Colouring W f | ∃ n, (n, i) ∈ p.val} := by
  classical
  refine ⟨fun _ _ hp ⟨m, hm⟩ ↦ ⟨m, hp hm⟩, ?_⟩
  intro p
  obtain ⟨m, k, hb, -⟩ := cover p
  have he : Allowed W f (insert (m, i) p.val) := by
    intro n
    by_cases hn : n = m
    · subst n
      refine ⟨f i, hf i, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with h | h
      · rw [(Prod.mk.inj h).2]
        exact specLE_refl _
      exact ((lt_irrefl m) (hb _ h)).elim
    obtain ⟨z, hz, h⟩ := p.property n
    exact ⟨z, hz, fun j hj ↦ h j ((Finset.mem_insert.mp hj).resolve_left
      fun h' ↦ hn (Prod.mk.inj h').1)⟩
  exact ⟨⟨_, he⟩, ⟨m, Finset.mem_insert_self _ _⟩, Finset.subset_insert _ _⟩

end Colouring
end TopologyByExample.ScottGame
