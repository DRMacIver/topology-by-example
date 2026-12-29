/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
public import TopologyByExample.Theorems.FixedPointCancellation.Gap

/-!
# Skeletons and stability of contacts

Contact between two closed patches can disappear under small motions.
The finiteness of the grids gives a uniform tolerance within which no
new pair of patches can come into contact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

/-- All the patches of the grid. -/
def patches (P : Grid m) := ⋃ p ∈ Iic m, P.cell p

theorem finite_patches (P : Grid m) : P.patches.Finite :=
  (finite_Iic m).biUnion (fun p _ ↦ P.finite p)

theorem mem_patches {p : ℕ} {A} (ha : A ∈ P.cell p) : A ∈ P.patches :=
  mem_biUnion (P.dim ha : p ∈ Iic m) ha

theorem compact_patch {A} (ha : A ∈ P.patches) : IsCompact A := by
  obtain ⟨p, -, hp⟩ := mem_iUnion₂.mp ha
  exact P.compact hp

/-- Union of all patches in a given subfamily. -/
def carrier (I : Set (Set (V m))) := ⋃ A ∈ I, A

theorem compact_carrier {p : ℕ} {I : Set (Set (V m))} (h : I ⊆ P.cell p) :
    IsCompact (carrier I) :=
  ((P.finite p).subset h).isCompact_biUnion (fun _ ha ↦ P.compact (h ha))

/-- The closed skeleton through dimension k. -/
def skeleton (P : Grid m) (k : ℕ) := ⋃ p ∈ Iic k, carrier (P.cell p)

theorem compact_skeleton (P : Grid m) (k : ℕ) : IsCompact (P.skeleton k) :=
  (finite_Iic k).isCompact_biUnion fun _ _ ↦ compact_carrier (Subset.refl _)

theorem flats_skeleton (P : Grid m) (k : ℕ) : OnFlats k (P.skeleton k) :=
  OnFlats.biUnion (finite_Iic k) fun p hp ↦
    OnFlats.biUnion (P.finite p) fun _ ha ↦ (P.flats ha).mono_dim hp

theorem mem_skeleton {k p : ℕ} {A} (ha : A ∈ P.cell p) (h : p ≤ k) :
    A ⊆ P.skeleton k :=
  fun _ hx ↦ mem_biUnion (h : p ∈ Iic k) (mem_biUnion ha hx)

theorem bound_skeleton {k : ℕ} {x} (hx : x ∈ P.skeleton k) : ‖x‖ ≤ 1 / 4 := by
  obtain ⟨p, -, hx⟩ := mem_iUnion₂.mp hx
  obtain ⟨A, ha, hx⟩ := mem_iUnion₂.mp hx
  exact P.bound ha _ hx

/-- The contact relation does not acquire new pairs under a sufficiently small change. -/
theorem stable (P Q : Grid m) (H : E m ≃ₜ E m) :
    ∃ δ > 0, ∀ L : E m ≃ₜ E m, (∀ y, dist (L y) y < δ) →
      ∀ {p q A B}, A ∈ P.cell p → B ∈ Q.cell q →
        Contact (H.trans L) A B → Contact H A B := by
  let A' (A : Set (V m)) := (H ∘ base m) '' A
  let B' (B : Set (V m)) := base m '' B
  have hb := (base m).continuous_of_finiteDimensional
  obtain ⟨δ, hδ, hu⟩ := Cancellation.simultaneous_gap (A := A') (B := B')
    P.finite_patches Q.finite_patches
    (fun _ ha ↦ (compact_patch ha).image (H.continuous.comp hb))
    (fun _ hb' ↦ (compact_patch hb').image hb)
  refine ⟨δ, hδ, fun L hl {p q A B} ha hb h ↦ ?_⟩
  obtain ⟨x, hx, y, hy, he⟩ := h
  by_contra hf
  have hd : Disjoint (A' A) (B' B) := by
    rw [Set.disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, h⟩
    exact hf ⟨u, hu, v, hv, h.symm⟩
  have h' := hu A (mem_patches ha) B (mem_patches hb) hd _
    (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy)
  change δ ≤ dist (H (x, 0)) (y, 0) at h'
  rw [← he, Homeomorph.trans_apply, dist_comm] at h'
  exact (hl _).not_ge h'

end TopologyByExample.FixedPointIndex.Sweep.Grid
