/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionBase

/-!
# Order tests for marked motions

Record endpoint and separation information on the marked poset. These
tests suffice to construct a space with uniform nonsingleton fibres over
the unmarked points, with all the requested properties of the action.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FiniteT0 MarkedFibres

/-- No two marked minima have a common upper bound. -/
def Separated {X : Type} [PartialOrder X] (P : X → Prop) : Prop :=
  ∀ x y z : X, y ≤ x → z ≤ x → IsMin y → P y → IsMin z → P z → y = z

/-- The marks witnessing a choice of endpoint, separation and kernel data. -/
structure Marks {X : Type} [PartialOrder X] (P : X → Prop) (A B H D : Prop) : Prop where
  /-- The marked set is nonempty. -/
  present : ∃ x, P x
  /-- At least one point has a nonsingleton fibre. -/
  omitted : ∃ x, ¬ P x
  /-- The two kinds of endpoints do not overlap. -/
  separate : ∀ x : X, IsMax x → ¬ IsMin x
  /-- Marked isolated points. -/
  high : (∃ x, IsMax x ∧ P x) ↔ A
  /-- Marked closed points. -/
  low : (∃ x, IsMin x ∧ P x) ↔ B
  /-- Two distinct closed points with a common generisation. -/
  conflict : ∃ x b c : X, b ≤ x ∧ c ≤ x ∧ IsMin b ∧ IsMin c ∧ c ≠ b ∧ (B → P b)
  /-- The separation condition on marked minima. -/
  cwh : Separated P ↔ H
  /-- Exactly when the marked minima exhaust the minimal points. -/
  kernel : (∀ x : X, IsMin x → P x) ↔ D

/-- There is a marked cut point. -/
def Cuts {X : Type} [TopologicalSpace X] (P : X → Prop) : Prop :=
  PreconnectedSpace X ∧ ∃ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∧ P x

/-- An actual finite quotient with all the tests for realising the given
combination of properties. The first two Boolean parameters denote pointed
contractions and semiregularity. The six propositions denote isolated and
closed points, collectionwise Hausdorffness, the D-space property, cut
points and, optionally, control of the action on doubletons. -/
def Model (r : Slices.Row 32) (p s : Bool) (A B H D C L : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X) (P : X → Prop),
    Body X r p s ∧ Motion P A B H D C ∧ (L → Controlled P)

variable {X Y : Type} [PartialOrder X] [PartialOrder Y]
  {P : X → Prop} {L A B H D C : Prop} {r : Slices.Row 32} {p s : Bool}

/-- Mark every point of the column over a marked point. The minimal
points are exactly the minimal points of the original order at height zero. -/
theorem Marks.product [OrderBot Y] (h : Marks P A B H D) {m : Y} (hm : IsMax m) :
    Marks (fun z : X × Y ↦ P z.1) A B H D := by
  obtain ⟨x, hx⟩ := h.present
  obtain ⟨y, hy⟩ := h.omitted
  obtain ⟨z, b, c, l, k, mb, mc, ne, hb⟩ := h.conflict
  refine ⟨⟨(x, ⊥), hx⟩, ⟨(y, ⊥), hy⟩,
    fun _ hz k ↦ h.separate _ (Prod.isMax_iff.mp hz).1 (Prod.isMin_iff.mp k).1,
    ?_, ?_, ⟨(z, ⊥), (b, ⊥), (c, ⊥), ⟨l, le_rfl⟩, ⟨k, le_rfl⟩,
      mb.prodMk isMin_bot, mc.prodMk isMin_bot, fun e ↦ ne (congrArg Prod.fst e), hb⟩, ?_, ?_⟩
  · rw [← h.high]
    exact ⟨fun ⟨_, l, hp⟩ ↦ ⟨_, (Prod.isMax_iff.mp l).1, hp⟩,
      fun ⟨_, l, hp⟩ ↦ ⟨_, l.prodMk hm, hp⟩⟩
  · rw [← h.low]
    exact ⟨fun ⟨_, l, hp⟩ ↦ ⟨_, (Prod.isMin_iff.mp l).1, hp⟩,
      fun ⟨_, l, hp⟩ ↦ ⟨_, l.prodMk isMin_bot, hp⟩⟩
  · rw [← h.cwh]
    constructor
    · exact fun hi t a b la lb ma pa mb pb ↦
      congrArg Prod.fst (hi (t, ⊥) (a, ⊥) (b, ⊥)
        ⟨la, le_rfl⟩ ⟨lb, le_rfl⟩ (ma.prodMk isMin_bot) pa (mb.prodMk isMin_bot) pb)
    intro hi t a b la lb ma pa mb pb
    obtain ⟨ha, hm⟩ := Prod.isMin_iff.mp ma
    obtain ⟨hb, hn⟩ := Prod.isMin_iff.mp mb
    exact Prod.ext (hi _ _ _ la.1 lb.1 ha pa hb pb)
      ((le_bot_iff.mp (hm bot_le)).trans (le_bot_iff.mp (hn bot_le)).symm)
  rw [← h.kernel]
  exact ⟨fun k _ l ↦ k _ (l.prodMk isMin_bot), fun k _ l ↦ k _ (Prod.isMin_iff.mp l).1⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]

