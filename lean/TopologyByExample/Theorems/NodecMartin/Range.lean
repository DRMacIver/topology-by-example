/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Rows
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Tactic.TypeStar

/-!
# Countable images on the continuity set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

variable {X : Type*} [TopologicalSpace X]
  {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] [T1Space Y]

omit [SecondCountableTopology Y] [T1Space Y] in
private theorem incompatible {A B : Set X} {f : X → Y} {C : Set Y} (hc : IsClosed C)
    (ha : ∀ x ∈ A, ContinuousAt f x ∧ f x ∉ C) (hb : MapsTo f B C) :
    Disjoint (interior (closure A)) (interior (closure B)) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨y, hy', ha'⟩ := mem_closure_iff.mp (interior_subset hx) _ isOpen_interior hy
  obtain ⟨h, h'⟩ := ha y ha'
  have hn := h (hc.isOpen_compl.mem_nhds h')
  obtain ⟨z, hz, hzb⟩ := mem_closure_iff_nhds.mp (interior_subset hy') _ hn
  exact hz (hb hzb)

/-- For maps into a second countable T₁ space, even the set of values
at points of continuity must be countable. -/
theorem image (hm : MartinsAxiomKappa ℵ₁)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (ht : ∀ D : Set X, IsNowhereDense D → D.Countable)
    {f : X → Y} {S : Set X} (hf : ∀ x ∈ S, ContinuousAt f x) : (f '' S).Countable := by
  by_contra hu
  obtain ⟨e, he, hs, hr⟩ := rows hm hu
  choose g hg hg' using fun p ↦ hs (mem_range_self p)
  have hi : Injective g := fun p q h ↦ he ((hg' p).symm.trans ((congrArg f h).trans (hg' q)))
  choose C hC hU hE using hr
  let A (i : OmegaOne) := (fun j ↦ g (i, j)) '' {j : OmegaOne | e (i, j) ∈ C i}
  let V (i : OmegaOne) := interior (closure (A i))
  have hv (i) : (V i).Nonempty := by
    by_contra! h
    apply hU i
    refine countable_of_injective_of_countable_image ?_ (ht (A i) h)
    exact (show Injective fun j ↦ g (i, j) from fun j k hj ↦ congrArg Prod.snd (hi hj)).injOn
  have hd : Pairwise (fun i j ↦ Disjoint (V i) (V j)) := by
    intro i j hij
    refine incompatible (f := f) (hC j) ?_ ?_
    · rintro _ ⟨k, -, rfl⟩
      refine ⟨hf _ (hg _), fun h ↦ hij (hE j (i, k) ?_)⟩
      rwa [← hg']
    · rintro _ ⟨k, hk, rfl⟩
      rwa [hg']
  have hcount := hc (range V) (forall_mem_range.mpr fun i ↦ ⟨isOpen_interior, hv i⟩)
    (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
      exact hd (fun h ↦ hn (congrArg V h)))
  have inj : Injective V := by
    intro i j h
    by_contra hn
    exact (hv j).ne_empty (disjoint_self.mp (by
      have hh : Disjoint (V i) (V j) := hd hn
      rwa [h] at hh))
  have := hcount.to_subtype
  exact not_countable (Equiv.ofInjective V inj).injective.countable

end TopologyByExample.NodecMartin
