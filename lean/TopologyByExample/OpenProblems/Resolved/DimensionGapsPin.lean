/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsRelative
import Mathlib.Tactic

/-!
# Forcing a prescribed image on a marked set

Modify a pullback by keeping a single point over each marked vertex.
One projection admits guarded assignments because the map is constant
near the marks. For the other use an untouched copy of a graph with
a preferred lift, then move labels within fibers.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A B R D : Graph}

/-- A map with an untouched subgraph and connected fibers even after pinning. -/
structure Spare (p : CEpi R A) (H : R.V → Prop) (a : A.V) : Prop where
  /-- All neighbors of marked vertices map to the designated vertex. -/
  fixed : ∀ x, H x → ∀ y, R.adj x y → p y = a
  /-- Each fiber is connected with or without the marked vertices. -/
  joined : ∀ y (keep : Prop), Joined R (fun x ↦ p x = y ∧ (H x → keep))
  /-- A copy with preferred lifts avoids every marked vertex. -/
  free : ∃ (D : Graph) (t : CEpi D A) (i : D.V → R.V), Core t ∧
    (∀ x, p (i x) = t x) ∧ (∀ x, ¬ H (i x)) ∧ ∀ x y, D.adj x y → R.adj (i x) (i y)

variable {p : CEpi R A} {H : R.V → Prop} {a : A.V}

/-- Use the untouched subgraph to choose preferred lifts. -/
theorem Spare.core (hp : Spare p H a) : Core p := by
  obtain ⟨D, t, i, ⟨s, hs, hl⟩, hi, -, he⟩ := hp.free
  refine ⟨i ∘ s, fun x ↦ (hi _).trans (hs x), fun g hg r hr ↦ ?_⟩
  obtain ⟨l, ⟨δ, hδ, h⟩, e, c⟩ := hl g hg r hr
  exact ⟨i ∘ l, ⟨δ, hδ, fun x y hxy ↦ he _ _ (h x y hxy)⟩,
    fun x ↦ (hi _).trans (e x), fun x hx ↦ congrArg i (c x hx)⟩

private theorem span_exists (hp : Spare p H a) (f : CEpi B A) (b : B.V) (hb : f b = a) :
    ∃ S : Span R B, ∀ x y, S.R x y ↔ p x = f y ∧ (H x → y = b) := by
  obtain ⟨D, t, i, -, hi, no, he⟩ := hp.free
  refine ⟨{
    R := fun x y ↦ p x = f y ∧ (H x → y = b)
    left := ?_
    right := ?_
    row := ?_
    col := fun y ↦ hp.joined (f y) (y = b) }, fun _ _ ↦ Iff.rfl⟩
  · intro x y h
    by_cases m : H x ∨ H y
    · have hx : p x = a := m.elim (fun k ↦ hp.fixed _ k x (R.refl _))
        (fun k ↦ hp.fixed _ k x (R.symm h))
      have hy : p y = a := m.elim (fun k ↦ hp.fixed _ k y h)
        (fun k ↦ hp.fixed _ k y (R.refl _))
      exact ⟨b, b, ⟨hx.trans hb.symm, fun _ ↦ rfl⟩, ⟨hy.trans hb.symm, fun _ ↦ rfl⟩,
        B.refl _⟩
    obtain ⟨u, v, hu, hv, huv⟩ := f.lift _ _ (p.hom h)
    exact ⟨u, v, ⟨hu.symm, fun k ↦ (m (.inl k)).elim⟩,
      ⟨hv.symm, fun k ↦ (m (.inr k)).elim⟩, huv⟩
  · intro x y h
    obtain ⟨u, v, hu, hv, huv⟩ := t.lift _ _ (f.hom h)
    exact ⟨i u, i v, ⟨(hi u).trans hu, fun k ↦ (no _ k).elim⟩,
      ⟨(hi v).trans hv, fun k ↦ (no _ k).elim⟩, he _ _ huv⟩
  · intro x P e y z hy hz
    by_cases hx : H x
    · rw [hy.2 hx, hz.2 hx]
    exact f.fibers (p x) P
      (fun u v hu hv ↦ e u v ⟨hu.symm, fun k ↦ (hx k).elim⟩
        ⟨hv.symm, fun k ↦ (hx k).elim⟩) y z hy.1.symm hz.1.symm

