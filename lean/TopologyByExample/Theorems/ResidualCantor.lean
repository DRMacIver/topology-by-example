/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Order.Filter.CountableInter
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Connected.Clopen

/-!
# Cantor subsets of residual sets

In a Polish space without isolated points a residual set contains
a Cantor set in every nonempty open set. The dense Gδ core is
itself Polish, and removing any countable set leaves it dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] {S U : Set X}

/-- A residual set in a Polish space without isolated points contains
a closed copy of Cantor space in each nonempty open set. -/
theorem exists_cantor_subset_of_mem_residual (h : ∀ x : X, ¬ IsOpen ({x} : Set X))
    (hs : S ∈ residual X) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ f : (ℕ → Bool) → X, IsClosedEmbedding f ∧ ∀ x, f x ∈ S ∩ U := by
  obtain ⟨D, hd, hg, he⟩ := mem_residual.mp hs
  have hp : PolishSpace ↥(D ∩ U) := (hg.inter hu.isGδ).polishSpace
  have hn : ¬ (univ : Set ↥(D ∩ U)).Countable := by
    intro hc
    have : Countable ↥(D ∩ U) := countable_univ_iff.mp hc
    have ha : (⋂ x : ↥(D ∩ U), {x.val}ᶜ) ∈ residual X :=
      countable_iInter_mem.mpr fun x ↦ residual_of_dense_open isOpen_compl_singleton
        (dense_compl_singleton_iff_not_open.mpr (h x.val))
    obtain ⟨x, ⟨hx, hx'⟩, hU⟩ :=
      (dense_of_mem_residual (inter_mem (residual_of_dense_Gδ hg he) ha)).exists_mem_open hu hne
    exact mem_iInter.mp hx' ⟨x, hx, hU⟩ rfl
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  exact ⟨Subtype.val ∘ f, (continuous_subtypeVal.comp hf).isClosedEmbedding
    (Subtype.val_injective.comp hi), fun x ↦ ⟨hd (f x).property.1, (f x).property.2⟩⟩

/-- The connected case needs only a nondegeneracy assumption. -/
theorem exists_cantor_subset_of_preconnected [PreconnectedSpace X] [Nontrivial X]
    (hs : S ∈ residual X) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ f : (ℕ → Bool) → X, IsClosedEmbedding f ∧ ∀ x, f x ∈ S ∩ U := by
  refine exists_cantor_subset_of_mem_residual (fun x ho ↦ ?_) hs hu hne
  have he := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty x)
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set X) by rw [he]; trivial)

end TopologyByExample
