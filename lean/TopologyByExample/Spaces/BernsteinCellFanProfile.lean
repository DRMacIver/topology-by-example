/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCellFan
public import TopologyByExample.Spaces.BernsteinCellGeometry
public import TopologyByExample.Spaces.CompactCellClopens
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.SeparationVariants

/-!
# Subspaces of the Bernstein cell fan

The countably many cells and the tip give size and density bounds. Each
cell is open, so its failures of hereditary properties pass to the fan.
Its compactness and hyperconnectedness also rule out KC for the square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CompactCellColumns

open Space

variable {Z : Type} {e : Label → Z}

/-- A countable family of cells of size continuum and one point still have
size continuum. -/
theorem cardinal_space_of_continuum (hz : #Z = 𝔠) : #(Space e) = 𝔠 := by
  refine le_antisymm ?_ (hz ▸ mk_le_of_injective (pt_injective (e := e) ⟨0, 0⟩))
  let f : Z ⊕ (Slot × Z) → Space e := Sum.elim (fun _ ↦ tip) (fun p ↦ pt p.1 p.2)
  have hf : Function.Surjective f := by
    intro x
    cases x with
    | tip => exact ⟨.inl (e fun _ ↦ 0), rfl⟩
    | pt s z => exact ⟨.inr (s, z), rfl⟩
  have hs : #Slot ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  refine (mk_le_of_surjective hf).trans ?_
  rw [← add_def, ← mul_def, hz]
  exact (add_le_add le_rfl (mul_le_mul' hs le_rfl)).trans_eq
    (by rw [continuum_mul_self, continuum_add_self])

variable [TopologicalSpace Z]

instance [SeparableSpace Z] : SeparableSpace (Space e) where
  exists_countable_dense := by
    obtain ⟨D, hd, hD⟩ := exists_countable_dense Z
    refine ⟨_, (countable_iUnion fun s : Slot ↦ hd.image (pt (e := e) s)).insert tip,
      dense_iff_inter_open.mpr ?_⟩
    rintro U hu ⟨x, hx⟩
    cases x with
    | tip => exact ⟨_, hx, mem_insert _ _⟩
    | pt s z =>
      obtain ⟨y, hy, hyd⟩ := dense_iff_inter_open.mp hD _
        (hu.preimage (continuous_pt s)) ⟨z, hx⟩
      exact ⟨pt s y, hy, Or.inr (mem_iUnion.mpr ⟨s, mem_image_of_mem _ hyd⟩)⟩

/-- A compact nontrivial hyperconnected cell would have to be Hausdorff if
the square were KC. -/
theorem not_kcSquare_of_preirreducibleSpace [CompactSpace Z] [PreirreducibleSpace Z]
    [Nontrivial Z] : ¬ KCSquare (Space e) := by
  intro h
  let f := pt (e := e) ⟨0, 0⟩
  have hf : Continuous f := continuous_pt _
  have : T2Space (range f) := (kcSquare_iff.mp h _ (isCompact_range hf)).2
  have hi := (PreirreducibleSpace.isPreirreducible_univ (X := Z)).image _
    hf.rangeFactorization.continuousOn
  obtain ⟨x, y, hne⟩ := exists_pair_ne Z
  have he : rangeFactorization f x = rangeFactorization f y :=
    hi.subsingleton (mem_image_of_mem _ (mem_univ x)) (mem_image_of_mem _ (mem_univ y))
  exact hne (pt_injective (e := e) ⟨0, 0⟩ (congrArg Subtype.val he))

end TopologyByExample.CompactCellColumns

namespace TopologyByExample.BernsteinCellFan

open CompactCellColumns

/-- The fan has cardinality continuum. -/
theorem cardinal_space : #Space = 𝔠 :=
  cardinal_space_of_continuum BernsteinCell.cardinal_space

/-- The first cell witnesses failure of the Fréchet–Urysohn property. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace Space := fun _ ↦
  BernsteinCell.not_frechetUrysohnSpace
    (isOpenEmbedding_pt (e := embed) ⟨0, 0⟩).isEmbedding.isInducing.frechetUrysohnSpace

/-- Every countable deletion still leaves a connected subset of the first
cell containing at least two points. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  intro h
  have he := isOpenEmbedding_pt (e := embed) ⟨0, 0⟩
  exact BernsteinCell.not_hasCountableDispersionSet
    (hasCountableDispersionSet_of_injective he.injective he.continuous)

/-- The first cell is a non-scattered subspace. -/
theorem not_scatteredSpace : ¬ ScatteredSpace Space := by
  intro h
  have he := isOpenEmbedding_pt (e := embed) ⟨0, 0⟩
  exact BernsteinCell.not_scatteredSpace (ScatteredSpace.of_injective he.injective he.continuous)

/-- A regular open basis would induce one on the open first cell. -/
theorem not_semiregularSpace : ¬ SemiregularSpace Space := fun _ ↦
  BernsteinCell.not_semiregularSpace
    (.of_isOpenEmbedding (isOpenEmbedding_pt (e := embed) ⟨0, 0⟩))

/-- The compact first cell obstructs KC for the square. -/
theorem not_kcSquare : ¬ KCSquare Space := by
  have : Nontrivial BernsteinCell.Space := ⟨BernsteinCell.top, BernsteinCell.leaf 0, by nofun⟩
  exact not_kcSquare_of_preirreducibleSpace

end TopologyByExample.BernsteinCellFan
