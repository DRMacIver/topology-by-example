/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameBranch
public import TopologyByExample.Theorems.ArtinianFiniteUnitFrame

/-!
# Points retained for marking

Carry the chosen points through products and leaf additions. In the
connected case the two separating points are recognised by clopen
subsets of the corresponding punctured spaces. A final product can
remove all cut points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.FrameOrder

open Set FastCap Decoration FiniteT0 MarkedFibres

/-- A nonconstant predicate on a punctured order that is constant along
each comparable pair. -/
def Separates {X : Type} [PartialOrder X] (a : X) : Prop :=
  ∃ P : X → Prop, (∃ x, x ≠ a ∧ P x) ∧ (∃ x, x ≠ a ∧ ¬ P x) ∧
    ∀ x y, x ≠ a → y ≠ a → x ≤ y → (P x ↔ P y)

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] {a : X}

theorem Separates.disconnected [TopologicalSpace X] [Topology.IsUpperSet X]
    (h : Separates a) : ¬ IsPreconnected ({a}ᶜ : Set X) := by
  rintro hc
  obtain ⟨P, ⟨x, hx, hp⟩, ⟨y, hy, hn⟩, he⟩ := h
  let A := ({a}ᶜ : Set X)
  have hi (z w : A) (hz : Relation.EqvGen (· ≤ ·) z w) : P z ↔ P w := by
    induction hz with
    | rel x y l => exact he x y x.property y.property l
    | refl => exact Iff.rfl
    | symm _ _ _ h => exact h.symm
    | trans _ _ _ _ _ h₁ h₂ => exact h₁.trans h₂
  exact hn ((hi ⟨x, hx⟩ ⟨y, hy⟩ (preconnectedSpace_iff_comparability.mp
    (isPreconnected_iff_preconnectedSpace.mp hc) _ _)).mp hp)

/-- Extending the predicate along the retraction preserves a cut where
no leaf is attached. -/
theorem Separates.decorate {S : Set X} (h : Separates a) (ha : a ∉ S) :
    Separates (of a : Decoration X S) := by
  obtain ⟨P, ⟨x, hx, hp⟩, ⟨y, hy, hn⟩, he⟩ := h
  have ne : ∀ z, z ≠ (of a : Decoration X S) → (collapse S).r z ≠ a := by
    rintro (z | t) h' k
    · exact h' (congrArg of k)
    · exact ha ((show t.val = a from k) ▸ t.property)
  exact ⟨fun z ↦ P ((collapse S).r z), ⟨of x, fun h ↦ hx (of_injective h), hp⟩,
    ⟨of y, fun h ↦ hy (of_injective h), hn⟩,
    fun _ _ h k l ↦ he _ _ (ne _ h) (ne _ k) ((collapse S).mr l)⟩

/-- Deleting a minimum isolates its leaf. -/
theorem separates_min [Nontrivial X] {S : Set X} (h : IsMin a) (ha : a ∈ S) :
    Separates (of a : Decoration X S) := by
  obtain ⟨z, hz⟩ := exists_ne a
  let u : S := ⟨a, ha⟩
  refine ⟨fun x ↦ x = top u, ⟨_, fun he ↦ not_top_le_of u a he.le, rfl⟩,
    ⟨of z, fun he ↦ hz (of_injective he), fun he ↦ not_top_le_of u z he.ge⟩, ?_⟩
  intro x y hx _ l
  constructor
  · rintro rfl
    exact (Decoration.isMax_top _).eq_of_le l |>.symm
  rintro rfl
  cases x with
  | top t => exact congrArg top (top_le_top.mp l)
  | of w => exact (hx (congrArg of (le_antisymm (of_le_top.mp l) (h (of_le_top.mp l))))).elim

