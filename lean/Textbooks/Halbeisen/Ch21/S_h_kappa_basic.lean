/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 21.S.h_kappa_basic: the sets H_κ and their basic description

The item records four facts about the classes `H_κ` of Chapter 21, for an infinite regular cardinal `κ`:
that `H_κ` is transitive; that a set lies in `H_κ` exactly when the cardinality of its transitive closure
is below `κ`, so that `H_κ` contains every set that is hereditarily of cardinality below `κ`; and that the
instances `H_ω` and `H_ω₁` are the hereditarily finite and the hereditarily countable sets. The regularity
of `κ` is the standing hypothesis of the book's definition of `H_κ`, so each statement about an arbitrary
`κ` carries it explicitly, as the glossary's dropped-condition list requires. The instances at `ω` and `ω₁`
use the regularity of those cardinals, which Mathlib provides, so they carry no hypothesis. The notions
"hereditarily finite" and "hereditarily countable" are not in the glossary; they are rendered below by the
cardinality of the transitive closure, which is the form the item uses for hereditary cardinality.

The class `H_κ` also has a second definition, Chapter 16's glossary `hereditarilyLT κ` (the sets whose
transitive closure has cardinality below `κ`). The last theorem of the file, `mem_hKappa_iff_mem_hereditarilyLT`,
shows that the two agree for every infinite regular cardinal `κ`.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 21.S.h_kappa_basic (local notion). A set is hereditarily finite when its transitive closure
has finite cardinality. new. -/
def IsHereditarilyFinite (x : ZFSet.{u}) : Prop :=
  ZFSet.card (transitiveClosure x) < Cardinal.aleph0

/-- Halbeisen 21.S.h_kappa_basic (local notion). A set is hereditarily countable when its transitive closure
has cardinality at most that of the natural numbers, that is, is finite or countably infinite. new. -/
def IsHereditarilyCountable (x : ZFSet.{u}) : Prop :=
  ZFSet.card (transitiveClosure x) ≤ Cardinal.aleph0

/-- Helper: every ordinal below the rank of `y` is the rank of some member of the transitive closure of `y`.
Induction on `y`: an ordinal below `rank y` is below the rank of some member `w` of `y`, and then it is either
the rank of `w` or below the rank of `w`, in which case an induction hypothesis for `w` supplies a witness in
`TC(w)`, which lies in `TC(y)`. -/
private theorem exists_rank_eq_of_lt (y : ZFSet.{u}) :
    ∀ α < ZFSet.rank y, ∃ z ∈ transitiveClosure y, ZFSet.rank z = α := by
  refine ZFSet.inductionOn y ?_
  intro y ih α hα
  have hex : ∃ w ∈ y, α ≤ ZFSet.rank w := by
    by_contra hc
    have hc' : ∀ w ∈ y, ZFSet.rank w < α := fun w hw => lt_of_not_ge fun h => hc ⟨w, hw, h⟩
    exact absurd (ZFSet.rank_le_iff.2 hc') (not_le.2 hα)
  obtain ⟨w, hw, hαw⟩ := hex
  rcases hαw.eq_or_lt with h | h
  · exact ⟨w, subset_transitiveClosure y hw, h.symm⟩
  · obtain ⟨z, hz, hzr⟩ := ih w hw α h
    have hwTC : w ∈ transitiveClosure y := subset_transitiveClosure y hw
    have hsub : w ⊆ transitiveClosure y := fun v hv => (isTransitive_transitiveClosure y).mem_trans hv hwTC
    exact ⟨z, transitiveClosure_subset hsub (isTransitive_transitiveClosure y) hz, hzr⟩

/-- Helper: if the transitive closure of `x` has cardinality below `κ`, then the rank of `x` is below `κ`
as an ordinal. The ranks below `rank x` are realised by members of `TC(x)`, so they inject into `TC(x)`,
and their number is therefore at most `|TC(x)|`. -/
private theorem rank_lt_ord_of_card_lt (κ : Cardinal.{u}) (x : ZFSet.{u})
    (h : ZFSet.card (transitiveClosure x) < κ) : ZFSet.rank x < κ.ord := by
  rw [Cardinal.lt_ord]
  refine lt_of_le_of_lt ?_ h
  have key : ∀ α : Set.Iio (ZFSet.rank x), ∃ z ∈ transitiveClosure x, ZFSet.rank z = α.1 :=
    fun α => exists_rank_eq_of_lt x α.1 α.2
  choose g hgmem hgrank using key
  let f : Set.Iio (ZFSet.rank x) → ↥(transitiveClosure x) := fun α => ⟨g α, hgmem α⟩
  have hf : Function.Injective f := by
    intro a b hab
    have hgg : g a = g b := congrArg Subtype.val hab
    apply Subtype.ext
    calc (a.1 : Ordinal.{u}) = ZFSet.rank (g a) := (hgrank a).symm
      _ = ZFSet.rank (g b) := by rw [hgg]
      _ = b.1 := hgrank b
  have hcard := Cardinal.mk_le_of_injective hf
  rw [Ordinal.cardinalMk_Iio, ZFSet.cardinalMk_coe_sort] at hcard
  exact Cardinal.lift_le.1 hcard

/-- Halbeisen 21.S.h_kappa_basic (transitivity). For an infinite regular cardinal `κ`, every member of a
member of `H_κ` is again a member of `H_κ`. new. -/
theorem hKappa_members_mem_hKappa (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u})
    (hx : x ∈ hKappa κ) : ∀ y ∈ x, y ∈ hKappa κ := by
  -- The regularity of `κ` is the standing hypothesis of the definition and is not used by this step.
  have _hreg := hκ
  exact fun _ hy => hKappa_transitive κ hx _ hy

