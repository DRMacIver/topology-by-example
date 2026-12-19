/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.InfinitePermutation
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Homeomorphism-group values of the cofinite topology

On the cofinite topology every permutation is a homeomorphism, so on an infinite set the
homeomorphism group is not torsion. On an uncountable set the space is countable dense
homogeneous: the countable dense sets are the countably infinite sets, and a permutation carries
any one of them onto any other, their complements having the cardinality of the whole set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

namespace CofiniteTopology

variable {X : Type*}

/-- Every permutation of a set is a homeomorphism of its cofinite topology. -/
def homeomorphOfPerm (σ : Equiv.Perm (_root_.CofiniteTopology X)) :
    _root_.CofiniteTopology X ≃ₜ _root_.CofiniteTopology X where
  toEquiv := σ
  continuous_toFun := continuous_of_injective (X := X) σ.injective
  continuous_invFun := continuous_of_injective (X := X) σ.symm.injective

/-- The cofinite topology on an infinite set does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup [Infinite X] :
    ¬TorsionHomeomorphismGroup (_root_.CofiniteTopology X) := fun ⟨h⟩ ↦ by
  have : Infinite (_root_.CofiniteTopology X) :=
    Infinite.of_injective _ (_root_.CofiniteTopology.of (X := X)).injective
  obtain ⟨σ, hσ⟩ := exists_perm_iterate_ne_id (_root_.CofiniteTopology X)
  obtain ⟨n, hn, hid⟩ := h (homeomorphOfPerm σ)
  exact hσ n hn hid

/-- In the cofinite topology on an infinite set, a dense set is infinite. -/
theorem infinite_of_dense [Infinite X] {D : Set (_root_.CofiniteTopology X)} (hD : Dense D) :
    D.Infinite := fun hfin ↦ by
  have hcl : closure D = D := (_root_.CofiniteTopology.isClosed_iff.2 (Or.inr hfin)).closure_eq
  rw [hD.closure_eq] at hcl
  exact infinite_univ (hcl ▸ hfin)

/-- The cofinite topology on an uncountable set is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace [Uncountable X] :
    CountableDenseHomogeneousSpace (_root_.CofiniteTopology X) := by
  classical
  have : Uncountable (_root_.CofiniteTopology X) :=
    (_root_.CofiniteTopology.of (X := X)).injective.uncountable
  have : Infinite (_root_.CofiniteTopology X) := inferInstance
  refine ⟨fun D₁ D₂ hc₁ hd₁ hc₂ hd₂ ↦ ?_⟩
  have hlt : ∀ D : Set (_root_.CofiniteTopology X), D.Countable →
      #D < #(_root_.CofiniteTopology X) :=
    fun D hD ↦ (mk_le_aleph0_iff.2 hD.to_subtype).trans_lt (aleph0_lt_mk_iff.2 ‹_›)
  have : Infinite D₁ := (infinite_of_dense hd₁).to_subtype
  have : Infinite D₂ := (infinite_of_dense hd₂).to_subtype
  have : Countable D₁ := hc₁.to_subtype
  have : Countable D₂ := hc₂.to_subtype
  obtain ⟨e⟩ : Nonempty (D₁ ≃ D₂) := nonempty_equiv_of_countable
  have hcompl :
      #(D₁ᶜ : Set (_root_.CofiniteTopology X)) = #(D₂ᶜ : Set (_root_.CofiniteTopology X)) :=
    (mk_compl_of_infinite _ (hlt D₁ hc₁)).trans (mk_compl_of_infinite _ (hlt D₂ hc₂)).symm
  obtain ⟨f⟩ := Cardinal.eq.1 hcompl
  let σ : Equiv.Perm (_root_.CofiniteTopology X) :=
    Equiv.subtypeCongr (p := (· ∈ D₁)) (q := (· ∈ D₂)) e f
  have hσ : ∀ (x) (hx : x ∈ D₁), σ x = e ⟨x, hx⟩ := fun x hx ↦ by
    simp [σ, Equiv.subtypeCongr, hx]
  refine ⟨homeomorphOfPerm σ, Subset.antisymm ?_ fun y hy ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    change σ x ∈ D₂
    rw [hσ x hx]
    exact (e ⟨x, hx⟩).property
  · refine ⟨e.symm ⟨y, hy⟩, (e.symm ⟨y, hy⟩).property, ?_⟩
    change σ _ = y
    rw [hσ _ (e.symm ⟨y, hy⟩).property]
    simp

end CofiniteTopology

end TopologyByExample
