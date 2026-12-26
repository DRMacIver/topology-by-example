/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossWeakBase
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Spaces.CofiniteCrossCompact
import Mathlib.Tactic.TypeStar

/-!
# Symmetric balls for cofinite spaces and cross topologies

Adding the reverse relation at each level of a weak base preserves the tests
for cofinite openness. A cross of symmetric balls then tests the cross topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CrossTopology

open Develop

/-- A cofinite topology on any infinite set is symmetrizable. -/
theorem symmetrizable_cofinite (A : Type*) [Infinite A] :
    Symmetrizable (_root_.CofiniteTopology A) := by
  obtain ⟨B, hb, hm, ho⟩ := (weak_cofinite A).out
  let X := _root_.CofiniteTopology A
  let D (n : ℕ) (x : X) := {y | y ∈ B x n ∨ x ∈ B y n}
  have leaves (x y : X) (h : x ≠ y) : ∀ᶠ n in atTop, y ∉ B x n := by
    obtain ⟨n, hn⟩ := (ho _).mp isOpen_compl_singleton x h
    exact (eventually_ge_atTop n).mono fun _ hi hy ↦ hn (hm x hi hy) rfl
  have escapes (x y : X) (h : x ≠ y) : ∀ᶠ n in atTop, y ∉ D n x :=
    ((leaves x y h).and (leaves y x h.symm)).mono fun _ hn h ↦ h.elim hn.1 hn.2
  refine ⟨D, fun n x ↦ .inl (hb x n), fun _ _ _ h ↦ Or.symm h,
    fun x _ _ h y hy ↦ hy.imp (fun t ↦ hm x h t) (fun t ↦ hm y h t), ?_, ?_⟩
  · intro x y h
    by_contra hn
    obtain ⟨n, he⟩ := (escapes x y hn).exists
    exact he (h n)
  intro U
  constructor
  · intro hu x hx
    have hf := _root_.CofiniteTopology.isOpen_iff.mp hu ⟨x, hx⟩
    have he : ∀ᶠ n in atTop, ∀ y ∈ Uᶜ, y ∉ D n x :=
      hf.eventually_all.mpr fun y hy ↦ escapes x y (fun e ↦ hy (e ▸ hx))
    obtain ⟨n, hn⟩ := he.exists
    exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
  intro h
  apply (ho _).mpr
  intro x hx
  obtain ⟨n, hn⟩ := h x hx
  exact ⟨n, fun _ hy ↦ hn (.inl hy)⟩

/-- The cross topology of two symmetrizable spaces is symmetrizable. -/
theorem symmetrizable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [hx : Symmetrizable X] [hy : Symmetrizable Y] : Symmetrizable (Space X Y) := by
  obtain ⟨B, hb, hs, hm, hd, ho⟩ := hx.out
  obtain ⟨C, hc, ht, hn, he, hp⟩ := hy.out
  let D (n : ℕ) (p : Space X Y) :=
    {q : Space X Y | (p.snd = q.snd ∧ q.fst ∈ B n p.fst) ∨
      (p.fst = q.fst ∧ q.snd ∈ C n p.snd)}
  refine ⟨D, fun n p ↦ .inl ⟨rfl, hb n _⟩, ?_, ?_, ?_, ?_⟩
  · intro n p q h
    exact h.imp (fun h ↦ ⟨h.1.symm, hs n _ _ h.2⟩) fun h ↦ ⟨h.1.symm, ht n _ _ h.2⟩
  · intro p i j h q hq
    exact hq.imp (fun t ↦ ⟨t.1, hm _ h t.2⟩) fun t ↦ ⟨t.1, hn _ h t.2⟩
  · intro p q h
    apply Space.ext
    · exact hd _ _ fun n ↦ (h n).elim And.right fun s ↦ s.1 ▸ hb n _
    exact he _ _ fun n ↦ (h n).elim (fun s ↦ s.1 ▸ hc n _) And.right
  intro U
  rw [isOpen_iff]
  constructor
  · rintro ⟨hu, hv⟩ p h
    obtain ⟨i, hi⟩ := (ho _).mp (hv p.snd) p.fst h
    obtain ⟨j, hj⟩ := (hp _).mp (hu p.fst) p.snd h
    refine ⟨max i j, ?_⟩
    rintro ⟨x, y⟩ (⟨e, hx⟩ | ⟨e, hy⟩)
    · change p.snd = y at e
      subst y
      exact hi (hm _ (le_max_left _ _) hx)
    change p.fst = x at e
    subst x
    exact hj (hn _ (le_max_right _ _) hy)
  intro h
  constructor
  · intro x
    apply (hp _).mpr
    intro y hy
    obtain ⟨n, hn⟩ := h (col x y) hy
    exact ⟨n, fun z hz ↦ hn (show col x z ∈ D n (col x y) from .inr ⟨rfl, hz⟩)⟩
  intro y
  apply (ho _).mpr
  intro x hx
  obtain ⟨n, hn⟩ := h (row y x) hx
  exact ⟨n, fun z hz ↦ hn (show row y z ∈ D n (row y x) from .inl ⟨rfl, hz⟩)⟩

end TopologyByExample.CrossTopology

namespace TopologyByExample.CofiniteCross

/-- Two independent families of symmetric balls test openness in a cofinite grid. -/
theorem symmetrizable {A B : Type} [Infinite A] [Infinite B] :
    Develop.Symmetrizable (Grid A B) := by
  have := CrossTopology.symmetrizable_cofinite A
  have := CrossTopology.symmetrizable_cofinite B
  exact CrossTopology.symmetrizable

end TopologyByExample.CofiniteCross

namespace TopologyByExample.HasCofiniteTopology

/-- Symmetric decreasing balls test the open sets in every cofinite topology. -/
theorem symmetrizable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X] :
    Develop.Symmetrizable X := by
  cases finite_or_infinite X with
  | inl h =>
    refine ⟨fun _ x ↦ {x}, fun _ _ ↦ rfl, fun _ _ _ e ↦ Eq.symm e,
      fun _ ↦ antitone_const, fun _ _ h ↦ Eq.symm (h 0), fun U ↦ ?_⟩
    exact iff_of_true ((out _).mpr fun _ ↦ toFinite _) fun _ hx ↦
      ⟨0, singleton_subset_iff.mpr hx⟩
  | inr h =>
    have := canonical (A := X)
    exact (Develop.symm_iff (homeomorph (_root_.CofiniteTopology.of (X := X)))).mpr
      (CrossTopology.symmetrizable_cofinite X)

end TopologyByExample.HasCofiniteTopology
