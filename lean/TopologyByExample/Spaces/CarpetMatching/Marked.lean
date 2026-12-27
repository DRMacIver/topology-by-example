/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Coordinates
public import TopologyByExample.Spaces.CarpetMatching.Finish
public import TopologyByExample.Spaces.CarpetHoles.Reach
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Matching two marked copies of the standard carpet

For two nonperipheral points, move each to the centre of its disk and match the
remaining holes over the common region punctured at the centre. The limiting
homeomorphisms carry the carpets to the same set and the marked points to the
same point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

variable {x y : P} {n : ℕ}

/-- Chain a sequence of composable choices. -/
theorem sequence {X : ℕ → Type} (r : ∀ {n}, X n → X (n + 1) → Prop)
    (a : X 0) (h : ∀ n (b : X n), ∃ c, r b c) :
    ∃ f : ∀ n, X n, f 0 = a ∧ ∀ n, r (f n) (f (n + 1)) := by
  choose g hg using h
  let f : ∀ n, X n := Nat.rec a g
  exact ⟨f, rfl, fun n ↦ hg n (f n)⟩

/-- Restrict a plane homeomorphism to two matched subsets. -/
def restrict {A B : Set P} (e : P ≃ₜ P) (h : e '' A = B) : A ≃ₜ B :=
  e.subtype (fun z ↦ show z ∈ A ↔ e z ∈ B by rw [← h, e.injective.mem_set_image])

theorem marked_start (hx : x ∈ carpet) (hp : ¬peripheral x) :
    ∃ L : Level {x} 0, L.H x = o ∧ L.image = outer.disk := by
  let A : Native {x} :=
    ⟨∅, finite_empty, empty_subset _, isClosed_singleton, by
      rintro z (rfl : z = x)
      exact ⟨hx, hp⟩⟩
  obtain ⟨g, hg, hs, he⟩ := move (ordinary_inside hx hp) outer.centre
  have hs' : Supported outer.disk g := hs.mono outer.hole_subset
  refine ⟨Level.initial A g hg.regular hs'.maps, he, ?_⟩
  change g '' domain outer ∅ = outer.disk
  rw [domain_empty, hs'.invariant]

theorem Scheduled.marked {A : Level {x} n} {B : Level {x} (n + 1)} {t : Bool}
    (h : Scheduled A B t) : B.H x = A.H x := by
  obtain ⟨_, hs, _⟩ := h
  exact hs.fixed x (fun hx ↦ hx.2 rfl)

/-- One pair of disk realisations, with designated nonperipheral points at the
centre and coinciding ambient images. -/
structure Marked (x y : P) (n : ℕ) where
  /-- The first matching. -/
  L : Level {x} n
  /-- The second matching. -/
  R : Level {y} n
  left : L.H x = o
  right : R.H y = o
  image : L.image = R.image

namespace Marked

/-- One more scheduled match. -/
def next (A : Marked x y n) (B : Marked x y (n + 1)) : Prop :=
  Scheduled A.L B.L true ∧ Scheduled A.R B.R false

theorem successor (A : Marked x y n) : ∃ B, A.next B := by
  let L := Placement.disk A.L A.left A.image
  let R := Placement.disk A.R A.right rfl
  obtain ⟨C, L', R', _, _, hL, hR, h₁, h₂⟩ := L.advance R
    (isOpen_interior.sdiff isClosed_singleton) zero_lt_one
  have him : L'.image = R'.image := by rw [h₁, h₂, A.image]
  exact ⟨⟨L', R', hL.marked.trans A.left, hR.marked.trans A.right, him⟩, hL, hR⟩

/-- Match the two marked carpets with limiting plane homeomorphisms. -/
theorem finish (A : Marked x y 0) :
    ∃ g h : P ≃ₜ P, g x = o ∧ h y = o ∧ g '' carpet = h '' carpet := by
  obtain ⟨f, _, hf⟩ := sequence (@next x y) A (fun _ a ↦ a.successor)
  let L : Run {x} := ⟨true, fun n ↦ (f n).L, fun n ↦ (hf n).1⟩
  let R : Run {y} := ⟨false, fun n ↦ (f n).R, fun n ↦ (hf n).2⟩
  refine ⟨L.map, R.map, (L.marked rfl).trans (f 0).left, (R.marked rfl).trans (f 0).right, ?_⟩
  rw [L.exact_image, R.exact_image]
  exact iInter_congr (fun n ↦ (f n).image)

end Marked

/-- The nonperipheral points belong to a single orbit of the homeomorphism group. -/
theorem transitive (x y : carpet) (hx : ¬peripheral x.val) (hy : ¬peripheral y.val) :
    ∃ e : carpet ≃ₜ carpet, e x = y := by
  obtain ⟨L, hL, he⟩ := marked_start x.property hx
  obtain ⟨R, hR, he'⟩ := marked_start y.property hy
  let A : Marked x.val y.val 0 := ⟨L, R, hL, hR, he.trans he'.symm⟩
  obtain ⟨g, h, hg, hh, hi⟩ := A.finish
  let e := (restrict g hi).trans (restrict h rfl).symm
  refine ⟨e, Subtype.ext ?_⟩
  change h.symm (g x.val) = y.val
  exact h.symm_apply_eq.mpr (hg.trans hh.symm)

end TopologyByExample.CarpetMatching
