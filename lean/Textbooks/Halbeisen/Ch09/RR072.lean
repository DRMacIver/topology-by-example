/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 72: generalised cardinal characteristics

This file translates the definite mathematical claims of Related Result 72 of Chapter 9. The item
generalises the eventual domination order and the bounding number to a regular cardinal `κ` acting on
functions `κ → κ`, where `f ≤* g` means that fewer than `κ` indices `ξ` satisfy `g ξ < f ξ`. The glossary
has only the case `κ = ω`, so the generalised order, unboundedness, domination and the two characteristics
are local definitions here. The index set of a cardinal `κ` is realised as `Ordinal.ToType κ.ord`, which
has exactly `κ` elements.

The item also cites ZFC results about the generalised splitting, reaping and almost disjointness numbers,
which it names without defining. They are local definitions here, following the usual generalisation of
the chapter's definitions: `[κ]^κ` replaces `[ω]^ω`, "of size `κ`" replaces "infinite", "of size less than
`κ`" replaces "finite", and a mad family on `κ` has at least `κ` members (the analogue of an infinite mad
family on `ω`).

The stated claims are: the chain `𝔟(κ) ≤ 𝔡(κ) ≤ 2^κ`, which the item gives as an example of the obvious
restrictions on the generalised characteristics; the Raghavan and Shelah inequalities `𝔰(κ) ≤ 𝔟(κ)` for
uncountable `κ` and `𝔡(κ) ≤ 𝔯(κ)` for `κ ≥ ℶ_ω`; and the implications, for uncountable `κ`, from
`𝔡(κ) = κ⁺` (Blass, Hyttinen and Zhang) and from `𝔟(κ) = κ⁺` (Raghavan and Shelah) to `𝔞(κ) = κ⁺`;
and the Fischer and Soukup addendum that for a successor cardinal `κ = λ⁺` the hypothesis `𝔟(κ) = κ⁺`
also gives `𝔞_e(κ) = 𝔞_p(κ) = κ⁺`. The numbers
`𝔞_e` and `𝔞_p` are those of Related Result 70 (least sizes of maximal eventually different families of
functions and of permutations), generalised to `κ` in the same way: two functions are eventually different
when they agree on fewer than `κ` indices. All are cited from the literature and stated, not proved.

The remaining claims are not formalised. The Cummings and Shelah global consistency results and the
Shelah and Spasojević forcing results are consistency statements, and the consistency of `𝔟 < 𝔰` and the
failure of `𝔡(ω) ≤ 𝔯(ω)` are independence results. The bound `𝔱(κ) ≤ 𝔟(κ)` concerns a
generalised tower number whose literal generalisation is degenerate (a decreasing `ω`-sequence of sets of
size `κ` can have no pseudo-intersection of size `κ` when `κ` is uncountable), so its intended definition
cannot be read off from the item. The open questions and literature pointers are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The index set of a cardinal `κ`, realised as the
ordinal `κ.ord` viewed as a type, so that it has exactly `κ` elements. -/
abbrev GenIndex (κ : Cardinal.{0}) : Type := Ordinal.ToType κ.ord

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised eventual domination order: `f ≤* g`
holds when fewer than `κ` indices `ξ` satisfy `g ξ < f ξ`. -/
def GenEventuallyLE (κ : Cardinal.{0}) (f g : GenIndex κ → GenIndex κ) : Prop :=
  #{ξ : GenIndex κ | g ξ < f ξ} < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A family of functions `κ → κ` is unbounded when no
