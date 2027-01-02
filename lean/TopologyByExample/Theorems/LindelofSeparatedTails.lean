/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialTailCover
public import Mathlib.Topology.Compactness.Lindelof
import all TopologyByExample.Theorems.DimensionOneCompactSupports

/-!
# Preparing a separated tail on a closed Lindelöf set

A compact point closure has a nonempty closed part contained in a
single chart. Split that chart and the complement of the closed part.
Select countably many such pairs and intersect each first member with
the earlier second members. This permits fresh labels for the tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] {Y K B : Set X} {W : ℕ → Set X}

private theorem closed_piece (ho : ∀ i, IsOpen (W i)) (hc : ∀ x ∈ Y, ∃ i, x ∈ W i)
    (hY : IsClosed Y) {x : X} (hx : x ∈ Y) (hp : IsCompact (closure ({x} : Set X))) :
    ∃ (i : ℕ) (A : Set X), IsClosed A ∧ A.Nonempty ∧ A ⊆ closure {x} ∧ A ⊆ W i := by
  classical
  let D (n) := Y ∩ residue W n
  have hd : Antitone D :=
    fun _ _ h _ hy ↦ ⟨hy.1, fun j hj ↦ hy.2 j (hj.trans_le h)⟩
  have he (z : X) : ∃ n, z ∉ D n := by
    by_cases hz : z ∈ Y
    · obtain ⟨i, hi⟩ := hc z hz
      exact ⟨i + 1, fun h ↦ h.2 i (Nat.lt_succ_self _) hi⟩
    exact ⟨0, fun h ↦ hz h.1⟩
  have hh := compact_bound hd (fun i ↦ hY.inter (isClosed_residue ho i)) he hp
  have h0 : Nat.find hh ≠ 0 := by
    intro heq
    have h := Nat.find_spec hh
    rw [heq] at h
    exact disjoint_left.mp h (subset_closure (mem_singleton x))
      ⟨hx, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero h0
  have hmin := Nat.find_min hh (show i < Nat.find hh from hi.symm ▸ Nat.lt_succ_self _)
  refine ⟨i, closure {x} ∩ D i, isClosed_closure.inter (hY.inter (isClosed_residue ho _)),
    Set.not_disjoint_iff_nonempty_inter.mp hmin, inter_subset_left, ?_⟩
  intro y hy
  by_contra hn
  have h := Nat.find_spec hh
  rw [hi] at h
  refine disjoint_left.mp h hy.1 ⟨hy.2.1, ?_⟩
  intro j hj
  rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | hj'
  · exact hn
  exact hy.2.2 j hj'

private theorem choose_pairs (hl : IsLindelof B)
    (h : ∀ x ∈ B, ∃ (P Q O : Set X) (i : ℕ),
      IsOpen P ∧ IsOpen Q ∧ IsOpen O ∧ x ∈ P ∧ P ⊆ W i ∧ B ⊆ P ∪ Q ∧
      K ⊆ O ∧ ∀ y ∈ O, y ∈ P → y ∉ Q) :
    ∃ (V : ℕ → Set X) (r : ℕ → ℕ), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ W (r i)) ∧
      (∀ x ∈ B, ∃ i, x ∈ V i) ∧ SeparatedTail K V 0 := by
  classical
  rcases B.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
  · exact ⟨fun _ ↦ ∅, fun _ ↦ 0, fun _ ↦ isOpen_empty, fun _ ↦ empty_subset _,
      fun _ hx ↦ hx.elim, fun _ _ ↦ ⟨univ, isOpen_univ, subset_univ _, fun _ _ hx ↦ hx.elim⟩⟩
  choose P Q O r hp hq ho hx hs hc hk hsep using fun x : B ↦ h x x.property
  obtain ⟨S, hS, hcov⟩ := hl.elim_countable_subcover P hp fun x hxb ↦
    mem_iUnion.mpr ⟨⟨x, hxb⟩, hx _⟩
  obtain ⟨a, ha, -⟩ := mem_iUnion₂.mp (hcov hb)
  obtain ⟨f, rfl⟩ := hS.exists_eq_range ⟨a, ha⟩
  let V (i : ℕ) := P (f i) ∩ ⋂ j ∈ Finset.range i, Q (f j)
  refine ⟨V, r ∘ f, fun i ↦ (hp _).inter (isOpen_biInter_finset fun _ _ ↦ hq _),
    fun i ↦ inter_subset_left.trans (hs _), ?_, ?_⟩
  · intro x hxb
    have hex : ∃ i, x ∈ P (f i) := by
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hcov hxb)
      exact ⟨i, hi⟩
    refine ⟨Nat.find hex, Nat.find_spec hex, mem_iInter₂.mpr fun j hj ↦ ?_⟩
    exact (hc (f j) hxb).resolve_left (Nat.find_min hex (Finset.mem_range.mp hj))
  intro i _
  refine ⟨O (f i), ho _, hk _, ?_⟩
  rintro y hy hiy ⟨j, hj, hjy⟩
  exact hsep (f i) y hy hiy.1 (mem_iInter₂.mp hjy.2 i (Finset.mem_range.mpr hj))

