/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitColours
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitControl
import TopologyByExample.Operators.CoreProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Giving a finite group action a trivial stabilizer

Take the product with a star whose branches are indexed by the group,
and colour the orbits of the diagonal action. In a connected order every
colour-preserving automorphism acts by a single group element on each
branch. The common root layer forces these elements to agree. Encoding
the colours by leaves now supplies a point with trivial stabilizer and
preserves the existence of a fixed-point-free symmetry.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastCap

namespace Diagonal

/-- An antichain indexed by a type, with a new point below it. -/
def Star (Y : Type) := Option Y

variable {Y : Type}

instance [Finite Y] : Finite (Star Y) := inferInstanceAs (Finite (Option Y))

instance : PartialOrder (Star Y) where
  le a b := a = (none : Option Y) ∨ a = b
  le_refl _ := Or.inr rfl
  le_trans := by
    rintro a b c (ha | rfl) h
    · exact Or.inl ha
    exact h
  le_antisymm := by
    rintro a b (ha | h) hb
    · exact hb.elim (fun h ↦ ha.trans h.symm) Eq.symm
    exact h

instance : OrderBot (Star Y) where
  bot := (none : Option Y)
  bot_le _ := Or.inl rfl

instance : TopologicalSpace (Star Y) := Topology.upperSet _
instance : Topology.IsUpperSet (Star Y) := ⟨rfl⟩

/-- The point of the star indexed by a given element. -/
def branch (y : Y) : Star Y := some y

private theorem branch_le {y z : Y} (h : branch y ≤ branch z) : y = z :=
  h.elim (fun h ↦ by cases h) Option.some.inj

variable {X : Type} [TopologicalSpace X]

/-- The additional factor is indexed by all homeomorphisms of the original order. -/
abbrev Space (X : Type) [TopologicalSpace X] := X × Star (X ≃ₜ X)

/-- Apply a homeomorphism to the point and compose it with the branch label. -/
def move (e : X ≃ₜ X) (p : Space X) : Space X :=
  (e p.1, Option.map (fun g : X ≃ₜ X ↦ g.trans e) p.2)

private theorem comp (e f : X ≃ₜ X) (p : Space X) :
    move e (move f p) = move (f.trans e) p := by
  obtain ⟨x, y⟩ := p
  change Option (X ≃ₜ X) at y
  cases y <;> rfl

private theorem one (p : Space X) : move (Homeomorph.refl X) p = p := by
  obtain ⟨x, y⟩ := p
  change Option (X ≃ₜ X) at y
  cases y <;> rfl

/-- The diagonal action on a point and a branch label. -/
def act (e : X ≃ₜ X) : Equiv.Perm (Space X) where
  toFun := move e
  invFun := move e.symm
  left_inv p := by rw [comp, e.self_trans_symm, one]
  right_inv p := by rw [comp, e.symm_trans_self, one]

private theorem act_comp (e f : X ≃ₜ X) (p : Space X) :
    act e (act f p) = act (f.trans e) p := comp e f p

/-- The colours are the orbits of the diagonal action. -/
def colour (z : Space X) : Set (Space X) := range fun e : X ≃ₜ X ↦ act e z

private theorem invariant (e : X ≃ₜ X) (x y : Space X) :
    act e y ∈ colour x ↔ y ∈ colour x := by
  constructor
  · rintro ⟨f, hf⟩
    change act f x = act e y at hf
    refine ⟨f.trans e.symm, ?_⟩
    change act (f.trans e.symm) x = y
    rw [← act_comp, hf]
    exact (act e).symm_apply_apply _
  rintro ⟨f, rfl⟩
  exact ⟨f.trans e, (act_comp e f x).symm⟩

private theorem cancel {a f g : X ≃ₜ X} (h : a.trans f = a.trans g) : f = g := by
  refine Homeomorph.ext fun x ↦ ?_
  obtain ⟨y, rfl⟩ := a.surjective x
  exact DFunLike.congr_fun h y

variable [PartialOrder X] [Topology.IsUpperSet X]

/-- The diagonal permutations are order automorphisms. -/
theorem act_order (e : X ≃ₜ X) : PreservesOrder (act e) := by
  have mono (e : X ≃ₜ X) : Monotone (act e) := by
    rintro ⟨a, x⟩ ⟨b, y⟩ ⟨hab, hxy⟩
    refine ⟨(preservesOrder_toEquiv e a b).mpr hab, ?_⟩
    change x ≤ y at hxy
    rcases hxy with hx | hxy
    · subst x
      exact bot_le
    · subst y
      exact le_rfl
  intro a b
  refine ⟨fun h ↦ ?_, fun h ↦ mono e h⟩
  have h' : (act e).symm (act e a) ≤ (act e).symm (act e b) := mono e.symm h
  simpa only [Equiv.symm_apply_apply] using h'

