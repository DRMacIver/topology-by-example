/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Sparsify
public import TopologyByExample.Theorems.PairCancellation.Preparation.Tent
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A normal form for an arc between a source and a sink

A single supported correction places the image on the graph,
accelerates along the common interval, frees its boundary loop
and makes visits to the enclosed disk sparse. All assertions are
about the same final homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Tent Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ} {P Q : Isotopy X}

/-- Local data retained throughout the changes of the arc. -/
structure Patch (f : X ≃ₜ X) (e : Space → X) (O : Set X) : Prop where
  /-- Coordinates near the arc. -/
  chart : IsOpenEmbedding e
  /-- The available region. -/
  region : IsOpen O
  /-- Precomposition inside the region can be written as postcomposition there. -/
  invariant : MapsTo f O O
  /-- The whole interval lies in the region. -/
  axis : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O
  /-- All fixed points in the region are on the ends. -/
  only : ∀ x ∈ O, f x = x → x = e 0 ∨ x = e (1, 0)
  /-- The fixed points are in radial form. -/
  radial : Radial f e

theorem Patch.free (h : Patch f e O) (x) (hx : x ∈ offEnds e O) : f x ≠ x :=
  fun heq ↦ hx.2 (h.only x hx.1 heq)

theorem Patch.post (h : Patch f e O) (hp : Preserves f P O) :
    Patch (f.trans (P.map 1)) e O :=
  ⟨h.chart, h.region, (Isotopy.mapsTo_supportedIn hp.support 1).comp h.invariant,
    h.axis, fun x hx heq ↦ h.only x hx ((hp.fixed x).mp heq), h.radial.post h.chart hp⟩

/-- The new map can be obtained by a postcomposition preserving
the original fixed set and all fixed germs. -/
def Change (f g : X ≃ₜ X) (O : Set X) : Prop :=
  ∃ P, Preserves f P O ∧ f.trans (P.map 1) = g

theorem Change.trans {g k : X ≃ₜ X} (hf : Change f g O) (hg : Change g k O) :
    Change f k O := by
  obtain ⟨P, hp, rfl⟩ := hf
  obtain ⟨Q, hq, rfl⟩ := hg
  exact ⟨P.trans Q, hp.trans hq, rfl⟩

theorem Patch.change {g : X ≃ₜ X} (h : Patch f e O) (hc : Change f g O) :
    Patch g e O := by
  obtain ⟨P, hp, rfl⟩ := hc
  exact h.post hp

theorem Patch.pair (h : Patch f e O) (hp : Supported P (offEnds e O))
    (hq : Supported Q (offEnds e O))
    (heq : ∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) :
    Change f (((P.map 1).trans f).trans (Q.map 1)) O :=
  ⟨_, Preserves.pair hp hq sdiff_subset h.invariant h.free heq,
    Homeomorph.ext (conjugate_trans_apply P Q f)⟩

theorem Change.remove {g : X ≃ₜ X} {x y : X} (hc : Change f g O)
    (h : Removable g O x y) : Removable f O x y := by
  obtain ⟨P, hp, rfl⟩ := hc
  exact h.post hp.support hp.fixed hp.last

/-- The advanced graph, separated boundary, and sparse visits to the
spanning disk on a time interval of length N. -/
structure Prepared (f : X ≃ₜ X) (e : Space → X) (O : Set X)
    (a b : ℝ) (l : ℝ → ℝ) (N : ℕ) : Prop extends Patch f e O, Tent f e O a b l where
  /-- Beyond the departure point the whole source maps to the far tail. -/
  fast : Fast f e a b
  /-- The two sides together are disjoint from their image. -/
  separate : Disjoint (f '' loop e a b l) (loop e a b l)
  /-- An orbit has at most three visits and no short period on the disk. -/
  sparse : PlaneReturns.Sparse f (disk e a b l) N

variable [CompactSpace X]

theorem Patch.accelerate (h : Patch f e O) (T : Tent f e O a b l) (N : ℕ) :
    ∃ g, Change f g O ∧ Prepared g e O a b l N := by
  obtain ⟨v, hb, hv⟩ := exists_between T.right
  obtain ⟨P, Q, hp, hq, heq, hg, hfast, U, _, hs, _, hd⟩ :=
    T.free_loop h.chart h.region h.axis h.only h.radial.one T.left le_rfl hb hv
  have hc := h.pair hp.support hq heq
  have h' := h.change hc
  obtain ⟨J, hj, hfix, ht, hfast', hd', hsp⟩ :=
    hg.sparsify h.chart h.region h'.only h'.radial hfast (hd.mono (image_mono hs) hs) N
  have hk := Preserves.of_post (hj.mono sdiff_subset) sdiff_subset h'.free hfix
  exact ⟨_, hc.trans ⟨J, hk, rfl⟩, h'.post hk, ht, hfast', hd', hsp⟩

/-- Prepare a pair in the presence of an ambient motion carrying the
image of the arc forward, stationary on neighbourhoods of the ends. -/
theorem Patch.arrange (h : Patch f e O) {W : Set X} {G : Isotopy X}
    (hw : IsOpen W) (hx : e 0 ∈ W) (hy : e (1, 0) ∈ W)
    (hg : ∀ t x, x ∈ W → G.map t x = x)
    (ht : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (f (e (s, 0))) ∈ O)
    (hm : Advances (G.map 1 ∘ f) e) (N : ℕ) :
    ∃ g, Change f g O ∧ ∃ a b l, Prepared g e O a b l N := by
  obtain ⟨P, Q, a, b, l, hp, hq, heq, -, T⟩ :=
    prepare X h.chart hw hx hy hg h.region h.axis h.only ht h.radial hm
  have hc := h.pair hp hq heq
  obtain ⟨g, hg', hh⟩ := (h.change hc).accelerate T N
  exact ⟨g, hc.trans hg', a, b, l, hh⟩

assert_standard_axioms Patch.arrange

end TopologyByExample.FixedPointIndex.Cancellation.Three