single function is generalised-eventually above every member of it. -/
def GenIsUnbounded (κ : Cardinal.{0}) (B : Set (GenIndex κ → GenIndex κ)) : Prop :=
  ∀ f : GenIndex κ → GenIndex κ, ∃ g ∈ B, ¬ GenEventuallyLE κ g f

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A family of functions `κ → κ` is dominating when
every function is generalised-eventually below some member of it. -/
def GenIsDominating (κ : Cardinal.{0}) (D : Set (GenIndex κ → GenIndex κ)) : Prop :=
  ∀ f : GenIndex κ → GenIndex κ, ∃ g ∈ D, GenEventuallyLE κ f g

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised bounding number `𝔟(κ)`: the least
cardinality of an unbounded family of functions `κ → κ`. -/
noncomputable def genBoundingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ B : Set (GenIndex κ → GenIndex κ), GenIsUnbounded κ B ∧ #B = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised dominating number `𝔡(κ)`: the least
cardinality of a dominating family of functions `κ → κ`. The item does not define it separately; it is
the natural dual of the bounding number, read off from the phrase "generalised dominating number". -/
noncomputable def genDominatingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ D : Set (GenIndex κ → GenIndex κ), GenIsDominating κ D ∧ #D = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The family `[κ]^κ` of subsets of `κ` of size `κ`. -/
def genLargeSubsets (κ : Cardinal.{0}) : Set (Set (GenIndex κ)) :=
  {x | #x = κ}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The set `x` splits `y` (relative to `κ`) when both
`y ∩ x` and `y \ x` have size at least `κ`. -/
def GenSplits (κ : Cardinal.{0}) (x y : Set (GenIndex κ)) : Prop :=
  κ ≤ #(y ∩ x : Set (GenIndex κ)) ∧ κ ≤ #(y \ x : Set (GenIndex κ))

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A splitting family on `κ`: a subfamily of `[κ]^κ`
containing, for each member of `[κ]^κ`, a set that splits it. -/
def GenIsSplittingFamily (κ : Cardinal.{0}) (S : Set (Set (GenIndex κ))) : Prop :=
  S ⊆ genLargeSubsets κ ∧ ∀ y ∈ genLargeSubsets κ, ∃ x ∈ S, GenSplits κ x y

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised splitting number `𝔰(κ)`. -/
noncomputable def genSplittingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ S : Set (Set (GenIndex κ)), GenIsSplittingFamily κ S ∧ #S = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A reaping family on `κ`: a subfamily of `[κ]^κ`
whose members are not all split by one member of `[κ]^κ`. -/
def GenIsReapingFamily (κ : Cardinal.{0}) (R : Set (Set (GenIndex κ))) : Prop :=
  R ⊆ genLargeSubsets κ ∧ ¬ ∃ x ∈ genLargeSubsets κ, ∀ y ∈ R, GenSplits κ x y

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised reaping number `𝔯(κ)`. -/
noncomputable def genReapingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ R : Set (Set (GenIndex κ)), GenIsReapingFamily κ R ∧ #R = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). An almost disjoint family on `κ`: a subfamily of
`[κ]^κ` any two distinct members of which meet in fewer than `κ` points. -/
def GenIsAlmostDisjointFamily (κ : Cardinal.{0}) (A : Set (Set (GenIndex κ))) : Prop :=
  A ⊆ genLargeSubsets κ ∧ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → #(x ∩ y : Set (GenIndex κ)) < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A mad family on `κ`: an almost disjoint family on `κ`
with at least `κ` members that no almost disjoint family on `κ` properly extends. -/
def GenIsMADFamily (κ : Cardinal.{0}) (A : Set (Set (GenIndex κ))) : Prop :=
  κ ≤ #A ∧ GenIsAlmostDisjointFamily κ A ∧
    ∀ A' : Set (Set (GenIndex κ)), GenIsAlmostDisjointFamily κ A' → A ⊆ A' → A' = A

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised almost disjointness number `𝔞(κ)`. -/
noncomputable def genAlmostDisjointNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ A : Set (Set (GenIndex κ)), GenIsMADFamily κ A ∧ #A = c}

/-- Halbeisen, Related Result 72. For every regular cardinal `κ`, the generalised bounding number is at
most the generalised dominating number, and the generalised dominating number is at most `2 ^ κ`. The
book gives these inequalities as obvious restrictions on the global behaviour of the characteristics.
Stated, not proved. -/
def RelatedResult.generalised_bounding_le_dominating_le_two_pow : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular →
    genBoundingNumber κ ≤ genDominatingNumber κ ∧ genDominatingNumber κ ≤ (2 : Cardinal.{0}) ^ κ

/-- Halbeisen, Related Result 72 (Raghavan and Shelah). For every uncountable regular cardinal `κ`, the
generalised splitting number is at most the generalised bounding number. Stated, not proved. -/
def RelatedResult.generalised_splitting_le_bounding : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.aleph0 < κ → genSplittingNumber κ ≤ genBoundingNumber κ

/-- Halbeisen, Related Result 72 (Raghavan and Shelah). For every regular cardinal `κ ≥ ℶ_ω`, the
generalised dominating number is at most the generalised reaping number. Stated, not proved. -/
def RelatedResult.generalised_dominating_le_reaping_of_beth_omega_le : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.beth Ordinal.omega0 ≤ κ →
    genDominatingNumber κ ≤ genReapingNumber κ

/-- Halbeisen, Related Result 72 (Blass, Hyttinen and Zhang). For every uncountable regular cardinal `κ`,
if the generalised dominating number is `κ⁺` then so is the generalised almost disjointness number.
Stated, not proved. -/
def RelatedResult.generalised_almostDisjoint_eq_succ_of_dominating_eq_succ : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.aleph0 < κ →
    genDominatingNumber κ = Order.succ κ → genAlmostDisjointNumber κ = Order.succ κ

/-- Halbeisen, Related Result 72 (Raghavan and Shelah). For every uncountable regular cardinal `κ`, if the
generalised bounding number is `κ⁺` then so is the generalised almost disjointness number. Stated, not
proved. -/
def RelatedResult.generalised_almostDisjoint_eq_succ_of_bounding_eq_succ : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.aleph0 < κ →
    genBoundingNumber κ = Order.succ κ → genAlmostDisjointNumber κ = Order.succ κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). An eventually different family of functions `κ → κ`:
