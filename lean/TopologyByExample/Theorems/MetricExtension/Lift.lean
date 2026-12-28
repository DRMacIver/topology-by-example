/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricExtension.Graph

/-!
# Unwinding shortcuts in a labelled graph

For each proposed edge of length `r` from `u` to `v`, give every vertex a bit. The bit is active
at a vertex `z` unless two edges from `u` to `z` and from `z` to `v` have lengths adding up to
at least `r`. When both bits are active an edge requires them to agree, with just one exception.
An edge of length `r` between `u` and `v` requires them to differ.

This is a simultaneous version of the double covers in Hubička, Konečný and Nešetřil. It does
not require us to name induced cycles. For a metric clique containing the proposed edge, only
the endpoints are active, by the triangle inequality. On a shortest counterexample to the
edge bound, every vertex is active.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MetricExtension.Graph

variable {A V : Type} [MetricSpace A]

/-- The two endpoints and a length, represented by a pair of points of the original space.
Repeated lengths only duplicate coordinates. -/
abbrev Test (A V : Type) := V × V × A × A

/-- The length tested at a coordinate. -/
def length (i : Test A V) : ℝ := dist i.2.2.1 i.2.2.2

/-- The bit for `i` is used at `z` when no two edges via `z` realise at least the tested length. -/
def Active (G : Graph A V) (i : Test A V) (z : V) : Prop :=
  ¬ ∃ s t, G.Edge i.1 z s ∧ G.Edge z i.2.1 t ∧ length i ≤ s + t

/-- Does this edge require different bits? -/
def Mark (i : Test A V) (x y : V) (r : ℝ) : Prop :=
  ((x = i.1 ∧ y = i.2.1) ∨ (y = i.1 ∧ x = i.2.1)) ∧ r = length i

/-- Lifted vertices record one bit for each test. -/
abbrev Cover (A V : Type) := V × (Test A V → Prop)

/-- Retain precisely the edges respecting the bits at every active coordinate. -/
def lift (G : Graph A V) : Graph A (Cover A V) where
  Edge x y r := G.Edge x.1 y.1 r ∧ ∀ i, G.Active i x.1 → G.Active i y.1 →
    ((x.2 i ↔ y.2 i) ↔ ¬ Mark i x.1 y.1 r)
  symm := by
    rintro x y r ⟨h, h'⟩
    refine ⟨G.symm h, fun i hy hx ↦ ?_⟩
    rw [iff_comm (a := y.2 i), h' i hx hy, Mark, Mark, or_comm]
  ne h eq := G.ne h.1 (congrArg Prod.fst eq)
  spectrum h := G.spectrum h.1

variable {G : Graph A V} {e : A → V} {a b : A} {i : Test A V}

/-- The first endpoint is always active. -/
theorem active_fst (G : Graph A V) (i : Test A V) : G.Active i i.1 :=
  fun ⟨_, _, h, _, _⟩ ↦ G.ne h rfl

/-- The second endpoint is always active. -/
theorem active_snd (G : Graph A V) (i : Test A V) : G.Active i i.2.1 :=
  fun ⟨_, _, _, h, _⟩ ↦ G.ne h rfl

/-- In the distinguished copy, set the bit at the first endpoint if the specified edge
belongs to the copy. -/
def bit (e : A → V) (a : A) (i : Test A V) : Prop :=
  e a = i.1 ∧ ∃ b, e b = i.2.1 ∧ dist a b = length i

/-- If the bit is set, the only other active point of the copy is the second endpoint. -/
theorem bit_forces (he : G.Witness e) (hab : a ≠ b) (hb : G.Active i (e b)) (ha : bit e a i) :
    e b = i.2.1 ∧ dist a b = length i := by
  obtain ⟨h, c, hc, hr⟩ := ha
  by_cases hbc : b = c
  · exact hbc.symm ▸ And.intro hc hr
  exact (hb ⟨_, _, h ▸ he.edge hab, hc ▸ he.edge hbc, hr ▸ dist_triangle a b c⟩).elim

/-- The lifted copy meets the bit constraint at every edge. -/
theorem bit_iff (he : G.Witness e) (hab : a ≠ b) (ha : G.Active i (e a))
    (hb : G.Active i (e b)) :
    ((bit e a i ↔ bit e b i) ↔ ¬ Mark i (e a) (e b) (dist a b)) := by
  have hn : e a ≠ e b := he.injective.ne hab
  constructor
  · rintro h ⟨hxy, hr⟩
    rcases hxy with ⟨hx, hy⟩ | ⟨hy, hx⟩
    · exact hn (hx.trans (h.mp ⟨hx, b, hy, hr⟩).1.symm)
    · exact hn ((h.mpr ⟨hy, a, hx, (dist_comm b a).trans hr⟩).1.trans hy.symm)
  · intro h
    constructor
    · intro hu
      obtain ⟨hv, hr⟩ := bit_forces he hab hb hu
      exact (h ⟨Or.inl ⟨hu.1, hv⟩, hr⟩).elim
    · intro hv
      obtain ⟨hu, hr⟩ := bit_forces he hab.symm ha hv
      exact (h ⟨Or.inr ⟨hv.1, hu⟩, (dist_comm a b).trans hr⟩).elim

/-- Lift of the distinguished copy. -/
def copy (e : A → V) (a : A) : Cover A V := (e a, bit e a)

/-- Every edge of the prescribed clique survives. -/
theorem copy_edge (he : G.Witness e) (hab : a ≠ b) :
    G.lift.Edge (copy e a) (copy e b) (dist a b) :=
  ⟨he.edge hab, fun _ ha hb ↦ bit_iff he hab ha hb⟩

end TopologyByExample.MetricExtension.Graph