/-- On a closed Lindelöf subset, compact point closures allow us to
refine the part left over from a long finite segment into a new countable
family with separated tails. The original cover need not be point-finite. -/
theorem lindelof_tail [DimAtMostOneSpace X]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hY : IsClosed Y) (hl : IsLindelof Y)
    (ho : ∀ i, IsOpen (W i)) (hc : ∀ x ∈ Y, ∃ i, x ∈ W i)
    (hk : IsCompact K) (hb : BoundedCore K) (m : ℕ) :
    ∃ (k : ℕ) (P : ℕ → Set X) (r : ℕ → ℕ), m ≤ k ∧ (∀ i, IsOpen (P i)) ∧
      (∀ i, P i ⊆ W (r i)) ∧ (∀ x ∈ Y ∩ residue W k, ∃ i, x ∈ P i) ∧ SeparatedTail K P 0 := by
  let D (n) := Y ∩ residue W n
  have hd : Antitone D :=
    fun _ _ h _ hy ↦ ⟨hy.1, fun j hj ↦ hy.2 j (hj.trans_le h)⟩
  have hcl (i) : IsClosed (D i) := hY.inter (isClosed_residue ho i)
  have he (z : X) : ∃ n, z ∉ D n := by
    by_cases hz : z ∈ Y
    · obtain ⟨i, hi⟩ := hc z hz
      exact ⟨i + 1, fun h ↦ h.2 i (Nat.lt_succ_self _) hi⟩
    exact ⟨0, fun h ↦ hz h.1⟩
  obtain ⟨n, hs⟩ := split_tail hd hcl he hk (hb D hd hcl he)
  let k := max m n
  have h (x : X) (hx : x ∈ D k) : ∃ (P Q O : Set X) (i : ℕ),
      IsOpen P ∧ IsOpen Q ∧ IsOpen O ∧ x ∈ P ∧ P ⊆ W i ∧ D k ⊆ P ∪ Q ∧
      K ⊆ O ∧ ∀ y ∈ O, y ∈ P → y ∉ Q := by
    obtain ⟨i, A, ha, ⟨y, hy⟩, ha', hai⟩ := closed_piece ho hc hY hx.1 (hp x)
    have hcov : D k ⊆ W i ∪ Aᶜ :=
      fun _ _ ↦ or_iff_not_imp_left.mpr fun h ↦ fun ha ↦ h (hai ha)
    have hdis : Disjoint (D k \ Aᶜ) (D (i + 1)) :=
      disjoint_left.mpr fun _ hz hz' ↦ hz'.2 i (Nat.lt_succ_self _)
        (hai (notMem_compl_iff.mp hz.2))
    obtain ⟨P, Q, O, hP, hQ, hO, hP', hQ', hPQ, hK, hsep⟩ :=
      hs (D k) _ _ (hd (le_max_right ..)) (hcl k) (ho i) ha.isOpen_compl hcov ⟨_, hdis⟩
    have hxy := specializes_iff_mem_closure.mpr (ha' hy)
    have hyP := (hPQ (hxy.mem_closed (hcl k) hx)).resolve_right fun h ↦ hQ' h hy
    exact ⟨P, Q, O, i, hP, hQ, hO, hxy.mem_open hP hyP, hP', hPQ, hK, hsep⟩
  obtain ⟨P, r, ho', hs', hc', ht⟩ := choose_pairs (hl.inter_right (isClosed_residue ho k)) h
  exact ⟨k, P, r, le_max_left .., ho', hs', hc', ht⟩

end TopologyByExample.TailDimension
