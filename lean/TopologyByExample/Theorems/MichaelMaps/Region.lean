/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Projection
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Clopen
public import Mathlib.Data.Set.Finite.Range

/-!
# Fibers with a single possible accumulation height

A relation over the Cantor space uses the isolated heights of a convergent
sequence and its limit. Each odd digit that is on bounds the allowed heights
by an initial finite segment. At isolated heights the rows may be arbitrary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

/-- The base is Cantor space. -/
abbrev Bits := ℕ → Bool

/-- Isolated heights, with one limit point. -/
abbrev Height := OnePoint ℕ

theorem bit_clopen (n : ℕ) : IsClopen {x : Bits | x n = true} :=
  (isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply n)

theorem height_clopen (n : ℕ) : IsClopen ({(n : Height)} : Set Height) := by
  refine ⟨isClosed_singleton, ?_⟩
  simpa using OnePoint.isOpenMap_coe ({n} : Set ℕ) (isOpen_discrete _)

/-- The finite set of heights from 0 to k + 1 inclusive. -/
def front (k : ℕ) : Set Height := (↑) '' Iic (k + 1)

theorem front_closed (k : ℕ) : IsClosed (front k) :=
  ((Set.finite_Iic _).image _).isClosed

theorem mem_front {k n : ℕ} : (n : Height) ∈ front k ↔ n ≤ k + 1 := by
  exact OnePoint.coe_injective.mem_set_image

theorem limit_not_mem_front (k : ℕ) : (∞ : Height) ∉ front k :=
  OnePoint.infty_notMem_image_coe

/-- At the first odd digit that is on, only finitely many heights remain. -/
def bounded (x : Bits) (z : Height) : Prop :=
  ∀ k, x (2 * k + 1) = true → z ∈ front k

/-- The relation given by the height bound and its isolated horizontal rows. -/
def region (R : ℕ → Set Bits) : Set (Bits × Height) :=
  {p | bounded p.1 p.2 ∧ ∀ n : ℕ, p.2 = n → p.1 ∈ R n}

private theorem all_implications {X : Type} [TopologicalSpace X]
    {P Q : ℕ → X → Prop} (hp : ∀ n, IsOpen {x | P n x})
    (hq : ∀ n, IsClosed {x | Q n x}) :
    IsClosed {x | ∀ n, P n x → Q n x} := by
  have h (n) : IsClosed {x | P n x → Q n x} := by
    simp only [imp_iff_not_or]
    exact (hp n).isClosed_compl.union (hq n)
  simpa only [ofPred_forall] using isClosed_iInter h

/-- Each vertical fiber is closed regardless of the individual rows. -/
theorem region_fiber_closed (R : ℕ → Set Bits) (x : Bits) :
    IsClosed (fiber (region R) x) := by
  change IsClosed ({z | bounded x z} ∩ {z : Height | ∀ n : ℕ, z = n → x ∈ R n})
  apply IsClosed.inter
  · exact all_implications (fun _ ↦ isOpen_const) front_closed
  · exact all_implications (fun n ↦ (height_clopen n).isOpen) fun _ ↦ isClosed_const

/-- For closed rows the entire graph is closed. -/
theorem region_closed {R : ℕ → Set Bits} (hr : ∀ n, IsClosed (R n)) :
    IsClosed (region R) := by
  change IsClosed ({p : Bits × Height | bounded p.1 p.2} ∩
    {p : Bits × Height | ∀ n : ℕ, p.2 = n → p.1 ∈ R n})
  apply IsClosed.inter
  · exact all_implications (fun n ↦ (bit_clopen _).isOpen.preimage continuous_fst)
      (fun n ↦ (front_closed n).preimage continuous_snd)
  · exact all_implications (fun n ↦ (height_clopen n).isOpen.preimage continuous_snd)
      (fun n ↦ (hr n).preimage continuous_fst)

end TopologyByExample.MichaelMaps
