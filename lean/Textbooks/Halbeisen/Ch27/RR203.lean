/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen, Related Result 203: clubs and stationary sets

Halbeisen, Related Result 203 introduces clubs and stationary subsets of a regular uncountable cardinal `κ`, and
records six claims about them: that the fixed points of a continuous strictly increasing map form a club, that
the set of ordinals `α` with `f[α] ⊆ α` is a club, that the intersection of two clubs is a club, that the
intersection of fewer than `κ` clubs is a club, Fodor's lemma on regressive maps, and Solovay's decomposition of
a stationary set into `κ` disjoint stationary sets.

The notions of club, continuity on `κ` and stationary set are not in the chapter glossary, so they are defined
here as local definitions. A club is a subset of `κ` that is closed and unbounded. Closure is required for
sequences of nonempty length only. The book's wording also admits sequences of length zero, whose supremum is
`0`; read literally, that would put `0` into every club. Then `{0}` would meet every club, so it would be
stationary, and it could not be split into `κ` disjoint stationary pieces, which would make the Solovay claim
false. We therefore assume that the length is nonzero. For sequences of successor length the condition is
automatic (the supremum is the last term), so this is the usual notion of closure, which asks it for sequences of
limit length. The continuity clause is taken at non-zero limit ordinals, the usual reading. The book's limit
ordinals include `0`, where the clause would read `f(0) = 0`; that is not part of the intended notion, and the
fixed-point claim holds with or without it. The intersection claim for fewer than `κ` clubs assumes that the
family of clubs is nonempty, since the empty intersection is the whole class of ordinals and is not inside `κ`.

The claims are `def`s of kind `RelatedResult`, not theorems. Bloch's use of the word stationary and the
reference to Jech's proof are literature pointers, and they are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 203 (club in `κ`, a local notion). The set `C` of ordinals is a club in `κ`
when `C ⊆ κ`, `C` is closed, and `C` is unbounded in `κ`. Closed means: for every ordinal `γ` with
`0 < γ < κ` and every strictly increasing sequence indexed by `γ` with values in `C`, the supremum of the
sequence lies in `C`. Unbounded means: every `γ < κ` lies below some member of `C`. The nonemptiness of the
index is the degenerate-case repair explained in the module docstring. -/
def IsClubIn (κ : Cardinal.{0}) (C : Set Ordinal.{0}) : Prop :=
  C ⊆ Set.Iio κ.ord ∧
    (∀ (γ : Ordinal.{0}) (α : Set.Iio γ → Ordinal.{0}), 0 < γ → γ < κ.ord → StrictMono α →
      (∀ ξ, α ξ ∈ C) → (⨆ ξ, α ξ) ∈ C) ∧
    ∀ γ < κ.ord, ∃ α ∈ C, γ < α

-- LOCAL DEF
/-- Halbeisen, Related Result 203 (continuity on `κ`, a local notion). The map `f` is continuous on `κ` when,
for every non-zero limit ordinal `lim` below `κ`, the value `f(lim)` is the supremum of the values `f(α)` for
`α < lim`. No condition is imposed at `0`. -/
def IsContinuousOnKappa (κ : Cardinal.{0}) (f : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ lim < κ.ord, Order.IsSuccLimit lim → (⨆ α : Set.Iio lim, f α) = f lim

-- LOCAL DEF
/-- Halbeisen, Related Result 203 (stationary set in `κ`, a local notion). A set `S` of ordinals is stationary
in `κ` when `S ⊆ κ` and `S` meets every club in `κ`. -/
def IsStationaryIn (κ : Cardinal.{0}) (S : Set Ordinal.{0}) : Prop :=
  S ⊆ Set.Iio κ.ord ∧ ∀ C, IsClubIn κ C → (S ∩ C).Nonempty

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ` and a continuous, strictly
increasing map `f` from `κ` to `κ`, the set of ordinals below `κ` that `f` fixes is a club in `κ`. -/
def RelatedResult.club_fixed_points_of_continuous : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ f : Ordinal.{0} → Ordinal.{0}, (∀ α < κ.ord, f α < κ.ord) →
      IsContinuousOnKappa κ f → StrictMonoOn f (Set.Iio κ.ord) →
        IsClubIn κ {α | α < κ.ord ∧ f α = α}

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ` and any map `f` from `κ` to
`κ`, the set of ordinals `α < κ` whose image under `f` lies inside `α` is a club in `κ`. -/
def RelatedResult.club_of_image_subset : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ f : Ordinal.{0} → Ordinal.{0}, (∀ α < κ.ord, f α < κ.ord) →
      IsClubIn κ {α | α < κ.ord ∧ f '' Set.Iio α ⊆ Set.Iio α}

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ`, the intersection of two clubs
in `κ` is a club in `κ`. -/
def RelatedResult.inter_two_clubs_is_club : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ C D : Set Ordinal.{0}, IsClubIn κ C → IsClubIn κ D → IsClubIn κ (C ∩ D)

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ`, the intersection of a nonempty
family of fewer than `κ` clubs in `κ` is a club in `κ`. The family is a set of sets of ordinals, so its
cardinality is taken at the universe of its members, and `κ` is lifted to match. -/
def RelatedResult.inter_small_family_of_clubs_is_club : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ F : Set (Set Ordinal.{0}), F.Nonempty → #F < Cardinal.lift.{1} κ →
      (∀ C ∈ F, IsClubIn κ C) → IsClubIn κ (⋂₀ F)

/-- Halbeisen, Related Result 203 (Fodor's lemma), the claim that for a regular uncountable `κ`, every stationary
`S ⊆ κ` and every map `f` from `S` into `κ` that is regressive off `0` (so `f(α) < α` whenever `α ≠ 0`) is
constant on some stationary subset of `S`. -/
def RelatedResult.fodor_constant_on_stationary_subset : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ S : Set Ordinal.{0}, IsStationaryIn κ S →
      ∀ f : Ordinal.{0} → Ordinal.{0}, (∀ α ∈ S, f α < κ.ord) → (∀ α ∈ S, α ≠ 0 → f α < α) →
        ∃ S' : Set Ordinal.{0}, S' ⊆ S ∧ IsStationaryIn κ S' ∧ ∃ β : Ordinal.{0}, ∀ α ∈ S', f α = β

/-- Halbeisen, Related Result 203 (Solovay's theorem), the claim that for a regular uncountable `κ`, every
stationary subset of `κ` can be cut into pairwise disjoint pieces, indexed by the ordinals below `κ` (a set of
cardinality `κ`), each of which is again stationary in `κ`. -/
def RelatedResult.solovay_decomposition_into_stationary_sets : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ S : Set Ordinal.{0}, IsStationaryIn κ S →
      ∃ A : Set.Iio κ.ord → Set Ordinal.{0},
        (∀ i, A i ⊆ S ∧ IsStationaryIn κ (A i)) ∧
        (∀ i j, i ≠ j → Disjoint (A i) (A j)) ∧ (⋃ i, A i) = S

end Halbeisen
