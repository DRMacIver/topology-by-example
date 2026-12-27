/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import TopologyByExample.Theorems.ResidualAvoidance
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
    have ha := compl_mem_residual_of_no_isolated_points h (countable_univ_iff.mp hc).to_set
    obtain ⟨x, ⟨hx, hx'⟩, hU⟩ :=
      (dense_of_mem_residual (inter_mem (residual_of_dense_Gδ hg he) ha)).exists_mem_open hu hne
    exact hx' ⟨hx, hU⟩
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  exact ⟨Subtype.val ∘ f, (continuous_subtypeVal.comp hf).isClosedEmbedding
    (Subtype.val_injective.comp hi), fun x ↦ ⟨hd (f x).property.1, (f x).property.2⟩⟩

/-- The connected case needs only a nondegeneracy assumption. -/
theorem exists_cantor_subset_of_preconnected [PreconnectedSpace X] [Nontrivial X]
    (hs : S ∈ residual X) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ f : (ℕ → Bool) → X, IsClosedEmbedding f ∧ ∀ x, f x ∈ S ∩ U := by
  exact exists_cantor_subset_of_mem_residual not_isOpen_singleton_of_preconnected hs hu hne

/-- The ambient form for a closed nondegenerate continuum. We
can also avoid an arbitrary countable set of ambient points. -/
theorem exists_cantor_subset_of_residual_in {C D : Set X}
    (hc : IsClosed C) (hconn : IsConnected C) (hct : C.Nontrivial)
    (hs : {x : C | x.val ∈ S} ∈ residual ↥C) (hd : D.Countable)
    (hu : IsOpen U) (hne : (C ∩ U).Nonempty) :
    ∃ f : (ℕ → Bool) → X, IsClosedEmbedding f ∧
      ∀ x, f x ∈ C ∧ f x ∈ U ∧ f x ∈ S ∧ f x ∉ D := by
  have : PolishSpace C := hc.polishSpace
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hconn
  have : Nontrivial C := nontrivial_coe_sort.mpr hct
  have he := compl_mem_residual_of_preconnected
    (hd.preimage (f := (Subtype.val : C → X)) Subtype.val_injective)
  obtain ⟨x, hx, hx'⟩ := hne
  obtain ⟨f, hf, h⟩ := exists_cantor_subset_of_preconnected (inter_mem hs he)
    (hu.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hx'⟩
  exact ⟨Subtype.val ∘ f, hc.isClosedEmbedding_subtypeVal.comp hf, fun y ↦
    ⟨(f y).property, (h y).2, (h y).1.1, (h y).1.2⟩⟩

end TopologyByExample
