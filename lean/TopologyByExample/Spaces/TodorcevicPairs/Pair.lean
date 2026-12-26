/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Refinements
public import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# The two hereditarily separable and hereditarily Lindelöf factors

Every finite power of either side has both hereditary properties. The product of the two
sides contains a closed discrete subset of cardinality aleph one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.TodorcevicPairs

open OpenProblems.Solutions.MooreLSpace

variable {I : Type} [Finite I]

/-- All finite powers of either factor are hereditarily separable. -/
theorem Side.hereditarilySeparable (d : Bool) : HereditarilySeparableSpace (I → Side d) := by
  constructor
  intro S
  by_contra h
  obtain ⟨x, hx⟩ := Szentmiklossy.exists_leftSeparated h
  have hopen (a : OmegaOne) : IsOpen (closure (x '' Iio a))ᶜ := isClosed_closure.isOpen_compl
  choose U hU he using fun a ↦ isOpen_induced_iff.mp (hopen a)
  have hm (a : OmegaOne) : U a ∈ 𝓝 (x a).val := by
    apply (hU a).mem_nhds
    change x a ∈ Subtype.val ⁻¹' U a
    rw [he a]
    exact hx a
  obtain ⟨a, b, hab, h⟩ := (incidences (fun a ↦ (x a).val) U hm).1
  change x a ∈ Subtype.val ⁻¹' U b at h
  rw [he b] at h
  exact h (subset_closure (mem_image_of_mem x hab))

/-- All finite powers of either factor are hereditarily Lindelöf. -/
theorem Side.hereditarilyLindelof (d : Bool) : HereditarilyLindelofSpace (I → Side d) := by
  by_contra h
  obtain ⟨x, U, ho, hm, hs⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  obtain ⟨a, b, hab, h⟩ := (incidences x U (fun a ↦ (ho a).mem_nhds (hm a))).2
  exact hs a b hab h

/-- Todorčević's pair theorem. Each side is Hausdorff and first countable, with all finite
powers hereditarily separable and hereditarily Lindelöf. Their product has an uncountable
closed discrete subspace. -/
theorem exists_pair :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      FirstCountableTopology X ∧ FirstCountableTopology Y ∧ T2Space X ∧ T2Space Y ∧
      (∀ n : ℕ, HereditarilySeparableSpace (Fin n → X) ∧
        HereditarilyLindelofSpace (Fin n → X) ∧ HereditarilySeparableSpace (Fin n → Y) ∧
        HereditarilyLindelofSpace (Fin n → Y)) ∧
      ∃ D : Set (X × Y), #D = ℵ₁ ∧ IsClosed D ∧ IsDiscrete D :=
  ⟨Side false, Side true, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, fun _ ↦
      ⟨Side.hereditarilySeparable _, Side.hereditarilyLindelof _,
      Side.hereditarilySeparable _, Side.hereditarilyLindelof _⟩, diagonal,
    cardinality_diagonal, isClosed_diagonal, isDiscrete_diagonal⟩

end TopologyByExample.TodorcevicPairs
