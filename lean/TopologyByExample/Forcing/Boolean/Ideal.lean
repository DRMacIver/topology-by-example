/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Mixing

/-!
# Boolean-valued ideals from bases

A code specifies a set of points. The ideal consists of all extensional
predicates covered by a code, including predicates without codes of their
own. A mixing hypothesis allows local covers to be assembled before taking
a countable union. The null and meagre ideals use different codes and
different equalities on the names for points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace BooleanRelation

variable {B X Y : Type u} [CompleteBooleanAlgebra B]

/-- Membership depends only on the point, on every Boolean piece. -/
def Extensional (E : X → X → B) (M : X → B) : Prop :=
  ∀ x y, E x y ⊓ M x ≤ M y

/-- Properties of a basis for a proper σ-ideal containing the singletons.
`E` is equality on point names, `F x c` says that point `x` belongs to
the set with code `c`. -/
structure IdealBasis (E : X → X → B) (F : X → Y → B) : Prop where
  /-- Reflexivity. -/
  refl : ∀ x, E x x = ⊤
  /-- Symmetry. -/
  symm : ∀ x y, E x y = E y x
  /-- Transitivity. -/
  trans : ∀ x y z, E x y ⊓ E y z ≤ E x z
  /-- Points equal on a region have the same membership there. -/
  extensional : ∀ c, Extensional E (fun x => F x c)
  /-- A code can depend on an antichain. -/
  mix : Mixes F
  /-- Every point is covered. -/
  singleton : ∀ x, ∃ c, ∀ y, E x y ≤ F y c
  /-- A single code suffices for any countable family of codes. -/
  countable : ∀ f : ℕ → Y, ∃ d, ∀ i x, F x (f i) ≤ F x d
  /-- No single code covers all points on any nonzero region. -/
  proper : ∀ c, (⨅ x, F x c) = ⊥

/-- A set of points forced to belong to the ideal. -/
structure IdealMember (E : X → X → B) (F : X → Y → B) where
  /-- Membership predicate. -/
  val : X → B
  /-- Membership respects equality. -/
  extensional : Extensional E val
  /-- The predicate admits a cover. -/
  small : bounded F val = ⊤

variable {E : X → X → B} {F : X → Y → B}

/-- Boolean truth value of membership in an ideal member. -/
def member (x : X) (M : IdealMember E F) : B := M.val x

/-- Boolean truth value of inclusion, for arbitrary predicates. -/
def subsetValue (M N : X → B) : B := ⨅ x, M x ⇨ N x

/-- Inclusion of ideal members. -/
def inclusion (M N : IdealMember E F) : B := subsetValue M.val N.val

/-- Inclusion of coded sets. -/
def codeInclusion (F : X → Y → B) (c d : Y) : B :=
  subsetValue (fun x => F x c) (fun x => F x d)

namespace IdealBasis

variable (h : IdealBasis E F)
include h

theorem cover (M : IdealMember E F) : ∃ c, ∀ x, M.val x ≤ F x c :=
  h.mix.bounded_eq_top_iff.mp M.small

/-- Every coded set belongs to the ideal. -/
def asSet (c : Y) : IdealMember E F where
  val x := F x c
  extensional := h.extensional c
  small := h.mix.bounded_eq_top_iff.mpr ⟨c, fun _ => le_rfl⟩

/-- Downward closure among extensional predicates. -/
theorem of_le {S : X → B} (hs : Extensional E S) (M : IdealMember E F)
    (hle : ∀ x, S x ≤ M.val x) : ∃ N : IdealMember E F, N.val = S := by
  obtain ⟨c, hc⟩ := h.cover M
  exact ⟨⟨S, hs, h.mix.bounded_eq_top_iff.mpr ⟨c, fun x => (hle x).trans (hc x)⟩⟩, rfl⟩

/-- A singleton as a member of the ideal. -/
def point (x : X) : IdealMember E F where
  val y := E x y
  extensional y z := (inf_comm (E y z) (E x y)).le.trans (h.trans x y z)
  small := h.mix.bounded_eq_top_iff.mpr (h.singleton x)

/-- The entire space is nowhere small. -/
theorem proper_set (M : IdealMember E F) : (⨅ x, M.val x) = ⊥ := by
  obtain ⟨c, hc⟩ := h.cover M
  exact bot_unique ((iInf_mono hc).trans (h.proper c).le)

/-- Closure under countable unions, for arbitrary ideal members. -/
def union (s : ℕ → IdealMember E F) : IdealMember E F where
  val x := ⨆ i, (s i).val x
  extensional x y := by
    rw [inf_iSup_eq]
    exact iSup_mono fun i => (s i).extensional x y
  small := by
    choose f hf using fun i => h.cover (s i)
    obtain ⟨d, hd⟩ := h.countable f
    exact h.mix.bounded_eq_top_iff.mpr
      ⟨d, fun x => iSup_le fun i => (hf i x).trans (hd i x)⟩

end IdealBasis

end BooleanRelation

end TopologyByExample.Forcing
