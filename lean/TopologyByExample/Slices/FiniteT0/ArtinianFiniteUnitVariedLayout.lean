/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitVariedFrames
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionLinks

/-!
# Placing large fibres on new leaves

The moving points of the original marked order keep their singleton
fibres. Reserve each added leaf for a fibre of the desired size, so
the sizes of the remaining fibres can vary independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.VariedOrder

open Set FastCap Decoration FiniteT0 Moving MarkedFibres

/-- Order-theoretic data for two invariant subsets. -/
structure Layout {X : Type} [PartialOrder X] (P Q : X → Prop) (A B H D : Prop) where
  /-- The chosen symmetry. -/
  e : Equiv.Perm X
  /-- The symmetry respects and reflects the order. -/
  order : PreservesOrder e
  /-- The marking is invariant. -/
  keep : ∀ x, P (e x) ↔ P x
  /-- The reserved sites are invariant. -/
  reserve : ∀ x, Q (e x) ↔ Q x
  /-- Every marked point moves. -/
  move : ∀ x, P x → e x ≠ x
  /-- A nonreserved maximum for the local path test. -/
  high : ∃ a : X, IsMax a ∧ ¬IsMin a ∧ ¬Q a ∧ (A → P a)
  /-- A nonreserved minimum sharing an upper bound with another minimum. -/
  low : ∃ x b c : X, b ≤ x ∧ c ≤ x ∧ IsMin b ∧ IsMin c ∧ c ≠ b ∧ ¬Q b ∧ (B → P b)
  /-- A marked maximal point requires the isolation flag. -/
  opens : ∀ x : X, IsMax x → P x → A
  /-- A marked minimal point requires the closed point flag. -/
  closed : ∀ x : X, IsMin x → P x → B
  /-- The marked minima test collectionwise Hausdorffness. -/
  cwh : Separated P ↔ H
  /-- The marked minima test the D-space property. -/
  kernel : (∀ x : X, IsMin x → P x) ↔ D

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] {S : Set X}
  {P Q : X → Prop} {A B H D C : Prop}

/-- All new leaves are reserved for large fibres. -/
def reserved (Q : X → Prop) : Decoration X S → Prop
  | of x => Q x
  | top _ => True

namespace Layout

/-- Keep every original mark. Enlarge the reserved set to include all
new leaves. The unreserved maximal points must remain maximal. -/
def decorate (h : Layout P Q A B H D)
    (hs : ∀ x, h.e x ∈ S ↔ x ∈ S) (hm : ∀ x, IsMax x → x ∈ S → Q x) :
    Layout (marks (S := S) P False) (reserved Q) A B H D where
  e := extend h.e hs
  order := preservesOrder_extend hs h.order
  keep := by
    rintro (x | t)
    · exact h.keep x
    exact and_congr_right' (h.keep t)
  reserve := by
    rintro (x | t)
    · exact h.reserve x
    exact Iff.rfl
  move := by
    rintro (x | t) hx
    · exact fun e ↦ h.move x hx (of_injective e)
    exact hx.1.elim
  high := by
    obtain ⟨a, ma, na, qa, pa⟩ := h.high
    refine ⟨of a, ?_, mt isMin_of.mp na, qa, pa⟩
    rintro (x | t) l
    · exact of_le_of.mpr (ma (of_le_of.mp l))
    have e := ma.eq_of_le (of_le_top.mp l)
    exact (qa (hm a ma (e.symm ▸ t.property))).elim
  low := by
    obtain ⟨x, b, c, l, k, mb, mc, ne, qb, pb⟩ := h.low
    exact ⟨of x, of b, of c, l, k, isMin_of.mpr mb, isMin_of.mpr mc,
      fun e ↦ ne (of_injective e), qb, pb⟩
  opens := by
    rintro (x | t) mx px
    · exact h.opens x (fun _ l ↦ of_le_of.mp (mx (of_le_of.mpr l))) px
    exact px.1.elim
  closed := by
    rintro (x | t) mx px
    · exact h.closed x (isMin_of.mp mx) px
    exact px.1.elim
  cwh := by
    rw [← h.cwh]
    constructor
    · exact fun q z x y l k mx px my py ↦ of_injective
        (q (of z) (of x) (of y) l k (isMin_of.mpr mx) px (isMin_of.mpr my) py)
    rintro q z (x | x) (y | y) l k mx px my py
    · exact congrArg of (q ((collapse S).r z) x y ((collapse S).mr l) ((collapse S).mr k)
        (isMin_of.mp mx) px (isMin_of.mp my) py)
    · exact py.1.elim
    · exact px.1.elim
    exact px.1.elim
  kernel := by
    rw [← h.kernel]
    refine ⟨fun q x l ↦ q (of x) (isMin_of.mpr l), ?_⟩
    rintro q (x | t) m
    · exact q x (isMin_of.mp m)
    exact (not_top_le_of t t.val (m (of_le_top.mpr le_rfl))).elim

