/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertOpposite

/-!
# Products of finite posets

The product topology of two spaces carrying the topology of upper sets is the topology of upper
sets for the product order: the products `Ici a ×ˢ Ici b` of principal upper sets are open in the
product topology and form a basis of it. So the product of two finite T₀ spaces is the finite
T₀ space of the product of their specialization orders, and the product rules for the homotopy
coordinates apply to products of finite posets.

## Main results

* `TopologyByExample.FinitePoset.isUpperSet_prod`: the product topology is the upper-set
  topology of the product order.
* `TopologyByExample.FinitePoset.homeomorphOfOrderIso`: an order isomorphism of upper-set
  spaces is a homeomorphism.
* `TopologyByExample.FinitePoset.holds_prod_iff`: the coordinates of `Property.productInvariant`
  hold for a product of nonempty spaces exactly when they hold for both factors.
* `TopologyByExample.FinitePoset.holds_iff_of_orderIso_prod`: the same for a finite poset
  order-isomorphic to a product.

## References

* J. A. Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*,
  Remark 1.1.2(b) (the order of a product of finite spaces).
* A. Hatcher, *Algebraic Topology*, Proposition 4.2 (homotopy groups of a product).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

universe u v w

section UpperSet

variable {α : Type u} {β : Type v} [Preorder α] [Preorder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- The product of two upper-set topologies is the upper-set topology of the product order. -/
instance isUpperSet_prod : Topology.IsUpperSet (α × β) := by
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  change IsOpen s ↔ IsUpperSet s
  rw [isOpen_prod_iff]
  constructor
  · rintro h ⟨a, b⟩ ⟨a', b'⟩ hle hs
    obtain ⟨u, v, hu, hv, ha, hb, huv⟩ := h a b hs
    exact huv ⟨(Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu) hle.1 ha,
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv) hle.2 hb⟩
  · intro h a b hs
    refine ⟨Ici a, Ici b, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici b), le_rfl, le_rfl, ?_⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    exact h (show (a, b) ≤ (x, y) from ⟨hx, hy⟩) hs

/-- An order isomorphism of spaces with the upper-set topology is a homeomorphism. -/
def homeomorphOfOrderIso (e : α ≃o β) : α ≃ₜ β where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.monotone
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.symm.monotone

end UpperSet

/-- The coordinates proved here to be multiplicative for products of nonempty spaces. -/
def Property.productInvariant : Property → Bool
  | .connected | .simplyConnected | .aspherical | .abelianFundamentalGroup
  | .finiteFundamentalGroup | .torsionFreeFundamentalGroup => true
  | _ => false

theorem Property.weakHomotopyInvariant_of_productInvariant {p : Property}
    (hp : p.productInvariant = true) : p.weakHomotopyInvariant = true := by
  cases p <;> first | rfl | exact absurd hp (by decide)

section Product

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem prod_preconnectedSpace_iff [Nonempty X] [Nonempty Y] :
    PreconnectedSpace (X × Y) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  refine ⟨fun _ ↦ ⟨?_, ?_⟩, fun ⟨_, _⟩ ↦ inferInstance⟩
  · obtain ⟨y⟩ := ‹Nonempty Y›
    exact (Function.Surjective.denseRange (f := (Prod.fst : X × Y → X))
      fun x ↦ ⟨(x, y), rfl⟩).preconnectedSpace continuous_fst
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (Function.Surjective.denseRange (f := (Prod.snd : X × Y → Y))
      fun y ↦ ⟨(x, y), rfl⟩).preconnectedSpace continuous_snd

/-- Each coordinate of `Property.productInvariant` holds for a product of nonempty spaces
exactly when it holds for both factors. -/
theorem holds_prod_iff [Nonempty X] [Nonempty Y] {p : Property}
    (hp : p.productInvariant = true) : p.holds (X × Y) ↔ p.holds X ∧ p.holds Y := by
  cases p <;> first
    | exact absurd hp (by decide)
    | exact prod_preconnectedSpace_iff
    | exact CWComplexes.prod_simplyConnected_iff
    | exact CWComplexes.prod_aspherical_iff
    | exact CWComplexes.prod_abelianFundamentalGroup_iff
    | exact CWComplexes.prod_finiteFundamentalGroup_iff
    | exact CWComplexes.prod_torsionFreeFundamentalGroup_iff

end Product

/-- A finite poset order-isomorphic to a product of nonempty finite posets (all with the
upper-set topology) has a coordinate of `Property.productInvariant` exactly when both factors
have it. -/
theorem holds_iff_of_orderIso_prod {γ : Type w} {α : Type u} {β : Type v} [Preorder γ]
    [Preorder α] [Preorder β] [TopologicalSpace γ] [TopologicalSpace α] [TopologicalSpace β]
    [Topology.IsUpperSet γ] [Topology.IsUpperSet α] [Topology.IsUpperSet β] [Nonempty α]
    [Nonempty β] (e : γ ≃o α × β) {p : Property} (hp : p.productInvariant = true) :
    p.holds γ ↔ p.holds α ∧ p.holds β :=
  (SameWeakHomotopyCoordinates.of_homeomorph (homeomorphOfOrderIso e) p
    (Property.weakHomotopyInvariant_of_productInvariant hp)).trans (holds_prod_iff hp)

end TopologyByExample.FinitePoset
