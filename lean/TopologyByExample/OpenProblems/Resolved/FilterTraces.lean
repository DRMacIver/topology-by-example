/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Consolidated.GeneralLayer015
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.Filter.Finite

/-!
# Pointwise traces of separately continuous maps

For an ultrafilter p on X, test whether the section at y lands in A
on a p-large set. No compactification of the target or separation by
real-valued functions is needed.

Suppose X is feebly compact and Y is countably tight. If y is in the
closure of the A-trace, just countably many points witness this.
A simultaneous B-test at y lets us satisfy the B-test and each finite
initial list of A-tests on a nonempty open set in X. An accumulation
point of these open sets forces the closures of A and B to meet.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TightContinuity

open SeparateContinuity

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The y at which the section takes values in A on a p-large set. -/
def trace (f : X → Y → Z) (p : Ultrafilter X) (A : Set Z) : Set Y :=
  {y | {x | f x y ∈ A} ∈ p}

omit [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] in
/-- Failing a trace amounts to meeting its complement on a large set. -/
theorem trace_compl {f : X → Y → Z} {p : Ultrafilter X} {A : Set Z} {y : Y}
    (hy : y ∉ trace f p A) : y ∈ trace f p Aᶜ :=
  Ultrafilter.compl_mem_iff_notMem.mpr hy

/-- An ultrafilter cannot interpolate two separated open targets
across a countably witnessed closure point. -/
theorem separate_countable (hx : HasOpenAccumulation X) {f : X → Y → Z}
    (h₁ : ∀ y, Continuous (fun x ↦ f x y)) (h₂ : ∀ x, Continuous (f x))
    {A B : Set Z} (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint (closure A) (closure B))
    {p : Ultrafilter X} {C : Set Y} (hc : C.Countable) (hs : C ⊆ trace f p A)
    {y : Y} (hy : y ∈ closure C) (hy' : y ∈ trace f p B) : False := by
  obtain ⟨s, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨y, hy⟩)
  let M (n : ℕ) := (fun x ↦ f x y) ⁻¹' B ∩
    ⋂ i ∈ Finset.range n, (fun x ↦ f x (s i)) ⁻¹' A
  have ho (n) : IsOpen (M n) := (hb.preimage (h₁ y)).inter
    (isOpen_biInter_finset fun i _ ↦ ha.preimage (h₁ (s i)))
  have hm (n) : M n ∈ p.toFilter := inter_mem hy'
    ((biInter_finset_mem _).mpr fun i _ ↦ hs (mem_range_self i))
  obtain ⟨a, hp⟩ := hx M ho (fun n ↦ Filter.nonempty_of_mem (hm n))
  have hB : f a y ∈ closure B :=
    map_mem_closure (f := fun x ↦ f x y) (h₁ y) (hp.mem_closure (m := 0)
      (B := (fun x ↦ f x y) ⁻¹' B) fun _ _ ↦ inter_subset_left) (fun _ h ↦ h)
  have hA (i : ℕ) : f a (s i) ∈ closure A := by
    have h : a ∈ closure ((fun x ↦ f x (s i)) ⁻¹' A) :=
      hp.mem_closure (m := i+1) fun n hn _ hv ↦
        mem_iInter₂.mp hv.2 i (Finset.mem_range.mpr hn)
    exact map_mem_closure (f := fun x ↦ f x (s i)) (h₁ (s i)) h (fun _ h ↦ h)
  have hs' : range s ⊆ f a ⁻¹' closure A := by
    rintro _ ⟨i, rfl⟩
    exact hA i
  exact disjoint_left.mp hd (closure_minimal hs' (isClosed_closure.preimage (h₂ a)) hy) hB

/-- Countable tightness makes each of these separations global. -/
theorem separate [CountablyTightSpace Y] (hx : HasOpenAccumulation X) {f : X → Y → Z}
    (h₁ : ∀ y, Continuous (fun x ↦ f x y)) (h₂ : ∀ x, Continuous (f x))
    {A B : Set Z} (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint (closure A) (closure B))
    {p : Ultrafilter X} {y : Y} (hy : y ∈ trace f p B) : y ∉ closure (trace f p A) := by
  intro h
  obtain ⟨C, hs, hc, hy'⟩ := CountablyTightSpace.out _ _ h
  exact separate_countable hx h₁ h₂ ha hb hd hc hs hy' hy

end TopologyByExample.OpenProblems.Resolved.TightContinuity
