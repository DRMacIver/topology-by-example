/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarAdjust
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Forth and back in a single round

A round extends a finite partial matching to include a prescribed point
on each side. Both extensions can avoid the same forbidden columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A : Set ℕ}

/-- A permutation with a finite protected matching between the two sets. -/
structure Frame (A : Set ℕ) (D E : Set (Power p J)) where
  /-- The current permutation. -/
  f : Motion p J A
  /-- The domain of the protected matching. -/
  s : Set (Power p J)
  fin : s.Finite
  source : s ⊆ D
  target : MapsTo f.bij s E

namespace Frame

variable {D E : Set (Power p J)}

/-- Start with no prescribed images. -/
def init : Frame A D E :=
  ⟨Motion.start, ∅, finite_empty, empty_subset _, fun _ hx ↦ hx.elim⟩

/-- Previous matches are permanent, and both new requests are met. -/
def Round (n : ℕ) (x y : Power p J) (a b : Frame A D E) (T : Set ℕ) : Prop :=
  Update n (A \ T) a.f b.f ∧ a.s ⊆ b.s ∧ EqOn b.f.bij a.f.bij a.s ∧
    x ∈ b.s ∧ y ∈ b.f.bij '' b.s

/-- One round of the matching construction. -/
theorem step (hd : Dense D) (he : Dense E) (hD : ∀ x ∈ D, Thick A x)
    (hE : ∀ y ∈ E, Thick A y) (n : ℕ) {x y : Power p J} (hx : x ∈ D) (hy : y ∈ E)
    (a : Frame A D E) {F : Set ℕ} (hf : F.Finite) :
    ∃ (b : Frame A D E) (T : Set ℕ), T.Finite ∧ Disjoint T F ∧ Round n x y a b T := by
  obtain ⟨u, U, hu, huf, h₁, h₂, h₃⟩ := a.f.adjust a.fin a.target he hE (hD x hx) n hf
  let K := insert x a.s
  have hk : K ⊆ D := insert_subset hx a.source
  have huE : MapsTo u.bij K E := by
    rintro z (rfl | hz)
    · exact h₃
    · rw [h₂ hz]
      exact a.target hz
  have huD : MapsTo u.rev.bij (u.bij '' K) D := by
    rintro _ ⟨z, hz, rfl⟩
    exact (u.bij.symm_apply_apply z).symm ▸ hk hz
  obtain ⟨v, V, hv, hvf, h₄, h₅, h₆⟩ := u.rev.adjust
    ((a.fin.insert x).image _) huD hd hD (hE y hy) n hf
  have hvu : EqOn v.rev.bij u.bij K := by
    intro z hz
    have h' : v.bij (u.bij z) = z := (h₅ (mem_image_of_mem _ hz)).trans
      (u.bij.symm_apply_apply _)
    exact v.bij.symm_apply_eq.mpr h'.symm
  have hvE : MapsTo v.rev.bij (insert (v.bij y) K) E := by
    rintro z (rfl | hz)
    · exact (v.bij.symm_apply_apply y).symm ▸ hy
    · rw [hvu hz]
      exact huE hz
  let b : Frame A D E := ⟨v.rev, _, (a.fin.insert x).insert (v.bij y),
    insert_subset h₆ hk, hvE⟩
  refine ⟨b, U ∪ V, hu.union hv, disjoint_union_left.mpr ⟨huf, hvf⟩,
    (h₁.mono ?_).trans (h₄.rev.mono ?_), fun z hz ↦ .inr (.inr hz),
    fun z hz ↦ (hvu (.inr hz)).trans (h₂ hz), .inr (.inl rfl),
    v.bij y, .inl rfl, v.bij.symm_apply_apply y⟩
  · exact fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (.inl h')⟩
  · exact fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (.inr h')⟩

end Frame

end TopologyByExample.Canjar
