/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Evaluation
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public meta import Lean.Meta.Tactic.Simp.RegisterCommand

/-!
# Testing Boolean values on generics

A point turns Boolean connectives into propositional ones. Over a countable
transitive model the points separate values, so inequalities, disjointness and
positivity can all be proved directly in terms of generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

/-- Rules interpreting Boolean values at generic filters. Used by `forcing_ext`. -/
register_simp_attr forcing_simps

universe u

namespace TopologyByExample.Forcing

open ForcingPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {G : Set ZFSet.{u}} {p : ZFSet.{u}}

theorem ForcingPoset.atCondition_le_iff (hp : p ∈ P.P) (a : P.completion) :
    P.atCondition hp ≤ a ↔ p ∈ P.openCode a.val :=
  RO.principal_le_iff.trans (mem_openCode hp).symm

theorem ForcingPoset.inf_atCondition_ne_bot_iff {q : ZFSet.{u}} (hp : p ∈ P.P)
    (hq : q ∈ P.P) : P.atCondition hp ⊓ P.atCondition hq ≠ ⊥ ↔ P.Compat p q := by
  have h : P.atCondition hp ⊓ P.atCondition hq = ⊥ ↔
      RO.principal (P.cond p hp) ⊓ RO.principal (P.cond q hq) = ⊥ :=
    Subtype.ext_iff
  rw [ne_eq, h, ← ne_eq, RO.inf_principal_ne_bot]
  exact ⟨fun ⟨r, hrp, hrq⟩ ↦ ⟨_, (OrderDual.ofDual r).property, hrp, hrq⟩,
    fun ⟨r, hr, hrp, hrq⟩ ↦ ⟨P.cond r hr, hrp, hrq⟩⟩

namespace IsGeneric

variable (hg : IsGeneric P G)

theorem point_top : hg.point ⊤ :=
  (map_top hg.point).symm ▸ (show (⊤ : Prop) from trivial)

theorem point_bot : ¬ hg.point ⊥ := by
  rw [map_bot]
  exact id

theorem point_inf (a b : P.completion) :
    hg.point (a ⊓ b) ↔ hg.point a ∧ hg.point b :=
  Iff.of_eq (map_inf hg.point a b)

theorem point_sup (a b : P.completion) :
    hg.point (a ⊔ b) ↔ hg.point a ∨ hg.point b :=
  Iff.of_eq (map_sup hg.point a b)

theorem point_compl (a : P.completion) : hg.point aᶜ ↔ ¬ hg.point a :=
  Iff.of_eq (map_compl' hg.point a)

theorem point_sdiff (a b : P.completion) :
    hg.point (a \ b) ↔ hg.point a ∧ ¬ hg.point b := by
  rw [sdiff_eq, hg.point_inf, hg.point_compl]

/-- A true value has a forcing condition in the given generic. -/
theorem point_iff (a : P.completion) :
    hg.point a ↔ ∃ p, ∃ hp : p ∈ P.P, p ∈ G ∧ P.atCondition hp ≤ a := by
  simp only [atCondition_le_iff]
  exact ⟨fun ⟨p, hp, ha⟩ ↦ ⟨p, hg.subset hp, hp, ha⟩, fun ⟨p, _, hp, ha⟩ ↦ ⟨p, hp, ha⟩⟩

end IsGeneric

theorem CompleteEmbedding.point_internalHom (i : CompleteEmbedding P Q)
    (hg : IsGeneric Q G) (a : P.completion) :
    hg.point (i.internalHom a) ↔ (i.preimage_isGeneric hg).point a :=
  i.evaluates_values hg a

namespace ForcingPoset

variable {M : CTM.{u}} {S : ForcingPoset M.carrier} {a b : S.completion}

theorem eq_iff_point :
    a = b ↔ ∀ G (hg : IsGeneric S G), hg.point a ↔ hg.point b :=
  ⟨by rintro rfl _ _; rfl, eq_of_point⟩

theorem eq_top_iff_point : a = ⊤ ↔ ∀ G (hg : IsGeneric S G), hg.point a := by
  simp only [eq_iff_point, IsGeneric.point_top, iff_true]

theorem eq_bot_iff_point : a = ⊥ ↔ ∀ G (hg : IsGeneric S G), ¬ hg.point a := by
  simp only [eq_iff_point, IsGeneric.point_bot, iff_false]

theorem ne_bot_iff_point : a ≠ ⊥ ↔ ∃ G, ∃ hg : IsGeneric S G, hg.point a := by
  simp only [ne_eq, eq_bot_iff_point, not_forall, not_not]

theorem disjoint_iff_point :
    Disjoint a b ↔ ∀ G (hg : IsGeneric S G), hg.point a → ¬ hg.point b := by
  simp only [disjoint_iff, eq_bot_iff_point, IsGeneric.point_inf, not_and]

theorem atCondition_le_iff_point {s : ZFSet.{u}} (hs : s ∈ S.P) :
    S.atCondition hs ≤ a ↔ ∀ G (hg : IsGeneric S G), s ∈ G → hg.point a := by
  simp only [le_iff_point, IsGeneric.point_atCondition]

end ForcingPoset

end TopologyByExample.Forcing
