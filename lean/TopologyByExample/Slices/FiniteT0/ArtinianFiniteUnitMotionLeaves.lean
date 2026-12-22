/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionProduct
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Markings after adding maximal leaves

At each old nonmaximum, add one leaf. We can also put leaves above
the old maxima to force failure of semiregularity. The new leaves
are marked exactly when requested and their supports are marked.
Every marked minimum is now a separating point. A final product
can remove the cut points without changing the other data.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FrameOrder

variable {X : Type} [PartialOrder X] {S : Set X}
  {P : X → Prop} {L A A₀ H D : Prop} {r : Slices.Row 32} {p s t c : Bool}

/-- Retain all old marks. A new leaf gets the mark of its support if
marked isolated points are required. -/
def marks (P : X → Prop) (A : Prop) : Decoration X S → Prop
  | of x => P x
  | top u => A ∧ P u

/-- Extend the chosen involution to the leaves. -/
def Action.decorate (a : Action P L) (hs : ∀ x, a.e x ∈ S ↔ x ∈ S)
    (hn : L → NoBeat X) (hl : L → A) : Action (marks (S := S) P A) L where
  e := extend a.e hs
  order := preservesOrder_extend hs a.order
  twice := by
    rintro (x | u)
    · exact congrArg of (a.twice x)
    exact congrArg top (Subtype.ext (a.twice u))
  keep := by
    rintro (x | u)
    · exact a.keep x
    exact and_congr_right' (a.keep u)
  move := by
    rintro (x | u) h k
    · exact a.move x h (of_injective k)
    exact a.move u h.2 (congrArg Subtype.val (top.inj k))
  support := by
    rintro l (x | u) h
    · exact congrArg of (a.support l x h)
    exact congrArg top (Subtype.ext (a.support l u fun k ↦ h ⟨hl l, k⟩))
  orbit := by
    intro l f hf z
    obtain ⟨g, hg, h, _⟩ := Rigidify.restrict (Rigidify.semi_old (hn l)) hf
    cases z with
    | of x =>
      rw [h]
      exact (a.orbit l g hg x).imp (congrArg of) (congrArg of)
    | top u =>
      obtain ⟨v, hv, he⟩ := Rigidify.leaves hf hg h u
      rw [hv]
      exact (a.orbit l g hg u).imp
        (fun k ↦ congrArg top (Subtype.ext (he.symm.trans k)))
        (fun k ↦ congrArg top (Subtype.ext (he.symm.trans k)))

private theorem min_cases {Q : Decoration X S → Prop}
    (h : ∀ x : X, IsMin x → Q (of x)) (z : Decoration X S) (hz : IsMin z) : Q z := by
  cases z with
  | of x => exact h x (isMin_of.mp hz)
  | top u => exact (not_top_le_of u u.val (hz (of_le_top.mpr le_rfl))).elim

/-- Only the presence of marked maxima changes among the order tests. -/
theorem Marks.decorate (h : Marks P A₀ True H D) (ha : A₀ → A)
    (hs : ∀ x, IsMin x → x ∈ S) : Marks (marks (S := S) P A) A True H D := by
  obtain ⟨u, hu⟩ := h.present
  obtain ⟨v, hv⟩ := h.omitted
  obtain ⟨x, b, c, l, k, mb, mc, ne, hb⟩ := h.conflict
  have hm : ∃ z, IsMin z ∧ marks (S := S) P A z := ⟨of b, isMin_of.mpr mb, hb trivial⟩
  refine ⟨⟨of u, hu⟩, ⟨of v, hv⟩, ?_, ?_, iff_true_intro hm,
    ⟨of x, of b, of c, l, k, isMin_of.mpr mb, isMin_of.mpr mc,
      fun e ↦ ne (of_injective e), hb⟩, ?_, ?_⟩
  · intro z hz hm
    revert hz
    exact min_cases (Q := fun t ↦ IsMax t → False) (fun y my hy ↦
      h.separate y (fun _ l ↦ of_le_of.mp (hy (of_le_of.mpr l))) my) _ hm
  · constructor
    · rintro ⟨x | t, mx, hx⟩
      · exact ha (h.high.mp ⟨x, fun _ l ↦ of_le_of.mp (mx (of_le_of.mpr l)), hx⟩)
      exact hx.1
    intro hA
    let t : S := ⟨b, hs b mb⟩
    exact ⟨top t, isMax_top t, hA, hb trivial⟩
  · rw [← h.cwh]
    constructor
    · exact fun q z x y l k mx px my py ↦ of_injective
        (q (of z) (of x) (of y) l k (isMin_of.mpr mx) px (isMin_of.mpr my) py)
    intro q z x y l k mx px my py
    cases x with
    | top t => exact (not_top_le_of t t.val (mx (of_le_top.mpr le_rfl))).elim
    | of x =>
      cases y with
      | top t => exact (not_top_le_of t t.val (my (of_le_top.mpr le_rfl))).elim
      | of y =>
        exact congrArg of (q ((collapse S).r z) x y ((collapse S).mr l) ((collapse S).mr k)
          (isMin_of.mp mx) px (isMin_of.mp my) py)
  rw [← h.kernel]
  exact ⟨fun q x k ↦ q (of x) (isMin_of.mpr k), fun q ↦ min_cases (fun x hx ↦ q x hx)⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]

private theorem by_leaves (f : Body X r p s) (a : Action P L) (h : Marks P A₀ True H D)
    (ha : A₀ → A) (hs : ∀ x, a.e x ∈ S ↔ x ∈ S) (hm : ∀ x, IsMin x → x ∈ S)
    (hn : L → NoBeat X) (hl : L → A) (hc : c = true → r 13 = true)
    (ht : SemiregularSpace (Decoration X S) ↔ t = true) :
    Model r p t A True H D (c = true) L := by
  have f' := f.decorate ht
  let a' := a.decorate hs hn hl
  have h' := h.decorate ha hm
  cases c with
  | false =>
    rw [show (false = true) = False from propext (iff_false_intro Bool.false_ne_true)]
    exact f'.product a' h' (fun _ ↦ short hm)
  | true =>
    have : Nontrivial X := by
      by_contra! hh
      exact f.not_normal inferInstance
    obtain ⟨b, mb, hb⟩ := h.low.mpr trivial
    exact f'.model a' h' (iff_of_true
      ⟨f'.connected.mpr (hc rfl), of b, (separates_min mb (hm b mb)).disconnected, hb⟩ rfl)

/-- Choose semiregularity and cut points independently when some
minimum is marked. -/
theorem Body.leaves (f : Body X r p s) (a : Action P L) (h : Marks P A₀ True H D)
    (ha : A₀ → A) (hn : L → NoBeat X) (hl : L → A) (hc : c = true → r 13 = true)
    (t : Bool) : Model r p t A True H D (c = true) L := by
  have : Nontrivial X := by
    by_contra! hh
    exact f.not_normal inferInstance
  cases t with
  | false =>
    exact by_leaves (S := univ) f a h ha (fun _ ↦ Iff.rfl) (fun _ _ ↦ trivial)
      hn hl hc (iff_of_false Single.not_semi Bool.false_ne_true)
  | true =>
    exact by_leaves (S := {x | ¬ IsMax x}) f a h ha
      (fun x ↦ not_congr (isMax_apply_iff_of_preservesOrder a.order x))
      (fun x mx hx ↦ h.separate x hx mx) hn hl hc
      (iff_of_true Semiregularization.semiregularSpace rfl)

end TopologyByExample.FinitePoset.Extended.Moving
