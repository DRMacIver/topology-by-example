/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionImages
public import Mathlib.Topology.Order.Lattice

/-!
# Increasing output functions and bounds on infinite sets

A continuous recursive normalization majorizes each Baire-space function by
a strictly increasing one. For increasing functions, a common eventual bound
along an infinite set extends to a common eventual bound on all coordinates.
Both constructions retain explicit witnesses for the scale-space argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A continuous pointwise majorant which increases strictly at every step. -/
def increasingMajorant (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0
  | n + 1 => max (f (n + 1)) (increasingMajorant f n + 1)

/-- The normalized function majorizes the original function pointwise. -/
theorem le_increasingMajorant (f : ℕ → ℕ) (n : ℕ) : f n ≤ increasingMajorant f n := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_left _ _

/-- The normalized function is strictly increasing. -/
theorem strictMono_increasingMajorant (f : ℕ → ℕ) : StrictMono (increasingMajorant f) :=
  strictMono_nat_of_lt_succ fun _ ↦ (Nat.lt_succ_self _).trans_le (le_max_right _ _)

/-- The entire normalization map is continuous in the product topology. -/
theorem continuous_increasingMajorant : Continuous increasingMajorant := by
  apply continuous_pi
  intro n
  induction n with
  | zero => exact continuous_apply 0
  | succ n ih =>
    exact (continuous_apply (n + 1)).max
      ((continuous_of_discreteTopology : Continuous (fun k : ℕ ↦ k + 1)).comp ih)

/-- Every infinite set of natural indices has a member at or above any given index. -/
theorem exists_mem_ge_of_infinite {I : Set ℕ} (hI : I.Infinite) (n : ℕ) :
    ∃ k ∈ I, n ≤ k := by
  obtain ⟨k, hk, hkn⟩ := (hI.sdiff (finite_Iio n)).nonempty
  exact ⟨k, hk, le_of_not_gt hkn⟩

/-- An eventual bound along an infinite set bounds every increasing family on all indices. -/
theorem isEventuallyBounded_of_monotone_of_bound_on_infinite
    {F : Set (ℕ → ℕ)} {I : Set ℕ} (hI : I.Infinite)
    (hmono : ∀ f ∈ F, Monotone f) (g : ℕ → ℕ)
    (hg : ∀ f ∈ F, ∀ᶠ n in atTop, n ∈ I → f n ≤ g n) : IsEventuallyBounded F := by
  choose k hkI hkn using exists_mem_ge_of_infinite hI
  refine ⟨fun n ↦ g (k n), ?_⟩
  intro f hf
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg f hf)
  filter_upwards [eventually_ge_atTop N] with n hn
  exact (hmono f hf (hkn n)).trans (hN (k n) (hn.trans (hkn n)) (hkI n))

/-- A bound on normalized image functions also bounds the original image. -/
theorem isEventuallyBounded_range_of_majorant {X : Type*} (f : X → ℕ → ℕ)
    (h : IsEventuallyBounded (range fun x ↦ increasingMajorant (f x))) :
    IsEventuallyBounded (range f) := by
  obtain ⟨g, hg⟩ := h
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hfx : f x ≤ᶠ[atTop] increasingMajorant (f x) :=
    Eventually.of_forall (le_increasingMajorant (f x))
  exact hfx.trans (hg _ (mem_range_self x))

end TopologyByExample.ScaleSets
