/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen, Related Result 136: Generalized quotient forcing

This file records the notions and the claim of the Related Result: complete embeddings between forcing notions,
reductions of conditions, and complete subforcings, together with the book's example that the Cohen posets
`C_κ` form a complete subforcing of `C_κ'` when `κ < κ'`. The Cohen poset `C_κ` is the glossary's
`CohenOrdPoset κ`. The book writes `C_κ ⊆ C_κ'`, so the local set `cohenSubset κ κ'` is the conditions of
`C_κ'` whose domain lies below `κ` in the ordinal coordinate, carrying the order it inherits; its forcing
notion is the local `cohenSubsetForcing κ κ'`. The remaining claims of the Related Result concern generic
extensions, quotient forcing names and two-step iterations, or iterations of forcing notions, none of which the
glossary formalizes, so they are not stated here. Nothing here is proved in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). Given a map `i` from `Q` to `P` and a condition `p` of `P`,
the condition `q` of `Q` is a reduction of `p` to `Q` when every extension `q'` of `q` in `Q` has an image
under `i` that is compatible with `p` in `P`. -/
def IsReduction {Q : Type v} {P : Type u} [Preorder Q] [Preorder P] (i : Q → P) (p : P) (q : Q) : Prop :=
  ∀ q' : Q, q ≤ q' → Compatible (· ≤ ·) (i q') p

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). The map `i` from the forcing notion `Q` to the forcing
notion `P` is a complete embedding when it sends the smallest condition of `Q` to that of `P`, preserves the
order, preserves incompatibility in both directions, and gives every condition of `P` a reduction to `Q`. -/
def IsCompleteEmbedding {Q : Type v} {P : Type u} [Preorder Q] [Preorder P]
    (hQ : ForcingNotion Q) (hP : ForcingNotion P) (i : Q → P) : Prop :=
  i hQ.zero = hP.zero ∧
  (∀ q q' : Q, q ≤ q' → i q ≤ i q') ∧
  (∀ q q' : Q, Incompatible (· ≤ ·) q q' ↔ Incompatible (· ≤ ·) (i q) (i q')) ∧
  ∀ p : P, ∃ q : Q, IsReduction i p q

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). A subset `Q` of the forcing notion `P`, carrying its
induced order and the forcing notion `hQ` (with its own smallest condition), is a complete subforcing when the
inclusion map is a complete embedding. -/
def IsCompleteSubforcing {P : Type u} [Preorder P] (hP : ForcingNotion P) (Q : Set P)
    (hQ : ForcingNotion Q) : Prop :=
  IsCompleteEmbedding hQ hP Subtype.val

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). For ordinals `κ` and `κ'`, the book's inclusion
`C_κ ⊆ C_κ'` is rendered as the set of conditions of `C_κ'` whose domain lies in `ω × κ`, i.e. the finite
partial functions with values in `2` whose ordinal coordinates are below `κ`. It carries the order of
`C_κ'`, which is the order of `Fn(ω × κ, 2)` on these conditions. -/
def cohenSubset (κ κ' : Ordinal.{u}) : Set (CohenOrdPoset κ') :=
  {p | ∀ x : ℕ × κ'.ToType, (p : FnPoset (ℕ × κ'.ToType) (Fin 2)).1 x ≠ none →
    (Ordinal.ToType.toOrd x.2).1 < κ}

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). The forcing notion on `cohenSubset κ κ'`: its smallest
condition is the empty finite partial function, which lies in the subset, and every condition of the subset
extends it. -/
def cohenSubsetForcing (κ κ' : Ordinal.{u}) : ForcingNotion (cohenSubset κ κ') where
  zero := ⟨default, by rw [cohenSubset, Set.mem_ofPred_eq]; intro x hx; exact absurd rfl hx⟩
  zero_le _p := fun _ hi => absurd rfl hi

/-- Halbeisen, Related Result 136. For ordinals `κ < κ'`, the forcing notion `C_κ` is a complete subforcing
of `C_κ'`, the inclusion `C_κ ⊆ C_κ'` being rendered by `cohenSubset κ κ'`. The book gives this as a natural
example of a complete subforcing; it is stated here as a claim and not proved. -/
def RelatedResult.cohen_subset_complete_subforcing : Prop :=
  ∀ κ κ' : Ordinal.{u}, κ < κ' →
    IsCompleteSubforcing (cohenOrdForcing κ') (cohenSubset κ κ') (cohenSubsetForcing κ κ')

end Halbeisen