theorem Body.four (f : Body X r p s) (h : Marks P A B H D) : 4 ≤ Cardinal.mk X := by
  have ne := f.not_extremal
  rw [extremallyDisconnected_iff_unique_maximum_above] at ne
  push Not at ne
  obtain ⟨_, u, v, mu, mv, _, _, uv⟩ := ne
  obtain ⟨_, b, c, _, _, mb, mc, bc, _⟩ := h.conflict
  have ub := h.separate u mu
  have vb := h.separate v mv
  have he : u ∉ ({v, b, c} : Set X) := by
    simp only [mem_insert_iff, mem_singleton_iff]
    grind
  have hf : v ∉ ({b, c} : Set X) := by
    simp only [mem_insert_iff, mem_singleton_iff]
    grind
  have ht := ncard_le_ncard (subset_univ ({u, v, b, c} : Set X))
  rw [ncard_insert_of_notMem he, ncard_insert_of_notMem hf, ncard_pair bc.symm,
    ncard_univ] at ht
  rw [← Nat.cast_card]
  exact_mod_cast ht

/-- Pass from the order formulation to a marked quotient suitable for
applying the fibre construction. -/
theorem Body.model (f : Body X r p s) (a : Action P L) (h : Marks P A B H D)
    (hc : Cuts P ↔ C) : Model r p s A B H D C L := by
  obtain ⟨x, hx⟩ := h.present
  obtain ⟨z, b, c, l, k, mb, mc, ne, hb⟩ := h.conflict
  have high : ∃ y, IsMax y ∧ (A → P y) := by
    by_cases ha : A
    · obtain ⟨y, hy, h'⟩ := h.high.mpr ha
      exact ⟨y, hy, fun _ ↦ h'⟩
    obtain ⟨y, _, my⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := x) trivial
    exact ⟨_, fun _ l ↦ my.2 trivial l, fun h ↦ (ha h).elim⟩
  obtain ⟨y, hy, hA⟩ := high
  refine ⟨X, inferInstance, inferInstance, t0Space_of_isUpperSet, P, f, ?_, a.controlled⟩
  refine ⟨f.four h, h.omitted,
    ⟨toHomeomorph a.e a.order, fun he ↦ a.move x hx (DFunLike.congr_fun he x), a.keep, a.move⟩,
    ⟨y, (isOpen_singleton_iff_isMax y).mpr hy,
      fun k ↦ h.separate y hy ((isClosed_singleton_iff_isMin _).mp k), hA⟩,
    ⟨z, b, c, Topology.IsUpperSet.specializes_iff_le.mpr l,
      Topology.IsUpperSet.specializes_iff_le.mpr k, (isClosed_singleton_iff_isMin _).mpr mb,
      (isClosed_singleton_iff_isMin _).mpr mc, ne, hb⟩,
    fun _ k t ↦ h.high.mp ⟨_, (isOpen_singleton_iff_isMax _).mp k, t⟩,
    fun _ k t ↦ h.low.mp ⟨_, (isClosed_singleton_iff_isMin _).mp k, t⟩, ?_, ?_, hc⟩
  · simpa only [Topology.IsUpperSet.specializes_iff_le, isClosed_singleton_iff_isMin,
      Separated] using h.cwh
  simpa only [isClosed_singleton_iff_isMin] using h.kernel

end TopologyByExample.FinitePoset.Extended.Moving
