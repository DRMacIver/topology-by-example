/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakTests
public import TopologyByExample.Theorems.ClosedCompactSaturations
import all TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Theorems.AlphaOneCoverFan
import TopologyByExample.Theorems.CompactClosuresAndCuts

/-!
# Hemicompactness and a countable base at infinity

When compact sets have compact closure, hemicompactness is equivalent
to countable character at infinity. Such a base gives every α-selection
and permits selection of one point per set witnessing closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests Alpha

variable {X : Type*} [TopologicalSpace X]

/-- When compact sets have compact closure, the closed compact subsets suffice
both for testing hemicompactness and for generating neighbourhoods at infinity. -/
theorem countable_infty_iff (h : ∀ K : Set X, IsCompact K → IsCompact (closure K)) :
    (𝓝 (∞ : OnePoint X)).IsCountablyGenerated ↔ Hemicompact X := by
  constructor
  · intro hc
    obtain ⟨K, hk, hb⟩ := (hasBasis_nhds_infty (X := X)).exists_antitone_subbasis
    refine ⟨K, fun n ↦ (hk n).2, fun A ha ↦ ?_⟩
    have hu := (isOpen_compl_image_coe.mpr ⟨isClosed_closure, h A ha⟩).mem_nhds
      (show (∞ : OnePoint X) ∈ ((↑) '' closure A : Set (OnePoint X))ᶜ from infty_notMem_image_coe)
    obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp hu
    refine ⟨n, fun x hx ↦ by_contra fun he ↦ ?_⟩
    exact hn (Or.inl ⟨x, he, rfl⟩) (mem_image_of_mem _ (subset_closure hx))
  intro hc
  obtain ⟨K, hk, hs⟩ := hc.out
  have hb : (𝓝 (∞ : OnePoint X)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ ((↑) '' (closure (K n))ᶜ : Set (OnePoint X)) ∪ {∞}) := by
    apply hasBasis_nhds_infty.to_hasBasis
    · intro A ha
      obtain ⟨n, hn⟩ := hs _ ha.2
      exact ⟨n, trivial, union_subset_union_left _
        (image_mono (compl_subset_compl.mpr (hn.trans subset_closure)))⟩
    exact fun n _ ↦ ⟨_, ⟨isClosed_closure, h _ (hk n)⟩, Subset.rfl⟩
  exact hb.isCountablyGenerated

/-- Combine the given α-selection at infinity with selections on the open subspace. -/
theorem alpha_of_infty {k : Kind} (hi : Selects k (∞ : OnePoint X)) (h : Space k X) :
    Space k (OnePoint X) := by
  constructor
  intro y
  induction y using OnePoint.rec with
  | infty => exact hi
  | coe x => exact Alpha.amalgamate isOpenEmbedding_coe h x

/-- Selection and countability transfers obtained from countable character at infinity. -/
structure BaseTransfers (X : Type*) [TopologicalSpace X] : Prop where
  /-- Preserve first countability. -/
  first : FirstCountableTopology X → FirstCountableTopology (OnePoint X)
  /-- Preserve radiality. -/
  radial : RadialSpace X → RadialSpace (OnePoint X)
  /-- Preserve the two forms of fan tightness. -/
  fan : ∀ r : CoverGames.Size, FanTightness r X → FanTightness r (OnePoint X)
  /-- Preserve each α-property. -/
  alpha : ∀ k : Kind, Space k X → Space k (OnePoint X)

/-- Use decreasing basic neighbourhoods to select points at infinity. -/
theorem base_transfers (hi : (𝓝 (∞ : OnePoint X)).IsCountablyGenerated) : BaseTransfers X := by
  obtain ⟨V, hV⟩ := (𝓝 (∞ : OnePoint X)).exists_antitone_basis
  have hs (A : ℕ → Set (OnePoint X)) (hx : ∀ n, ∞ ∈ closure (A n)) :
      ∃ a : ℕ → OnePoint X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 ∞) := by
    choose a ha hm using fun n ↦ mem_closure_iff_nhds.mp (hx n) _ (hV.mem n)
    refine ⟨a, hm, hV.toHasBasis.tendsto_right_iff.mpr fun n _ ↦ ?_⟩
    exact (eventually_ge_atTop n).mono fun i hi ↦ hV.antitone hi (ha i)
  refine ⟨fun _ ↦ ?_, radial_onePoint_of_escape fun A ha ↦ hs (fun _ ↦ A) (fun _ ↦ ha),
    fun _ ↦ Alpha.fan_of_points ?_, fun _ ↦ alpha_of_infty (selects_of_countable hi)⟩
  · constructor
    intro y
    induction y using OnePoint.rec with
    | infty => exact hi
    | coe x => rw [nhds_coe_eq]; infer_instance
  intro S hS
  obtain ⟨a, ha, ht⟩ := hs S hS
  exact ⟨a, ha, mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩

section Reflect

variable [FirstCountableTopology (OnePoint X)]

/-- Recover hemicompactness in an R₁ space. -/
theorem first_preregular [R1Space X] : Hemicompact X :=
  (countable_infty_iff (X := X) fun _ hk ↦ hk.closure).mp inferInstance

/-- Recover hemicompactness using neighbourhoods with compact closure. -/
theorem first_relative [LocallyRelativelyCompactSpace X] : Hemicompact X :=
  (countable_infty_iff relative_closure).mp inferInstance

end Reflect

variable [h : Hemicompact X]

/-- Countable paracompactness gives countably compact closures and the
Lindelöf property makes them compact. -/
theorem base_paracompact [CountablyParacompactSpace X] : BaseTransfers X := by
  have : SigmaCompactSpace X := CompactTests.hemi_sigma
  exact base_transfers ((countable_infty_iff fun _ hk ↦
    isClosed_closure.isLindelof.isCompact
      (CountablyParacompactSpace.countablyCompact_closure hk)).mpr h)

/-- R₁ gives compact closures. -/
theorem base_preregular [R1Space X] : BaseTransfers X :=
  base_transfers ((countable_infty_iff fun _ hk ↦ hk.closure).mpr h)

/-- Compact sets are already closed. -/
theorem base_kc [KCSpace X] : BaseTransfers X :=
  base_transfers ((countable_infty_iff fun _ hk ↦
    (KCSpace.isClosed_of_isCompact _ hk).closure_eq.symm ▸ hk).mpr h)

/-- Compact generation makes compact saturated sets closed in this setting. -/
theorem base_generated [R0Space X] [CoherentSpace X] [WellFilteredSpace X]
    [CompactlyGeneratedSpace X] : BaseTransfers X :=
  base_transfers ((countable_infty_iff fun _ ↦
    isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated).mpr h)

end TopologyByExample.OnePointTests
