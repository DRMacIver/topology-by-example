/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeSheets
public import TopologyByExample.Theorems.MetaLindelofPoints
import TopologyByExample.Theorems.EscapeBound
import TopologyByExample.Theorems.EscapeLayers
import all TopologyByExample.Theorems.DimensionSheets
import all TopologyByExample.Theorems.EscapeCover
import all TopologyByExample.Theorems.PeanoRecognitionLocal

/-!
# Torsion in finite dimension with compact point closures

A point-countable refinement gives a countable subcover on the closure
of the image of a compact second countable space. Each point closure
is covered after finitely many steps by compactness. This suffices for
the uniform multiplicity bound used in the periodic chain comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Escape

open CWComplexes CoverSheetColour

variable {X : Type*} [TopologicalSpace X] [MetaLindelofSpace X]

/-- A uniform multiplicity bound on continuous images of compact second
countable spaces, assuming compact point closures in the target. -/
theorem compact_image_of_compact_points (hp : ∀ x : X, IsCompact (closure {x}))
    {d : ℕ} (hd : CoveringDimLe X d) {M : Type*} [TopologicalSpace M]
    [CompactSpace M] [SecondCountableTopology M] {f : M → X} (hf : Continuous f) :
    BoundedRefinements (range f) ((d + 1) * (d + 2) - 1) := by
  classical
  intro W ho hw
  obtain ⟨S, hs, hcov⟩ := cover_indices hf W ho hw
  obtain ⟨e, hi⟩ := hs.to_subtype.exists_injective_nat
  let s (n : ℕ) : Finset X := (((finite_Iic n).preimage hi.injOn).image Subtype.val).toFinset
  have hmem (n : ℕ) (x : X) : x ∈ s n ↔ ∃ h : x ∈ S, e ⟨x, h⟩ ≤ n := by
    simp [s]
  let A (n : ℕ) := (closure (range f))ᶜ ∪ ⋃ x ∈ s n, W x
  have hm : Monotone A := by
    intro m n h
    refine union_subset_union_right _ ?_
    apply biUnion_mono _ (fun _ _ ↦ Subset.rfl)
    intro x hx
    obtain ⟨hxS, hxm⟩ := (hmem m x).mp hx
    exact (hmem n x).mpr ⟨hxS, hxm.trans h⟩
  have hA (n : ℕ) : IsOpen (A n) :=
    isClosed_closure.isOpen_compl.union (isOpen_biUnion fun i _ ↦ ho i)
  have hall (x : X) : ∃ n, x ∈ A n := by
    by_cases hx : x ∈ closure (range f)
    · obtain ⟨i, hiS, hxi⟩ := hcov x hx
      exact ⟨e ⟨i, hiS⟩, Or.inr (mem_iUnion₂.mpr ⟨i, (hmem _ i).mpr ⟨hiS, le_rfl⟩, hxi⟩)⟩
    exact ⟨0, Or.inl hx⟩
  let D (n : ℕ) := (A n)ᶜ
  have ha : Antitone D := fun _ _ h ↦ compl_subset_compl.mpr (hm h)
  have he (x : X) : ∃ n, x ∉ D n := by
    obtain ⟨n, hn⟩ := hall x
    exact ⟨n, fun h ↦ h hn⟩
  have hc (x : X) : ∃ n, Disjoint (closure {x}) (D n) := by
    obtain ⟨n, hn⟩ := (hp x).elim_directed_cover A hA
      (fun y _ ↦ mem_iUnion.mpr (hall y)) hm.directed_le
    exact ⟨n, disjoint_compl_right.mono_left hn⟩
  have hb (n : ℕ) : ∃ t : Finset X, closure (range f) \ D n ⊆ ⋃ x ∈ t, W x :=
    ⟨s n, fun _ hx ↦ (show _ ∈ A n from notMem_compl_iff.mp hx.2).resolve_left
      (notMem_compl_iff.mpr hx.1)⟩
  have h := layers hd hf W ho D ha hb _ isCompact_univ
    (empty_iterate hd hf D ha (fun n ↦ (hA n).isClosed_compl) he hc)
  rw [image_univ] at h
  rw [Nat.sub_add_cancel (show 1 ≤ (d + 1) * (d + 2) from Nat.mul_pos (by omega) (by omega))]
  exact h

variable [FiniteDimensionalSpace X] [AsphericalSpace X]

/-- In finite-dimensional aspherical meta-Lindelöf spaces with compact
point closures, local control of paths rules out torsion. -/
theorem of_compact_points (hp : ∀ x : X, IsCompact (closure {x})) (h : SemilocallySimple X) :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact torsionFree (n := (d + 1) * (d + 2) - 1) h fun _ _ _ _ _ hf ↦
    compact_image_of_compact_points hp hd hf

/-- In locally path connected spaces it suffices to control based loops. -/
theorem loops_of_compact_points [LocallyPathConnectedSpace X]
    (hp : ∀ x : X, IsCompact (closure {x})) (h : LocalHomotopy.SemiSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  of_compact_points hp (PolishSpaces.trivial_paths h)

end TopologyByExample.Escape
