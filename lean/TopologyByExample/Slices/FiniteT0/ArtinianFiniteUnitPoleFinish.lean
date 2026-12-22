/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPolePair

/-!
# The rigid quotient with one point doubled

Attach a leaf over the closed point that retains its singleton fibre.
Removing this point disconnects its component. An optional final
product makes every point a non-cut point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FastCap FrameOrder Moving Decoration FiniteT0 MarkedFibres IndependentProjection
open CWComplexes hiding HasEuler

/-- A rigid quotient carrying one exceptional doubleton. The final space
is collectionwise Hausdorff and has a point with trivial stabilizer. -/
def Doubled (r : Slices.Row 32) (p s c : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
    (Y : Type) (_ : TopologicalSpace Y),
    Form X r p s ∧ Outcome X Y 2 True True True False False (c = true) True True

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  {r : Slices.Row 32} {p s c : Bool}

private theorem Pair.finish (d : Pair X) (h : Form X r p s)
    (hn : ∀ x : X, IsMax x → ¬ IsMin x) (hc : Cuts (fun x ↦ x ≠ d.b) ↔ c = true) :
    Doubled r p s c := by
  obtain ⟨u, -, mu⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True)
    (a := d.c) trivial
  have mx : IsMax u := fun _ k ↦ mu.2 trivial k
  have nu : ¬ IsMin u := hn u mx
  obtain ⟨x, l, k⟩ := d.above
  have hm : Marks (fun z ↦ z ≠ d.b) True True True False :=
    ⟨⟨d.c, d.ne⟩, ⟨d.b, fun e ↦ e rfl⟩, hn,
      iff_true_intro ⟨u, mx, fun e ↦ nu (e.symm ▸ d.low.1)⟩,
      iff_true_intro ⟨d.c, d.low.2, d.ne⟩,
      ⟨x, d.c, d.b, k, l, d.low.2, d.low.1, d.ne.symm, fun _ ↦ d.ne⟩,
      iff_true_intro d.good, iff_false_intro (fun e ↦ e d.b d.low.1 rfl)⟩
  have : RigidSpace X := rigidSpace_iff.mpr h.rigid
  have : T0Space X := t0Space_of_isUpperSet
  have hg := d.good
  unfold Separated at hg
  simp only [← Topology.IsUpperSet.specializes_iff_le, ← isClosed_singleton_iff_isMin] at hg
  obtain ⟨Y, _, hy⟩ := exceptional d.b ((Body.of_form h).four hm)
    ⟨u, (isOpen_singleton_iff_isMax _).mpr mx, mt (isClosed_singleton_iff_isMin _).mp nu⟩
    ((isClosed_singleton_iff_isMin _).mpr d.low.1)
    ⟨x, d.c, Topology.IsUpperSet.specializes_iff_le.mpr l,
      Topology.IsUpperSet.specializes_iff_le.mpr k, (isClosed_singleton_iff_isMin _).mpr d.low.2,
      d.ne⟩ hg hc
  exact ⟨X, inferInstance, inferInstance, inferInstance, Y, inferInstance, h, hy⟩

private theorem attach {S : Set X} (d : Pair X) (h : Form X r p s)
    (hs : ∀ x, IsMin x → x ∈ S) (hb : NoBeat X)
    (hc : c = true → r 13 = true)
    {t : Bool} (he : SemiregularSpace (Decoration X S) ↔ t = true) : Doubled r p t c := by
  have hh := h.decorate hb he
  have hl : ShortLeaves (Decoration X S) := short hs
  have hn : ∀ x : Decoration X S, IsMax x → ¬ IsMin x := by
    rintro (x | v) mx mn
    · exact not_top_le_of ⟨x, hs _ (isMin_of.mp mn)⟩ x (mx (of_le_top.mpr le_rfl))
    exact not_top_le_of v v.val (mn (of_le_top.mpr le_rfl))
  cases c with
  | true =>
    have : Nontrivial X := h.nontrivial
    exact (d.decorate S).finish hh hn (iff_of_true
      ⟨(hh.row 13).mpr (hc rfl), of d.c,
        (separates_min d.low.2 (hs _ d.low.2)).disconnected,
        fun e ↦ d.ne (of_injective e)⟩ rfl)
  | false =>
    obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, _, _⟩ := Marker.trivial
    let : Topology.IsUpperSet (Decoration X S × Y) := Topology.IsUpperSet.prod
    apply ((d.decorate S).product (Y := Y)).finish (hh.product hl hy (hu.mpr rfl))
      (fun _ l k ↦ hn _ (Prod.isMax_iff.mp l).1 (Prod.isMin_iff.mp k).1)
    refine iff_of_false ?_ Bool.false_ne_true
    rintro ⟨h', x, hx, -⟩
    exact hh.no_cut (Y := Y) ⟨x, hx⟩

