/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Data.Set.Card
import Mathlib.Order.Interval.Finset.Fin
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# A rigid space retracting onto a nonempty separable Hausdorff space

Attach a different finite chain above each term of a dense sequence. The sizes
of the closure and least open neighbourhood of an added point determine both
the chain and the point in that chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidRetraction

universe u

/-- The original space together with one chain of each positive finite size. -/
inductive Space (X : Type u) : Type u
  | base (x : X)
  | node (n : ℕ) (i : Fin (n + 1))

open Space

variable {X : Type u}

/-- The inclusion of the original space. -/
def includeBase : X → Space X := base

private theorem node_injective (n : ℕ) : Injective (node n : Fin (n + 1) → Space X) := by
  intro _ _ h
  cases h
  rfl

/-- The first chain already gives an inhabited space. -/
instance : Nonempty (Space X) := ⟨node 0 0⟩

variable [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- Collapse the chain of size `n + 1` to term `n` of the dense sequence. -/
def retract : Space X → X
  | base x => x
  | node n _ => denseSeq X n

/-- The collapse map fixes the original space pointwise. -/
theorem leftInverse : LeftInverse (retract (X := X)) includeBase := fun _ ↦ rfl

/-- Open sets have an open trace on the original space, are upward closed on
each chain, and contain any chain whose attachment point belongs to the trace. -/
instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (includeBase ⁻¹' U) ∧
    (∀ n (i j : Fin (n + 1)), i ≤ j → node n i ∈ U → node n j ∈ U) ∧
    (∀ n, base (denseSeq X n) ∈ U → ∀ i, node n i ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨hs.1.inter ht.1, fun n i j hij h ↦ ⟨hs.2.1 n i j hij h.1, ht.2.1 n i j hij h.2⟩,
      fun n h i ↦ ⟨hs.2.2 n h.1 i, ht.2.2 n h.2 i⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro n i j hij h
      obtain ⟨s, hs, hi⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2.1 n i j hij hi⟩
    · intro n h i
      obtain ⟨s, hs, hx⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2.2 n hx i⟩

/-- Inclusion is continuous by the open trace condition. -/
theorem continuous_includeBase : Continuous (includeBase (X := X)) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- Inverse images under the collapse map include whole chains. -/
theorem continuous_retract : Continuous (retract (X := X)) :=
  continuous_def.mpr fun _ h ↦ ⟨h, fun _ _ _ _ hi ↦ hi, fun _ hx _ ↦ hx⟩

/-- The original space embeds as a closed subspace. -/
theorem isClosedEmbedding_includeBase : IsClosedEmbedding (includeBase (X := X)) := by
  refine ⟨IsEmbedding.of_comp continuous_includeBase continuous_retract IsEmbedding.id, ?_⟩
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_, ?_⟩
  · simp
  · intro n i j _ _
    simp [includeBase]
  · intro n h
    exact (h (mem_range_self (denseSeq X n))).elim

private theorem open_tail (n : ℕ) (i : Fin (n + 1)) :
    IsOpen ((node n : Fin (n + 1) → Space X) '' Ici i) := by
  refine ⟨?_, ?_, ?_⟩
  · convert (isOpen_empty : IsOpen (∅ : Set X)) using 1
    ext
    simp [includeBase]
  · intro m j k hjk hj
    obtain ⟨l, hl, he⟩ := hj
    cases he
    exact ⟨k, le_trans hl hjk, rfl⟩
  · intro m h
    simp at h

private theorem specializes_node {p : Space X} {n : ℕ} {i : Fin (n + 1)} :
    p ⤳ node n i ↔ p ∈ node n '' Ici i := by
  constructor
  · exact fun h ↦ specializes_iff_forall_open.mp h _ (open_tail n i)
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
  · rintro ⟨j, hj, rfl⟩
    exact specializes_iff_forall_open.mpr fun _ ho hi ↦ ho.2.1 n i j hj hi

private theorem node_specializes_base (n : ℕ) (i : Fin (n + 1)) :
    node n i ⤳ base (denseSeq X n) :=
  specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.2 n hx i

/-- The singleton tops of the chains form a countable π-base. -/
theorem countablePiWeight : CountablePiWeight (Space X) := by
  let last : ℕ → Space X := fun n ↦ node n ⊤
  apply CountablePiWeight.of_isolated (countable_range last)
  rintro U ho ⟨p, hp⟩
  have pick : ∃ n, last n ∈ U := by
    cases p with
    | base x =>
      obtain ⟨n, hn⟩ := (denseRange_denseSeq X).exists_mem_open ho.1 ⟨x, hp⟩
      exact ⟨n, ho.2.2 n hn _⟩
    | node n i => exact ⟨n, ho.2.1 n i ⊤ le_top hp⟩
  obtain ⟨n, hn⟩ := pick
  refine ⟨last n, mem_range_self _, hn, ?_⟩
  simpa only [Ici_top, image_singleton] using open_tail (X := X) n ⊤

/-- Each added point specializes to a distinct point of the original space. -/
theorem not_t1Space : ¬ T1Space (Space X) := by
  intro h
  cases (node_specializes_base (X := X) 0 0).eq

private theorem tail_size (n : ℕ) (i : Fin (n + 1)) :
    {p : Space X | p ⤳ node n i}.ncard = n + 1 - i.val := by
  have he : {p : Space X | p ⤳ node n i} = node n '' Ici i :=
    Set.ext fun _ ↦ specializes_node
  rw [he, ncard_image_of_injective _ (node_injective n), ncard_eq_toFinset_card']
  simp

private theorem tail_size_map (e : Space X ≃ₜ Space X) (p : Space X) :
    {q | q ⤳ e p}.ncard = {q | q ⤳ p}.ncard := by
  have he : {q | q ⤳ e p} = e '' {q | q ⤳ p} := by
    ext q
    constructor
    · intro h
      refine ⟨e.symm q, ?_, e.apply_symm_apply q⟩
      simpa using (show q ⤳ e p from h).map e.symm.continuous
    · rintro ⟨r, hr, rfl⟩
      exact (show r ⤳ p from hr).map e.continuous
  rw [he, ncard_image_of_injective _ e.injective]

variable [T2Space X]

private theorem node_closure (n : ℕ) (i : Fin (n + 1)) :
    closure ({node n i} : Set (Space X)) =
      insert (base (denseSeq X n)) (node n '' Iic i) := by
  ext p
  rw [← specializes_iff_mem_closure]
  constructor
  · intro h
    cases p with
    | base x =>
      have he : denseSeq X n = x := (h.map continuous_retract).eq
      exact .inl (congrArg base he.symm)
    | node m j =>
      obtain ⟨k, hk, he⟩ := specializes_node.mp h
      cases he
      exact .inr ⟨j, hk, rfl⟩
  · rintro (rfl | ⟨j, hj, rfl⟩)
    · exact node_specializes_base n i
    · exact specializes_node.mpr ⟨i, hj, rfl⟩

private theorem closure_size (n : ℕ) (i : Fin (n + 1)) :
    (closure ({node n i} : Set (Space X))).ncard = i.val + 2 := by
  have hne : base (denseSeq X n) ∉ node n '' Iic i := by simp
  rw [node_closure, ncard_insert_of_notMem hne, ncard_image_of_injective _ (node_injective n),
    ncard_eq_toFinset_card']
  simp

private theorem closed_base (x : X) : IsClosed ({base x} : Set (Space X)) := by
  simpa [includeBase] using isClosedEmbedding_includeBase.isClosedMap {x} isClosed_singleton

private theorem fixed_node (e : Space X ≃ₜ Space X) (n : ℕ) (i : Fin (n + 1)) :
    e (node n i) = node n i := by
  have hc : (closure {e (node n i)}).ncard = i.val + 2 := by
    rw [← image_singleton, ← e.image_closure, ncard_image_of_injective _ e.injective,
      closure_size]
  have ht := tail_size_map e (node n i)
  rw [tail_size] at ht
  cases he : e (node n i) with
  | base x =>
    rw [he, (closed_base x).closure_eq, ncard_singleton] at hc
    omega
  | node m j =>
    rw [he, closure_size] at hc
    rw [he, tail_size] at ht
    have hmn : m = n := by omega
    subst m
    have hji : j = i := Fin.ext (by omega)
    rw [hji]

private theorem fixed_base (e : Space X ≃ₜ Space X) (x : X) : e (base x) = base x := by
  have heq : retract ∘ e ∘ includeBase = (id : X → X) := by
    refine (denseRange_denseSeq X).equalizer
      (continuous_retract.comp (e.continuous.comp continuous_includeBase)) continuous_id ?_
    funext n
    have hs := ((node_specializes_base (X := X) n 0).map e.continuous).map continuous_retract
    rw [fixed_node] at hs
    exact hs.eq.symm
  cases h : e (base x) with
  | base y =>
    have hx : retract (e (base x)) = x := congrFun heq x
    rw [h] at hx
    exact congrArg base hx
  | node n i =>
    have hn := e.injective (h.trans (fixed_node e n i).symm)
    cases hn

/-- Homeomorphisms fix all chain points, hence the dense sequence and its closure. -/
theorem rigid : RigidSpace (Space X) := by
  refine ⟨fun e ↦ ?_⟩
  ext p
  cases p with
  | base x => exact fixed_base e x
  | node n i => exact fixed_node e n i

/-- Distinct points are topologically distinguishable by rigidity. -/
theorem t0Space : T0Space (Space X) := by
  have := rigid (X := X)
  exact rigid_t0Space

/-- Every nonempty separable Hausdorff space is a closed retract of a rigid space. -/
theorem rigid_retraction : RigidSpace (Space X) ∧ IsClosedEmbedding (includeBase (X := X)) ∧
    Continuous (retract (X := X)) ∧ LeftInverse (retract (X := X)) includeBase ∧
    CountablePiWeight (Space X) ∧ T0Space (Space X) ∧ ¬ T1Space (Space X) :=
  ⟨rigid, isClosedEmbedding_includeBase, continuous_retract, leftInverse, countablePiWeight,
    t0Space, not_t1Space⟩

end TopologyByExample.RigidRetraction
