/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.7: transfinite recursion theorem

The item says that for every class function `F` on sets there is a class function `G`, unique on the
class `Ω` of ordinals, such that `G α = F (G|α)` for every ordinal `α`, where `G|α` is the set of pairs
`⟨β, G β⟩` with `β ∈ α`. Here a class function is a total map `ZFSet.{u} → ZFSet.{u}` (the convention of
this chapter), `G|α` is the glossary's `ZFSet.graph α G`, and `Ω` is the glossary's `omegaClass`. The
uniqueness clause is stated as agreement on `Ω`: any second function with the same recursion property
agrees with `G` at every ordinal. The statement is made on `ZFSet`, since it is about the members of
ordinals and about sets of pairs.

Not formalized here: the closing "more formal" clause of the item, that the class function `F` and the
class function `G` are given by formulas of the language of set theory (a DEFERRED_META claim about the
formal language, not a statement about sets).

The proof takes the class function `G` to be the glossary's recursion operator `transfiniteRec F`, whose
value at each set satisfies the recursion equation. Uniqueness on the ordinals is proved by `∈`-induction:
if two class functions satisfy the recursion equation, they agree on every member of an ordinal, hence
their graphs over that ordinal coincide, and the recursion equation gives agreement at the ordinal itself.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Uniqueness on the ordinals: two class functions with the recursion property agree at every
ordinal, by `∈`-induction on the set. -/
private theorem transfiniteRec_unique_at_ordinal (F : ZFSet.{u} → ZFSet.{u})
    (G' : ZFSet.{u} → ZFSet.{u}) (hG' : ∀ α ∈ omegaClass.{u}, G' α = F (ZFSet.graph α G')) :
    ∀ x : ZFSet.{u}, x.IsOrdinal → G' x = transfiniteRec F x := by
  intro x
  refine ZFSet.mem_wf.induction (C := fun x : ZFSet.{u} => x.IsOrdinal → G' x = transfiniteRec F x) x ?_
  intro x ih hx
  have hmem : ∀ a ∈ x, G' a = transfiniteRec F a := fun a ha => ih a ha (hx.mem ha)
  have hgraph : ZFSet.graph x G' = ZFSet.graph x (transfiniteRec F) := by
    ext p
    rw [ZFSet.mem_graph, ZFSet.mem_graph]
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, by rw [hmem a ha]⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, by rw [hmem a ha]⟩
  rw [hG' x hx, hgraph, transfiniteRec_eq]

/-- Halbeisen 3.7. Transfinite Recursion: for every class function `F` on pure sets there is a class
function `G` such that `G α = F (G|α)` for every ordinal `α`, and every class function with this property
agrees with `G` on the ordinals. -/
theorem transfinite_recursion (F : ZFSet.{u} → ZFSet.{u}) :
    ∃ G : ZFSet.{u} → ZFSet.{u},
      (∀ α ∈ omegaClass.{u}, G α = F (ZFSet.graph α G)) ∧
        ∀ G' : ZFSet.{u} → ZFSet.{u}, (∀ α ∈ omegaClass.{u}, G' α = F (ZFSet.graph α G')) →
          ∀ α ∈ omegaClass.{u}, G' α = G α := by
  refine ⟨transfiniteRec F, fun α _ => transfiniteRec_eq F α, fun G' hG' α hα => ?_⟩
  exact transfiniteRec_unique_at_ordinal F G' hG' α hα

end Halbeisen