variable [PreconnectedSpace X] [Nonempty X] [Finite X]
  {f : Equiv.Perm (Space X)}

omit [Finite X] in
private theorem on_branch (hf : PreservesOrder f) (ho : ∀ p, f p ∈ colour p)
    (g : X ≃ₜ X) : ∃ e : X ≃ₜ X, ∀ x, f (x, branch g) = (e x, branch (g.trans e)) := by
  choose φ hp using fun x ↦ (show ∃ e : X ≃ₜ X,
    f (x, branch g) = (e x, branch (g.trans e)) from
      (ho (x, branch g)).elim (fun e he ↦ ⟨e, he.symm⟩))
  have hcomp (x y : X) (h : x ≤ y) : φ x = φ y := by
    have hle := (hf (x, branch g) (y, branch g)).mpr ⟨h, le_rfl⟩
    rw [hp, hp] at hle
    exact cancel (branch_le hle.2)
  have eq (x y : X) : φ x = φ y := by
    have h := FiniteT0.preconnectedSpace_iff_comparability.mp
      (inferInstance : PreconnectedSpace X) x y
    induction h with
    | rel a b h => exact hcomp a b h
    | refl => rfl
    | symm _ _ _ h => exact h.symm
    | trans _ _ _ _ _ h₁ h₂ => exact h₁.trans h₂
  let a := Classical.arbitrary X
  exact ⟨φ a, fun x ↦ by rw [hp, eq x a]⟩

omit [PreconnectedSpace X] [Nonempty X] in
private theorem root (hf : PreservesOrder f) (ho : ∀ p, f p ∈ colour p)
    {g e : X ≃ₜ X} (h : ∀ x, f (x, branch g) = (e x, branch (g.trans e))) (x : X) :
    f (x, ⊥) = (e x, ⊥) := by
  obtain ⟨k, hk⟩ := ho (x, ⊥)
  change (k x, ⊥) = f (x, ⊥) at hk
  have hle := (hf (x, ⊥) (x, branch g)).mpr ⟨le_rfl, bot_le⟩
  rw [← hk, h] at hle
  have hs : (e.symm.trans k) (e x) ≤ e x := by
    rw [Homeomorph.trans_apply, e.symm_apply_apply]
    exact hle.1
  have hh : (e.symm.trans k) (e x) = e x :=
    (preservesOrder_toEquiv _).eq_of_apply_le hs
  rw [Homeomorph.trans_apply, e.symm_apply_apply] at hh
  rw [← hk, hh]

/-- Colour preservation forces each order automorphism to be diagonal. -/
theorem diagonal (hf : PreservesOrder f) (ho : ∀ p, f p ∈ colour p) :
    ∃ e : X ≃ₜ X, f = act e := by
  obtain ⟨e, he⟩ := on_branch hf ho (Homeomorph.refl X)
  have hr := root hf ho he
  refine ⟨e, Equiv.ext ?_⟩
  rintro ⟨x, y⟩
  change Option (X ≃ₜ X) at y
  cases y with
  | none => exact hr x
  | some g =>
    obtain ⟨k, hk⟩ := on_branch hf ho g
    have h : k = e := Homeomorph.ext fun z ↦
      congrArg Prod.fst (((root hf ho hk z).symm).trans (hr z))
    subst k
    exact hk x

private theorem finite_group (X : Type) [TopologicalSpace X] [Finite X] : Finite (X ≃ₜ X) :=
  Finite.of_injective (fun e : X ≃ₜ X ↦ (e : X → X)) (fun _ _ h ↦ Homeomorph.ext (congrFun h))

