/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import Mathlib.Data.Set.Finite.Basic

/-!
# Finite choices in a transitive model

Finite sets internal to a transitive model are externally finite. Conversely
every finite selection of elements of the model is represented there. This
allows finite tuples of indices to be chosen after forcing.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}

omit [TransitiveModel M] in
/-- A set finite in the model is finite externally. -/
theorem finite_out (h : IsFiniteIn M A) : Set.Finite {x | x ∈ A} := by
  obtain ⟨n, f, _, _, hf, hs⟩ := h
  refine ((Set.finite_lt_nat n).image (fun k ↦ apply f (zfNat.{u} k))).subset ?_
  intro x hx
  obtain ⟨a, ha, hap⟩ := hs x hx
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
  exact ⟨k, zfNat_mem_iff.mp ha, apply_eq_of_mem (isFunction_of_isFunc hf) hap⟩

/-- Realise a finite subset of the model as an internally finite set. -/
theorem realise_finite {s : Set ZFSet.{u}} (hs : s.Finite) (hm : s ⊆ M) :
    ∃ a ∈ M, IsFiniteIn M a ∧ ∀ x, x ∈ a ↔ x ∈ s := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_mem M, isFiniteIn_empty, fun x ↦ by simp⟩
  | @insert x s _ _ ih =>
    have hx := hm (Set.mem_insert x s)
    obtain ⟨a, ha, hf, he⟩ := ih (Set.Subset.trans (Set.subset_insert _ _) hm)
    exact ⟨_, insert_mem hx ha, isFiniteIn_insert hx ha hf,
      fun y ↦ by rw [ZFSet.mem_insert_iff, he, Set.mem_insert_iff]⟩

/-- Internal finiteness follows from finiteness of the set of members. -/
theorem finite_in (ha : A ∈ M) (h : Set.Finite {x | x ∈ A}) : IsFiniteIn M A := by
  obtain ⟨B, _, hb, he⟩ := realise_finite h (fun _ hx ↦ trans ha hx)
  exact (show B = A from ZFSet.ext he) ▸ hb

/-- The image of a finite set by a partial function is finite, formulated for
relations so that no default value needs to be fixed. -/
theorem finite_relation {α β : Type*} [Nonempty α] {s : Set α} {t : Set β} (hs : s.Finite)
    (R : α → β → Prop) (h : ∀ x ∈ s, ∀ y z, R x y → R x z → y = z)
    (ht : ∀ y ∈ t, ∃ x ∈ s, R x y) : t.Finite := by
  choose! g hg hg' using ht
  exact hs.of_injOn (f := g) (fun y hy ↦ hg y hy) fun y hy z hz he ↦
    h _ (hg y hy) y z (hg' y hy) (he.symm ▸ hg' z hz)

/-- Projection of the domain of a finite relation. -/
theorem finite_domain (h : Set.Finite {x | x ∈ A}) : Set.Finite {x | x ∈ dom A} := by
  refine finite_relation h (fun z a ↦ ∃ b, z = ZFSet.pair a b) ?_ ?_
  · rintro _ _ _ _ ⟨_, rfl⟩ ⟨_, he⟩
    exact (ZFSet.pair_inj.mp he).1
  intro a ha
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact ⟨_, hb, b, rfl⟩

end TopologyByExample.Forcing.CohenSymmetry
