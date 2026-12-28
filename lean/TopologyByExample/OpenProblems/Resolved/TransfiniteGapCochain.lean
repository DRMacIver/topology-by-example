/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapObstruction
import Mathlib.Tactic

/-!
# Local primitives and cup squares

A local primitive kills the square. Adding a class with zero square leaves the
square unchanged up to the coboundary of a cup-one term. In particular a sum
of classes arising from binary cuts has zero square.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pull back a cochain along a map. -/
def pull (f : X → Y) (h : Two Y) : Two X := fun x y z ↦ h (f x) (f y) (f z)

/-- Pullback preserves closure near the diagonal. -/
theorem Closed.pull {h : Two Y} (hh : Closed h) {f : X → Y} (hf : Continuous f) :
    Closed (Gap.pull f h) := by
  intro p
  obtain ⟨V, hv, ht⟩ := (hh (f p)).exists_mem_of_smallSets
  filter_upwards [eventually_smallSets_subset.mpr (hf.continuousAt (x := p) hv)] with U hu
  exact fun x hx y hy z hz t he ↦ ht _ (hu hx) _ (hu hy) _ (hu hz) _ (hu he)

/-- Addition of two closed cochains. -/
theorem Closed.add {a b : Two X} (ha : Closed a) (hb : Closed b) : Closed (a + b) := by
  intro p
  filter_upwards [ha p, hb p] with U hu hv
  intro x hx y hy z hz u ht
  have e := hu x hx y hy z hz u ht
  have d := hv x hx y hy z hz u ht
  simp only [Pi.add_apply]
  grind only

/-- A primitive on a patch. -/
def PrimitiveOn (h : Two X) (b : X → X → Bit) (U : Set X) : Prop :=
  ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, b y z + b x z + b x y = h x y z

/-- A single primitive working on sufficiently small tuples around every point of K. -/
def ExactNear (h : Two X) (K : Set X) : Prop :=
  ∃ b : X → X → Bit, ∀ p ∈ K, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn h b U

/-- Local exactness implies that the square vanishes. -/
theorem null_of_exact {a : Two X} (ha : Closed a) (he : ExactNear a univ) : NullSquare a := by
  obtain ⟨b, hb⟩ := he
  refine ⟨fun x y z t ↦ b x y * a y z t, fun p ↦ ?_⟩
  filter_upwards [ha p, hb p (mem_univ p)] with U hu hv
  intro x hx y hy z hz u ht v hw
  have e := hu y hy z hz u ht v hw
  have d := hv x hx y hy z hz
  grind only

/-- No primitive exists on the six-sheet space. -/
theorem obstruction_not_exact : ¬ ExactNear obstruction univ :=
  fun he ↦ not_nullSquare (null_of_exact obstruction_closed he)

/-- A cup-one cochain witnessing commutativity of products modulo coboundaries. -/
def cross (a b : Two X) (x y z t : X) : Bit :=
  a x z t * b x y z + a x y t * b y z t

omit [TopologicalSpace X] in
private theorem cross_eq (a b : Two X) {U : Set X} (ha : ClosedOn a U) (hb : ClosedOn b U)
    (x y z u v : X) (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U) (hu : u ∈ U) (hv : v ∈ U) :
    cross a b y z u v + cross a b x z u v + cross a b x y u v +
      cross a b x y z v + cross a b x y z u = a x y z * b z u v + b x y z * a z u v := by
  have a₁ := ha x hx z hz u hu v hv
  have a₂ := ha x hx y hy u hu v hv
  have a₃ := ha x hx y hy z hz v hv
  have b₁ := hb x hx y hy z hz u hu
  have b₂ := hb y hy z hz u hu v hv
  unfold cross
  grind only

/-- Null squares are closed under addition. -/
theorem null_add {a b : Two X} (ha : Closed a) (hb : Closed b)
    (ea : NullSquare a) (eb : NullSquare b) : NullSquare (a + b) := by
  obtain ⟨s, hs⟩ := ea
  obtain ⟨t, ht⟩ := eb
  refine ⟨s + t + cross a b, fun p ↦ ?_⟩
  filter_upwards [ha p, hb p, hs p, ht p] with U au bu su tu
  intro x hx y hy z hz u hu v hv
  have he := cross_eq a b au bu x y z u v hx hy hz hu hv
  have e := su x hx y hy z hz u hu v hv
  have d := tu x hx y hy z hz u hu v hv
  simp only [Pi.add_apply]
  grind only

/-- A binary cut cocycle comes from periods between two choices in the overlap.
The periods need only be additive on patches seeing both sides. -/
def Binary (a : Two X) : Prop :=
  ∃ (i : X → Bit) (c : X → X → Bit), ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets,
    (∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, a x y z = c x y * (i y + i z)) ∧
    ((∀ x ∈ U, ∀ y ∈ U, i x = i y) ∨
      (∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, c x z = c x y + c y z))

/-- The overlap periods yield closed cochains with vanishing square. -/
theorem Binary.closed_null {a : Two X} (ha : Binary a) : Closed a ∧ NullSquare a := by
  obtain ⟨i, c, h⟩ := ha
  have hc : Closed a := by
    intro p
    filter_upwards [h p] with U he
    intro x hx y hy z hz u hu
    rw [he.1 _ hy _ hz _ hu, he.1 _ hx _ hz _ hu, he.1 _ hx _ hy _ hu, he.1 _ hx _ hy _ hz]
    rcases he.2 with e | e
    · rw [e _ hy _ hz, e _ hz _ hu]
      grind only
    · rw [e _ hx _ hy _ hz]
      grind only
  refine ⟨hc, fun x y z u ↦ c x y * i y * a y z u, fun p ↦ ?_⟩
  filter_upwards [h p, hc p] with U he hu
  intro x hx y hy z hz u ht v hv
  have d := hu y hy z hz u ht v hv
  rw [he.1 _ hx _ hy _ hz]
  rcases he.2 with e | e
  · rw [he.1 _ hz _ ht _ hv, e _ ht _ hv] at d ⊢
    grind only
  · rw [e _ hx _ hy _ hz]
    grind only

end TopologyByExample.OpenProblems.Resolved.Gap
