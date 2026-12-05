/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.0: generic filters for countably many open dense sets

The item says that for a countable family of open dense subsets of a forcing poset there is a generic
filter meeting every member of the family, and that the filter can be chosen to contain any prescribed
condition. The Lean `IsGenericFilter D G` is the glossary notion of a poset filter meeting each member
of `D`; the book's standing hypothesis that the members of `D` are open and dense is stated explicitly
as `∀ d ∈ D, IsUpperSet d ∧ IsCofinal d`, as the glossary's dropped-conditions record requires. Countable
means finite or countably infinite, as in the book. The first claim needs the poset to be nonempty: for
the empty poset the only candidate family is `{∅}`, which no filter can meet, so the nonemptiness of `P`
is added as the obvious degenerate-case hypothesis (the second claim supplies its own element and needs no
such hypothesis). The proof follows the book's idea: it builds an increasing sequence of conditions by density, one for each
member of the family, and takes the filter they generate. This is Mathlib's Rasiowa–Sikorski construction
`Order.idealOfCofinals`, which is that sequence together with the ideal it generates.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Shared construction for both claims of item 14.0: for a countable family `D` of open dense subsets
of `P` and any condition `p`, the ideal `Order.idealOfCofinals p` is a `D`-generic filter containing `p`. -/
private theorem generic_filter_containing_aux {P : Type u} [Preorder P] (D : Set (Set P))
    (hD : D.Countable) (hdense : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) (p : P) :
    ∃ G : Set P, IsGenericFilter D G ∧ p ∈ G := by
  have : Encodable D := hD.toEncodable
  let 𝒟 : D → Order.Cofinal P := fun d => ⟨d.1, (hdense d.1 d.2).2⟩
  refine ⟨(Order.idealOfCofinals p 𝒟 : Set P), ?_, Order.mem_idealOfCofinals p 𝒟⟩
  refine ⟨(isPosetFilter_iff_isIdeal _).mpr (Order.idealOfCofinals p 𝒟).isIdeal, fun d hd => ?_⟩
  obtain ⟨x, hxd, hxG⟩ := Order.cofinal_meets_idealOfCofinals p 𝒟 ⟨d, hd⟩
  exact ⟨x, hxG, hxd⟩

/-- Halbeisen 14.0. For a nonempty forcing poset `P` and a countable family `D` of open dense subsets of
`P`, some poset filter on `P` meets every member of `D`. The nonemptiness of `P` is a degenerate-case
hypothesis (see the module docstring). -/
theorem exists_generic_filter {P : Type u} [Preorder P] [Nonempty P] (D : Set (Set P))
    (hD : D.Countable) (hdense : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) :
    ∃ G : Set P, IsGenericFilter D G :=
  let ⟨G, hG, _⟩ := generic_filter_containing_aux D hD hdense (Classical.arbitrary P)
  ⟨G, hG⟩

/-- Halbeisen 14.0. For a forcing poset `P`, a countable family `D` of open dense subsets of `P`, and any
condition `p` in `P`, some `D`-generic filter on `P` contains `p`. -/
theorem exists_generic_filter_containing {P : Type u} [Preorder P] (D : Set (Set P))
    (hD : D.Countable) (hdense : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) (p : P) :
    ∃ G : Set P, IsGenericFilter D G ∧ p ∈ G :=
  generic_filter_containing_aux D hD hdense p

end Halbeisen
