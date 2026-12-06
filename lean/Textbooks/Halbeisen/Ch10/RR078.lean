/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch10.RR077

/-!
# Halbeisen, Related Result 78: tree π-bases and the shattering number

This file states the claim of Related Result 78: the shattering number is the least height of a tree
π-base of the space `βω ∖ ω`. The space is the type `NonPrincipalUltrafilter` and the basic open sets
`A^*` are the sets `starSet A`, both taken from Related Result 77; the family of all of them is
`starFamily`. Only this family is used, not the topology. A π-base is a subfamily of the basic sets, with
nonempty members, such that every nonempty basic set contains a member of it; the nonemptiness of the
members is the standard reading of the book's definition, without which `{∅}` would be a π-base of height
one. For a family `P` of basic sets, the members
of `P` containing a given member `S` are required to be well-ordered by reverse inclusion (a chain under
inclusion in which every nonempty subfamily has a largest member); this is the tree condition. The height
of `S` is the order type of those members under reverse inclusion, and the height of `P` is the supremum
of the heights of its members. The order type is given as the least ordinal isomorphic to the family under
reverse inclusion. The shattering number is a cardinal, so it is compared with the heights through its
initial ordinal `Cardinal.ord`. The claim is the one the book states for the Base Matrix Lemma of Balcar,
Pelant and Simon, and it is not proved here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 78 (local construction). A family of subsets of `βω ∖ ω` is a π-base when
it consists of nonempty basic open sets and every nonempty basic open set contains one of its members. -/
def IsPiBase (P : Set (Set NonPrincipalUltrafilter)) : Prop :=
  P ⊆ starFamily ∧ (∀ B ∈ P, B.Nonempty) ∧ ∀ S ∈ starFamily, S.Nonempty → ∃ B ∈ P, B ⊆ S

-- LOCAL DEF
/-- Halbeisen, Related Result 78 (local construction). A family of sets is well-ordered by reverse
inclusion when it is a chain under inclusion and every nonempty subfamily has a largest member, which is
its least member under reverse inclusion. -/
def IsWellOrderedByRevIncl (T : Set (Set NonPrincipalUltrafilter)) : Prop :=
  IsChain (· ⊆ ·) T ∧ ∀ R ⊆ T, R.Nonempty → ∃ M ∈ R, ∀ C ∈ R, C ⊆ M

-- LOCAL DEF
/-- Halbeisen, Related Result 78 (local construction). A tree π-base is a π-base `P` such that, for each
member `S` of `P`, the members of `P` containing `S` are well-ordered by reverse inclusion. -/
def IsTreePiBase (P : Set (Set NonPrincipalUltrafilter)) : Prop :=
  IsPiBase P ∧ ∀ S ∈ P, IsWellOrderedByRevIncl {B | B ∈ P ∧ S ⊆ B}

-- LOCAL DEF
/-- Halbeisen, Related Result 78 (local construction). The order type of a family under reverse
inclusion: the least ordinal `o` such that the family, ordered by reverse inclusion, is isomorphic to
the ordinal `o` (its elements listed by an order isomorphism). For a family well-ordered by reverse
inclusion this is its order type. -/
noncomputable def revInclOrderType (T : Set (Set NonPrincipalUltrafilter)) : Ordinal.{0} :=
  sInf {o : Ordinal.{0} | ∃ f : T → o.ToType, Function.Bijective f ∧
    ∀ B C : T, C.1 ⊆ B.1 ↔ f B ≤ f C}

-- LOCAL DEF
/-- Halbeisen, Related Result 78 (local construction). The height `h(S)` of a member `S` of a family `P`:
the order type of the members of `P` that contain `S`, under reverse inclusion. -/
noncomputable def elementHeight (P : Set (Set NonPrincipalUltrafilter)) (S : Set NonPrincipalUltrafilter) :
    Ordinal.{0} :=
  revInclOrderType {B | B ∈ P ∧ S ⊆ B}

-- LOCAL DEF
/-- Halbeisen, Related Result 78 (local construction). The height `h(P)` of a family `P`: the supremum of
the heights of its members. -/
noncomputable def treeHeight (P : Set (Set NonPrincipalUltrafilter)) : Ordinal.{0} :=
  ⨆ S : P, elementHeight P S.1

/-- Halbeisen, Related Result 78. The shattering number `𝔥`, read as its initial ordinal, is the least
height of a tree π-base of `βω ∖ ω`. The book's minimum is written as the least element of the set of
heights of tree π-bases, taken with `sInf`. -/
def RelatedResult.min_tree_height_eq_shattering_number : Prop :=
  Cardinal.ord shatteringNumber =
    sInf {o : Ordinal.{0} | ∃ P : Set (Set NonPrincipalUltrafilter), IsTreePiBase P ∧ treeHeight P = o}

end Halbeisen
