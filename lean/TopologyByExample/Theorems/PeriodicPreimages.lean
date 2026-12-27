/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.CompactZeros
public import TopologyByExample.Theorems.RepellingCycles
import TopologyByExample.Theorems.StableBoundedOrbits

/-!
# Finite sets of points with prescribed returns

For an entire map with compact bounded-orbit set, the points
returning after a specified number of steps with a given delay
form a finite set. For a continuous family with uniform bounds
over compact parameter sets these sets vary continuously, even at
parameters where some points coalesce.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Function Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} {p n : ℕ}

/-- Points which, after `n` steps, are fixed by the `p`th iterate.
Both a shorter delay and a smaller period dividing `p` are allowed. -/
def periodicPreimages (f : X → X) (n p : ℕ) : Set X :=
  f^[n] ⁻¹' ptsOfPeriod f p

/-- Describing the set by a single return equation. -/
theorem mem_periodicPreimages_iff {f : X → X} {z : X} :
    z ∈ periodicPreimages f n p ↔ f^[p + n] z = f^[n] z := by
  rw [iterate_add_apply]
  rfl

/-- Every fixed point gives a solution at every delay and period. -/
theorem nonempty_periodicPreimages {f : X → X} (h : ∃ z, f z = z) (n p : ℕ) :
    (periodicPreimages f n p).Nonempty := by
  obtain ⟨z, hz⟩ := h
  have hh : IsFixedPt f z := hz
  exact ⟨z, mem_periodicPreimages_iff.mpr
    ((hh.iterate _).eq.trans (hh.iterate _).eq.symm)⟩

/-- Every point satisfying a positive return equation has bounded orbit. -/
theorem periodicPreimages_subset_boundedOrbitSet [Bornology X] (f : X → X) (n : ℕ)
    (hp : 0 < p) : periodicPreimages f n p ⊆ boundedOrbitSet f :=
  fun _ h ↦ (iterate_mem_boundedOrbitSet_iff n).mp (mem_boundedOrbitSet_of_periodic hp h)

/-- Compactness of the solution set for a continuous map. -/
theorem isCompact_periodicPreimages [TopologicalSpace X] [T2Space X] [Bornology X] {f : X → X}
    (hf : Continuous f) (hk : IsCompact (boundedOrbitSet f)) (n : ℕ) (hp : 0 < p) :
    IsCompact (periodicPreimages f n p) := by
  apply hk.of_isClosed_subset _ (periodicPreimages_subset_boundedOrbitSet f n hp)
  exact isClosed_eq ((hf.iterate p).comp (hf.iterate n)) (hf.iterate n)

/-- For entire functions, compactness of the bounded-orbit set gives
finiteness of every prescribed return set. -/
theorem finite_periodicPreimages {f : ℂ → ℂ} (hf : Differentiable ℂ f)
    (hk : IsCompact (boundedOrbitSet f)) (n : ℕ) (hp : 0 < p) :
    (periodicPreimages f n p).Finite := by
  have he : periodicPreimages f n p = {z | f^[p + n] z - f^[n] z = 0} := by
    ext z
    exact mem_periodicPreimages_iff.trans sub_eq_zero.symm
  rw [he]
  exact finite_zeros_of_isCompact ((hf.iterate _).sub (hf.iterate _))
    (he ▸ isCompact_periodicPreimages hf.continuous hk n hp)

/-- Continuous motion of the compact sets of solutions in a
continuous family of entire maps with local bounds on their orbits. -/
theorem continuous_periodicPreimages [TopologicalSpace X] [T2Space X] [CompactlyGeneratedSpace X]
    {F : X → ℂ → ℂ} {Z : X → NonemptyCompacts ℂ} (hp : 0 < p)
    (hc : Continuous (uncurry F)) (hd : ∀ x, Differentiable ℂ (F x))
    (hz : ∀ x, (Z x : Set ℂ) = periodicPreimages (F x) n p)
    (hb : ∀ K : Set X, IsCompact K → ∃ L : Set ℂ, IsCompact L ∧
      ∀ x ∈ K, boundedOrbitSet (F x) ⊆ L) :
    Continuous Z := by
  refine continuous_nonemptyCompacts_zeros
    (f := fun x z ↦ (F x)^[p + n] z - (F x)^[n] z)
    ((continuous_iterate_family hc _).sub (continuous_iterate_family hc _))
    (fun x ↦ ((hd x).iterate _).sub ((hd x).iterate _)) ?_ ?_
  · intro x
    rw [hz]
    ext z
    exact mem_periodicPreimages_iff.trans sub_eq_zero.symm
  · intro K hk
    obtain ⟨L, hl, h⟩ := hb K hk
    refine ⟨L, hl, fun x hx ↦ ?_⟩
    rw [hz]
    exact (periodicPreimages_subset_boundedOrbitSet _ n hp).trans (h x hx)

end TopologyByExample
