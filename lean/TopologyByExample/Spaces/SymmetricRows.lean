/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Metacompactness

/-!
# Symmetric rows without point-finite refinements

The symmetric relations have two kinds of off-diagonal links. Openness
at the start of a row forces propagation along both kinds, and a single
choice of function realizes this propagation simultaneously in every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SymmetricRows

/-- Row origins, intermediate points and choices across all rows. -/
inductive Space
  | origin (i : ℕ)
  | node (i k : ℕ)
  | choice (f : ℕ → ℕ × ℕ)

open Space

instance : Nontrivial Space := ⟨origin 0, origin 1, by simp⟩

/-- The off-diagonal links remaining at a given level. -/
def linked (n : ℕ) : Space → Space → Prop
  | origin i, node j k | node j k, origin i => i = j ∧ n ≤ k
  | node i k, choice f | choice f, node i k => (f i).1 = k ∧ n ≤ (f i).2
  | _, _ => False

/-- Each point together with all its neighbours. -/
def ball (n : ℕ) (x : Space) := {y | x = y ∨ linked n x y}

private theorem symm (n x y) (h : y ∈ ball n x) : x ∈ ball n y := by
  rcases h with rfl | h
  · exact Or.inl rfl
  right
  cases x <;> cases y <;> exact h

private theorem mono (x) : Antitone fun n ↦ ball n x := by
  intro n m h y hy
  exact hy.imp_right fun h' ↦ by
    cases x <;> cases y <;> simp only [linked] at h' ⊢ <;> exact ⟨h'.1, h.trans h'.2⟩

private theorem sep (x y) (h : ∀ n, y ∈ ball n x) : x = y := by
  by_contra he
  have hh (n) := (h n).resolve_left he
  cases x <;> cases y <;> simp only [linked] at hh <;> first
    | exact hh 0
    | exact (Nat.not_succ_le_self _ (hh _).2).elim

instance : TopologicalSpace Space where
  IsOpen S := ∀ x ∈ S, ∃ n, ball n x ⊆ S
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv := by
    intro x hx
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left n m)).trans hn)
      ((mono x (le_max_right n m)).trans hm)⟩
  isOpen_sUnion S hs := by
    intro x hx
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hs V hv x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

instance : Develop.Symmetrizable Space :=
  ⟨ball, fun _ _ ↦ Or.inl rfl, symm, mono, sep, fun _ ↦ Iff.rfl⟩

/-- The set omitting every origin except that of row i. -/
def patch (i : ℕ) : Set Space := {x | ∀ j, x = origin j → j = i}

private theorem op (i) : IsOpen (patch i) := by
  rintro (j | ⟨j, k⟩ | f) h
  · refine ⟨0, ?_⟩
    rintro _ hv m rfl
    exact h m (hv.resolve_right (by simp [linked]))
  · refine ⟨k+1, ?_⟩
    rintro _ hv m rfl
    simp [ball, linked] at hv
  refine ⟨0, ?_⟩
  rintro _ hv m rfl
  simp [ball, linked] at hv

private theorem cover : ⋃₀ range patch = univ := by
  apply eq_univ_of_forall
  rintro (i | _ | _)
  · exact mem_sUnion.mpr ⟨_, mem_range_self i, by simp [patch]⟩
  · exact mem_sUnion.mpr ⟨_, mem_range_self 0, by simp [patch]⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self 0, by simp [patch]⟩

/-- Open sets containing the respective origins have a common choice point. -/
theorem common (V : ℕ → Set Space) (ho : ∀ i, IsOpen (V i)) (hv : ∀ i, origin i ∈ V i) :
    ∃ f, ∀ i, choice f ∈ V i := by
  choose k hk using fun i ↦ ho i _ (hv i)
  have hn (i) : node i (k i) ∈ V i := hk i (Or.inr ⟨rfl, le_rfl⟩)
  choose l hl using fun i ↦ ho i _ (hn i)
  exact ⟨fun i ↦ (k i, l i), fun i ↦ hl i (Or.inr ⟨rfl, le_rfl⟩)⟩

/-- The countable patch cover has no point-finite open refinement. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  obtain ⟨V, hv, hc, hp, hr⟩ := h.pointFinite_refinement _ (countable_range patch)
    (forall_mem_range.mpr op) cover
  choose W hw hx using fun i ↦ mem_sUnion.mp
    (hc.symm ▸ mem_univ (origin i) : origin i ∈ ⋃₀ V)
  obtain ⟨f, hf⟩ := common W (fun i ↦ hv _ (hw i)) hx
  let g (i) : V := ⟨W i, hw i⟩
  have hi : Function.Injective g := by
    intro i j h
    have e : W i = W j := congrArg Subtype.val h
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ (hw j)
    exact (hs (e ▸ hx i : origin i ∈ W j) i rfl).trans (hs (hx j) j rfl).symm
  exact infinite_range_of_injective hi
    ((hp (choice f)).subset (range_subset_iff.mpr hf))

end TopologyByExample.SymmetricRows
