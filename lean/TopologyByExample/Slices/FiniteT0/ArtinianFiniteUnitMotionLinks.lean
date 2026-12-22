/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionArmModels
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Extending every branch at its minimum

Add an upper leaf to every minimum, then a lower leaf under each such
upper leaf. A marked minimum now has a second marked minimum with a
common upper bound. Both steps preserve the bound of two minima per
principal ideal when it holds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FrameOrder FiniteT0

variable {X : Type} [PartialOrder X] {P : X → Prop} {L A : Prop}

/-- When control is optional one may keep only the marked minima. -/
def Action.trim (e : Action P L) (ha : L → A) :
    Action (fun x ↦ P x ∧ (IsMin x ∨ A)) L where
  e := e.e
  order := e.order
  twice := e.twice
  keep x := and_congr (e.keep x) (or_congr_left
    (isMax_apply_iff_of_preservesOrder (P := Xᵒᵈ) (σ := e.e)
      (fun x y ↦ e.order y x) (OrderDual.toDual x)))
  move x h := e.move x h.1
  support l x h := e.support l x fun k ↦ h ⟨k, Or.inr (ha l)⟩
  orbit := e.orbit

/-- The action on the dual order. -/
def Action.dual (e : Action P L) :
    Action (fun x : Xᵒᵈ ↦ P (OrderDual.ofDual x)) L where
  e := e.e
  order x y := e.order y x
  twice x := e.twice x
  keep x := e.keep x
  move x := e.move x
  support l x := e.support l x
  orbit l f hf x := e.orbit l f (fun u v ↦ hf v u) x

namespace Links

/-- One new maximum above every old minimum. -/
abbrev Up (X : Type) [PartialOrder X] := Decoration X {x | IsMin x}

/-- The new upper leaves. -/
def chosen : Up X → Prop
  | of _ => False
  | top _ => True

theorem new_max (u : Up X) : chosen u → IsMax u := by
  cases u with
  | of _ => exact False.elim
  | top t => exact fun _ ↦ isMax_top t

theorem single (u : Up X) : chosen u → ∃ b, ∀ z, z < u → z = b := by
  cases u with
  | of _ => exact False.elim
  | top t =>
    refine fun _ ↦ ⟨of t.val, ?_⟩
    rintro (z | v) l
    · exact congrArg of (le_antisymm (of_le_top.mp l.le) (t.property (of_le_top.mp l.le)))
    exact (l.ne (congrArg top (top_le_top.mp l.le))).elim

theorem no_up (hn : ∀ x : X, IsMax x → ¬ IsMin x) : NoBeat (Up X)ᵒᵈ := by
  intro p hp
  change Up X at p
  cases p with
  | top t => exact (not_top_le_of t t.val
      ((show IsMin (top t : Up X) from hp) (of_le_top.mpr le_rfl))).elim
  | of x =>
    have hx := isMin_of.mp (show IsMin (of x : Up X) from hp)
    rintro ⟨q, hq, hg⟩
    change Up X at q
    cases q with
    | top t =>
      obtain ⟨u, hu⟩ := not_isMax_iff.mp (fun h ↦ hn x h hx)
      exact not_top_le_of t u (hg (OrderDual.toDual (of u))
        (lt_of_le_not_ge hu.le hu.not_ge))
    | of y =>
      let t : {x : X | IsMin x} := ⟨x, hx⟩
      have l : (of x : Up X) < top t :=
        lt_of_le_not_ge (of_le_top.mpr le_rfl) (not_top_le_of t x)
      exact hq.not_ge (of_le_of.mpr (of_le_top.mp (hg (OrderDual.toDual (top t)) l)))

theorem no_old_beat (hb : NoBeat X) (u : Up X) :
    ¬ chosen u → IsMax u → ¬ IsDownBeatPoint u := by
  cases u with
  | top _ => exact fun h ↦ (h trivial).elim
  | of x =>
    intro _ m
    rintro ⟨y | t, l, g⟩
    · exact hb x (fun _ k ↦ of_le_of.mp (m (of_le_of.mpr k)))
        ⟨y, lt_of_le_not_ge l.le l.not_ge,
          fun z k ↦ g (of z) (lt_of_le_not_ge k.le k.not_ge)⟩
    exact not_top_le_of t x l.le