/-- Positions for the different fibre sizes, expressed entirely in the order. -/
structure Sites (X : Type) [PartialOrder X] where
  /-- An isolated point. -/
  a : X
  /-- A second isolated point. -/
  u : X
  /-- A third isolated point. -/
  v : X
  /-- A closed point. -/
  b : X
  /-- A second closed point. -/
  c : X
  /-- A third closed point. -/
  t : X
  /-- A point of neither kind. -/
  w : X
  /-- A common upper bound for the first two minima. -/
  r : X
  /-- The selected maxima. -/
  high : IsMax a ∧ IsMax u ∧ IsMax v
  /-- The selected minima. -/
  low : IsMin b ∧ IsMin c ∧ IsMin t
  /-- No clopen singletons. -/
  separate : ∀ x : X, IsMax x → ¬ IsMin x
  /-- Distinct maximal points. -/
  distinct_high : u ≠ a ∧ v ≠ a ∧ u ≠ v
  /-- Distinct minimal points. -/
  distinct_low : c ≠ b ∧ t ≠ b ∧ t ≠ c
  /-- An intermediate point. -/
  middle : ¬ IsMax w ∧ ¬ IsMin w
  /-- The two intersecting principal filters. -/
  above : b ≤ r ∧ c ≤ r

namespace Sites

/-- Express the order conditions topologically. -/
def frame [TopologicalSpace X] [Topology.IsUpperSet X] {C : Prop} (s : Sites X)
    (hc : HasCutPoint X → C) (hs : C → PreconnectedSpace X ∧ Separates s.a ∧ Separates s.b) :
    Frame X C where
  a := s.a
  u := s.u
  v := s.v
  b := s.b
  c := s.c
  t := s.t
  w := s.w
  r := s.r
  opened := by simpa only [isOpen_singleton_iff_isMax] using s.high
  closed := by simpa only [isClosed_singleton_iff_isMin] using s.low
  separate := by simpa only [isOpen_singleton_iff_isMax, isClosed_singleton_iff_isMin]
      using s.separate
  distinct_open := s.distinct_high
  distinct_closed := s.distinct_low
  middle := by simpa only [isOpen_singleton_iff_isMax, isClosed_singleton_iff_isMin]
      using s.middle
  above := ⟨Topology.IsUpperSet.specializes_iff_le.mpr s.above.1,
    Topology.IsUpperSet.specializes_iff_le.mpr s.above.2⟩
  cuts := hc
  cut_at h := ⟨(hs h).1, (hs h).2.1.disconnected, (hs h).2.2.disconnected⟩

theorem all_min (s : Sites X) (x : X) (h : IsMin x) : ¬ IsMax x :=
  fun k ↦ s.separate x k h

theorem disjoint_decoration (s : Sites X) {S : Set X} :
    ∀ x : Decoration X S, IsMax x → ¬ IsMin x := by
  rintro (x | t) h k
  · exact s.separate x (fun _ l ↦ of_le_of.mp (h (of_le_of.mpr l))) (isMin_of.mp k)
  exact not_top_le_of t t.val (k (of_le_top.mpr le_rfl))

theorem middle_decoration (s : Sites X) {S : Set X} :
    ¬ IsMax (of s.w : Decoration X S) ∧ ¬ IsMin (of s.w : Decoration X S) :=
  ⟨fun h ↦ s.middle.1 (fun _ l ↦ of_le_of.mp (h (of_le_of.mpr l))),
    fun h ↦ s.middle.2 (isMin_of.mp h)⟩

