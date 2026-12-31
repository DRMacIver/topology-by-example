/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLines
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Sets carried by finitely many affine flats

Use a point and a direction subspace to specify an affine flat in a
finite-dimensional real vector space. Subsets, finite unions,
translations and linear images preserve the dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Module

namespace TopologyByExample.FixedPointIndex

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]
  {k l : ℕ} {K L : Set E}

/-- The given subset of a finite-dimensional space is carried by
finitely many affine flats of dimension at most k. -/
@[expose] def OnFlats (k : ℕ) (K : Set E) : Prop :=
  ∃ S : Set (E × Submodule ℝ E), S.Finite ∧ (∀ p ∈ S, finrank ℝ p.2 ≤ k) ∧
    ∀ x ∈ K, ∃ p ∈ S, x - p.1 ∈ p.2

namespace OnFlats

theorem of_submodule (a : E) {M : Submodule ℝ E} (hm : finrank ℝ M ≤ k)
    (h : ∀ x ∈ K, x - a ∈ M) : OnFlats k K :=
  ⟨{(a, M)}, finite_singleton _, by simpa using hm, fun x hx ↦ ⟨(a, M), rfl, h x hx⟩⟩

theorem mono (h : OnFlats k K) (hs : L ⊆ K) : OnFlats k L := by
  obtain ⟨S, hf, hd, he⟩ := h
  exact ⟨S, hf, hd, fun x hx ↦ he x (hs hx)⟩

theorem mono_dim (h : OnFlats k K) (hle : k ≤ l) : OnFlats l K := by
  obtain ⟨S, hf, hd, he⟩ := h
  exact ⟨S, hf, fun _ hp ↦ (hd _ hp).trans hle, he⟩

theorem empty (k : ℕ) : OnFlats k (∅ : Set E) :=
  ⟨∅, finite_empty, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩

theorem of_finite (k : ℕ) (hf : K.Finite) : OnFlats k K := by
  let g (x : E) := (x, (⊥ : Submodule ℝ E))
  refine ⟨_, hf.image g, ?_, fun x hx ↦ ⟨g x, mem_image_of_mem _ hx, by simp [g]⟩⟩
  rintro _ ⟨x, -, rfl⟩
  simp [g]

theorem union (h : OnFlats k K) (h' : OnFlats k L) : OnFlats k (K ∪ L) := by
  obtain ⟨S, hf, hd, he⟩ := h
  obtain ⟨T, hf', hd', he'⟩ := h'
  refine ⟨S ∪ T, hf.union hf', fun p h ↦ h.elim (hd p) (hd' p), ?_⟩
  rintro x (hx | hx)
  · obtain ⟨p, hp, h⟩ := he x hx
    exact ⟨p, Or.inl hp, h⟩
  obtain ⟨p, hp, h⟩ := he' x hx
  exact ⟨p, Or.inr hp, h⟩

theorem biUnion {ι : Type*} {s : Set ι} {A : ι → Set E}
    (hs : s.Finite) (h : ∀ i ∈ s, OnFlats k (A i)) : OnFlats k (⋃ i ∈ s, A i) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using (empty (E := E) k)
  | @insert i s hi hs ih =>
    rw [biUnion_insert]
    exact (h i (mem_insert _ _)).union (ih fun j hj ↦ h j (mem_insert_of_mem _ hj))

theorem iUnion {ι : Type*} [Finite ι] {A : ι → Set E}
    (h : ∀ i, OnFlats k (A i)) : OnFlats k (⋃ i, A i) := by
  simpa using biUnion (finite_univ (α := ι)) (fun i _ ↦ h i)

theorem translate (h : OnFlats k K) (a : E) : OnFlats k ((fun x ↦ x + a) '' K) := by
  obtain ⟨S, hf, hd, he⟩ := h
  let g (p : E × Submodule ℝ E) := (p.1 + a, p.2)
  refine ⟨_, hf.image g, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hd p hp
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, hp, h⟩ := he x hx
  exact ⟨g p, mem_image_of_mem _ hp, by simpa [g] using h⟩

theorem linear_image [FiniteDimensional ℝ E] (h : OnFlats k K) (f : E →ₗ[ℝ] F) :
    OnFlats k (f '' K) := by
  obtain ⟨S, hf, hd, he⟩ := h
  let g (p : E × Submodule ℝ E) := (f p.1, p.2.map f)
  refine ⟨_, hf.image g, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (Submodule.finrank_map_le f p.2).trans (hd p hp)
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, hp, h⟩ := he x hx
  exact ⟨g p, mem_image_of_mem _ hp, x - p.1, h, map_sub f x p.1⟩

end OnFlats

end TopologyByExample.FixedPointIndex
