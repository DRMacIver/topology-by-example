/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyOps

/-!
# Common parameters for finite conjunctions

A parameter of a test can be enlarged by pairing it with another
configuration. Using both projections we may carry a finite
collection of tests, moving variables and numerical fields on a
single parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Diagram

open Germ Walsh Program CaptureGuides CaptureVertices Filter

variable {E W Y U Z f v g u x y t l : ZFSet.{u}} {R T : ZFSet.{u} → Prop}

/-- A predicate on configurations with at least one witness, preserved
by pairing the witness with any other configuration on either side. -/
structure Tracked (S : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop where
  /-- The initial parameter. -/
  point : ∃ t ∈ S, R t
  /-- The first parameter remains available. -/
  left : ∀ ⦃x⦄, x ∈ S → ∀ ⦃y⦄, y ∈ S → R x → R (ZFSet.pair x y)
  /-- The second parameter remains available. -/
  right : ∀ ⦃x⦄, x ∈ S → ∀ ⦃y⦄, y ∈ S → R y → R (ZFSet.pair x y)

theorem Tracked.and (a : Domain S) (h : Tracked S R) (k : Tracked S T) :
    Tracked S fun t ↦ R t ∧ T t := by
  obtain ⟨x, hx, he⟩ := h.point
  obtain ⟨y, hy, he'⟩ := k.point
  exact ⟨⟨_, a.pair hx hy, h.left hx hy he, k.right hx hy he'⟩,
    fun _ hx _ hy hr ↦ ⟨h.left hx hy hr.1, k.left hx hy hr.2⟩,
    fun _ hx _ hy hr ↦ ⟨h.right hx hy hr.1, k.right hx hy hr.2⟩⟩

theorem Tracked.all {ι : Type*} {A : Set ι} {p : ι → ZFSet.{u} → Prop}
    (a : Domain S) (ha : A.Finite) (h : ∀ i ∈ A, Tracked S (p i)) :
    Tracked S fun t ↦ ∀ i ∈ A, p i t := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    exact ⟨⟨_, a.empty, by simp⟩, by simp, by simp⟩
  | @insert i A _ _ ih =>
    simp only [Set.forall_mem_insert] at h ⊢
    exact h.1.and a (ih h.2)

/-- A row in an earlier test code. -/
def Old (E : ZFSet.{u}) (R : ZFSet.{u} → Prop) (t : ZFSet.{u}) :=
  ∃ g ∈ E, ∀ l ∈ ZFSet.omega, row g t l ↔ R l

/-- A variable depending on the letter. -/
abbrev Name := ZFSet.{u} → ZFSet.{u}

/-- A measurable list of variable names at one parameter. -/
def Names (S B E : ZFSet.{u}) (F : Name.{u}) (t : ZFSet.{u}) :=
  ∃ f ∈ E, Array S B f ∧ ∀ l ∈ ZFSet.omega, atLetter f t l = F l

/-- A sequence of series on one vocabulary of signs. -/
abbrev Field := (ℕ → ZFSet.{u}) × (ZFSet.{u} → Series ℕ)

/-- A numerical field read at one parameter. -/
def Reads (S B E W : ZFSet.{u}) (G : Field.{u}) (t : ZFSet.{u}) :=
  ∃ v ∈ E, Basis S B W v ∧ seq v t = G.1 ∧ ∃ e ∈ E,
    ∀ l ∈ ZFSet.omega, series e (ZFSet.pair t l) = G.2 l

variable {F : Name.{u}} {G : Field.{u}} {q : ZFSet.{u} → ZFSet.{u}}

theorem Old.pull (h : Old E R (q t)) (k : Pulls S B E q id) (ht : t ∈ S) :
    Old E R t := by
  obtain ⟨g, hg, he⟩ := h
  obtain ⟨g', hg', he'⟩ := k.prior g hg
  exact ⟨_, hg', fun l hl ↦ (he' t ht l hl).trans (he l hl)⟩

theorem Names.pull (h : Names S B E F (q t)) (k : Pulls S B E q id) (ht : t ∈ S) :
    Names S B E F t := by
  obtain ⟨g, hg, hh, he⟩ := h
  obtain ⟨g', hg', hh', he'⟩ := k.array g hg hh
  exact ⟨_, hg', hh', fun l hl ↦ (he' t ht l hl).trans (he l hl)⟩

omit [TransitiveModel V] in
theorem Reads.pull (h : Reads S B E W G (q t)) (D : Frame V S X B)
    (k : Pulls S B E q id) (hq : Expr S q) (ht : t ∈ S) : Reads S B E W G t := by
  obtain ⟨v, hv, hw, he, g, hg, hh⟩ := h
  obtain ⟨v', hv', hw', he'⟩ := k.basis D hq hv hw
  obtain ⟨g', hg', hh'⟩ := k.field g hg
  exact ⟨_, hv', hw', (he' t ht).trans he, _, hg', fun l hl ↦ (hh' t ht l hl).trans (hh l hl)⟩

theorem Old.track (h : Old E R t) (a : Domain S) (k : Ops S B E) (ht : t ∈ S) :
    Tracked S (Old E R) := by
  refine ⟨⟨_, ht, h⟩, fun _ hx _ hy he ↦ Old.pull ?_ k.left (a.pair hx hy),
    fun _ hx _ hy he ↦ Old.pull ?_ k.right (a.pair hx hy)⟩ <;> simpa only [unpack_pair]

theorem Names.track (h : Names S B E F t) (a : Domain S) (k : Ops S B E) (ht : t ∈ S) :
    Tracked S (Names S B E F) := by
  refine ⟨⟨_, ht, h⟩, fun _ hx _ hy he ↦ Names.pull ?_ k.left (a.pair hx hy),
    fun _ hx _ hy he ↦ Names.pull ?_ k.right (a.pair hx hy)⟩ <;> simpa only [unpack_pair]

omit [TransitiveModel V] in
theorem Reads.track (h : Reads S B E W G t) (D : Frame V S X B) (k : Ops S B E) (ht : t ∈ S) :
    Tracked S (Reads S B E W G) := by
  have a := D.alg
  refine ⟨⟨_, ht, h⟩, fun _ hx _ hy he ↦ Reads.pull ?_ D k.left (.left .var) (a.pair hx hy),
    fun _ hx _ hy he ↦ Reads.pull ?_ D k.right (.right .var) (a.pair hx hy)⟩ <;>
    simpa only [unpack_pair]

end Diagram

end TopologyByExample.Forcing.CaptureSmall
