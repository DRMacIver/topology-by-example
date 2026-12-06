/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.topology_closed_facts: finite intersections and arbitrary unions of open sets, dually for closed sets

The four facts are the closure properties of open and closed sets under finite and arbitrary intersections
and unions: open sets are closed under finite intersections and arbitrary unions, and closed sets under
arbitrary intersections and finite unions. They are stated for an arbitrary topological space, using the
glossary's topology (the `TopologicalSpace` instance, with Mathlib's `IsOpen` and `IsClosed`). A further
theorem states the finite-intersection fact for an abstract family of subsets of a set, given the conditions
(O1) and (O2) in the book's form, so that the derivation from those conditions is recorded.

Degenerate case (hypothesis added). The finite families considered include the empty family, whose
intersection is the whole space; the book does not mention this case. In the abstract theorem the whole space
is therefore assumed to belong to the family, which is the book's condition (O1) for the empty intersection;
the instance-based theorems need no such assumption. No reading choice arises. Mathlib's counterparts are
`Set.Finite.isOpen_sInter`, `isOpen_sUnion`, `isClosed_sInter` and `Set.Finite.isClosed_sUnion`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 10.S.topology_closed_facts. In a topological space, finitely many open sets have an open
common intersection. -/
theorem isOpen_sInter_of_finite_family {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hF : F.Finite) (hO : ∀ O ∈ F, IsOpen O) : IsOpen (⋂₀ F) :=
  hF.isOpen_sInter hO

/-- Halbeisen 10.S.topology_closed_facts. The union of any family of open sets of a topological space is
open. -/
theorem isOpen_sUnion_of_open_family {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hO : ∀ O ∈ F, IsOpen O) : IsOpen (⋃₀ F) :=
  isOpen_sUnion hO

/-- Halbeisen 10.S.topology_closed_facts. The intersection of any family of closed sets of a topological
space is closed. -/
theorem isClosed_sInter_of_closed_family {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hC : ∀ C ∈ F, IsClosed C) : IsClosed (⋂₀ F) :=
  isClosed_sInter hC

/-- Halbeisen 10.S.topology_closed_facts. The union of any finite family of closed sets of a topological
space is closed. -/
theorem isClosed_sUnion_of_finite_family {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hF : F.Finite) (hC : ∀ C ∈ F, IsClosed C) : IsClosed (⋃₀ F) :=
  hF.isClosed_sUnion hC

/-- Halbeisen 10.S.topology_closed_facts. From condition (O2): for an abstract family `𝒪` of subsets of a
set `X` that contains the whole space (condition (O1), assumed here for the empty finite family) and is
closed under binary intersections (condition (O2)), the intersection of every finite subfamily of `𝒪` is in
`𝒪`. -/
theorem finite_sInter_mem_of_O1_O2 {X : Type u} (𝒪 : Set (Set X)) (hO1 : (univ : Set X) ∈ 𝒪)
    (hO2 : ∀ O₁ ∈ 𝒪, ∀ O₂ ∈ 𝒪, O₁ ∩ O₂ ∈ 𝒪) (F : Set (Set X)) (hF : F ⊆ 𝒪) (hfin : F.Finite) :
    ⋂₀ F ∈ 𝒪 := by
  refine Set.Finite.induction_on (motive := fun s _ => s ⊆ 𝒪 → ⋂₀ s ∈ 𝒪) F hfin ?_ ?_ hF
  · intro _
    simpa using hO1
  · intro a s _ hs ih hsub
    rw [sInter_insert]
    exact hO2 a (hsub (mem_insert a s)) (⋂₀ s) (ih (fun t ht => hsub (mem_insert_of_mem a ht)))

end Halbeisen
