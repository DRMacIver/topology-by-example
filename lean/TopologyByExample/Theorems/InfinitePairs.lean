/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Pairwise.Lattice
public import Mathlib.Order.Filter.Cofinite
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Order.Zorn

/-!
# Infinite homogeneous sets of pairs

We use a free ultrafilter to prove the infinite Ramsey theorem for
a two-colouring of unordered pairs. A maximal homogeneous family of
points with many neighbours of the right colour cannot be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set

namespace TopologyByExample

variable {X : Type*} {S : Set X} {R : X → X → Prop}

/-- If almost every point is related to almost every other point for
a free filter, then there is an infinite pairwise related subset.
Here both occurrences of "almost every" refer to the same filter. -/
theorem exists_infinite_pairwise_of_eventually {l : Filter X} [l.NeBot]
    (hl : l ≤ cofinite) (hs : S ∈ l) (hr : ∀ ⦃x y⦄, R x y → R y x)
    (h : ∀ᶠ x in l, ∀ᶠ y in l, R x y) : ∃ T ⊆ S, T.Infinite ∧ T.Pairwise R := by
  let A := {x ∈ S | ∀ᶠ y in l, R x y}
  have ha : A ∈ l := inter_mem hs h
  obtain ⟨T, ht, hmax⟩ := zorn_subset {T : Set X | T ⊆ A ∧ T.Pairwise R} (by
    intro C hC hchain
    refine ⟨⋃₀ C, ⟨sUnion_subset fun t h' ↦ (hC h').1,
      (pairwise_sUnion hchain.directedOn).mpr fun t h' ↦ (hC h').2⟩,
      fun _ h' ↦ subset_sUnion_of_mem h'⟩)
  refine ⟨T, ht.1.trans (fun _ hx ↦ hx.1), fun hf ↦ ?_, ht.2⟩
  have hm : ∀ᶠ y in l, ∀ x ∈ T, R x y :=
    (eventually_all_finite hf).mpr fun _ hx ↦ (ht.1 hx).2
  have hn : ∀ᶠ y in l, y ∉ T := hl (show Tᶜ ∈ cofinite from
    mem_cofinite.mpr (by rwa [compl_compl]))
  obtain ⟨y, hy, hy', hne⟩ := ((eventually_mem_set.mpr ha).and (hm.and hn)).exists
  have hp := ht.2.insert (a := y) fun x hx _ ↦ ⟨hr (hy' x hx), hy' x hx⟩
  exact hne (hmax ⟨insert_subset hy ht.1, hp⟩ (subset_insert y T) (mem_insert _ _))

/-- Infinite Ramsey theorem for unordered pairs and two colours. -/
theorem infinite_pairwise_or_pairwise_not (hs : S.Infinite)
    (hr : ∀ ⦃x y⦄, R x y → R y x) :
    ∃ T ⊆ S, T.Infinite ∧ (T.Pairwise R ∨ T.Pairwise (fun x y ↦ ¬ R x y)) := by
  have : (cofinite ⊓ 𝓟 S).NeBot := cofinite_inf_principal_neBot_iff.mpr hs
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 S)
  have hu : (u : Filter X) ≤ cofinite ⊓ 𝓟 S := Ultrafilter.of_le _
  have hm : S ∈ (u : Filter X) := le_principal_iff.mp (hu.trans inf_le_right)
  have hf := hu.trans inf_le_left
  by_cases h : ∀ᶠ x in u, ∀ᶠ y in u, R x y
  · obtain ⟨T, ht, hi, hp⟩ := exists_infinite_pairwise_of_eventually hf hm hr h
    exact ⟨T, ht, hi, Or.inl hp⟩
  have h' : ∀ᶠ x in u, ∀ᶠ y in u, ¬ R x y :=
    (Ultrafilter.eventually_not.mpr h).mono fun _ hx ↦ Ultrafilter.eventually_not.mpr hx
  obtain ⟨T, ht, hi, hp⟩ := exists_infinite_pairwise_of_eventually hf hm
    (R := fun x y ↦ ¬ R x y) (fun _ _ h₁ h₂ ↦ h₁ (hr h₂)) h'
  exact ⟨T, ht, hi, Or.inr hp⟩

end TopologyByExample
