/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.Bases

/-!
# Initial segments of binary rows

Take a family of binary rows on a linear order and truncate each row
at each possible stage. A finite set of bits can be prescribed by an
open set. Prescribing a bit requires that position to have been reached.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- A partial row. Padding by zeros ensures that a prefix is represented
by a unique point. -/
@[ext]
structure Point (D : Set (L → Bool)) where
  /-- The first unused position. -/
  ht : L
  /-- A total function recording the bits, padded by zeros. -/
  bit : L → Bool
  /-- All padded positions have bit zero. -/
  pad : ∀ i, ht ≤ i → bit i = false
  /-- The prefix occurs in a row of the given family. -/
  occurs : ∃ y ∈ D, ∀ i < ht, bit i = y i

/-- Truncation at a given stage. -/
def truncate (a : L) (y : D) : Point D where
  ht := a
  bit i := if i < a then y.val i else false
  pad _ hi := ite_eq_right (not_lt.mpr hi)
  occurs := ⟨_, y.property, fun _ hi ↦ ite_eq_left hi⟩

/-- A chosen full row extending a given prefix. -/
noncomputable def full (p : Point D) : D :=
  ⟨p.occurs.choose, p.occurs.choose_spec.1⟩

theorem full_bit (p : Point D) {i : L} (hi : i < p.ht) :
    p.bit i = (full p).val i :=
  p.occurs.choose_spec.2 i hi

/-- Every position in the finite set has been reached. -/
def Below (p : Point D) (F : Finset L) : Prop := ∀ i ∈ F, i < p.ht

/-- Points having the indicated bits on a given finite set of positions. -/
def window (D : Set (L → Bool)) (F : Finset L) (u : L → Bool) : Set (Point D) :=
  {p | ∀ i ∈ F, i < p.ht ∧ p.bit i = u i}

theorem self_mem {p : Point D} {F : Finset L} (hp : Below p F) :
    p ∈ window D F p.bit := fun i hi ↦ ⟨hp i hi, rfl⟩

theorem refine_window {p : Point D} {F G : Finset L} (h : F ⊆ G) :
    window D G p.bit ⊆ window D F p.bit :=
  fun _ hp i hi ↦ hp i (h hi)

instance : TopologicalSpace (Point D) where
  IsOpen U := ∀ p ∈ U, ∃ F, Below p F ∧ window D F p.bit ⊆ U
  isOpen_univ p _ := ⟨∅, by simp [Below], subset_univ _⟩
  isOpen_inter U V hu hv p hp := by
    obtain ⟨F, hF, hf⟩ := hu p hp.1
    obtain ⟨G, hG, hg⟩ := hv p hp.2
    refine ⟨F ∪ G, fun i hi ↦ ?_, subset_inter
      ((refine_window Finset.subset_union_left).trans hf)
      ((refine_window Finset.subset_union_right).trans hg)⟩
    exact (Finset.mem_union.mp hi).elim (hF i) (hG i)
  isOpen_sUnion S h p hp := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hp
    obtain ⟨F, hF, hf⟩ := h U hU p hu
    exact ⟨F, hF, hf.trans (subset_sUnion_of_mem hU)⟩

theorem window_open (F : Finset L) (u : L → Bool) : IsOpen (window D F u) := by
  intro p hp
  exact ⟨F, fun i hi ↦ (hp i hi).1, fun q hq i hi ↦
    ⟨(hq i hi).1, (hq i hi).2.trans (hp i hi).2⟩⟩

theorem window_mem {p : Point D} {U : Set (Point D)} (hu : U ∈ 𝓝 p) :
    ∃ F, Below p F ∧ window D F p.bit ⊆ U := by
  obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hF, hf⟩ := ho p hp
  exact ⟨F, hF, hf.trans hv⟩

/-- The specialization relation is extension of prefixes. -/
theorem specializes_iff {p q : Point D} :
    p ⤳ q ↔ q.ht ≤ p.ht ∧ ∀ i < q.ht, p.bit i = q.bit i := by
  constructor
  · intro h
    have he (i : L) (hi : i < q.ht) : i < p.ht ∧ p.bit i = q.bit i :=
      h.mem_open (window_open {i} q.bit)
        (self_mem (by simpa [Below])) i (Finset.mem_singleton_self _)
    exact ⟨le_of_not_gt fun hl ↦ (he p.ht hl).1.false, fun i hi ↦ (he i hi).2⟩
  rintro ⟨hh, he⟩
  refine specializes_iff_forall_open.mpr fun U hu hq ↦ ?_
  obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds hq)
  exact hf fun i hi ↦ ⟨(hF i hi).trans_le hh, he i (hF i hi)⟩

instance : T0Space (Point D) where
  t0 p q h := by
    obtain ⟨hp, he⟩ := specializes_iff.mp h.specializes
    obtain ⟨hq, _⟩ := specializes_iff.mp h.specializes'
    refine Point.ext (le_antisymm hq hp) (funext fun i ↦ ?_)
    rcases lt_or_ge i q.ht with hi | hi
    · exact he i hi
    exact (p.pad i (hq.trans hi)).trans (q.pad i hi).symm

end TopologyByExample.InitialRows
