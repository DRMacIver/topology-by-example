/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SierpinskiProduct
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Tactic.TypeStar

/-!
# Anticompactness and dispersion sets of products with the Sierpiński space

Give `Prop` the Sierpiński topology. If `R` is anticompact, so is `R × Prop`: a compact subset
projects onto a finite subset of `R`. If `R` is uncountable, `R × Prop` has no countable dispersion
set: each two-point fibre `{r} × Prop` is connected, and a countable set misses some fibre.

The declarations are in the namespace `TopologyByExample.SierpinskiProduct`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SierpinskiProduct

variable {R : Type*} [TopologicalSpace R]

/-- The product with the Sierpiński space of an anticompact space is anticompact. -/
theorem anticompactSpace_prod_prop [AnticompactSpace R] : AnticompactSpace (R × Prop) := by
  refine ⟨fun K hK ↦ ?_⟩
  have h1 : (Prod.fst '' K).Finite :=
    AnticompactSpace.finite_of_isCompact _ (hK.image continuous_fst)
  exact (h1.prod (Set.toFinite (univ : Set Prop))).subset fun x hx ↦
    ⟨mem_image_of_mem _ hx, mem_univ _⟩

/-- The product with the Sierpiński space of an uncountable space has no countable dispersion
set. -/
theorem not_hasCountableDispersionSet_prod_prop [Uncountable R] :
    ¬ HasCountableDispersionSet (R × Prop) := by
  rintro ⟨D, hDc, hD⟩
  obtain ⟨r, hr⟩ : ∃ r, r ∉ Prod.fst '' D := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (eq_univ_of_forall hall ▸ hDc.image Prod.fst)
  have hsub : ({(r, True), (r, False)} : Set (R × Prop)) ⊆ Dᶜ := by
    rintro x (rfl | rfl) hx <;> exact hr (mem_image_of_mem _ hx)
  have hpre : IsPreconnected ({(r, True), (r, False)} : Set (R × Prop)) := by
    refine isPreconnected_singleton.subset_closure (s := {(r, True)})
      (singleton_subset_iff.mpr (mem_insert _ _)) ?_
    rintro x (rfl | rfl)
    · exact subset_closure rfl
    · exact specializes_iff_mem_closure.1
        (specializes_prod.2 ⟨specializes_rfl, true_specializes False⟩)
  have := hD _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  simp at this

end TopologyByExample.SierpinskiProduct