private theorem pin_left (hp : Spare p H a) {f : CEpi B A} (hf : Relative f)
    (b : B.V) (hb : f b = a) (S : Span R B)
    (eq : ∀ x y, S.R x y ↔ p x = f y ∧ (H x → y = b)) : Relative S.p := by
  intro g hg u r hr hu
  obtain ⟨δ, hδ, adj⟩ := hg
  let v (z : Q) (y : B.V) := (H (g z) ∧ y = b) ∨ ∃ w, u z w ∧ S.q w = y
  have comp : Fine A (p ∘ g) := ⟨δ, hδ, fun x y h ↦ p.hom (adj x y h)⟩
  have hv : Guard (A := B) (B := A) f (p ∘ g) v (min δ r) := by
    intro z y hy z' hz
    obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hz
    rcases hy with ⟨hm, rfl⟩ | ⟨w, hw, rfl⟩
    · refine ⟨(hp.fixed _ hm _ (adj _ _ h₁)).trans hb.symm, ?_⟩
      rintro y' (⟨_, rfl⟩ | ⟨w, hw, rfl⟩)
      · rfl
      exact ((eq _ _).mp (S.mem w)).2 (show H (S.p w) from
        (hu z' w hw z (by rwa [dist_comm])).1 ▸ hm)
    · have he := (hu z w hw z' h₂).1
      have hh := (eq _ _).mp (S.mem w)
      refine ⟨(congrArg p.f he).trans hh.1, ?_⟩
      rintro y' (⟨hm, rfl⟩ | ⟨w', hw', rfl⟩)
      · exact (hh.2 (show H (S.p w) from he ▸ hm)).symm
      exact congrArg S.q.f ((hu z w hw z' h₂).2 _ hw')
  obtain ⟨l, ⟨d, hd, hl⟩, el, fix⟩ := hf _ comp v _ (lt_min hδ hr) hv
  let k (z : Q) : S.graph.V := ⟨(g z, l z), (eq _ _).mpr
    ⟨(el z).symm, fun hm ↦ fix z b (.inl ⟨hm, rfl⟩)⟩⟩
  refine ⟨k, ⟨_, lt_min hδ hd, fun x y h ↦ ⟨adj _ _ (lt_min_iff.mp h).1,
    hl _ _ (lt_min_iff.mp h).2⟩⟩, fun _ ↦ rfl, fun z w hw ↦ ?_⟩
  exact Subtype.ext (Prod.ext (hu z w hw z (by simpa using hr)).1
    (fix z (S.q w) (.inr ⟨w, hw, rfl⟩)))

private theorem pin_right (hp : Spare p H a) (f : CEpi B A)
    (b : B.V) (S : Span R B)
    (eq : ∀ x y, S.R x y ↔ p x = f y ∧ (H x → y = b)) : Core S.q := by
  obtain ⟨D, t, i, ⟨s, hs, hl⟩, hi, no, he⟩ := hp.free
  let pair (x : D.V) (y : B.V) (h : t x = f y) : S.graph.V :=
    ⟨(i x, y), (eq _ _).mpr ⟨(hi x).trans h, fun k ↦ (no x k).elim⟩⟩
  refine ⟨fun y ↦ pair (s (f y)) y (hs _), fun _ ↦ rfl, fun g hg r hr ↦ ?_⟩
  obtain ⟨δ, hδ, adj⟩ := hg
  have comp : Fine A (f ∘ g) := ⟨δ, hδ, fun x y h ↦ f.hom (adj x y h)⟩
  obtain ⟨l, ⟨d, hd, h⟩, e, c⟩ := hl _ comp r hr
  refine ⟨fun z ↦ pair (l z) (g z) (e z), ⟨_, lt_min hd hδ, fun x y hxy ↦
    ⟨he _ _ (h _ _ (lt_min_iff.mp hxy).1), adj _ _ (lt_min_iff.mp hxy).2⟩⟩,
    fun _ ↦ rfl, fun z hz ↦ ?_⟩
  exact Subtype.ext (Prod.ext (congrArg i (c z fun w h' ↦ congrArg f.f (hz w h'))) rfl)

/-- A pullback in which all marked vertices are sent to the prescribed lift. -/
theorem pinned (hp : Spare p H a) {f : CEpi B A} (hf : Relative f)
    (b : B.V) (hb : f b = a) :
    ∃ (D : Graph) (u : CEpi D R) (v : CEpi D B), Relative u ∧ Relative v ∧
      (∀ z, f (v z) = p (u z)) ∧ ∀ z, H (u z) → v z = b := by
  obtain ⟨S, he⟩ := span_exists hp f b hb
  exact ⟨S.graph, S.p, S.q, pin_left hp hf b hb S he, (pin_right hp f b S he).relative,
    fun z ↦ ((he _ _).mp (S.mem z)).1.symm, fun z ↦ ((he _ _).mp (S.mem z)).2⟩

end TopologyByExample.OpenProblems.Resolved.SquareTower