/-- Carry both predicates along whole columns of a rooted product. -/
def product [OrderBot Y] (h : Layout P Q A B H D) {m : Y} (hm : IsMax m) :
    Layout (fun z : X × Y ↦ P z.1) (fun z ↦ Q z.1) A B H D where
  e := Equiv.prodCongr h.e (Equiv.refl Y)
  order _ _ := and_congr (h.order _ _) Iff.rfl
  keep _ := h.keep _
  reserve _ := h.reserve _
  move _ hx e := h.move _ hx (congrArg Prod.fst e)
  high := by
    obtain ⟨a, ma, na, qa, pa⟩ := h.high
    exact ⟨(a, m), ma.prodMk hm, fun l ↦ na (Prod.isMin_iff.mp l).1, qa, pa⟩
  low := by
    obtain ⟨z, b, c, l, k, mb, mc, ne, qb, pb⟩ := h.low
    exact ⟨(z, ⊥), (b, ⊥), (c, ⊥), ⟨l, le_rfl⟩, ⟨k, le_rfl⟩,
      mb.prodMk isMin_bot, mc.prodMk isMin_bot, fun e ↦ ne (congrArg Prod.fst e), qb, pb⟩
  opens _ u := h.opens _ (Prod.isMax_iff.mp u).1
  closed _ u := h.closed _ (Prod.isMin_iff.mp u).1
  cwh := by
    rw [← h.cwh]
    constructor
    · exact fun hi t a b la lb ma pa mb pb ↦
        congrArg Prod.fst (hi (t, ⊥) (a, ⊥) (b, ⊥)
          ⟨la, le_rfl⟩ ⟨lb, le_rfl⟩ (ma.prodMk isMin_bot) pa (mb.prodMk isMin_bot) pb)
    intro hi t a b la lb ma pa mb pb
    obtain ⟨ha, hm⟩ := Prod.isMin_iff.mp ma
    obtain ⟨hb, hn⟩ := Prod.isMin_iff.mp mb
    exact Prod.ext (hi _ _ _ la.1 lb.1 ha pa hb pb)
      ((le_bot_iff.mp (hm bot_le)).trans (le_bot_iff.mp (hn bot_le)).symm)
  kernel := by
    rw [← h.kernel]
    exact ⟨fun k _ l ↦ k _ (l.prodMk isMin_bot), fun k _ l ↦ k _ (Prod.isMin_iff.mp l).1⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Before any leaves have been added there are no reserved points. -/
theorem of_motion (h : Motion P A B H D C) :
    Nonempty (Layout P (fun _ ↦ False) A B H D) := by
  obtain ⟨e, -, he, hm⟩ := h.move
  obtain ⟨a, ha, na, pa⟩ := h.high
  obtain ⟨x, b, c, l, k, mb, mc, ne, pb⟩ := h.low
  refine ⟨⟨e.toEquiv, preservesOrder_toEquiv e, he, fun _ ↦ Iff.rfl, hm,
    ⟨a, (isOpen_singleton_iff_isMax _).mp ha, mt (isClosed_singleton_iff_isMin _).mpr na,
      id, pa⟩,
    ⟨x, b, c, Topology.IsUpperSet.specializes_iff_le.mp l,
      Topology.IsUpperSet.specializes_iff_le.mp k, (isClosed_singleton_iff_isMin _).mp mb,
      (isClosed_singleton_iff_isMin _).mp mc, ne, id, pb⟩,
    fun _ hx ↦ h.opens _ ((isOpen_singleton_iff_isMax _).mpr hx),
    fun _ hx ↦ h.closed _ ((isClosed_singleton_iff_isMin _).mpr hx), ?_, ?_⟩⟩
  · simpa only [Topology.IsUpperSet.specializes_iff_le, isClosed_singleton_iff_isMin,
      Separated] using h.cwh
  simpa only [isClosed_singleton_iff_isMin] using h.kernel

/-- With at least one reserved point the three fibre sizes can be used. -/
theorem sites (h : Layout P Q A B H D) (hr : ∃ x, Q x ∧ ¬P x)
    (hc : Cuts P ↔ C) : Sites P Q A B H D C False := by
  obtain ⟨a, ma, na, qa, pa⟩ := h.high
  obtain ⟨x, b, c, l, k, mb, mc, ne, qb, pb⟩ := h.low
  refine ⟨hr,
    ⟨a, (isOpen_singleton_iff_isMax _).mpr ma, mt (isClosed_singleton_iff_isMin _).mp na,
      qa, pa⟩,
    ⟨x, b, c, Topology.IsUpperSet.specializes_iff_le.mpr l,
      Topology.IsUpperSet.specializes_iff_le.mpr k, (isClosed_singleton_iff_isMin _).mpr mb,
      (isClosed_singleton_iff_isMin _).mpr mc, ne, qb, pb⟩,
    fun _ hx ↦ h.opens _ ((isOpen_singleton_iff_isMax _).mp hx),
    fun _ hx ↦ h.closed _ ((isClosed_singleton_iff_isMin _).mp hx), ?_, ?_, hc, False.elim,
    fun _ ↦ ⟨toHomeomorph h.e h.order, h.keep, h.reserve, h.move⟩⟩
  · simpa only [Topology.IsUpperSet.specializes_iff_le, isClosed_singleton_iff_isMin,
      Separated] using h.cwh
  simpa only [isClosed_singleton_iff_isMin] using h.kernel

end Layout

end TopologyByExample.FinitePoset.Extended.VariedOrder
