/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSelectionRegions
public import TopologyByExample.Theorems.CollectionwiseGameBounds
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods in strongly Choquet Menger spaces

The selection argument gives open regions on which every open cover admits
a finite selection with dense union. Under either of two compactness criteria
these regions have compact closures. Homeomorphisms spread the conclusion to
all points when each orbit is open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [StronglyChoquetSpace X]

private theorem compact_region (hw : Wins .point .fin .sequence X)
    (h : ∀ C : Set X, IsClosed C → (∀ U : Set (Set X), Legal .point U →
      ∃ D ⊆ U, D.Finite ∧ C ⊆ closure (⋃₀ D)) → IsCompact C)
    {O : Set X} (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ W ⊆ O, IsOpen W ∧ W.Nonempty ∧ IsCompact (closure W) := by
  obtain ⟨W, hs, hwo, hn, hcov⟩ := SatE.exists_open_dense_of_choquet hw ho hne
  refine ⟨W, hs, hwo, hn, h _ isClosed_closure fun U hu ↦ ?_⟩
  obtain ⟨D, hd, hf, hcl⟩ := hcov U hu
  exact ⟨D, hd, hf, closure_minimal hcl isClosed_closure⟩

omit [StronglyChoquetSpace X] in
private theorem somewhere_of_regions (hne : ¬ IsEmpty X)
    (h : ∀ {O : Set X}, IsOpen O → O.Nonempty →
      ∃ W ⊆ O, IsOpen W ∧ W.Nonempty ∧ IsCompact (closure W)) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨W, -, ho, hw, hk⟩ := h isOpen_univ ⟨x, trivial⟩
  exact fun hn ↦ (hw.mono (interior_maximal subset_closure ho)).ne_empty (hn.out _ hk)

omit [StronglyChoquetSpace X] in
private theorem local_of_regions [OpenOrbitsSpace X]
    (h : ∀ {O : Set X}, IsOpen O → O.Nonempty →
      ∃ W ⊆ O, IsOpen W ∧ W.Nonempty ∧ IsCompact (closure W)) :
    LocallyRelativelyCompactSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨W, hs, ho, ⟨y, hy⟩, hk⟩ :=
    h (OpenOrbitsSpace.out x) ⟨x, Homeomorph.refl X, rfl⟩
  obtain ⟨g, hg⟩ := hs hy
  refine ⟨g.symm '' W, g.symm.isOpenMap _ ho, ⟨y, hy, g.symm_apply_eq.mpr hg.symm⟩, ?_⟩
  exact (hk.image g.symm.continuous).of_isClosed_subset isClosed_closure
    (closure_minimal (image_mono subset_closure) (g.symm.isClosedMap _ isClosed_closure))

/-- Paracompactness makes the closure of a region compact. -/
theorem somewhere_of_choquet_paracompact [ParacompactSpace X]
    (hw : Wins .point .fin .sequence X) (hne : ¬ IsEmpty X) :
    ¬ NowhereLocallyCompactSpace X :=
  somewhere_of_regions hne
    (compact_region hw fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact)

/-- The closed discrete kernel criterion gives a compact neighbourhood. -/
theorem somewhere_of_choquet_cwh [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hw : Wins .point .fin .sequence X) (hne : ¬ IsEmpty X) :
    ¬ NowhereLocallyCompactSpace X :=
  somewhere_of_regions hne (compact_region hw fun _ ↦ compact_of_finite_dense hd)

/-- In a paracompact space, each open orbit contains a region with compact closure. -/
theorem local_of_choquet_paracompact [ParacompactSpace X] [OpenOrbitsSpace X]
    (hw : Wins .point .fin .sequence X) : LocallyRelativelyCompactSpace X :=
  local_of_regions (compact_region hw fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact)

/-- In a collectionwise Hausdorff D-space, each open orbit contains a region
with compact closure. -/
theorem local_of_choquet_cwh [CollectionwiseHausdorffSpace X] [OpenOrbitsSpace X]
    (hd : VanDouwenDSpace X) (hw : Wins .point .fin .sequence X) :
    LocallyRelativelyCompactSpace X :=
  local_of_regions (compact_region hw fun _ ↦ compact_of_finite_dense hd)

end TopologyByExample.CoverGames
