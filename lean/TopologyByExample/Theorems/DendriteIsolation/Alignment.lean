/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteIsolation.Branches
public import TopologyByExample.Theorems.DendriteIsolation.FiniteCycle

/-!
# Aligning monotone maps on finite branch sets

For two maps in opposite directions their composite acts by a permutation
on the finite set of branch points. Iterating it lets us assume that the
maps are mutually inverse on the branch sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteIsolation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X}

/-- Monotone maps in opposite directions agreeing on a bijection of branches. -/
structure Aligned (f : X → Y) (g : Y → X) : Prop where
  /-- The map from X to Y. -/
  forward : MonotoneOnto f
  /-- The map from Y to X. -/
  backward : MonotoneOnto g
  /-- Preservation of branches from X to Y. -/
  map : MapsTo f (branches X) (branches Y)
  /-- Preservation of branches from Y to X. -/
  inv : MapsTo g (branches Y) (branches X)
  /-- Going from X to Y and back fixes branches. -/
  left : ∀ p ∈ branches X, g (f p) = p
  /-- Going from Y to X and back fixes branches. -/
  right : ∀ p ∈ branches Y, f (g p) = p

/-- Alignment is symmetric. -/
theorem Aligned.symm (h : Aligned f g) : Aligned g f :=
  ⟨h.backward, h.forward, h.inv, h.map, h.right, h.left⟩

/-- Alignment implies injectivity on branches. -/
theorem Aligned.inj (h : Aligned f g) : InjOn f (branches X) :=
  fun x hx y hy he ↦ (h.left x hx).symm.trans ((congrArg g he).trans (h.left y hy))

variable [DendriteC2.Tree X] [DendriteC2.Tree Y]

private theorem iterate_onto {u : X → X} (h : MonotoneOnto u) (n : ℕ) :
    MonotoneOnto (u^[n]) := by
  induction n with
  | zero => exact .of_homeomorph (.refl X)
  | succ n ih =>
    rw [iterate_succ]
    exact ih.comp h

/-- Correct one of the two maps so that both maps match the branches
by mutually inverse bijections. -/
theorem exists_aligned (hx : (branches X).Finite)
    (hf : MonotoneOnto f) (hg : MonotoneOnto g) : ∃ k : Y → X, Aligned f k := by
  obtain ⟨n, hn⟩ := return_on_finite hx (branch_surj (hg.comp hf))
  let k := (g ∘ f)^[n] ∘ g
  have hk : MonotoneOnto k := (iterate_onto (hg.comp hf) n).comp hg
  have hl (x) (h : x ∈ branches X) : k (f x) = x := hn x h
  have hr (y) (h : y ∈ branches Y) : k y ∈ branches X ∧ f (k y) = y := by
    obtain ⟨x, hx, rfl⟩ := branch_surj hf h
    rwa [hl x hx, and_iff_left rfl]
  refine ⟨k, hf, hk, ?_, fun _ h ↦ (hr _ h).1, hl, fun _ h ↦ (hr _ h).2⟩
  intro x h
  obtain ⟨y, hy, rfl⟩ := branch_surj hk h
  rwa [(hr _ hy).2]

end TopologyByExample.DendriteIsolation
