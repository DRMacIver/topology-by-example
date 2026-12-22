/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionArms

/-!
# Moving marks with disjoint least neighbourhoods at the closed points

Attach two branches of length two at the same original minimum. The
motion exchanges the branches, whose new minima have disjoint least
neighbourhoods. The two new maxima also separate the order. In the
absence of marked minima they supply the desired cut points directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FrameOrder FiniteT0

variable {X : Type} [PartialOrder X] {P : X → Prop}
  {r : Slices.Row 32} {p s a b c l : Bool}

private theorem high_only (h : Marks P True False True False) :
    Marks (marks (S := {x | ¬ IsMax x}) P False) True False True False := by
  let S := {x : X | ¬ IsMax x}
  obtain ⟨x, mx, px⟩ := h.high.mpr trivial
  obtain ⟨z, b, u, lb, lu, mb, mu, ne, _⟩ := h.conflict
  have nb : ¬ marks (S := S) P False (of b) := fun k ↦ h.low.mp ⟨b, mb, k⟩
  have closed (w : Decoration X S) (m : IsMin w) : ¬ marks P False w := by
    cases w with
    | of w => exact fun k ↦ h.low.mp ⟨_, isMin_of.mp m, k⟩
    | top t => exact fun k ↦ k.1
  refine ⟨⟨of x, px⟩, ⟨_, nb⟩, ?_, iff_true_intro ⟨of x, Sites.maximal mx, px⟩,
    iff_false_intro (fun ⟨_, k, j⟩ ↦ closed _ k j),
    ⟨of z, of b, of u, lb, lu, isMin_of.mpr mb, isMin_of.mpr mu,
      fun k ↦ ne (of_injective k), False.elim⟩, iff_true_intro
      (fun _ _ _ _ _ m k ↦ (closed _ m k).elim),
    iff_false_intro (fun k ↦ nb (k _ (isMin_of.mpr mb)))⟩
  rintro (w | t) mw l
  · exact h.separate w (fun _ k ↦ of_le_of.mp (mw (of_le_of.mpr k))) (isMin_of.mp l)
  exact not_top_le_of t t.val (l (of_le_top.mpr le_rfl))

private theorem high_cut [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
    (f : Body X r p false) (e : Action P False) (h : Marks P True False True False)
    {x : X} (mx : IsMax x) (hx : P x) (k : Separates x) (hc : r 13 = true) :
    Model r p s True False True False True False := by
  cases s with
  | false =>
    exact f.model e h (iff_true_intro ⟨f.connected.mpr hc, x, k.disconnected, hx⟩)
  | true =>
    have f' := f.decorate (S := {x | ¬ IsMax x}) (t := true)
      (iff_of_true Semiregularization.semiregularSpace rfl)
    let e' := e.decorate (S := {x | ¬ IsMax x}) (A := False)
      (fun z ↦ not_congr (isMax_apply_iff_of_preservesOrder e.order z))
      False.elim id
    exact f'.model e' (high_only h) (iff_true_intro
      ⟨f'.connected.mpr hc, of x, (k.decorate (S := {z | ¬ IsMax z})
        (fun j ↦ j mx)).disconnected, hx⟩)

namespace Canopy

variable {u : X}

theorem high (x : Canopy u) : mark u x → IsMax x := by
  revert x
  apply cases
  · exact fun _ k ↦ False.elim k
  exact fun _ _ ↦ max _ _

theorem unique (mu : IsMin u) (x : Canopy u) :
    mark u x → ∀ z, z < x → z = old u u := by
  revert x
  apply cases
  · exact fun _ k ↦ False.elim k
  intro i _ z l
  exact le_antisymm (below l) (min_old.mpr mu (below l))

theorem no_old_beat (hb : NoBeat X) (x : Canopy u) :
    ¬ mark u x → IsMax x → ¬ IsDownBeatPoint x := by
  revert x
  apply cases
  · intro x _ m
    rintro ⟨z, l, g⟩
    revert z
    apply cases
    · exact fun y l g ↦ hb x (max_old.mp m).1 ⟨y, lt_of_le_not_ge l.le l.not_ge,
        fun z k ↦ g (old u z) (lt_of_le_not_ge k.le k.not_ge)⟩
    exact fun i l ↦ (not_le _ i l.le).elim
  exact fun _ k ↦ (k trivial).elim

end Canopy

/-- The two branches give the required disjointness, even in
dimension at most one. -/
theorem Base.arms (f : Base r p) (hc : c = true → r 13 = true)
    (ha : l = true → a = true) (he : b = false → a = true ∧ c = true ∧ l = false) :
    Model r p s (a = true) (b = true) True False (c = true) (l = true) := by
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
  cases b with
  | true =>
    let e := Arms.action (Canopy.action (L := l = true) hb g.rigid u) (fun _ ↦ ht)
      (A := a = true) (B := True) ha (fun _ ↦ trivial)
    have h := Arms.marks (A := a = true) (B := True) Canopy.high h'
      (Or.inr trivial) mw lw hw
    simpa only [eq_self_iff_true] using g''.leaves e h id (fun _ ↦ hh) ha hc s
  | false =>
    obtain ⟨rfl, rfl, rfl⟩ := he rfl
    let e := Arms.action (Canopy.action (L := False) hb g.rigid u) (fun _ ↦ ht)
      (A := True) (B := False) False.elim id
    have h := Arms.marks (A := True) (B := False) Canopy.high h'
      (Or.inl trivial) mw lw hw
    have k := Arms.separates Canopy.high w hw (Canopy.lt u true).ne
    simpa using high_cut (s := s) g'' e h (Arms.max_old.mpr (Canopy.max u true))
      ⟨trivial, hw⟩ k (hc rfl)

/-- Packed certificate for the two branches. -/
theorem armsWord {w : ℕ} (h : Pointed (wordRow32 w) false false p)
    (ht : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true ∧
      (c = true → w.testBit 13 = true) ∧ (l = true → a = true) ∧
      (b = false → a = true ∧ c = true ∧ l = false)) :
    Certified w p s a b true false c l := by
  simpa [Certified] using (base h ht.1 ht.2.1 ht.2.2.1).arms (s := s)
    ht.2.2.2.1 ht.2.2.2.2.1 ht.2.2.2.2.2

end TopologyByExample.FinitePoset.Extended.Moving
