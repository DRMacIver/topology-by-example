/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.MeetServices
public import TopologyByExample.Forcing.Capture.Signs.Choices.Paint
public import TopologyByExample.Forcing.Capture.Signs.Choices.Sketches
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Finite decisions of signs

A fixed sketch decides the signs on all labels whose slots
it occupies. Finite prescriptions consistent with these decisions
can always be incorporated in a further sketch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {A D q p i j : ZFSet.{u}}

variable {x y z W : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

/-- A label has been assigned a sign. -/
def SetAt (W R p x : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ y ∈ W,
  row R x i ∧ ZFSet.pair i y ∈ p

/-- The positive signs assigned by the sketch. -/
def Lit (W R A p x : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ y ∈ W,
  row R x i ∧ ZFSet.pair i y ∈ p ∧ Paint A y x

/-- A sign assignment respecting all the specified values. -/
def Respects (S W R A p Z : ZFSet.{u}) := ∀ x ∈ S,
  SetAt W R p x → (x ∈ Z ↔ Lit W R A p x)

theorem setAt_test (a : Algebra S B) (hω : ZFSet.omega ∈ B) (hw : W ∈ B)
    (hr : R ∈ B) : Binary S B (SetAt W R) := by
  unfold SetAt
  trace_def a [binary_row a hr]

theorem lit_test (a : Algebra S B) (hω : ZFSet.omega ∈ B) (hw : W ∈ B)
    (hr : R ∈ B) (ha : A ∈ B) : Binary S B (Lit W R A) := by
  unfold Lit
  trace_def a [binary_row a hr, paint_test a ha]

theorem setAt_iff (hr : ZFSet.IsFunc S ZFSet.omega R) (hp : Sketch W p)
    (hx : x ∈ S) : SetAt W R p x ↔ apply R x ∈ dom p := by
  constructor
  · rintro ⟨i, -, y, -, hi, hy⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hr) hi]
    exact mem_dom.mpr ⟨_, hy⟩
  intro h
  obtain ⟨y, hy⟩ := mem_dom.mp h
  exact ⟨_, apply_mem_codomain hr hx, _, (ZFSet.pair_mem_prod.mp (hp.1.2 hy)).2,
    pair_apply_mem_of_isFunc hr hx, hy⟩

theorem lit_iff (hr : ZFSet.IsFunc S ZFSet.omega R) (hp : Sketch W p)
    (h : ZFSet.pair i y ∈ p) (hi : row R x i) : Lit W R A p x ↔ Paint A y x := by
  obtain ⟨hi', hy⟩ := ZFSet.pair_mem_prod.mp (hp.1.2 h)
  refine ⟨?_, fun ha ↦ ⟨_, hi', _, hy, hi, h, ha⟩⟩
  rintro ⟨j, hj, z, hz, hj', h', ha⟩
  obtain rfl := (isFunction_of_isFunc hr).2 _ _ _ hi hj'
  exact (hp.2 _ hi' _ hy _ hz h h').symm ▸ ha

theorem same_lit (hr : ZFSet.IsFunc S ZFSet.omega R) (hp : Sketch W p)
    (hq : Sketch W q) (hs : p ⊆ q) (hx : SetAt W R p x) :
    Lit W R A q x ↔ Lit W R A p x := by
  obtain ⟨_, _, _, _, hi, h⟩ := hx
  exact (lit_iff hr hq (hs h) hi).trans (lit_iff hr hp h hi).symm

theorem prescribe (ha : Separates S A) (hr : ZFSet.IsFunc S ZFSet.omega R)
    (hw : Domain W) (hp : Sketch W p)
    (hl : ∀ i, l i ∈ S) (hi : Function.Injective l)
    (s : Finset ℕ) (b : ℕ → Bool)
    (hb : ∀ i, SetAt W R p (l i) → (Lit W R A p (l i) ↔ b i = true)) :
    ∃ q, Sketch W q ∧ p ⊆ q ∧ ∀ i ∈ s, SetAt W R q (l i) ∧
      (Lit W R A q (l i) ↔ b i = true) := by
  obtain ⟨y, hy, he⟩ := palette ha hw hl hi s b
  obtain ⟨q, hq, hs, h⟩ := hp.add hy s (fun i ↦ apply_mem_codomain hr (hl i))
  refine ⟨q, hq, hs, fun i hi' ↦ ?_⟩
  by_cases h' : SetAt W R p (l i)
  · refine ⟨?_, (same_lit hr hp hq hs h').trans (hb i h')⟩
    obtain ⟨j, hj, z, hz, hh, he⟩ := h'
    exact ⟨_, hj, _, hz, hh, hs he⟩
  have hy' := h i hi' ((setAt_iff hr hp (hl i)).not.mp h')
  exact ⟨⟨_, apply_mem_codomain hr (hl i), y, hy, pair_apply_mem_of_isFunc hr (hl i), hy'⟩,
    (lit_iff hr hq hy' (pair_apply_mem_of_isFunc hr (hl i))).trans (he i hi')⟩

/-- The union of the positive signs on an increasing chain,
with negative signs at any remaining labels. -/
def colour (S W R A D : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ p ∈ D, Lit W R A p x) S

theorem colour_test (a : Algebra S B) (hω : ZFSet.omega ∈ B) (hw : W ∈ B)
    (hr : R ∈ B) (ha : A ∈ B) (hd : D ∈ B) : colour S W R A D ∈ B := by
  have ht : Unary S B (fun x ↦ ∃ p ∈ D, Lit W R A p x) := by
    trace_def a [lit_test a hω hw hr ha]
  exact ht.test

theorem colour_respects (hr : ZFSet.IsFunc S ZFSet.omega R)
    (hc : Comparable (sketches W) D) (hp : Sketch W p)
    (hq : q ∈ D) (hs : p ⊆ q) : Respects S W R A p (colour S W R A D) := by
  intro x hx ht
  have hq' := mem_sketches.mp (hc.1 hq)
  rw [← same_lit hr hp hq' hs ht, colour, ZFSet.mem_sep, and_iff_right hx]
  refine ⟨?_, fun h ↦ ⟨_, hq, h⟩⟩
  rintro ⟨r, hr', hl⟩
  rcases hc.2 _ hr' _ hq with h | h
  · obtain ⟨i, hi, y, hy, h', hy', he⟩ := hl
    exact ⟨_, hi, _, hy, h', h hy', he⟩
  refine (same_lit hr hq' (mem_sketches.mp (hc.1 hr')) h ?_).mp hl
  obtain ⟨i, hi, y, hy, h', hy'⟩ := ht
  exact ⟨_, hi, _, hy, h', hs hy'⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
