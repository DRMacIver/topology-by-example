/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Coordinates
public import TopologyByExample.Forcing.Cichon.InternalNull.Support
public import TopologyByExample.Forcing.Cichon.InternalNull.Tail
public import TopologyByExample.Forcing.Cichon.Families.Closure

/-!
# Coding the positive trees by a real

The test of positive intersection with a finite cylinder is readable on
Boolean evaluations. Thus a single real recording all such tests for
all tails can be formed inside the generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet Preparation Preparation.Random Cichon.Localization MeasureTheory Filter Point

/-- The test to place a given node in one of the trees. -/
def Positive (z : ℕ → ℕ) (p : Key) : Prop :=
  0 < μ.real (kept z p.1 ∩ {x | take x p.2.1 = p.2.2})

open Classical in
/-- A single real recording every positive cylinder test. -/
def forward (z : ℕ → ℕ) (i : ℕ) : ℕ :=
  if Positive z (Function.invFun index i) then 1 else 0

theorem forward_iff (z : ℕ → ℕ) (p : Key) : forward z (index p) ≠ 0 ↔ Positive z p := by
  rw [forward, Function.leftInverse_invFun index_injective p]
  split <;> simp_all

theorem forward_supports {N : Set ZFSet.{u}} [TransitiveModel N] {c : ZFSet.{u}} {z : ℕ → ℕ}
    (hc : Family N c) (hr : Reads c (forward z)) (k : ℕ) :
    Supports (apply c (zfNat k)) (kept z k) := by
  refine ⟨hc.subset k, fun s hs => ?_⟩
  obtain ⟨n, v, rfl⟩ := node_onto hs
  rw [hr k n v, forward_iff]
  have he : cylinder (node.{u} v) = {x | take x n = v} := Set.ext (in_cylinder v)
  rw [he]
  rfl

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem represented_positive (z : RealName B) (p : Key) :
    Represented fun w => Positive (real w z) p := by
  obtain ⟨k, n, v⟩ := p
  have hr (i : ℕ) : Readable (fun w => trim (real w z) k i) :=
    (readable_read (z i)).map (fun a => if i < start k then (exists_empty i).choose else a)
  obtain ⟨x, hx⟩ := real_name (f := fun w => trim (real w z) k) hr
  have he : cylinder (node.{u} v) = {x | take x n = v} := Set.ext (in_cylinder v)
  obtain ⟨b, hb⟩ := represented_kernel_pos x (cylinder_clopen (node_binary.{u} v))
  refine ⟨b, ?_⟩
  filter_upwards [hx, hb] with w hw h
  rw [hw, he] at h
  exact h

theorem readable_forward (z : RealName B) (i : ℕ) :
    Readable fun w => forward (real w z) i := by
  have h := represented_positive z (Function.invFun index i)
  intro k
  refine ((h.conj (Represented.const (1 = k))).disj
    (h.neg.conj (Represented.const (0 = k)))).congr ?_
  intro w
  simp only [forward]
  split
  next h => simp [h]
  next h => simp [h]

theorem eventually_forward [Nontrivial B] (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ z, Inside t.N z →
      ∃ c, Family t.N c ∧ ∀ k, Supports (apply c (zfNat k)) (kept z k) := by
  filter_upwards [chart_fixed.in_extension B, eventually_inside_map hc forward readable_forward]
    with t ht hi z hz
  obtain ⟨c, h, he⟩ := read_sequence ht (hi z hz)
  exact ⟨c, h, forward_supports h he⟩

end TopologyByExample.Forcing.Reflection.NullTrees
