/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileGapReadings
import Mathlib.Tactic

/-!
# Word tests common to the two free groups

Use only extension of maps into abelian groups. The jump words and the
sequence words respond independently to their respective coordinates.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeMoscow

@[expose] public noncomputable section


open scoped _root_.OnePoint

variable {G : Type} [Group G] [TopologicalSpace G] {ι : X → G}

/-- The part of the universal property required below. -/
def Extends (ι : X → G) : Prop :=
  ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
    IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x, φ (ι x) = f x

/-- Choose the homomorphisms detecting jumps and sequence terms. -/
structure Tests (ι : X → G) where
  /-- Detect a particular jump. -/
  edge : OmegaOne → (G →* Z)
  /-- Detect a particular term. -/
  term : Term → (G →* Z)
  /-- Continuity of the jump test. -/
  ce : ∀ p, Continuous (edge p)
  /-- Continuity of the term test. -/
  ct : ∀ a, Continuous (term a)
  /-- Jump tests on generators. -/
  re : ∀ p x, edge p (ι x) = cut p x
  /-- Term tests on generators. -/
  rt : ∀ a x, term a (ι x) = mark a x

theorem tests (h : Extends ι) : Nonempty (Tests ι) := by
  choose e he using fun p ↦
    (h Z inferInstance inferInstance (cut p) (continuous_cut p)).exists
  choose t ht using fun a ↦
    (h Z inferInstance inferInstance (mark a) (continuous_mark a)).exists
  exact ⟨⟨e, t, fun p ↦ (he p).1, fun a ↦ (ht a).1, fun p ↦ (he p).2,
    fun a ↦ (ht a).2⟩⟩

/-- The copy of the double arrow. -/
def core (x : DoubleArrow) : X := (x, default, ∞)

/-- The difference word for a marked jump. -/
def gap (ι : X → G) (p : OmegaOne) : G := ι (core (lo p)) * (ι (core (up p)))⁻¹

/-- One sequence, with its limit. -/
def row (l : Label) (i : OnePoint ℕ) : X := (lo (Classical.arbitrary OmegaOne), l, i)

/-- Difference from the limit. -/
def word (ι : X → G) (a : Term) : G := ι (row a.1 a.2) * (ι (row a.1 ∞))⁻¹

variable (T : Tests ι)

theorem Tests.edge_gap (p : OmegaOne) : T.edge p (gap ι p) = unitZ := by
  simp [gap, T.re, cut, core, (jump p).lt]

theorem Tests.edge_word (p : OmegaOne) (a : Term) : T.edge p (word ι a) = 1 := by
  simp [word, T.re, cut, row]

open Classical in
theorem Tests.term_word (a b : Term) :
    T.term a (word ι b) = if b = a then unitZ else 1 := by
  rw [word, map_mul, map_inv, T.rt, T.rt]
  have he : mark a (row b.1 ∞) = 1 := rfl
  rw [he, inv_one, mul_one]
  rfl

theorem Tests.zero_low (h : Extends ι) (p : OmegaOne) :
    ∀ᶠ g in 𝓝 (gap ι p), ∀ a : Term, a.2 < a.1.f p → T.term a g = 1 := by
  let t : TopologicalSpace (Term → Z) := ⊥
  have hd : DiscreteTopology (Term → Z) := ⟨rfl⟩
  obtain ⟨φ, ⟨hc, he⟩, _⟩ := h (Term → Z) inferInstance inferInstance (pulse (lows p))
    (continuous_lows p t)
  have hφ : φ (gap ι p) = 1 := by
    rw [gap, map_mul, map_inv, he, he]
    exact mul_inv_cancel (1 : Term → Z)
  have hb : ∀ᶠ g in 𝓝 (gap ι p), φ g = 1 :=
    hc.continuousAt (isOpen_discrete {1} |>.mem_nhds hφ)
  filter_upwards [hb] with g hg
  intro a ha
  let π : (Term → Z) →* Z := Pi.evalMonoidHom (fun _ ↦ Z) a
  have hh : π.comp φ = T.term a :=
    (h Z inferInstance inferInstance (mark a) (continuous_mark a)).unique
      ⟨(continuous_of_discreteTopology (f := π)).comp hc, fun x ↦ by
        rw [MonoidHom.comp_apply, he]
        exact low_eval p a ha x⟩ ⟨T.ct a, T.rt a⟩
  rw [← hh, MonoidHom.comp_apply, hg, map_one]

end

end TopologyByExample.OpenProblems.Resolved.FreeMoscow
