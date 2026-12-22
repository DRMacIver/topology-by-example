/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating pairs before semiregular completion

When every automorphism acts within prescribed pairs, add a lower leaf
at just one member of each pair. If no old minimal point is an up beat
point, the leaves are recognisable and the resulting space is rigid.
Adding upper leaves at the nonmaxima then gives a semiregular space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify.Separate

open Decoration Set FastCap FiniteT0

variable {X : Type} [PartialOrder X] {S : Set Xᵒᵈ}

/-- An order with leaves below selected points. -/
abbrev Lower (S : Set Xᵒᵈ) := (Decoration Xᵒᵈ S)ᵒᵈ

private def retract (S : Set Xᵒᵈ) : ComparableRetraction (Lower S) X where
  r := (collapse S).r
  i x := of (OrderDual.toDual x)
  mr := fun _ _ h ↦ (collapse S).mr h
  mi := fun _ _ h ↦ of_le_of.mpr h
  fix _ := rfl
  comparable := by
    right
    rintro (x | t)
    · exact le_rfl
    · exact of_le_top.mpr le_rfl

private theorem maximal (x : X) : IsMax ((retract S).i x) ↔ IsMax x :=
  isMin_of (p := OrderDual.toDual x)

private theorem noBeat (ni : ∀ x : X, IsMax x → ¬ IsMin x)
    (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x) :
    ∀ y : Lower S, IsMax y → ¬ IsDownBeatPoint y := by
  rintro (x | t) hx
  · let a := OrderDual.ofDual x
    let d := retract S
    rintro ⟨z, hz, greatest⟩
    have ma : IsMax a := (maximal (S := S) a).mp hx
    apply hb a ma
    cases z with
    | of z =>
      refine ⟨OrderDual.ofDual z, lt_of_le_not_ge hz.le (fun h ↦ hz.not_ge h), ?_⟩
      intro b h
      exact greatest (d.i b) (lt_of_le_not_ge h.le (fun e ↦ h.not_ge e))
    | top t =>
      have no (b : X) (h : b < a) : False :=
        not_top_le_of t (OrderDual.toDual b)
          (greatest (d.i b) (lt_of_le_not_ge h.le (fun e ↦ h.not_ge e)))
      exact (ni a ma (fun b h ↦ Classical.byContradiction fun e ↦ no b (lt_of_le_not_ge h e))).elim
  · exact (not_top_le_of t t.val (hx (of_le_top.mpr le_rfl))).elim

/-- Mark selected points using lower leaves and add an upper leaf at each nonmaximum. -/
@[expose] def model (p : Model) (S : Set p.carrierᵒᵈ) (test : DecidablePred (· ∈ S)) : Model :=
  let q := dualModel ((dualModel p).decorate S test)
  q.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (q.maxDec x))

theorem agrees [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [PreconnectedSpace X] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    (m : Marking X false []) (hs : ∀ x, m.dual.e x ∈ S ↔ x ∉ S)
    (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    (ht : ∀ x : Xᵒᵈ, IsMax x → ¬ IsDownBeatPoint x) :
    ∀ i, (coordinate i).holds (Decoration (Lower S) {x | ¬ IsMax x}) ↔
      decoratedRow r true true true true i = true := by
  classical
  let : TopologicalSpace (Lower S) := Topology.upperSet _
  let : Topology.IsUpperSet (Lower S) := ⟨rfl⟩
  let d := retract S
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp hh))
  have low (a : X) : ∃ z, IsMin z ∧ z ≤ d.i a := by
    obtain ⟨z, l, mz⟩ := Finite.exists_le_minimal (p := fun _ : Lower S ↦ True)
      trivial (a := d.i a)
    exact ⟨z, fun _ e ↦ mz.2 trivial e, l⟩
  choose leaf lm le using low
  have inj {a b : X} (ma : IsMin a) (mb : IsMin b) (e : leaf a = leaf b) : a = b :=
    (ma.eq_of_ge (show d.r (leaf a) ≤ a from d.mr (le a))).trans
      ((congrArg d.r e).trans (mb.eq_of_ge (show d.r (leaf b) ≤ b from d.mr (le b))).symm)
  have nn' : ¬ NormalSpace (Lower S) := by
    intro hh
    apply nn
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b ma mb ax bx
    exact inj ma mb (normalSpace_iff_unique_minimum_below.mp hh (d.i x) _ _ (lm a) (lm b)
      ((le a).trans (d.mi ax)) ((le b).trans (d.mi bx)))
  have ne : ¬ ExtremallyDisconnected (Lower S) := by
    intro hh
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b ma mb xa xb
    exact congrArg d.r (extremallyDisconnected_iff_unique_maximum_above.mp hh (d.i x) _ _
      ((maximal a).mpr ma) ((maximal b).mpr mb) (d.mi xa) (d.mi xb))
  have nd : ¬ DimAtMostOneSpace (Lower S) := by
    intro hh
    apply Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro x
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hh (d.i x))
    exact ncard_le_ncard_of_injOn leaf (fun a ha ↦ ⟨lm a, (le a).trans (d.mi ha.2)⟩)
      (fun _ ha _ hb ↦ inj ha.1 hb.1)
  have mid := d.row h nn' ne (iff_of_false nd (by simp [hd]))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
  let lower : Marking (Lower S) true [] := (m.dual.separate ht hs).dual
  let final := lower.semi (noBeat (noIsolated nn) hb)
  let t := {x : Lower S | ¬ IsMax x}
  have rig : OrderRigid (Decoration (Lower S) t) := fun e he x ↦
    (final.orbit e he (by simp) x).elim id (fun h ↦ h.trans ((final.fixed x).mpr rfl))
  have : Nonempty X := by
    by_contra! hem
    exact nn inferInstance
  have fp : OrderAutomorphismFixedPointProperty (Decoration (Lower S) t) :=
    fun e he ↦ ⟨of (d.i (Classical.arbitrary X)), rig e he _⟩
  have result := decorated (S := t) (rig := true) (ab := true) (semi := true) (hf := true)
    mid rfl rfl (iff_of_true rig rfl) (iff_of_true final.commutes rfl)
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl) (iff_of_true fp rfl)
  exact result

assert_standard_axioms agrees

end TopologyByExample.FinitePoset.Rigidify.Separate
