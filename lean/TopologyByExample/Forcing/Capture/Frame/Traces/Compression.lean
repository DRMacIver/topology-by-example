/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Action
import Mathlib.Data.Fin.SuccPred

/-!
# Compressing exceptional tuples

When a tuple repeats a coordinate or uses a member of a designated set of
constants, delete one such entry and recover the original tuple by substitution.
No new vertex occurs in the shorter tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X H m n t u i x σ : ZFSet.{u}} {l : ℕ}

/-- The successor arity. -/
abbrev more (n : ZFSet.{u}) := insert n n

/-- The old indices lie in the successor arity. -/
theorem old_index (n : ZFSet.{u}) : n ⊆ more n := fun _ hi ↦ ZFSet.mem_insert_of_mem _ hi

/-- Append one entry to a tuple of arity `n`. -/
def append (n t x : ZFSet.{u}) := insert (ZFSet.pair n x) t

/-- Appending an entry preserves the codomain. -/
theorem append_func (ht : ZFSet.IsFunc n X t) (hx : x ∈ X) :
    ZFSet.IsFunc (more n) X (append n t x) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hx⟩
    obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨old_index _ hj, hy⟩
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · refine ⟨_, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hy with he | hy
    · exact (ZFSet.pair_inj.mp he).2
    exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (ht.1 hy)).1).elim
  obtain ⟨y, hy, hu⟩ := ht.2 _ hi
  refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun z hz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hz with he | hz
  · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).1 ▸ hi)).elim
  exact hu z hz

/-- Reading the last entry of an extended tuple. -/
theorem last_append (ht : ZFSet.IsFunc n X t) (hx : x ∈ X) : apply (append n t x) n = x :=
  apply_eq_of_mem (isFunction_of_isFunc (append_func ht hx)) (ZFSet.mem_insert _ _)

/-- Reading an old entry of an extended tuple. -/
theorem old_append (ht : ZFSet.IsFunc n X t) (hx : x ∈ X) (hi : i ∈ n) :
    apply (append n t x) i = apply t i :=
  apply_eq_of_mem (isFunction_of_isFunc (append_func ht hx))
    (ZFSet.mem_insert_of_mem _ (graph ht hi))

/-- A restriction to a smaller domain is a tuple on that domain. -/
theorem restrict_func (ht : ZFSet.IsFunc m X t) (hle : n ⊆ m) :
    ZFSet.IsFunc n X (restrict t n) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨hz, i, hi, x, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (ht.1 hz)).2⟩
  obtain ⟨x, hx, h⟩ := ht.2 _ (hle hi)
  exact ⟨x, pair_mem_restrict.mpr ⟨hx, hi⟩, fun _ hy ↦ h _ (pair_mem_restrict.mp hy).1⟩

/-- Reading a position in the restriction keeps its value. -/
theorem read_restrict (ht : ZFSet.IsFunc m X t) (hle : n ⊆ m) (hi : i ∈ n) :
    apply (restrict t n) i = apply t i :=
  apply_restrict (isFunction_of_isFunc ht) ((dom_eq_of_isFunc ht).symm ▸ hle hi) hi

/-- Recover a tuple from its prefix and last entry. -/
theorem append_restrict (ht : ZFSet.IsFunc (more n) X t) :
    append n (restrict t n) (apply t n) = t := by
  have hx := apply_mem_codomain ht (ZFSet.mem_insert _ _)
  have hf := restrict_func ht (old_index _)
  refine func_ext (append_func hf hx) ht fun i hi ↦ ?_
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact last_append hf hx
  exact (old_append hf hx hi).trans (read_restrict ht (old_index _) hi)

private theorem skip_entry (hx : X ∈ V) {f : Fin (l + 1) → ZFSet.{u}} (hf : ∀ i, f i ∈ X)
    (a : Fin (l + 1)) (h : f a ∈ H ∨ ∃ b, b ≠ a ∧ f b = f a) :
    ∃ σ ∈ patterns (zfNat (l + 1)) (zfNat l) H, ∃ u ∈ tuples V X (zfNat l),
      Fills V (zfNat (l + 1)) σ u (zfFinSeq (l + 1) f) ∧
      ∀ j ∈ zfNat.{u} l, ∃ i ∈ zfNat.{u} (l + 1), apply u j = apply (zfFinSeq (l + 1) f) i := by
  let g (i : Fin l) := f (a.succAbove i)
  let u := zfFinSeq l g
  have slot_for (i : Fin (l + 1)) (hne : i ≠ a) :
      ∃ s ∈ symbols (zfNat l) H, Reads V s u (f i) := by
    obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
    exact ⟨_, slot_mem (index_mem j), (reads_slot (trans omega_mem (zfNat_mem_omega j.val))).mpr
      (tuple_apply g j).symm⟩
  have h' (i : Fin (l + 1)) : ∃ s ∈ symbols (zfNat l) H, Reads V s u (f i) := by
    by_cases hi : i = a
    · subst i
      rcases h with h | ⟨b, hb, e⟩
      · exact ⟨_, literal_mem h, reads_literal.mpr rfl⟩
      rw [← e]
      exact slot_for b hb
    exact slot_for i hi
  choose s hs he using h'
  refine ⟨_, ZFSet.mem_funs.mpr (tuple_func hs), u,
    (mem_tuples hx (zfNat_mem_omega _)).mpr (tuple_func (f := g) fun i ↦ hf _),
    fun i hi ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := index_cases hi
    rw [tuple_apply, tuple_apply]
    exact he i
  obtain ⟨j, rfl⟩ := index_cases hj
  exact ⟨_, index_mem (a.succAbove j),
    (tuple_apply g j).trans (tuple_apply f (a.succAbove j)).symm⟩

/-- Compress an exceptional tuple by one coordinate. -/
theorem compress (hx : X ∈ V) (hn : n ∈ ZFSet.omega) (ht : t ∈ tuples V X (more n))
    (h : ¬ (Distinct (more n) t ∧ Avoids (more n) t H)) :
    ∃ σ ∈ patterns (more n) n H, ∃ u ∈ tuples V X n, Fills V (more n) σ u t ∧
      ∀ j ∈ n, ∃ i ∈ more n, apply u j = apply t i := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨f, hf, rfl⟩ := tuple_cases ((mem_tuples hx (zfNat_mem_omega (l + 1))).mp ht)
  by_cases h₁ : Function.Injective f
  · have h₂ : ∃ i, f i ∈ H := by
      by_contra! he
      exact h ⟨tuple_distinct h₁, tuple_avoids he⟩
    obtain ⟨i, hi⟩ := h₂
    exact skip_entry hx hf i (.inl hi)
  unfold Function.Injective at h₁
  push Not at h₁
  obtain ⟨i, j, he, hne⟩ := h₁
  exact skip_entry hx hf j (.inr ⟨i, hne, he⟩)

end TopologyByExample.Forcing.CaptureTraces
