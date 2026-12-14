/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# The lower set topology of a well-order

In the lower set topology of a preorder the smallest neighbourhood of a point `a` is the
principal lower set `Set.Iic a`, so `Set.Iic a` belongs to every basis. For a partial order the
map `a ↦ Set.Iic a` is injective, so every basis has at least as many members as the space has
points; a space of this kind with more than continuum many points has weight greater than the
continuum.

For a well-order the closure of a point is the final segment it starts, and every nonempty set
has a least element. Hence:

* every nonempty subset lies in the closure of its least element, so the space is hereditarily
  separable;
* a nonempty closed set is the closure of its least element, so the space is sober;
* the specialisation order is the reverse of the order, so the least element of a nonempty set
  is its supremum in the specialisation order and belongs to the set: the space is a d-space.

Such a space is also T₀ and scattered. Taking the initial ordinal of a cardinal `κ` gives, for
every `κ`, a space of cardinality `κ` with all these properties: hereditary separability puts
no bound on the cardinality or the weight of a T₀, sober, scattered d-space.

## Main statements

* `Topology.IsLowerSet.Iic_mem_of_isTopologicalBasis`,
  `Topology.IsLowerSet.mk_le_mk_of_isTopologicalBasis`,
  `Topology.IsLowerSet.not_weightAtMostContinuum`: bases of the lower set topology.
* `Topology.IsLowerSet.hereditarilySeparableSpace`, `Topology.IsLowerSet.quasiSober`,
  `Topology.IsLowerSet.soberSpace`, `Topology.IsLowerSet.dSpace`: the lower set topology of a
  well-order.
* `TopologyByExample.exists_wellOrder_lowerSet_space`: the spaces of prescribed cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace Topology.IsLowerSet

universe u

variable {α : Type u} [TopologicalSpace α]

section Preorder

variable [Preorder α] [Topology.IsLowerSet α]

/-- In the lower set topology every principal lower set `Set.Iic a` belongs to every basis: a
member of the basis which contains `a` and lies in `Set.Iic a` is a lower set, so it is equal to
`Set.Iic a`. -/
theorem Iic_mem_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) (a : α) :
    Iic a ∈ B := by
  obtain ⟨v, hvB, hav, hv⟩ := hB.exists_subset_of_mem_open (self_mem_Iic (a := a))
    (isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic a))
  have hva : v = Iic a :=
    hv.antisymm fun b hb ↦ isOpen_iff_isLowerSet.1 (hB.isOpen hvB) hb hav
  exact hva ▸ hvB

end Preorder

section PartialOrder

variable [PartialOrder α] [Topology.IsLowerSet α]

/-- In the lower set topology of a partial order every basis has at least as many members as
the space has points. -/
theorem mk_le_mk_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) :
    #α ≤ #B :=
  mk_le_of_injective (f := fun a ↦ (⟨Iic a, Iic_mem_of_isTopologicalBasis hB a⟩ : B))
    fun _ _ h ↦ Iic_injective (congrArg Subtype.val h)

/-- The lower set topology of a partial order with more than continuum many points does not
have weight at most the continuum. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #α) :
    ¬TopologyByExample.WeightAtMostContinuum α := by
  rintro ⟨B, hB, hBc⟩
  exact (h.trans_le (mk_le_mk_of_isTopologicalBasis hB)).not_ge hBc

end PartialOrder

section WellOrder

variable [LinearOrder α] [WellFoundedLT α] [Topology.IsLowerSet α]

/-- The lower set topology of a well-order is hereditarily separable: every nonempty subset lies
in the closure of its least element. -/
theorem hereditarilySeparableSpace : TopologyByExample.HereditarilySeparableSpace α := by
  refine TopologyByExample.hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  rcases S.eq_empty_or_nonempty with rfl | hS
  · exact ⟨∅, Subset.rfl, countable_empty, empty_subset _⟩
  · obtain ⟨m, hmS, hm⟩ := wellFounded_lt.has_min S hS
    refine ⟨{m}, singleton_subset_iff.2 hmS, countable_singleton m, fun x hx ↦ ?_⟩
    rw [closure_singleton]
    exact not_lt.1 (hm x hx)

/-- The lower set topology of a well-order is quasi-sober: a nonempty closed set is a final
segment, and it is the closure of its least element. -/
theorem quasiSober : QuasiSober α where
  sober {S} hS hSc := by
    obtain ⟨m, hmS, hm⟩ := wellFounded_lt.has_min S hS.nonempty
    refine ⟨m, ?_⟩
    rw [isGenericPoint_def, closure_singleton]
    exact Subset.antisymm (fun x hx ↦ isClosed_iff_isUpper.1 hSc hx hmS)
      fun x hx ↦ not_lt.1 (hm x hx)

/-- The lower set topology of a well-order is sober. -/
theorem soberSpace : TopologyByExample.SoberSpace α where
  toQuasiSober := quasiSober
  toT0Space := inferInstance

/-- The lower set topology of a well-order is a d-space: the specialisation order is the reverse
of the order, so the least element of a nonempty set is its supremum in the specialisation order,
and it lies in the set. -/
theorem dSpace : TopologyByExample.DSpace α where
  t0 := inferInstance
  exists_lub_and_mem_closure D hD _ := by
    obtain ⟨m, hmD, hm⟩ := wellFounded_lt.has_min D hD
    refine ⟨m, ⟨fun d hd ↦ ?_, fun u hu ↦ hu m hmD⟩, subset_closure hmD⟩
    rw [TopologyByExample.SpecLE, closure_singleton]
    exact not_lt.1 (hm d hd)

end WellOrder

end Topology.IsLowerSet

namespace TopologyByExample

universe u

/-- For every cardinal `κ` there is a hereditarily separable, T₀, sober, scattered d-space of
cardinality `κ`: the initial ordinal of `κ` with the lower set topology. If `κ` is greater than
the continuum, its weight is greater than the continuum. -/
theorem exists_wellOrder_lowerSet_space (κ : Cardinal.{u}) :
    ∃ (X : Type u) (_ : TopologicalSpace X), #X = κ ∧ HereditarilySeparableSpace X ∧
      T0Space X ∧ DSpace X ∧ SoberSpace X ∧ ScatteredSpace X ∧
      (𝔠 < κ → ¬WeightAtMostContinuum X) := by
  let : TopologicalSpace κ.ord.ToType := Topology.lowerSet _
  have : Topology.IsLowerSet κ.ord.ToType := ⟨rfl⟩
  exact ⟨κ.ord.ToType, inferInstance, mk_ord_toType κ,
    Topology.IsLowerSet.hereditarilySeparableSpace, inferInstance, Topology.IsLowerSet.dSpace,
    Topology.IsLowerSet.soberSpace, Topology.IsLowerSet.scatteredSpace,
    fun h ↦ Topology.IsLowerSet.not_weightAtMostContinuum (by rwa [mk_ord_toType])⟩

end TopologyByExample