any two distinct members agree on fewer than `κ` indices. This generalises the notion of Related Result 70
from `ω` to `κ`. -/
def GenIsEventuallyDifferent (κ : Cardinal.{0}) (F : Set (GenIndex κ → GenIndex κ)) : Prop :=
  ∀ f ∈ F, ∀ g ∈ F, f ≠ g → #{ξ : GenIndex κ | f ξ = g ξ} < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). An eventually different family of permutations of
`κ`: any two distinct members agree on fewer than `κ` indices. -/
def GenIsEventuallyDifferentPerm (κ : Cardinal.{0}) (F : Set (Equiv.Perm (GenIndex κ))) : Prop :=
  ∀ σ ∈ F, ∀ τ ∈ F, σ ≠ τ → #{ξ : GenIndex κ | σ ξ = τ ξ} < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised number `𝔞_e(κ)`: the least
cardinality of a maximal eventually different family of functions `κ → κ`. -/
noncomputable def genEventuallyDifferentNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ F : Set (GenIndex κ → GenIndex κ), (GenIsEventuallyDifferent κ F ∧
    ∀ G : Set (GenIndex κ → GenIndex κ), GenIsEventuallyDifferent κ G → F ⊆ G → G = F) ∧ #F = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised number `𝔞_p(κ)`: the least
cardinality of a maximal eventually different family of permutations of `κ`. -/
noncomputable def genEventuallyDifferentPermNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ F : Set (Equiv.Perm (GenIndex κ)), (GenIsEventuallyDifferentPerm κ F ∧
    ∀ G : Set (Equiv.Perm (GenIndex κ)), GenIsEventuallyDifferentPerm κ G → F ⊆ G → G = F) ∧ #F = c}

/-- Halbeisen, Related Result 72 (Fischer and Soukup). For an uncountable successor cardinal `κ = λ⁺`, if
the generalised bounding number is `κ⁺`, then so are the generalised numbers `𝔞_e(κ)` and `𝔞_p(κ)`.
Stated, not proved. -/
def RelatedResult.generalised_eventuallyDifferent_eq_succ_of_bounding_eq_succ : Prop :=
  ∀ κ l : Cardinal.{0}, Cardinal.aleph0 < κ → κ = Order.succ l →
    genBoundingNumber κ = Order.succ κ →
      genEventuallyDifferentNumber κ = Order.succ κ ∧
        genEventuallyDifferentPermNumber κ = Order.succ κ

end Halbeisen