/-- Halbeisen 21.S.h_kappa_basic (membership). For an infinite regular cardinal `κ`, a set `x` lies in
`H_κ` exactly when the cardinality of its transitive closure is below `κ`. new. -/
theorem mem_hKappa_iff_card_transitiveClosure_lt (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u}) :
    x ∈ hKappa κ ↔ ZFSet.card (transitiveClosure x) < κ := by
  -- The regularity of `κ` is not needed: the rank bound uses only that `|TC(x)| < κ`.
  have _hreg := hκ
  rw [mem_hKappa_iff, vLevel_toZFSet, ZFSet.mem_vonNeumann]
  exact ⟨fun h => h.2, fun h => ⟨rank_lt_ord_of_card_lt κ x h, h⟩⟩

/-- Halbeisen 21.S.h_kappa_basic (the book's gloss that `H_κ` contains all sets hereditarily of
cardinality below `κ`). For an infinite regular cardinal `κ`, every set whose transitive closure has
cardinality below `κ` lies in `H_κ`. new. -/
theorem hKappa_contains_of_card_transitiveClosure_lt (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u})
    (hx : ZFSet.card (transitiveClosure x) < κ) : x ∈ hKappa κ :=
  (mem_hKappa_iff_card_transitiveClosure_lt κ hκ x).2 hx

/-- Halbeisen 21.S.h_kappa_basic (the instance `H_ω`). The sets in `H_ω` are exactly the hereditarily
finite sets. The cardinal `ω` is regular, so no hypothesis is needed. new. -/
theorem mem_hKappa_aleph0_iff_isHereditarilyFinite (x : ZFSet.{u}) :
    x ∈ hKappa Cardinal.aleph0.{u} ↔ IsHereditarilyFinite x :=
  mem_hKappa_iff_card_transitiveClosure_lt _ Cardinal.isRegular_aleph0 x

/-- Halbeisen 21.S.h_kappa_basic (the instance `H_ω₁`). The sets in `H_{ω₁}` are exactly the hereditarily
countable sets. The cardinal `ω₁` is regular, so no hypothesis is needed. new. -/
theorem mem_hKappa_aleph_one_iff_isHereditarilyCountable (x : ZFSet.{u}) :
    x ∈ hKappa (Cardinal.aleph 1) ↔ IsHereditarilyCountable x := by
  rw [mem_hKappa_iff_card_transitiveClosure_lt _ Cardinal.isRegular_aleph_one x]
  exact Cardinal.lt_aleph_one_iff

/-- Halbeisen 21.S.h_kappa_basic (bridge between the two definitions of `H_κ`). For an infinite regular
cardinal `κ`, Chapter 21's `hKappa κ` and Chapter 16's `hereditarilyLT κ` have the same members: both are
the sets whose transitive closure has cardinality below `κ`. -/
theorem mem_hKappa_iff_mem_hereditarilyLT (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u}) :
    x ∈ hKappa κ ↔ x ∈ hereditarilyLT κ :=
  (mem_hKappa_iff_card_transitiveClosure_lt κ hκ x).trans mem_hereditarilyLT.symm

end Halbeisen