/-- The second minimum separates its leaf unless a final product is requested. -/
theorem Paired.finish (h : Paired r p) (s : Bool) (hc : c = true → r 13 = true) :
    Doubled r p s c := by
  obtain ⟨A, _, _, _, _, ⟨d⟩, f, hb, hn⟩ := h
  have : Nontrivial A := f.nontrivial
  cases s with
  | true =>
    exact attach (S := {x | ¬ IsMax x}) d f (fun _ k l ↦ hn _ l k) hb hc
      (iff_of_true Semiregularization.semiregularSpace rfl)
  | false =>
    exact attach (S := univ) d f (fun _ _ ↦ trivial) hb hc
      (iff_of_false Single.not_semi Bool.false_ne_true)

/-- A packed version with the source fixed-point property unspecified. -/
def Distinguished (w : ℕ) (p s c : Bool) :=
  ∃ f : Bool, Doubled (unpack w f) p s c

variable {t : Target} {w : ℕ}

private theorem Fits.distinguish (h : Fits X t) (d : Pair X) (ht : Matches t w p)
    (hc : c = true → t.connected = true) : Distinguished w p s c := by
  have : T0Space X := t0Space_of_isUpperSet
  obtain ⟨f, hf⟩ := h.body
  have he : t.row f = unpack w f := funext (ht.2 f)
  have hk := (paired d hf).finish s (c := c) hc
  exact ⟨f, he ▸ ht.1 ▸ hk⟩

/-- Use the connected suspension with one exceptional minimum. -/
theorem singleWord (k : Kind) (h : Matches k.target w p) : Distinguished w p s c := by
  obtain ⟨A, _, _, _, i, -⟩ := prepare k 0
  exact i.fits.distinguish (Pair.poles A) h (fun _ ↦ rfl)

/-- The singleton summand makes an H-space and contributes one to
the Euler characteristic. -/
theorem extraWord (k : Kind) (h : Matches (k.target.sum (Kind.unit true).target) w p) :
    Distinguished w p s false := by
  obtain ⟨A, _, _, _, i, -⟩ := prepare k 0
  have := Suspension.connectedSpace (V := A)
  have : Topology.IsUpperSet (Fin 1) := ⟨Subsingleton.elim _ _⟩
  have hd : DimAtMostOneSpace (Fin 1) := by
    refine dimAtMostOneSpace_iff.mpr fun _ ↦ ?_
    exact (ncard_le_one_iff_subsingleton.mpr
      (fun _ _ _ _ ↦ Subsingleton.elim _ _)).trans (by decide)
  have : ContractibleSpace (Fin 1) := inferInstance
  have := contractible_acyclic (X := Fin 1)
  have := acyclic_rationallyAcyclic (X := Fin 1)
  have hg : Signature (Fin 1) (.unit true) :=
    ⟨HomotopyValues.agrees_contractible _, hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic,
      iff_of_true inferInstance rfl⟩
  exact (i.fits.sum hg hd).distinguish (Pair.poles A).sum h
    (fun l ↦ (Bool.false_ne_true l).elim)

end TopologyByExample.FinitePoset.Extended.Poles
