/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Full-size subspaces in Toronto spaces

Deleting one point preserves the cardinality of an infinite space. So does
passing to one of the two sides of any partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- Compact Toronto spaces in which compact sets are closed are finite. -/
theorem finite_of_compact_kc [CompactSpace X] [KCSpace X] : Finite X := by
  by_contra! hi
  have hd : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have he := mk_compl_of_infinite ({x} : Set X)
      ((mk_singleton x).trans_lt (one_lt_aleph0.trans_le (aleph0_le_mk X)))
    obtain ⟨e⟩ := out _ (Cardinal.eq.mp he.symm)
    have hc : CompactSpace (({x} : Set X)ᶜ : Set X) := e.compactSpace
    exact isClosed_compl_iff.mp (KCSpace.isClosed_of_isCompact _
      (isCompact_iff_compactSpace.mpr hc))
  exact Infinite.not_finite (finite_of_compact_of_discrete (X := X))

omit [TorontoSpace X] in
private theorem noCollapse (hf : Finite (Opens X)) (s : Set X) (e : X ≃ₜ s)
    (A B : Opens X) (he : ∀ x ∈ s, x ∈ A ↔ x ∈ B) : A = B := by
  let f (x : X) := (e x).val
  have hi : IsInducing f := IsInducing.subtypeVal.comp e.isInducing
  let F (V : Opens X) : Opens X := ⟨f ⁻¹' V, V.isOpen.preimage hi.continuous⟩
  have hs : Function.Surjective F := by
    intro V
    obtain ⟨U, hu, heq⟩ := hi.isOpen_iff.mp V.isOpen
    exact ⟨⟨U, hu⟩, SetLike.ext' heq⟩
  exact (Finite.injective_iff_surjective.mpr hs) (SetLike.ext fun x ↦ he _ (e x).property)

/-- An infinite Toronto space with finitely many open sets must be indiscrete. -/
theorem indiscrete_of_finiteOpens [Infinite X] (hf : Finite (Opens X)) :
    IndiscreteTopology X := by
  apply IndiscreteTopology.of_forall_inseparable
  intro x y
  refine inseparable_iff_forall_isOpen.mpr fun U hu ↦ ?_
  let V : Opens X := ⟨U, hu⟩
  rcases (mk_set_le U).eq_or_lt with h | h
  · obtain ⟨e⟩ := out _ (Cardinal.eq.mp h.symm)
    have he : V = ⊤ := noCollapse hf U e V ⊤ fun _ ha ↦ iff_of_true ha trivial
    exact iff_of_true (show x ∈ V by rw [he]; trivial) (show y ∈ V by rw [he]; trivial)
  · obtain ⟨e⟩ := out _ (Cardinal.eq.mp (mk_compl_of_infinite U h).symm)
    have he : V = ⊥ := noCollapse hf Uᶜ e V ⊥ fun _ ha ↦ iff_of_false ha id
    exact iff_of_false (show x ∉ V by rw [he]; exact id) (show y ∉ V by rw [he]; exact id)

/-- A countable Hausdorff Toronto space is discrete. -/
theorem discrete_of_countable [Countable X] [T2Space X] : DiscreteTopology X := by
  cases finite_or_infinite X with
  | inl _ => infer_instance
  | inr _ =>
    obtain ⟨D, hd, ht⟩ := exists_infinite_discreteTopology X
    have : Infinite D := hd.to_subtype
    obtain ⟨e⟩ := out D (Cardinal.eq.mp (by rw [mk_eq_aleph0, mk_eq_aleph0]))
    exact e.symm.discreteTopology

end TopologyByExample.TorontoSpace