/-- When every old point receives a leaf use the three leaves over the old maxima. -/
def single (s : Sites X) : Sites (Single.Space X) where
  a := top ⟨s.a, trivial⟩
  u := top ⟨s.u, trivial⟩
  v := top ⟨s.v, trivial⟩
  b := of s.b
  c := of s.c
  t := of s.t
  w := of s.w
  r := of s.r
  high := ⟨isMax_top _, isMax_top _, isMax_top _⟩
  low := ⟨isMin_of.mpr s.low.1, isMin_of.mpr s.low.2.1, isMin_of.mpr s.low.2.2⟩
  separate := s.disjoint_decoration
  distinct_high := ⟨fun h ↦ s.distinct_high.1 (congrArg Subtype.val (top.inj h)),
    fun h ↦ s.distinct_high.2.1 (congrArg Subtype.val (top.inj h)),
    fun h ↦ s.distinct_high.2.2 (congrArg Subtype.val (top.inj h))⟩
  distinct_low := ⟨fun h ↦ s.distinct_low.1 (of_injective h),
    fun h ↦ s.distinct_low.2.1 (of_injective h), fun h ↦ s.distinct_low.2.2 (of_injective h)⟩
  middle := s.middle_decoration
  above := s.above

theorem maximal {x : X} (h : IsMax x) : IsMax (of x : Semiregularization X) := by
  rintro (y | t) l
  · exact of_le_of.mpr (h (of_le_of.mp l))
  exact (t.property ((h.eq_of_le (of_le_top.mp l)) ▸ h)).elim

/-- The old maxima are unchanged when leaves are attached only at nonmaxima. -/
def semi (s : Sites X) : Sites (Semiregularization X) where
  a := of s.a
  u := of s.u
  v := of s.v
  b := of s.b
  c := of s.c
  t := of s.t
  w := of s.w
  r := of s.r
  high := ⟨maximal s.high.1, maximal s.high.2.1, maximal s.high.2.2⟩
  low := ⟨isMin_of.mpr s.low.1, isMin_of.mpr s.low.2.1, isMin_of.mpr s.low.2.2⟩
  separate := s.disjoint_decoration
  distinct_high := ⟨fun h ↦ s.distinct_high.1 (of_injective h),
    fun h ↦ s.distinct_high.2.1 (of_injective h), fun h ↦ s.distinct_high.2.2 (of_injective h)⟩
  distinct_low := ⟨fun h ↦ s.distinct_low.1 (of_injective h),
    fun h ↦ s.distinct_low.2.1 (of_injective h), fun h ↦ s.distinct_low.2.2 (of_injective h)⟩
  middle := s.middle_decoration
  above := s.above

/-- Carry minima on the root layer and maxima on any common maximal layer. -/
def product [OrderBot Y] (s : Sites X) {m : Y} (hm : IsMax m) : Sites (X × Y) where
  a := (s.a, m)
  u := (s.u, m)
  v := (s.v, m)
  b := (s.b, ⊥)
  c := (s.c, ⊥)
  t := (s.t, ⊥)
  w := (s.w, ⊥)
  r := (s.r, ⊥)
  high := ⟨s.high.1.prodMk hm, s.high.2.1.prodMk hm, s.high.2.2.prodMk hm⟩
  low := ⟨s.low.1.prodMk isMin_bot, s.low.2.1.prodMk isMin_bot, s.low.2.2.prodMk isMin_bot⟩
  separate _ h k := s.separate _ (Prod.isMax_iff.mp h).1 (Prod.isMin_iff.mp k).1
  distinct_high := ⟨fun h ↦ s.distinct_high.1 (congrArg Prod.fst h),
    fun h ↦ s.distinct_high.2.1 (congrArg Prod.fst h),
    fun h ↦ s.distinct_high.2.2 (congrArg Prod.fst h)⟩
  distinct_low := ⟨fun h ↦ s.distinct_low.1 (congrArg Prod.fst h),
    fun h ↦ s.distinct_low.2.1 (congrArg Prod.fst h),
    fun h ↦ s.distinct_low.2.2 (congrArg Prod.fst h)⟩
  middle := ⟨fun h ↦ s.middle.1 (Prod.isMax_iff.mp h).1,
    fun h ↦ s.middle.2 (Prod.isMin_iff.mp h).1⟩
  above := ⟨⟨s.above.1, le_rfl⟩, ⟨s.above.2, le_rfl⟩⟩

end Sites

end TopologyByExample.FinitePoset.Extended.FrameOrder
