/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMotions.Request
public import TopologyByExample.Spaces.CarpetMotions.Disjoint

/-!
# A vertical slide is approximable by homeomorphisms

Select distinct transverse coordinates for the requests with nonzero displacement,
avoiding all stationary requests. Combining the vertical pushes in their own disjoint
strips gives a single homeomorphism meeting every prescribed open rectangle while
staying within the slide.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

namespace Patch

variable {B : Set P} (C : Patch B) {x y : P} {U V : Set P}

theorem approximable (hb : IsCompact B) : Approximable changes (C.family hb) := by
  intro ι _ U V hu hv hh
  choose x hx hxu hxy using hh
  choose y hy hyv using hxy
  let I := {i : ι // x i ≠ y i}
  let T (i : I) := {u | C.good (U i.val) (V i.val) u}
  have ht (i : I) : (T i).Infinite :=
    C.good_infinite (hu _) (hv _) (hxu _) (hyv _) (hx _) (hy _) i.property
  obtain ⟨W, hw, hd, he⟩ := strips T ht (finite_range fun i ↦ (x i).1)
  let R (i : I) : Set P := Prod.fst ⁻¹' W i
  have h (i : I) : ∃ g : P ≃ₜ P, Generated g ∧ Supported (R i) g ∧
      Supported (interior B) g ∧ (∀ z ∈ B, C.rel z (g z)) ∧
      ∃ z ∈ B, z ∈ R i ∧ z ∈ U i.val ∧ g z ∈ V i.val := by
    obtain ⟨u, hg, hwu⟩ := hw i
    exact C.realize hwu hg
  choose g hg hs hg' hm hh' using h
  have hr (i j : I) (h : i ≠ j) : Disjoint (R i) (R j) :=
    Disjoint.preimage _ (hd i j h)
  obtain ⟨k, hk, heq, hk'⟩ := combine_disjoint changes R hr g hg hs
  refine ⟨k, hk, ?_, ?_, ?_⟩
  · intro z hz
    rcases hk' z with h' | ⟨i, _, h'⟩
    · exact h'
    exact h'.trans (hg' i z hz)
  · intro z hz
    change C.rel z (k z)
    rcases hk' z with h' | ⟨i, _, h'⟩
    · rw [h']
      exact C.refl hz
    rw [h']
    exact hm i z hz
  · intro i
    by_cases hi : x i = y i
    · have eh : k (x i) = x i := by
        rcases hk' (x i) with h' | ⟨j, hj, _⟩
        · exact h'
        exact (disjoint_left.mp (he j) hj ⟨i, rfl⟩).elim
      exact ⟨x i, hx i, hxu i, by rw [eh, hi]; exact hyv i⟩
    · let j : I := ⟨i, hi⟩
      obtain ⟨z, hz, hz', hzu, hgv⟩ := hh' j
      exact ⟨z, hz, hzu, by rw [heq j hz']; exact hgv⟩

/-- The elementary vertical motion in this patch. -/
def slide (hb : IsCompact B) : Motion changes B where
  toFamily := C.family hb
  refl _ := C.refl
  approx := C.approximable hb

theorem within (hb : IsCompact B) : (C.slide hb).Within (ball 0 C.r) := by
  intro x _ y hy
  rcases eq_or_ne y x with h | h
  · exact Or.inl h
  exact Or.inr (C.active hy h.symm)

end Patch

end TopologyByExample.CarpetMotions
