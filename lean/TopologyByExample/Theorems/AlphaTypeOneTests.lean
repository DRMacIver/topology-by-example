/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneLocal
public import TopologyByExample.Theorems.StrongKCCovers
public import TopologyByExample.Theorems.CountablyParacompactRelative
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.CompactClosuresAndCuts
import TopologyByExample.Theorems.DeltaSetSpaceLocal
import TopologyByExample.Theorems.TinyBundle056

/-!
# Covering tests for selection at infinity

Apply the criterion for Fréchet selection at infinity whenever a
covering property forces closed countably compact sets to be compact.
This yields both preservation of Fréchet selection and a necessary
condition for the fourth α-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Closed countably compact subspaces suffice for both conclusions.
In the countably paracompact case the closure of every compact set
is countably compact. In the normal R₀ case it is compact directly. -/
theorem onePoint_cover_test (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X)
    (hc : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) := by
  have he (A : Set (OnePoint X)) := @escape_onePoint X _ h hc A
  refine ⟨fun _ ↦ frechet_onePoint_of_escape he, fun ht _ ↦ local_of_escape ?_ he ht⟩
  intro K hk
  rcases h with h | ⟨h, hr⟩
  · exact hc _ isClosed_closure (CountablyParacompactSpace.countablyCompact_closure hk)
  exact hk.closure

/-- Closed countably compact subsets of a submetacompact space are compact. -/
theorem onePoint_submeta [SubmetacompactSpace X] [CountablyParacompactSpace X] :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test (.inl inferInstance) (fun _ ↦ compact_of_submeta)

/-- The same argument works in meta-Lindelöf spaces. -/
theorem onePoint_meta [MetaLindelofSpace X]
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test h (fun _ ↦ compact_of_meta)

/-- A closed countably compact subspace has finite discrete kernels. -/
theorem onePoint_d (hd : VanDouwenDSpace X)
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test h (fun _ ↦ hd.compact_of_countablyCompact)

/-- Every countably compact σ-discrete subspace is compact. -/
private theorem compact_sigma [SigmaDiscreteSpace X] {F : Set X}
    (hf : IsCountablyCompact F) : IsCompact F := by
  have : SigmaDiscreteSpace F :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr SigmaDiscreteSpace.compact_of_countablyCompact

/-- Apply the cover test to a σ-discrete space. -/
theorem onePoint_sigma [SigmaDiscreteSpace X]
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test h (fun _ _ ↦ compact_sigma)

/-- Every countably compact subspace of a Δ-space is compact. -/
private theorem compact_delta (hd : DeltaSetSpace X) {F : Set X}
    (hf : IsCountablyCompact F) : IsCompact F := by
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (hd.subtype F).compact_of_countablyCompact

/-- Apply the cover test to a Δ-space. -/
theorem onePoint_delta [CountablyParacompactSpace X] (hd : DeltaSetSpace X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test (.inl inferInstance) (fun _ _ ↦ compact_delta hd)

/-- Apply Chaber's theorem to each countably compact set. -/
private theorem compact_diagonal (hd : IsGδ (diagonal X)) {F : Set X}
    (hf : IsCountablyCompact F) : IsCompact F := by
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  have hΔ : IsGδ (diagonal F) := by
    have he : diagonal F = Prod.map (Subtype.val : F → X) Subtype.val ⁻¹' diagonal X := by
      ext p
      exact Subtype.ext_iff
    rw [he]
    exact hd.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  exact isCompact_iff_compactSpace.mpr (SatG.compact_of_countablyCompact_gdelta_diagonal hΔ)

/-- Apply the cover test in the presence of a Gδ diagonal. -/
theorem onePoint_diagonal (hd : IsGδ (diagonal X))
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test h (fun _ _ ↦ compact_diagonal hd)

/-- If the one-point compactification is strongly KC, each countably
compact subset of the original space is closed in the compactification. -/
theorem onePoint_strongKC [StronglyKCSpace (OnePoint X)]
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) := by
  apply onePoint_cover_test h
  intro F _ hf
  exact (isClosed_image_coe.mp
    (StronglyKCSpace.out _ (hf.image OnePoint.continuous_coe))).2

end TopologyByExample.Alpha