/-- Taking all diagonal orbits as colours gives a trivial point stabilizer.
A fixed-point-free element of the original group still acts without fixed
points on the product. -/
theorem action (ha : AbelianHomeomorphismGroup X) (hh : ¬ HomeomorphismFixedPointProperty X) :
    ∃ l : List (Set (Space X)), Colours.Action l := by
  classical
  have := finite_group X
  let z : Space X := (Classical.arbitrary X, branch (Homeomorph.refl X))
  let l := (Set.toFinite (range (colour (X := X)))).toFinset.toList
  have ho {g : Equiv.Perm (Space X)} (hg : PreservesOrder g) (hk : Colours.Keeps l g) :
      ∃ e : X ≃ₜ X, g = act e := by
    apply diagonal hg
    intro p
    have hm : colour p ∈ l := by simp [l]
    exact (hk _ hm p).mpr ⟨Homeomorph.refl X, one p⟩
  refine ⟨l, ?_, ?_, ?_⟩
  · intro f g hf hg kf kg p
    obtain ⟨a, rfl⟩ := ho hf kf
    obtain ⟨b, rfl⟩ := ho hg kg
    rw [act_comp, act_comp, ha.out a b]
  · have h : ¬ ∀ e : X ≃ₜ X, ∃ x, e x = x := fun h ↦ hh ⟨h⟩
    push Not at h
    obtain ⟨e, he⟩ := h
    refine ⟨act e, act_order e, ?_, fun p hp ↦ he p.1 (congrArg Prod.fst hp)⟩
    intro u hu p
    have hm : u ∈ range (colour (X := X)) := by simpa [l] using hu
    obtain ⟨y, rfl⟩ := hm
    exact invariant e y p
  refine ⟨z, ?_⟩
  intro g hg hk hz p
  obtain ⟨e, rfl⟩ := ho hg hk
  have h : e = Homeomorph.refl X := Option.some.inj (congrArg Prod.snd hz)
  subst e
  exact one p

open RootedProduct

/-- The orbit colours can be encoded by leaves, producing a model in which
the three symmetry signs concern the whole homeomorphism group. -/
theorem realise {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (ha : r 7 = true) (hf : r 20 = false) :
    ∃ (t : Slices.Row 32) (c : Bool), Realises t c false ∧ t 8 = false ∧ t 11 = false ∧
      t 7 = true ∧ t 20 = false ∧ Rigidify.rigidRow t = Rigidify.rigidRow r := by
  classical
  have := finite_group X
  let : Topology.IsUpperSet (Space X) := Topology.IsUpperSet.prod
  have nn : ¬ NormalSpace X := fun h' ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp h'))
  have ne : ¬ ExtremallyDisconnected X :=
    fun h' ↦ Bool.false_ne_true (he.symm.trans ((h 11).mp h'))
  obtain ⟨l, hl⟩ := action (X := X) ((h 7).mpr ha)
    (fun h' ↦ Bool.false_ne_true (hf.symm.trans ((h 20).mp h')))
  have h' := (projection (X := X) (Y := Star (X ≃ₜ X))).row h
    (fun hh ↦ nn (normal hh)) (fun hh ↦ ne (extremal hh)) (dimension.trans (h 12))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
    decide_eq_true_iff.symm
  obtain ⟨t, c, ht, h8, h11, h7, h20, eq⟩ := hl.realise h' rfl rfl
  unfold Rigidify.rigidRow at eq
  rw [decorate_twice] at eq
  exact ⟨t, c, ht, h8, h11, h7, h20, eq⟩

end Diagonal

/-- From a connected commutative model failing the homeomorphism fixed
point property, obtain a model with a trivial stabilizer and no homeomorphism
fixed point property. Commutativity, semiregularity and the existence of
a cut point can be prescribed independently. -/
theorem diagonal {r : Slices.Row 32} (hr : r ∈ realisedRows)
    (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true)
    (ha : r 7 = true) (hf : r 20 = false) (a semi c : Bool) :
    Realises (decoratedRow r false a semi false) c false := by
  obtain ⟨X, _, _, _, h⟩ := hr
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have : PreconnectedSpace X := (h 13).mpr hc
  have : Nonempty X := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace X))))
  obtain ⟨t, _, ht, h8, h11, h7, h20, eq⟩ := Diagonal.realise h hn he ha hf
  have ht13 : t 13 = true := (congrFun eq 13).trans hc
  have key := ht.control (g := false) (a := a) h8 h11 ht13 h7
    (fun h ↦ (Bool.false_ne_true h).elim) semi c
  unfold Rigidify.rigidRow at eq
  rw [h20, ← decorate_twice (a := true) (b := true) (c := false) (d := true),
    eq, decorate_twice] at key
  exact key

/-- Packed diagonal recipe. Bit seven chooses whether to add the
noncommuting marker, bit ten controls semiregularity, and the cut sign
is independent of both. -/
theorem diagonalWord {w v : ℕ} {c : Bool} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = true ∧
      w.testBit 7 = true ∧ w.testBit 20 = false ∧
      controlWord w false (v.testBit 7) (v.testBit 10) false = v) :
    Realises (wordRow32 v) c false := by
  obtain ⟨hn, he, h13, ha, hf, ht⟩ := hc
  have h := diagonal hr hn he h13 ha hf (v.testBit 7) (v.testBit 10) c
  rwa [controlWord_eq, ht] at h

end TopologyByExample.FinitePoset.Extended
