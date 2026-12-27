/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.InKernel
public import TopologyByExample.Theorems.JacksonMauldin.OutKernel
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Data.Fin.VecNotation

/-!
# A compactum in three-space with a nonanalytic two-dimensional kernel

Following Jackson and Mauldin, encode well-foundedness on a Cantor
set of distinguished points, one in each planar section. Our sections
use vertical strips in a square. A horizontal level cut of each bad
section provides the closed separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory
open PolishSpaces
open MeasureTheory

/-- Read the binary parameter in the last coordinate via the Cantor set. -/
def embed (p : Cantor × Plane) : Fin 3 → ℝ :=
  ![p.2.1, p.2.2, (cantorSetHomeomorphNatToBool.symm p.1).val]

theorem continuous_embed : Continuous embed := by
  refine continuous_pi fun i ↦ ?_
  fin_cases i
  · exact continuous_snd.fst
  · exact continuous_snd.snd
  · exact continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp
      continuous_fst)

theorem injective_embed : Injective embed := by
  intro p q h
  exact Prod.ext (cantorSetHomeomorphNatToBool.symm.injective (Subtype.ext (congrFun h 2)))
    (Prod.ext (congrFun h 0) (congrFun h 1))

/-- The Jackson–Mauldin construction in three-space. -/
def space : Set (Fin 3 → ℝ) := embed '' carrier

theorem space_compact : IsCompact space := carrier_compact.image continuous_embed

/-- The homeomorphism from the compact family to its Euclidean copy. -/
def model : carrier ≃ₜ space :=
  imageHomeo carrier_compact continuous_embed.continuousOn injective_embed.injOn

theorem space_dimension : CoveringDimLe space 2 ∧ ¬CoveringDimLe space 1 :=
  ⟨Homeomorph.coveringDimLe_of_homeomorph model carrier_upper,
    fun h ↦ carrier_lower (Homeomorph.coveringDimLe_of_homeomorph model.symm h)⟩

/-- Membership in the kernel along the distinguished Cantor set tests
exactly whether the coded tree is well-founded. -/
theorem kernel_trace : (model ∘ marker) ⁻¹' kernel space = good := by
  rw [preimage_comp, kernel_preimage]
  ext z
  exact ⟨good_of_marker, marker_in⟩

/-- The two-dimensional kernel of the compactum is not analytic. -/
theorem kernel_not_analytic : ¬AnalyticSet (kernel space) := by
  intro h
  have : PolishSpace Cantor := {}
  have : PolishSpace space := space_compact.isClosed.polishSpace
  exact good_not_analytic (kernel_trace ▸ analyticSet_preimage_of_continuous
    (model.continuous.comp continuous_marker) h)

/-- A two-dimensional compactum in real three-space with nonanalytic kernel. -/
theorem exists_compact_nonanalytic :
    ∃ X : Set (Fin 3 → ℝ), IsCompact X ∧ CoveringDimLe X 2 ∧ ¬CoveringDimLe X 1 ∧
      ¬AnalyticSet (kernel X) :=
  ⟨space, space_compact, space_dimension.1, space_dimension.2, kernel_not_analytic⟩

end TopologyByExample.JacksonMauldin
