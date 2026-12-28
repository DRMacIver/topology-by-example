/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FundamentalGroupLifts
import all TopologyByExample.Theorems.FundamentalGroupLifts
import all TopologyByExample.Theorems.PathDevelopment
import Mathlib.Topology.Subpath

/-!
# Finite generation from finitely many chart transitions

When the increments of paths are given by endpoint labels on a finite
open cover, it suffices to bound the differences between these labels
and a reference labelling. Subdivide a loop into pieces and the
intermediate reference labels cancel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X ι : Type*} [TopologicalSpace X] {U : ι → Set X}

/-- If chart labels differ from one arbitrary reference labelling by
only finitely many values per chart on the path component, the
fundamental group is finitely generated. -/
theorem fg_of_finite_increments [Finite ι] (x : X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (v : ∀ {a b : X}, Path a b → FundamentalGroup X x)
    (ht : ∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p)
    (hl : ∀ p : Path x x, v p = FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p))
    (hh : ∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q)
    (g : ι → X → FundamentalGroup X x) (f : X → FundamentalGroup X x)
    (hg : ∀ i {a b : X} (p : Path a b), (∀ t, p t ∈ U i) → (g i b)⁻¹ * g i a = v p)
    (hf : ∀ i, ((fun y ↦ g i y * (f y)⁻¹) '' pathComponent x).Finite) :
    Group.FG (FundamentalGroup X x) := by
  let k (i : ι) (y : X) := g i y * (f y)⁻¹
  let T := insert (f x) (⋃ i, k i '' pathComponent x)
  let H := Subgroup.closure T
  have h0 : f x ∈ H := Subgroup.subset_closure (mem_insert _ _)
  refine Group.fg_iff.mpr ⟨T, top_unique ?_, (finite_iUnion hf).insert _⟩
  suffices ∀ p : Path x x, v p ∈ H by
    rintro ⟨a⟩ _
    exact Quotient.inductionOn a fun p ↦ (congrArg (· ∈ H) (hl p)).mp (this p)
  intro p
  obtain ⟨t, hz, hm, ⟨N, hN⟩, hi⟩ := partition ho p.continuous fun t ↦ hc (p t)
  have hk (i : ι) (s : I) : k i (p s) ∈ H := by
    have hj : Joined x (p s) := ⟨(p.subpath 0 s).cast p.source.symm rfl⟩
    exact Subgroup.subset_closure (.inr (mem_iUnion.mpr ⟨i, _, hj, rfl⟩))
  have hp (n : ℕ) : f (p (t n)) * v (p.subpath 0 (t n)) ∈ H := by
    induction n with
    | zero =>
      obtain ⟨i, h⟩ := hc (p 0)
      rw [hz, Path.subpath_self, ← hg i _ (fun _ ↦ h), inv_mul_cancel, mul_one, p.source]
      exact h0
    | succ n ih =>
      obtain ⟨i, hu⟩ := hi n
      have he := hg i _ (subpath_mem p (hm (Nat.le_succ n)) hu)
      have hh' := hh _ _ (Path.Homotopic.subpath_trans_subpath p 0 (t n) (t (n + 1)))
      rw [← hh', ht, ← he]
      have h := H.mul_mem (H.inv_mem (hk i (t (n+1)))) (H.mul_mem (hk i (t n)) ih)
      simpa only [k, mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel_left] using h
  have h := hp N
  rw [hN, Path.subpath_zero_one, cast_value v, p.target] at h
  exact (H.mul_mem_cancel_left h0).mp h

end TopologyByExample.FreeCharts