/-- The final two-edge additions at all minima. -/
abbrev Space (X : Type) [PartialOrder X] := Arms (chosen (X := X))

/-- Each added point inherits the mark of its attachment site. -/
def mark (P : X → Prop) (z : Space X) : Prop :=
  marks (S := sites (chosen (X := X)))
    (fun u ↦ marks P True (OrderDual.ofDual u)) True (OrderDual.toDual z)

theorem separate (hn : ∀ x : X, IsMax x → ¬ IsMin x) (u : Up X) :
    IsMax u → ¬ IsMin u := by
  cases u with
  | of x => exact fun m k ↦ hn x (fun _ l ↦ m (of_le_of.mpr l)) (isMin_of.mp k)
  | top t => exact fun _ k ↦ not_top_le_of t t.val (k (of_le_top.mpr le_rfl))

theorem no_beat (hn : ∀ x : X, IsMax x → ¬ IsMin x) (hb : NoBeat X) :
    NoBeat (Space X) :=
  Arms.noBeat (separate hn) (no_old_beat hb)

theorem min_iff (e : Action P L) (x : X) : IsMin (e.e x) ↔ IsMin x :=
  isMax_apply_iff_of_preservesOrder e.dual.order (OrderDual.toDual x)

/-- Extend the original action along both of the decorations. -/
def action (e : Action P L) (hn : ∀ x : X, IsMax x → ¬ IsMin x)
    (hb : NoBeat X) : Action (mark P) L := by
  let a : Action (marks (S := {x | IsMin x}) P True) L :=
    e.decorate (min_iff e) (fun _ ↦ hb) (fun _ ↦ trivial)
  have k (x : (Up X)ᵒᵈ) : a.dual.e x ∈ sites chosen ↔ x ∈ sites chosen := by
    change Up X at x
    cases x <;> exact Iff.rfl
  exact (a.dual.decorate k (fun _ ↦ no_up hn) (fun _ ↦ trivial)).dual

theorem tests (h : Marks P True True True False) :
    Marks (fun x ↦ mark P x ∧ (IsMin x ∨ A)) A True False False := by
  let u := chosen (X := X)
  obtain ⟨x, m, px⟩ := h.low.mpr trivial
  let t : {x : X | IsMin x} := ⟨x, m⟩
  let w := Arms.old u (of x)
  let y := Arms.old u (top t)
  let i : sites u := ⟨OrderDual.toDual (top t), trivial⟩
  let z := Arms.foot i
  have g := separate h.separate
  have mw : IsMin w := (Arms.min_old new_max g).mpr (isMin_of.mpr m)
  have my : IsMax y := Arms.max_old.mpr (isMax_top t)
  have mz : IsMin z := Arms.minimum i
  have lw : w ≤ y := of_le_top.mpr le_rfl
  have lz : z ≤ y := (Arms.lt i).le
  have ne : z ≠ w := fun k ↦ Arms.not_le _ i k.ge
  have pw : mark P w ∧ (IsMin w ∨ A) := ⟨px, Or.inl mw⟩
  have pz : mark P z ∧ (IsMin z ∨ A) := ⟨⟨trivial, trivial, px⟩, Or.inl mz⟩
  have nn (v : Space X) : IsMax v → ¬ IsMin v := by
    revert v
    apply Arms.cases
    · exact fun _ hv k ↦ g _ (Arms.max_old.mp hv) ((Arms.min_old new_max g).mp k)
    exact fun j hv ↦ ((Arms.lt j).not_ge (hv (Arms.lt j).le)).elim
  have hm := h.kernel.not.mpr id
  push Not at hm
  obtain ⟨v, mv, nv⟩ := hm
  have ov := (Arms.min_old new_max g).mpr (isMin_of.mpr mv)
  refine ⟨⟨w, pw⟩, ⟨Arms.old u (of v), fun k ↦ nv k.1⟩, nn, ?_,
    iff_true_intro ⟨w, mw, pw⟩, ⟨y, w, z, lw, lz, mw, mz, ne, fun _ ↦ pw⟩,
    iff_false_intro (fun k ↦ ne (k y z w lz lw mz pz mw pw)),
    iff_false_intro (fun k ↦ nv (k _ ov).1)⟩
  exact ⟨fun ⟨v, hv, _, j⟩ ↦ j.resolve_left (nn v hv),
    fun ha ↦ ⟨y, my, ⟨trivial, px⟩, Or.inr ha⟩⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  {r : Slices.Row 32} {p s a c l : Bool}

