/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleRigid

/-!
# The action on a suspension with rigid equator

The two poles are exactly the minima. A symmetry restricts to an
automorphism of the equator, hence is either the identity or the
transposition of the poles. Removing one pole leaves a least point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FrameOrder Moving FiniteT0 Suspension

variable {X : Type} [PartialOrder X] {k : Kind}

theorem minimum (b : Bool) : IsMin (bot b : Suspension X) :=
  Suspension.isMin_iff.mpr ⟨_, rfl⟩

theorem maximum {x : X} : IsMax (of x : Suspension X) ↔ IsMax x := by
  constructor
  · exact fun h _ l ↦ of_le_of.mp (h (of_le_of.mpr l))
  rintro h (b | y) l
  · exact (not_of_le_bot _ _ l).elim
  exact h (of_le_of.mp l)

theorem separate [Nonempty X] (x : Suspension X) : IsMax x → ¬ IsMin x := by
  intro h m
  obtain ⟨b, rfl⟩ := Suspension.isMin_iff.mp m
  exact not_of_le_bot _ _ (h (bot_le_of b (Classical.arbitrary X)))

theorem Ready.noBeatSuspension [Nonempty X] (h : Ready X k) : NoBeat (Suspension X) := by
  rintro (b | x) m
  · exact (separate _ m (minimum _)).elim
  exact fun a ↦ h.noBeat x (maximum.mp m) (down a)

theorem Ready.not_extremal [Finite X] (h : Ready X k) :
    ¬ ExtremallyDisconnected (Suspension X) := by
  obtain ⟨x, y, mx, my, ne⟩ := h.maxima
  exact fun a ↦ ne (of.inj (extremallyDisconnected_iff_unique_maximum_above.mp a
    (bot true) (of x) (of y) (maximum.mpr mx) (maximum.mpr my)
    (bot_le_of _ _) (bot_le_of _ _)))

/-- Mark both minima. They have a common upper bound. -/
theorem minima [Nonempty X] : Marks (IsMin : Suspension X → Prop) False True False True := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have ne : (bot false : Suspension X) ≠ bot true := fun e ↦ Bool.false_ne_true (bot.inj e)
  refine ⟨⟨bot false, minimum _⟩, ⟨of x, fun h ↦ not_of_le_bot _ _ (h (bot_le_of false x))⟩,
    separate, iff_false_intro (fun ⟨z, l, m⟩ ↦ separate z l m),
    iff_true_intro ⟨bot false, minimum _, minimum _⟩,
    ⟨of x, bot true, bot false, bot_le_of _ _, bot_le_of _ _, minimum _, minimum _, ne,
      fun _ ↦ minimum _⟩, iff_false_intro ?_, iff_true_intro (fun _ l ↦ l)⟩
  exact fun h ↦ ne (h (of x) (bot false) (bot true) (bot_le_of _ _) (bot_le_of _ _)
    (minimum _) (minimum _) (minimum _) (minimum _))

theorem no_cuts : ¬ Cuts (IsMin : Suspension X → Prop) := by
  rintro ⟨_, x, h, m⟩
  obtain ⟨b, rfl⟩ := Suspension.isMin_iff.mp m
  let A := ({bot b}ᶜ : Set (Suspension X))
  have ne : (bot (!b) : Suspension X) ≠ bot b := by cases b <;> simp
  let p : A := ⟨bot (!b), ne⟩
  have hp (y : A) : p ≤ y := by
    obtain ⟨d | z, hy⟩ := y
    · change (!b) = d
      have hn : d ≠ b := fun e ↦ hy (congrArg bot e)
      cases d <;> cases b <;> simp_all
    exact bot_le_of _ _
  exact h (isPreconnected_iff_preconnectedSpace.mpr
    (FiniteT0.preconnectedSpace_iff_comparability.mpr
      fun y z ↦ .trans y p z (.symm _ _ (.rel _ _ (hp y))) (.rel _ _ (hp z))))

/-- Exchange the poles and leave the equator fixed. -/
def flip : Equiv.Perm (Suspension X) where
  toFun
    | bot b => bot (!b)
    | of x => of x
  invFun
    | bot b => bot (!b)
    | of x => of x
  left_inv := by rintro (b | x) <;> simp
  right_inv := by rintro (b | x) <;> simp

theorem flip_order : PreservesOrder (flip (X := X)) := by
  rintro (b | x) (d | y)
  · change ((!b) = (!d)) ↔ b = d
    simp
  all_goals rfl

private theorem old {e : Equiv.Perm (Suspension X)} (he : PreservesOrder e) (x : X) :
    ∃ y, e (of x) = of y := by
  cases eq : e (of x) with
  | of y => exact ⟨y, rfl⟩
  | bot b =>
    have m : IsMin (e (of x)) := eq.symm ▸ minimum b
    exact (not_of_le_bot x false
      ((he _ _).mp (m ((he _ _).mpr (bot_le_of false x))))).elim

theorem fixed [Finite X] (h : Ready X k) {e : Equiv.Perm (Suspension X)}
    (he : PreservesOrder e) (x : X) : e (of x) = of x := by
  choose f hf using old he
  have hi : Function.Injective f := fun y z h ↦
    of.inj (e.injective ((hf y).trans ((congrArg of h).trans (hf z).symm)))
  let g := Equiv.ofBijective f ⟨hi, Finite.surjective_of_injective hi⟩
  have hg : PreservesOrder g := by
    intro y z
    change f y ≤ f z ↔ y ≤ z
    rw [← of_le_of, ← hf, ← hf, he, of_le_of]
  exact (hf x).trans (congrArg of (h.rigid g hg x))

/-- Every order automorphism is trivial on the equator. -/
def Ready.action [Finite X] (h : Ready X k) {L : Prop} :
    Action (IsMin : Suspension X → Prop) L where
  e := flip
  order := flip_order
  twice := by rintro (b | x) <;> simp [flip]
  keep := by
    rintro (b | x)
    · exact iff_of_true (minimum _) (minimum _)
    rfl
  move x m := by
    obtain ⟨b, rfl⟩ := Suspension.isMin_iff.mp m
    cases b <;> simp [flip]
  support _ x hx := by
    cases x with
    | bot b => exact (hx (minimum b)).elim
    | of x => rfl
  orbit := by
    rintro _ e he (b | x)
    · have m : IsMin (e (bot b)) := by
        intro y l
        obtain ⟨z, rfl⟩ := e.surjective y
        exact (he _ _).mpr (minimum b ((he _ _).mp l))
      obtain ⟨a, ha⟩ := Suspension.isMin_iff.mp m
      rw [ha]
      cases a <;> cases b <;> first | exact Or.inl rfl | exact Or.inr rfl
    exact Or.inl (fixed h he x)

end TopologyByExample.FinitePoset.Extended.Poles
