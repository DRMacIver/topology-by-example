/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
import TopologyByExample.Spaces.CantorSetPerfect
import TopologyByExample.Theorems.ResidualCantor
import TopologyByExample.Theorems.ResidualAvoidance

/-!
# Disjoint refinements of a sequence of Cantor copies

In each pairwise intersection mark a countable dense set. A relatively
closed subset of one copy avoiding the marks is nowhere dense in its
intersection with the other copy. This lets us choose the refinements
successively, without any separation hypothesis on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

local notation "C" => ℕ → Bool

/-- Countably many points ensure that a relatively closed set
avoiding them meets the second copy in a nowhere dense set. -/
private theorem mark_intersection {f g : C → X} (hf : IsEmbedding f) (hg : Continuous g) :
    ∃ D : Set X, D.Countable ∧ ∀ K : Set C, IsClosed K → Disjoint (f '' K) D →
      IsNowhereDense (g ⁻¹' (f '' K)) := by
  obtain ⟨T, ht, hs, hd⟩ := exists_countable_dense_subset (g ⁻¹' range f)
  refine ⟨g '' T, ht.image _, fun K hk h ↦ isNowhereDense_iff_disjoint.mpr ?_⟩
  refine Set.disjoint_left.mpr fun x hx hi ↦ ?_
  have hm : x ∈ g ⁻¹' range f := image_subset_range _ _ hx
  obtain ⟨t, hu, hT⟩ := mem_closure_iff.mp (hd hm) _ isOpen_interior hi
  have hc : g t ∈ closure (f '' K) :=
    closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage hg) (interior_subset hu)
  apply Set.disjoint_left.mp h _ (mem_image_of_mem g hT)
  obtain ⟨y, hy⟩ := hs hT
  have hyK : y ∈ closure K := by
    rw [hf.isInducing.closure_eq_preimage_closure_image]
    exact show f y ∈ closure (f '' K) from hy.symm ▸ hc
  exact ⟨y, hk.closure_eq ▸ hyK, hy⟩

/-- Given a sequence of Cantor copies in any space, one can shrink
them to pairwise disjoint Cantor copies avoiding a prescribed countable set. -/
theorem disjoint_cantor_refinement {f : ℕ → C → X} (hf : ∀ i, IsEmbedding (f i))
    {D : Set X} (hd : D.Countable) :
    ∃ g : ℕ → C → X, (∀ i, IsEmbedding (g i) ∧ range (g i) ⊆ range (f i) ∧
        Disjoint (range (g i)) D) ∧ Pairwise (fun i j ↦ Disjoint (range (g i)) (range (g j))) := by
  have : PolishSpace C := {}
  have perfect (x : C) : ¬ IsOpen ({x} : Set C) := by
    intro ho
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := preperfect_iff_nhds.mp PerfectSpace.univ_preperfect x
      (mem_univ _) _ (ho.mem_nhds (mem_singleton _))
    exact hne hy
  choose M hm hthin using fun i j ↦ mark_intersection (hf i) (hf j).continuous
  let A (i : ℕ) := {g : C → X // IsEmbedding g ∧ range g ⊆ range (f i) ∧
    Disjoint (range g) D ∧ ∀ j, IsNowhereDense (f j ⁻¹' range g)}
  have step (n : ℕ) (a : ∀ i, i < n → A i) :
      ∃ g : A n, ∀ i (h : i < n), Disjoint (range g.val) (range (a i h).val) := by
    let B : Set X := D ∪ ⋃ j, M n j
    have hb : B.Countable := hd.union (countable_iUnion (hm n))
    let E (i : Fin n) := f n ⁻¹' range (a i i.isLt).val
    have he : IsMeagre (⋃ i, E i) :=
      isMeagre_iUnion fun i ↦ ((a i i.isLt).property.2.2.2 n).isMeagre
    have ht := compl_mem_residual_of_no_isolated_points perfect (hb.preimage (hf n).injective)
    obtain ⟨u, hu, hs⟩ := exists_cantor_subset_of_mem_residual perfect
      (inter_mem ht (show (⋃ i, E i)ᶜ ∈ residual C from he)) isOpen_univ univ_nonempty
    have hdis : Disjoint (range (f n ∘ u)) B := by
      refine Set.disjoint_left.mpr ?_
      rintro _ ⟨x, rfl⟩
      exact (hs x).1.1
    refine ⟨⟨f n ∘ u, (hf n).comp hu.isEmbedding, range_comp_subset_range _ _,
      hdis.mono_right subset_union_left, fun j ↦ ?_⟩, ?_⟩
    · rw [range_comp] at hdis ⊢
      exact hthin n j _ hu.isClosed_range (hdis.mono_right
        ((subset_iUnion (M n) j).trans subset_union_right))
    · intro i hi
      refine Set.disjoint_left.mpr ?_
      rintro _ ⟨x, rfl⟩ hx
      exact (hs x).1.2 (mem_iUnion.mpr ⟨⟨i, hi⟩, hx⟩)
  choose F hF using step
  let g := Nat.strongRec (motive := A) F
  have dis (i j : ℕ) (h : i < j) : Disjoint (range (g j).val) (range (g i).val) := by
    rw [show g j = F j (fun k _ ↦ g k) from Nat.strongRec_eq ..]
    exact hF _ _ i h
  refine ⟨fun i ↦ (g i).val, fun i ↦ ⟨(g i).property.1, (g i).property.2.1,
    (g i).property.2.2.1⟩, fun i j h ↦ ?_⟩
  exact (lt_or_gt_of_ne h).elim (fun he ↦ (dis _ _ he).symm) (dis _ _)

end TopologyByExample
