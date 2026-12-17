/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin015
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid zero-dimensional space with all countable sets closed

At a vertex x the least cardinality of a set missing x but accumulating at x
is exactly k(x). Smaller sets meet too few child branches. Conversely, taking
k(x) immediate children gives such a set.

A homeomorphism preserves this minimum. Choosing different bounds at every
vertex therefore makes the space rigid, even though it has no isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.Branch

variable {I : Type} (k : List I → Cardinal.{0}) [Fact (∀ x, ℵ₀ < k x)]

/-- A set missing x needs at least k(x) points to accumulate there. -/
theorem lower (x : X k) {A : Set (X k)} (hx : x ∉ A) (hc : x ∈ closure A) :
    k (val k x) ≤ #A := by
  let S := {i : I | ∃ y : A, (i :: val k x) <:+ val k y.val}
  have hs : #S ≤ #A := by
    choose f hf using fun i : S ↦ i.property
    apply mk_le_of_injective (f := f)
    intro i j he
    have hi := hf i
    rw [he] at hi
    have h := List.suffix_of_suffix_length_le hi (hf j) (le_refl _)
    exact Subtype.ext (List.cons.inj (h.eq_of_length rfl)).1
  by_contra! h
  have ho := basic_open k x S (hs.trans_lt h)
  obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hc _ ho (mem_basic k x S)
  rcases hy with rfl | ⟨i, hi, hh⟩
  · exact hx ha
  exact hi ⟨⟨y, ha⟩, hh⟩

variable (upper : ∀ x, k x ≤ #I)

include upper in
/-- The lower bound is attained by immediate children. -/
theorem witness (x : X k) : ∃ A : Set (X k), x ∉ A ∧ x ∈ closure A ∧ #A ≤ k (val k x) := by
  obtain ⟨e⟩ := (le_def (k (val k x)).out I).mp ((mk_out _).le.trans (upper (val k x)))
  let f := fun i ↦ pt k (e i :: val k x)
  refine ⟨range f, ?_, ?_, mk_range_le.trans (mk_out _).le⟩
  · rintro ⟨i, he⟩
    have := congrArg (fun z ↦ (val k z).length) he
    exact Nat.succ_ne_self (val k x).length this
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨S, hs, hsub⟩ := (nhds k x U).mp (ho.mem_nhds hx)
  have he : #(range e) = k (val k x) := (mk_range_eq e e.injective).trans (mk_out _)
  have hd : ¬ range e ⊆ S := fun h ↦ (he.ge.trans (mk_le_mk_of_subset h)).not_gt hs
  obtain ⟨_, ⟨i, rfl⟩, hn⟩ := not_subset.mp hd
  exact ⟨f i, hsub (Or.inr ⟨e i, hn, List.suffix_refl _⟩), i, rfl⟩

include upper in
private theorem le_image (f : X k ≃ₜ X k) (x : X k) : k (val k (f x)) ≤ k (val k x) := by
  obtain ⟨A, hx, hc, ha⟩ := witness k upper x
  have hn : f x ∉ f '' A := by
    rintro ⟨z, hz, he⟩
    exact hx (f.injective he ▸ hz)
  exact (lower k _ hn (image_closure_subset_closure_image f.continuous
    (mem_image_of_mem f hc))).trans (mk_image_le.trans ha)

include upper in
/-- Every point is determined by its minimum size of an accumulating set. -/
theorem rigid (hinj : Function.Injective k) : RigidSpace (X k) where
  out f := by
    apply Homeomorph.ext
    intro x
    apply hinj
    exact le_antisymm (le_image k upper f x)
      (by simpa using le_image k upper f.symm (f x))

include upper in
theorem crowded (x : X k) : ¬ IsOpen ({x} : Set (X k)) := by
  intro ho
  obtain ⟨A, hx, hc, _⟩ := witness k upper x
  obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp hc _ ho (mem_singleton x)
  exact hx hy

theorem closed_countable (A : Set (X k)) (ha : A.Countable) : IsClosed A := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  exact (bound k x).not_ge ((lower k x hn hx).trans (mk_le_aleph0_iff.mpr ha.to_subtype))

end TopologyByExample.Spaces.Branch