/-- The extended branches retain all old homotopy data. -/
theorem model (f : Body X r p false) (e : Action P (l = true)) (h : Marks P True True True False)
    (hb : NoBeat X) (ha : l = true → a = true) (hc : c = true → r 13 = true) :
    Model r p s (a = true) True False False (c = true) (l = true) := by
  classical
  let : TopologicalSpace (Space X) := Topology.upperSet _
  let : Topology.IsUpperSet (Space X) := ⟨rfl⟩
  have f' := f.decorate (S := {x | IsMin x}) decide_eq_true_iff.symm
  obtain ⟨x, mx, _⟩ := h.low.mpr trivial
  let t : {x : X | IsMin x} := ⟨x, mx⟩
  have g := Arms.body f' new_max (separate h.separate) single (x := top t) trivial
  let e' := (action e h.separate hb).trim ha
  exact g.leaves e' (tests h) id (fun _ ↦ no_beat h.separate hb) ha hc s

end Links

variable {r : Slices.Row 32} {p s a c l : Bool}

/-- The crossed branches can be used whenever the presence of marked
minima is required but need not be universal. -/
theorem Base.links (f : Base r p) (hc : c = true → r 13 = true)
    (ha : l = true → a = true) :
    Model r p s (a = true) True False False (c = true) (l = true) := by
  classical
  obtain ⟨U, _, _, _, _, g, hb, hd, hn⟩ := f
  have n := g.not_normal
  rw [normalSpace_iff_unique_minimum_below] at n
  push Not at n
  obtain ⟨z, u, v, mu, mv, uz, vz, uv⟩ := n
  let : TopologicalSpace (Canopy u) := Topology.upperSet _
  let : Topology.IsUpperSet (Canopy u) := ⟨rfl⟩
  let Q := Canopy.mark u
  let : TopologicalSpace (Arms Q) := Topology.upperSet _
  let : Topology.IsUpperSet (Arms Q) := ⟨rfl⟩
  have g' := Canopy.body (Body.of_form g) mu decide_eq_true_iff.symm
  have h' := (Canopy.marks (b := u) hn mu mv uz vz uv).separate
  let w := Canopy.apex u true
  have hw : Q w := trivial
  have g'' := Arms.body g' Canopy.high h' (fun x k ↦ ⟨_, Canopy.unique mu x k⟩) hw
  have ht : NoBeat (Canopy u)ᵒᵈ := Fork.noBeat hd (fun _ k j ↦ hn _ j k)
  have hh : NoBeat (Arms Q) := Arms.noBeat h' (Canopy.no_old_beat hb)
  have mw : IsMin (Canopy.old u u) := Canopy.min_old.mpr mu
  have lw : Canopy.old u u ≤ w := (Canopy.lt u true).le
  let e := Arms.action (Canopy.action (L := l = true) hb g.rigid u) (fun _ ↦ ht)
    (A := True) (B := True) (fun _ ↦ trivial) (fun _ ↦ trivial)
  have h := Arms.marks (A := True) (B := True) Canopy.high h'
    (Or.inr trivial) mw lw hw
  exact Links.model g'' e h hh ha hc

/-- Packed certificate for the extended branches. -/
theorem linksWord {w : ℕ} (h : Pointed (wordRow32 w) false false p)
    (ht : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true ∧
      (c = true → w.testBit 13 = true) ∧ (l = true → a = true)) :
    Certified w p s a true false false c l := by
  simpa [Certified] using (base h ht.1 ht.2.1 ht.2.2.1).links (s := s)
    ht.2.2.2.1 ht.2.2.2.2

end TopologyByExample.FinitePoset.Extended.Moving
