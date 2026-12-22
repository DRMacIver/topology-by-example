/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleSource
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionLinks
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Arbitrarily large rigid equators

Decorations preserve a least element and lift to retractions of
suspensions. After making the order rigid, arbitrarily many further
layers can be added. A product with a rigid rooted order ensures
that none of the maxima can be deleted as a beat point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FastCap Decoration FrameOrder

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] {k : Kind}

/-- The required pointed tests follow from the source data. -/
theorem Source.pointed (h : Source X k) : Contracts (Suspension X) ↔ k.pointed = true := by
  constructor
  · intro ha
    exact Bool.eq_true_of_not_eq_false fun ht ↦ h.failure ht ha
  intro hp
  obtain ⟨b, hb⟩ := h.bottom hp
  let : OrderBot X := { bot := b, bot_le := hb }
  exact Suspension.pointed

/-- A retraction pushing points downwards preserves the source hypotheses. -/
theorem Source.extend (h : Source X k) (d : ComparableRetraction Y X)
    (hd : ∀ y, d.i (d.r y) ≤ y) : Source Y k := by
  let e := Suspension.retract d
  refine ⟨h.toSignature.transfer e.equiv, ?_, ?_⟩
  · intro hp
    obtain ⟨p, hp⟩ := h.bottom hp
    exact ⟨d.i p, fun x ↦ (d.mi (hp _)).trans (hd x)⟩
  exact fun hp hy ↦ h.failure hp
    (PointedContractions.all_of_retract e.equiv.invFun e.equiv.toFun e.fix hy)

theorem Source.decorate (h : Source X k) (S : Set X) : Source (Decoration X S) k := by
  apply h.extend (collapse _)
  rintro (x | t)
  · exact le_rfl
  exact of_le_top.mpr le_rfl

theorem Source.steps (h : Source X k) (s : Rigidify.Steps X Y) : Source Y k := by
  induction s with
  | refl => exact h
  | add _ S ih => exact ih.decorate S

theorem Source.nonempty [Nonempty X] (s : Rigidify.Steps X Y) : Nonempty Y := by
  induction s with
  | refl => infer_instance
  | add _ _ ih => exact ⟨of (Classical.choice ih)⟩

omit [PartialOrder X] in
private theorem more [Finite X] [Nonempty X] : Nat.card X < Nat.card (Single.Space X) := by
  classical
  let := Fintype.ofFinite X
  let := Fintype.ofFinite (Single.Space X)
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  let t : (univ : Set X) := ⟨Classical.arbitrary X, trivial⟩
  refine Fintype.card_lt_of_injective_of_notMem (b := top t) of of_injective ?_
  rintro ⟨_, h⟩
  cases h

private theorem large (k : Kind) (m : ℕ) :
    ∃ (Y : Type) (_ : PartialOrder Y) (_ : Finite Y) (_ : Nonempty Y),
      OrderRigid Y ∧ Source Y k ∧ m < Nat.card Y := by
  induction m with
  | zero =>
    obtain ⟨A, _, _, _, ha⟩ := available k
    obtain ⟨Y, _, _, hs, hy⟩ := Rigidify.exists_rigid A
    have := Source.nonempty hs
    exact ⟨Y, inferInstance, inferInstance, inferInstance, hy, ha.steps hs, Nat.card_pos⟩
  | succ m ih =>
    obtain ⟨A, _, _, _, ha, hs, hm⟩ := ih
    have : Nonempty (Single.Space A) := ⟨of (Classical.arbitrary A)⟩
    exact ⟨Single.Space A, inferInstance, inferInstance, inferInstance, Single.rigid.mpr ha,
      hs.decorate univ, lt_of_le_of_lt hm more⟩

/-- Rigid equator conditions needed to cut or thicken a suspension. -/
structure Ready (X : Type) [PartialOrder X] (k : Kind) : Prop extends Source X k where
  /-- Every order automorphism of the equator is the identity. -/
  rigid : OrderRigid X
  /-- Maximal points of the suspension can be recognised after decoration. -/
  noBeat : NoBeat X
  /-- Two maximum candidates rule out extremal disconnectedness. -/
  maxima : ∃ x y : X, IsMax x ∧ IsMax y ∧ x ≠ y

/-- Leave room to distinguish connected summands by cardinality. -/
theorem prepare (k : Kind) (m : ℕ) :
    ∃ (X : Type) (_ : PartialOrder X) (_ : Finite X) (_ : Nonempty X),
      Ready X k ∧ m < Nat.card X := by
  obtain ⟨A, _, _, _, ha, hs, hm⟩ := large k (m + 1)
  obtain ⟨Y, _, _, _, _, _, _, _, hd, hy, -, -⟩ := Marker.trivial
  have hu : OrderRigid Y := rigidSpace_iff.mp (hy.mpr rfl)
  have hn : Nontrivial A := (Finite.one_lt_card_iff_nontrivial (α := A)).mp (by omega)
  have : Nonempty (Single.Space A) := ⟨of (Classical.arbitrary A)⟩
  have hx := hs.decorate univ
  have hp : Source (Single.Space A × Y) k :=
    hx.extend RootedProduct.projection (fun _ ↦ ⟨le_rfl, bot_le⟩)
  have hl : ShortLeaves (Single.Space A) := short (fun _ _ ↦ trivial)
  have hg := rigid_product hl hd (Single.rigid.mpr ha) hu
  have hsep : ∀ x : Single.Space A, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx hl
    · exact not_top_le_of ⟨x, trivial⟩ x (hx (of_le_top.mpr le_rfl))
    exact not_top_le_of t t.val (hl (of_le_top.mpr le_rfl))
  refine ⟨Single.Space A × Y, inferInstance, inferInstance, inferInstance,
    ⟨hp, hg, RootedProduct.noBeat hsep, ?_⟩, ?_⟩
  · obtain ⟨a, b, hab⟩ := exists_pair_ne A
    obtain ⟨y, _, hy⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := ⊥) trivial
    have my : IsMax y := fun _ h ↦ hy.2 trivial h
    exact ⟨(top ⟨a, trivial⟩, y), (top ⟨b, trivial⟩, y),
      (Decoration.isMax_top _).prodMk my, (Decoration.isMax_top _).prodMk my, fun h ↦
        hab (congrArg Subtype.val (top.inj (congrArg Prod.fst h)))⟩
  exact lt_of_lt_of_le (lt_trans (Nat.lt_succ_self m) hm)
    (Nat.card_le_card_of_injective (fun x : A ↦ (of x, (⊥ : Y)))
      fun _ _ h ↦ of_injective (congrArg Prod.fst h))

end TopologyByExample.FinitePoset.Extended.Poles
