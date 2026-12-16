/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.Polish.Bundle13
public import TopologyByExample.Theorems.PolishBiconnectedVL.MetricIdentification

/-!
# `TopologyByExample.Spaces.Polish.Bundle15`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BiconnectedBridgeProfiles
section _Consolidated_001

/-!
# Biconnected bridge trees over classical spaces

The seed embeds as a closed subspace. Choosing a corkscrew, a plank, an ordinal, or a point
gives the indicated separation properties. Adding Balogh's Dowker space as a clopen
summand of a seed forces the resulting tree to fail countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BridgeProfiles

private abbrev CompactPlank := OnePoint OmegaOne × OnePoint ℕ

private instance : TotallyDisconnectedSpace CompactPlank := by
  let : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  let : TotallySeparatedSpace (OnePoint ℕ) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop ℕ)).2
      totallySeparatedSpace_of_wellFoundedLT
  infer_instance

attribute [local instance] TychonoffCorkscrew.scatteredSpace
  DeletedTychonoffCorkscrew.totallySeparatedSpace TychonoffCorkscrew.countablyMetacompactSpace
  DeletedTychonoffCorkscrew.countablyMetacompactSpace
  DeletedTychonoffPlank.countablyMetacompactSpace

private instance : CompletelyRegularSpace DeletedTychonoffPlank :=
  completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

attribute [local instance] BiconnectedBridgeTree.t1Space BiconnectedBridgeTree.regularSpace
  BiconnectedBridgeTree.biconnectedSpace BiconnectedBridgeTree.functionallyHausdorffSpace
  BiconnectedBridgeTree.completelyRegularSpace BiconnectedBridgeTree.normalSpace
  BiconnectedBridgeTree.completelyNormalSpace BiconnectedBridgeTree.countablyMetacompactSpace

private theorem not_countablyMetacompact_of_balogh (B : Type) [TopologicalSpace B] :
    ¬CountablyMetacompactSpace (BiconnectedBridgeTree (B ⊕ Balogh.Space)) := by
  intro _
  have hs := (BiconnectedBridgeTree.isClosedEmbedding_base
    (B := B ⊕ Balogh.Space)).countablyMetacompactSpace
  exact Balogh.not_countablyMetacompactSpace (countablyMetacompactSpace_sum_iff.mp hs).2

private theorem leftSeedEmbedding (B : Type) [TopologicalSpace B] :
    IsClosedEmbedding (BiconnectedBridgeTree.base (B := B ⊕ Balogh.Space) ∘ Sum.inl) :=
  BiconnectedBridgeTree.isClosedEmbedding_base.comp IsClosedEmbedding.inl

/-- The bridge tree over the Tychonoff corkscrew and Balogh’s Dowker space. -/
abbrev CorkscrewBalogh := BiconnectedBridgeTree (TychonoffCorkscrew.Space ⊕ Balogh.Space)

namespace CorkscrewBalogh

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space CorkscrewBalogh :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace CorkscrewBalogh :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint CorkscrewBalogh :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace CorkscrewBalogh :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is regular. -/
theorem regularSpace : RegularSpace CorkscrewBalogh :=
  inferInstance

/-- Two seed points agree under every continuous real-valued function. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace CorkscrewBalogh := by
  intro _
  have h := leftSeedEmbedding TychonoffCorkscrew.Space
  exact TychonoffCorkscrew.not_functionallyHausdorffSpace
    (FunctionallyHausdorffSpace.of_injective_continuous h.injective h.continuous)

/-- A closed copy of Balogh’s Dowker space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace CorkscrewBalogh :=
  not_countablyMetacompact_of_balogh _

end CorkscrewBalogh

/-- The bridge tree over the Tychonoff corkscrew. -/
abbrev Corkscrew := BiconnectedBridgeTree TychonoffCorkscrew.Space

namespace Corkscrew

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space Corkscrew :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Corkscrew :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint Corkscrew :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Corkscrew :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is regular. -/
theorem regularSpace : RegularSpace Corkscrew :=
  inferInstance

/-- Two seed points agree under every continuous real-valued function. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Corkscrew := by
  intro _
  have h := BiconnectedBridgeTree.isClosedEmbedding_base (B := TychonoffCorkscrew.Space)
  exact TychonoffCorkscrew.not_functionallyHausdorffSpace
    (FunctionallyHausdorffSpace.of_injective_continuous h.injective h.continuous)

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Corkscrew :=
  inferInstance

end Corkscrew

/-- The bridge tree over the deleted corkscrew and Balogh’s Dowker space. -/
abbrev DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree (DeletedTychonoffCorkscrew.Space ⊕ Balogh.Space)

namespace DeletedCorkscrewBalogh

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space DeletedCorkscrewBalogh :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace DeletedCorkscrewBalogh :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is regular. -/
theorem regularSpace : RegularSpace DeletedCorkscrewBalogh :=
  inferInstance

/-- Continuous real functions separate points. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace DeletedCorkscrewBalogh :=
  inferInstance

/-- The embedded deleted corkscrew obstructs complete regularity. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DeletedCorkscrewBalogh := by
  intro _
  have h := leftSeedEmbedding DeletedTychonoffCorkscrew.Space
  exact DeletedTychonoffCorkscrew.not_completelyRegularSpace
    (h.isInducing.completelyRegularSpace)

/-- A closed copy of Balogh’s Dowker space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace DeletedCorkscrewBalogh :=
  not_countablyMetacompact_of_balogh _

end DeletedCorkscrewBalogh

/-- The bridge tree over the deleted corkscrew. -/
abbrev DeletedCorkscrew := BiconnectedBridgeTree DeletedTychonoffCorkscrew.Space

namespace DeletedCorkscrew

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space DeletedCorkscrew :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace DeletedCorkscrew :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint DeletedCorkscrew :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace DeletedCorkscrew :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is regular. -/
theorem regularSpace : RegularSpace DeletedCorkscrew :=
  inferInstance

/-- Continuous real functions separate points. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace DeletedCorkscrew :=
  inferInstance

/-- The embedded deleted corkscrew obstructs complete regularity. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DeletedCorkscrew := by
  intro _
  have h := BiconnectedBridgeTree.isClosedEmbedding_base (B := DeletedTychonoffCorkscrew.Space)
  exact DeletedTychonoffCorkscrew.not_completelyRegularSpace
    (h.isInducing.completelyRegularSpace)

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedCorkscrew :=
  inferInstance

end DeletedCorkscrew

/-- The bridge tree over the deleted plank and Balogh’s Dowker space. -/
abbrev DeletedPlankBalogh := BiconnectedBridgeTree (DeletedTychonoffPlank ⊕ Balogh.Space)

namespace DeletedPlankBalogh

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space DeletedPlankBalogh :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace DeletedPlankBalogh :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint DeletedPlankBalogh :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace DeletedPlankBalogh :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace DeletedPlankBalogh :=
  inferInstance

/-- The closed deleted plank obstructs normality. -/
theorem not_normalSpace : ¬NormalSpace DeletedPlankBalogh := by
  intro _
  have h := leftSeedEmbedding DeletedTychonoffPlank
  exact DeletedTychonoffPlank.not_normalSpace
    (h.normalSpace)

/-- A closed copy of Balogh’s Dowker space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace DeletedPlankBalogh :=
  not_countablyMetacompact_of_balogh _

end DeletedPlankBalogh

/-- The bridge tree over the deleted Tychonoff plank. -/
abbrev DeletedPlank := BiconnectedBridgeTree DeletedTychonoffPlank

namespace DeletedPlank

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space DeletedPlank :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace DeletedPlank :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint DeletedPlank :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace DeletedPlank :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace DeletedPlank :=
  inferInstance

/-- The closed deleted plank obstructs normality. -/
theorem not_normalSpace : ¬NormalSpace DeletedPlank := by
  intro _
  have h := BiconnectedBridgeTree.isClosedEmbedding_base (B := DeletedTychonoffPlank)
  exact DeletedTychonoffPlank.not_normalSpace
    (h.normalSpace)

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedPlank :=
  inferInstance

end DeletedPlank

/-- The bridge tree over the compact plank and Balogh’s Dowker space. -/
abbrev PlankBalogh := BiconnectedBridgeTree ((OnePoint OmegaOne × OnePoint ℕ) ⊕ Balogh.Space)

namespace PlankBalogh

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space PlankBalogh :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace PlankBalogh :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint PlankBalogh :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace PlankBalogh :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is normal. -/
theorem normalSpace : NormalSpace PlankBalogh :=
  inferInstance

/-- The compact plank contains a nonnormal subspace. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace PlankBalogh := by
  intro _
  have h := leftSeedEmbedding (OnePoint OmegaOne × OnePoint ℕ)
  exact TychonoffPlank.not_completelyNormalSpace_onePoint
    (h.isInducing.completelyNormalSpace)

/-- A closed copy of Balogh’s Dowker space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace PlankBalogh :=
  not_countablyMetacompact_of_balogh _

end PlankBalogh

/-- The bridge tree over the compact Tychonoff plank. -/
abbrev Plank := BiconnectedBridgeTree (OnePoint OmegaOne × OnePoint ℕ)

namespace Plank

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space Plank :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Plank :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint Plank :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Plank :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is normal. -/
theorem normalSpace : NormalSpace Plank :=
  inferInstance

/-- The compact plank contains a nonnormal subspace. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Plank := by
  intro _
  have h := BiconnectedBridgeTree.isClosedEmbedding_base (B := OnePoint OmegaOne × OnePoint ℕ)
  exact TychonoffPlank.not_completelyNormalSpace_onePoint
    (h.isInducing.completelyNormalSpace)

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Plank :=
  inferInstance

end Plank

/-- The bridge tree over Balogh’s Dowker space. -/
abbrev BaloghOnly := BiconnectedBridgeTree Balogh.Space

namespace BaloghOnly

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space BaloghOnly :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace BaloghOnly :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint BaloghOnly :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace BaloghOnly :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is hereditarily normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace BaloghOnly :=
  inferInstance

/-- Perfect normality would make the closed Dowker seed countably metacompact. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace BaloghOnly := by
  intro _
  let : CountablyMetacompactSpace BaloghOnly :=
    countablyMetacompactSpace_of_closed_gdelta fun _ hs ↦ PerfectlyNormalSpace.closed_gdelta hs
  exact Balogh.not_countablyMetacompactSpace
    (BiconnectedBridgeTree.isClosedEmbedding_base (B := Balogh.Space)).countablyMetacompactSpace

/-- A closed copy of Balogh’s Dowker space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace BaloghOnly :=
  fun _ ↦ Balogh.not_countablyMetacompactSpace
    (BiconnectedBridgeTree.isClosedEmbedding_base (B := Balogh.Space)).countablyMetacompactSpace

end BaloghOnly

/-- The bridge tree over the first uncountable ordinal. -/
abbrev OrdinalSeed := BiconnectedBridgeTree OmegaOne

namespace OrdinalSeed

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space OrdinalSeed :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace OrdinalSeed :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint OrdinalSeed :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is hereditarily normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace OrdinalSeed :=
  inferInstance

/-- The ordinal seed obstructs perfect normality. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace OrdinalSeed := by
  intro _
  have h := BiconnectedBridgeTree.isClosedEmbedding_base (B := OmegaOne)
  exact OmegaOne.not_perfectlyNormalSpace
    (h.isInducing.perfectlyNormalSpace)

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace OrdinalSeed :=
  inferInstance

/-- The tree is not paracompact: the seed `ω₁` is a closed subspace, and it is countably
compact but not compact. -/
theorem not_paracompactSpace : ¬ParacompactSpace OrdinalSeed := fun _ ↦
  let _ : ParacompactSpace OmegaOne :=
    (BiconnectedBridgeTree.isClosedEmbedding_base (B := OmegaOne)).paracompactSpace
  OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

end OrdinalSeed

/-- The bridge tree over a singleton. -/
abbrev Point := BiconnectedBridgeTree Unit

namespace Point

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space Point :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Point :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint Point :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Point :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace Point :=
  ⟨fun {_} hs ↦ BiconnectedBridgeTree.closed_gdelta hs⟩

/-- The embedded bridge obstructs metrizability. -/
theorem not_metrizableSpace : ¬MetrizableSpace Point :=
  BiconnectedBridgeTree.not_metrizableSpace

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Point :=
  inferInstance

end Point

end TopologyByExample.BridgeProfiles

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.PolishBiconnectedVL
section _Consolidated_002

/-!
# Section 7 and Theorem 1: A Polish biconnected space without a dispersion point under `V = L`

Completes the formalisation of Vinicius de Oliveira Rodrigues's construction of a Polish
biconnected space without a dispersion point under `VidnyanszkyCoanalyticInduction` (which follows
from Gödel's axiom of constructibility `V = L`):

* `isConnected_compl_finite`: for every finite `E ⊆ QuotX data`, the complement `Eᶜ` is connected
  (so `QuotX data` is connected and has no dispersion point).
* `exists_two_marks_of_isConnected_nontrivial`: every nondegenerate connected subset of
  `QuotX data` meets `setDX data` in at least two points.
* `exists_common_mark_of_isConnected_nontrivial`: any two nondegenerate connected subsets of
  `QuotX data` share a point of `setDX data` (so `QuotX data` is biconnected).
* `Space h`: for `h : VidnyanszkyCoanalyticInduction`, a nondegenerate Polish biconnected space
  with no dispersion point and with a countable dispersion set `setDX (spaceData h)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Section 7a: Finite-puncture connectedness and no dispersion point -/

/-- For each fixed index `lam`, the slice map `v ↦ quotMap data (lam, v)` is injective on
`ZSpace`. -/
theorem slice_quotMap_injective (data : TestFamilyData) (lam : TestIndex) :
    Function.Injective (fun v : ZSpace ↦ quotMap data (lam, v)) := by
  intro v₁ v₂ hEq
  dsimp only at hEq
  by_cases h1 : (lam, v₁) ∈ setA <;> by_cases h2 : (lam, v₂) ∈ setA
  · rw [quotMap_of_mem_setA data h1, quotMap_of_mem_setA data h2] at hEq
    have hlab : labelY data (lam, v₁) = labelY data (lam, v₂) := QuotX.mark_injective hEq
    obtain ⟨m₁, rfl⟩ := h1.2
    obtain ⟨m₂, rfl⟩ := h2.2
    have h1' : labelY data (lam, ePt m₁) = data.ℓ lam m₁ := labelY_ePt data lam m₁
    have h2' : labelY data (lam, ePt m₂) = data.ℓ lam m₂ := labelY_ePt data lam m₂
    rw [h1', h2'] at hlab
    have hmark : data.h lam (bPt 0 m₁) = data.h lam (bPt 0 m₂) := by
      rw [data.h_mark lam m₁, data.h_mark lam m₂, hlab]
    have hb : bPt 0 m₁ = bPt 0 m₂ := (data.h_emb lam).injective hmark
    exact congrArg ePt (bPt_injective_right 0 hb)
  · rw [quotMap_of_mem_setA data h1, quotMap_of_not_mem_setA data h2] at hEq
    cases hEq
  · rw [quotMap_of_not_mem_setA data h1, quotMap_of_mem_setA data h2] at hEq
    cases hEq
  · rw [quotMap_of_not_mem_setA data h1, quotMap_of_not_mem_setA data h2] at hEq
    have hsub := QuotX.unm_injective hEq
    exact congrArg Prod.snd (congrArg Subtype.val hsub)

/-- Any continuous `Bool`-valued function on `Eᶜ` (for finite `E ⊆ QuotX data`) is constant on the
surviving marked points `setDX data \ E`. -/
private theorem continuous_bool_const_on_marks (data : TestFamilyData) {E : Set (QuotX data)}
    (hE : E.Finite) (f : ↥(Eᶜ : Set (QuotX data)) → Bool) (hf : Continuous f) :
    ∃ b₀ : Bool, ∀ d : ℕ, ∀ hd : QuotX.mark d ∉ E, f ⟨.mark d, hd⟩ = b₀ := by
  classical
  let F : Finset ℕ := (hE.preimage QuotX.mark_injective.injOn).toFinset
  have hF_iff : ∀ d : ℕ, d ∈ F ↔ QuotX.mark d ∈ E := fun d ↦ by
    simp [F]
  let c : ℕ → Bool := fun d ↦ if h : QuotX.mark d ∈ E then false else f ⟨.mark d, h⟩
  have hconst : ∀ d₁ d₂ : ℕ, d₁ ∉ F → d₂ ∉ F → c d₁ = c d₂ := by
    intro d₁ d₂ hd₁ hd₂
    by_contra hne
    have h01 : (∃ m ∉ F, c m = false) ∧ (∃ n ∉ F, c n = true) := by
      cases hc1 : c d₁ <;> cases hc2 : c d₂
      · exact (hne (hc1.trans hc2.symm)).elim
      · exact ⟨⟨d₁, hd₁, hc1⟩, ⟨d₂, hd₂, hc2⟩⟩
      · exact ⟨⟨d₂, hd₂, hc2⟩, ⟨d₁, hd₁, hc1⟩⟩
      · exact (hne (hc1.trans hc2.symm)).elim
    have hinf := data.h_test F c h01.1 h01.2
    let badLam : Set TestIndex :=
      {lam | ∃ y : ↥(setAᶜ : Set BaseY), y.val.1 = lam ∧ QuotX.unm y ∈ E}
    have hbad_fin : badLam.Finite := by
      let proj : QuotX data → Option TestIndex := fun x ↦
        match x with
        | .unm y => some y.val.1
        | .mark _ => none
      have hsub : some '' badLam ⊆ proj '' E := by
        rintro _ ⟨lam, ⟨y, rfl, hyE⟩, rfl⟩
        exact ⟨.unm y, hyE, rfl⟩
      exact (hE.image proj).subset hsub |>.of_finite_image (Option.some_injective _).injOn
    obtain ⟨lam, ⟨havoid, hno_cont⟩, hnot_bad⟩ := (hinf.sdiff hbad_fin).nonempty
    have hslice_miss : ∀ v : ZSpace, quotMap data (lam, v) ∉ E := by
      intro v hvE
      by_cases hA : (lam, v) ∈ setA
      · rw [quotMap_of_mem_setA data hA] at hvE
        obtain ⟨m, rfl⟩ := hA.2
        rw [labelY_ePt] at hvE
        exact havoid m ((hF_iff _).mpr hvE)
      · rw [quotMap_of_not_mem_setA data hA] at hvE
        exact hnot_bad ⟨⟨(lam, v), hA⟩, rfl, hvE⟩
    let g : ZSpace → Bool := fun v ↦ f ⟨quotMap data (lam, v), hslice_miss v⟩
    have hg_cont : Continuous g :=
      hf.comp (Continuous.subtype_mk
        ((continuous_quotMap data).comp (continuous_const.prodMk continuous_id))
        (fun v ↦ hslice_miss v))
    refine hno_cont g hg_cont fun m ↦ ?_
    have hqm : quotMap data (lam, ePt m) = .mark (data.ℓ lam m) := by
      rw [quotMap_of_mem_setA data ⟨mem_univ lam, mem_range_self m⟩, labelY_ePt]
    have hnotE : QuotX.mark (data.ℓ lam m) ∉ E := fun h ↦ havoid m ((hF_iff _).mpr h)
    simp only [g, c, hnotE, ↓reduceDIte]
    congr 1
    exact Subtype.ext hqm
  obtain ⟨d₀, hd₀⟩ := (Set.infinite_univ.sdiff F.finite_toSet).nonempty
  have hd₀F : d₀ ∉ F := hd₀.2
  refine ⟨c d₀, fun d hd ↦ ?_⟩
  have hdF : d ∉ F := fun h ↦ hd ((hF_iff d).mp h)
  have hEq := hconst d d₀ hdF hd₀F
  simpa [c, hd] using hEq

/-- Section 7, Step 1: deleting any finite set `E` from `QuotX data` leaves a connected subspace. -/
theorem isConnected_compl_finite (data : TestFamilyData) {E : Set (QuotX data)} (hE : E.Finite) :
    IsConnected (Eᶜ : Set (QuotX data)) := by
  have hne : (Eᶜ : Set (QuotX data)).Nonempty := by
    have hinf : (range (QuotX.mark (data := data))).Infinite :=
      Set.infinite_range_of_injective QuotX.mark_injective
    obtain ⟨x, -, hxE⟩ := (hinf.sdiff hE).nonempty
    exact ⟨x, hxE⟩
  refine ⟨hne, ?_⟩
  rw [isPreconnected_iff_preconnectedSpace]
  rw [preconnectedSpace_iff_clopen]
  intro U hUclopen
  by_contra hneither
  push Not at hneither
  obtain ⟨hUne, hUuniv⟩ := hneither
  classical
  let f : ↥(Eᶜ : Set (QuotX data)) → Bool := fun x ↦ decide (x ∈ U)
  have hf : Continuous f := by
    rw [continuous_discrete_rng]
    intro b
    cases b
    · have hEq : f ⁻¹' {false} = Uᶜ := by ext x; simp [f]
      rw [hEq]; exact hUclopen.1.isOpen_compl
    · have hEq : f ⁻¹' {true} = U := by ext x; simp [f]
      rw [hEq]; exact hUclopen.2
  obtain ⟨b₀, hb₀⟩ := continuous_bool_const_on_marks data hE f hf
  have hconst_all : ∀ x : ↥(Eᶜ : Set (QuotX data)), f x = b₀ := by
    intro x
    cases hx : x.val with
    | mark d =>
      have hd : QuotX.mark d ∉ E := hx ▸ x.property
      have hxEq : x = ⟨.mark d, hd⟩ := Subtype.ext hx
      rw [hxEq]
      exact hb₀ d hd
    | unm y =>
      rcases y with ⟨⟨lam, v⟩, hvA⟩
      let φ : ZSpace → QuotX data := fun z ↦ quotMap data (lam, z)
      have hφ_cont : Continuous φ :=
        (continuous_quotMap data).comp (continuous_const.prodMk continuous_id)
      have hφ_inj : Function.Injective φ := slice_quotMap_injective data lam
      let E_lam : Set ZSpace := φ ⁻¹' E
      have hElam_fin : E_lam.Finite := hE.preimage hφ_inj.injOn
      let f_lam : ↥(E_lamᶜ : Set ZSpace) → Bool := fun z ↦ f ⟨φ z.val, z.property⟩
      have hflam_cont : Continuous f_lam :=
        hf.comp (Continuous.subtype_mk (hφ_cont.comp continuous_subtypeVal) fun z ↦ z.property)
      have hv_notE : v ∉ E_lam := by
        change quotMap data (lam, v) ∉ E
        rw [quotMap_of_not_mem_setA data hvA, ← hx]
        exact x.property
      have hdet := (strip_coloring_detection hElam_fin f_lam hflam_cont).1 (f x)
        ⟨⟨v, hv_notE⟩, by
          dsimp only [f_lam]
          congr 1
          apply Subtype.ext
          change quotMap data (lam, v) = x.val
          rw [quotMap_of_not_mem_setA data hvA, hx]⟩
      obtain ⟨n, hnE, hfn⟩ := hdet
      have hqn : φ (ePt n) = .mark (data.ℓ lam n) := by
        change quotMap data (lam, ePt n) = .mark (data.ℓ lam n)
        rw [quotMap_of_mem_setA data ⟨mem_univ lam, mem_range_self n⟩, labelY_ePt]
      have hmark_notE : QuotX.mark (data.ℓ lam n) ∉ E := hqn ▸ hnE
      have h1 : f_lam ⟨ePt n, hnE⟩ = b₀ := by
        dsimp only [f_lam]
        have hsub : (⟨φ (ePt n), hnE⟩ : ↥(Eᶜ : Set (QuotX data))) =
            ⟨.mark (data.ℓ lam n), hmark_notE⟩ := Subtype.ext hqn
        rw [hsub]
        exact hb₀ (data.ℓ lam n) hmark_notE
      exact hfn.symm.trans h1
  cases hb : b₀
  · obtain ⟨x, hxU⟩ := hUne
    have := hconst_all x
    simp [f, hxU, hb] at this
  · apply hUuniv
    ext x
    simp only [mem_univ, iff_true]
    have := hconst_all x
    simpa [f, hb] using this

instance instNontrivialQuotX (data : TestFamilyData) : Nontrivial (QuotX data) :=
  ⟨⟨.mark 0, .mark 1, fun h ↦ Nat.zero_ne_one (QuotX.mark_injective h)⟩⟩

instance instConnectedSpaceQuotX (data : TestFamilyData) : ConnectedSpace (QuotX data) := by
  have h := isConnected_compl_finite data (E := ∅) finite_empty
  rw [compl_empty] at h
  exact connectedSpace_iff_univ.mpr h

/-- `QuotX data` has no dispersion point. -/
theorem not_hasDispersionPoint_quotX (data : TestFamilyData) :
    ¬HasDispersionPoint (QuotX data) := by
  intro hdisp
  obtain ⟨p, hp⟩ := hdisp.exists_point
  have hconn := isConnected_compl_finite data (E := {p}) (finite_singleton p)
  have hsub : ({p}ᶜ : Set (QuotX data)).Subsingleton := hp ({p}ᶜ) Subset.rfl hconn.isPreconnected
  have hinf : (range (QuotX.mark (data := data)) \ {p}).Infinite :=
    (Set.infinite_range_of_injective QuotX.mark_injective).sdiff (finite_singleton p)
  obtain ⟨a, ha, b, hb, hab⟩ := hinf.nontrivial
  exact hab (hsub ha.2 hb.2)

/-! ### Section 7b: Every nondegenerate connected set meets `D_X` in at least two points -/

/-- Every open neighborhood of `lam` in `TestIndex` contains a clopen neighborhood of `lam`. -/
private theorem exists_clopen_nhd_testIndex {U : Set TestIndex} (hUo : IsOpen U) {lam : TestIndex}
    (hlam : lam ∈ U) : ∃ N : Set TestIndex, IsClopen N ∧ lam ∈ N ∧ N ⊆ U := by
  obtain ⟨V, W, hVo, _, hlam1, hlam2, hVW⟩ := isOpen_prod_iff.mp hUo lam.1 lam.2 hlam
  obtain ⟨s, hsfin, T, hT, hsub⟩ :=
    Filter.mem_pi.mp ((nhds_pi (a := lam.1)).symm ▸ hVo.mem_nhds hlam1)
  let V₀ : Set (ℕ → ℕ) := {α | ∀ i ∈ hsfin.toFinset, α i = lam.1 i}
  have hV₀_clopen : IsClopen V₀ := by
    have hEq : V₀ = ⋂ i ∈ hsfin.toFinset, (fun α : ℕ → ℕ ↦ α i) ⁻¹' {lam.1 i} := by
      ext α; simp [V₀]
    rw [hEq]
    refine ⟨isClosed_biInter fun i _ ↦ isClosed_singleton.preimage (continuous_apply i),
      isOpen_biInter_finset fun i _ ↦ (isOpen_discrete {lam.1 i}).preimage (continuous_apply i)⟩
  have hW₀_clopen : IsClopen ({lam.2} : Set ℕ) := ⟨isClosed_singleton, isOpen_discrete _⟩
  refine ⟨V₀ ×ˢ {lam.2}, hV₀_clopen.prod hW₀_clopen, ⟨fun _ _ ↦ rfl, rfl⟩, ?_⟩
  rintro ⟨α, k⟩ ⟨hα, hk⟩
  dsimp only at hα hk
  apply hVW
  refine ⟨hsub fun i hi ↦ ?_, by rwa [mem_singleton_iff.mp hk]⟩
  change α i ∈ T i
  rw [hα i (hsfin.mem_toFinset.mpr hi)]
  exact mem_of_mem_nhds (hT i)

/-- Two disjoint nonempty compact sets in `K` have a positive `distK`-separation. -/
private theorem exists_pos_distK_sep {A₁ A₂ : Set K} (hA₁ : IsCompact A₁) (hA₂ : IsCompact A₂)
    (hA₁ne : A₁.Nonempty) (hA₂ne : A₂.Nonempty) (hdisj : Disjoint A₁ A₂) :
    ∃ r > 0, ∀ a ∈ A₁, ∀ b ∈ A₂, 2 * r ≤ distK a b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  have hcont : ContinuousOn (fun p : K × K ↦ distK p.1 p.2) (A₁ ×ˢ A₂) :=
    (continuous_fst.dist continuous_snd).continuousOn
  obtain ⟨⟨a₀, b₀⟩, ⟨ha₀, hb₀⟩, hmin⟩ := (hA₁.prod hA₂).exists_isMinOn (hA₁ne.prod hA₂ne) hcont
  have hne : a₀ ≠ b₀ := fun h ↦ Set.disjoint_left.mp hdisj ha₀ (h ▸ hb₀)
  have hpos : 0 < distK a₀ b₀ := dist_pos.mpr hne
  refine ⟨distK a₀ b₀ / 2, half_pos hpos, fun a ha b hb ↦ ?_⟩
  have hle : distK a₀ b₀ ≤ distK a b := hmin (show (a, b) ∈ A₁ ×ˢ A₂ from ⟨ha, hb⟩)
  linarith

/-- Section 7, Step 2: every nondegenerate connected subset of `QuotX data` contains at least two
distinct marked points of `setDX data`. -/
theorem exists_two_marks_of_isConnected_nontrivial (data : TestFamilyData) {H : Set (QuotX data)}
    (hH : IsConnected H) (hnt : H.Nontrivial) :
    ∃ d₁ d₂ : ℕ, d₁ ≠ d₂ ∧ QuotX.mark d₁ ∈ H ∧ QuotX.mark d₂ ∈ H := by
  -- First, `H` cannot be disjoint from `setDX data`, since `(setDX data)ᶜ ≃ₜ setAᶜ ⊆ BaseY` is
  -- totally disconnected.
  have hmeet : (H ∩ setDX data).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hsub : H ⊆ range (QuotX.unm (data := data)) := by
      intro x hx
      cases x with
      | unm y => exact mem_range_self y
      | mark d =>
        exfalso
        have : QuotX.mark d ∈ H ∩ setDX data := ⟨hx, mem_range_self d⟩
        rw [hemp] at this; exact this
    have hpre_conn : IsPreconnected (QuotX.unm (data := data) ⁻¹' H) := by
      have himg : QuotX.unm '' (QuotX.unm (data := data) ⁻¹' H) = H :=
        image_preimage_eq_iff.mpr hsub
      exact ((isOpenEmbedding_unm data).isEmbedding.isPreconnected_image).mp
        (himg.symm ▸ hH.isPreconnected)
    have htd : TotallyDisconnectedSpace ↥(setAᶜ : Set BaseY) := inferInstance
    have hpre_sub : (QuotX.unm (data := data) ⁻¹' H).Subsingleton :=
      htd.isTotallyDisconnected_univ _ (subset_univ _) hpre_conn
    have hH_sub : H.Subsingleton := by
      have himg : QuotX.unm '' (QuotX.unm (data := data) ⁻¹' H) = H :=
        image_preimage_eq_iff.mpr hsub
      rw [← himg]
      exact hpre_sub.image _
    exact hnt.not_subsingleton hH_sub
  -- Suppose for contradiction that `H ∩ setDX data` is a singleton `{.mark d}`.
  by_contra hnot_two
  obtain ⟨_, hdH, d, rfl⟩ := hmeet
  have huniq : ∀ d' : ℕ, QuotX.mark d' ∈ H → d' = d := fun d' hd'H ↦ by
    by_contra hne
    exact hnot_two ⟨d', d, hne, hd'H, hdH⟩
  -- Pick `w₀ ∈ H` distinct from `.mark d`; then `w₀ = .unm u₀`.
  obtain ⟨w₀, hw₀H, hw₀ne⟩ := hnt.exists_ne (.mark d)
  have hw₀_unm : ∃ u₀ : ↥(setAᶜ : Set BaseY), w₀ = .unm u₀ := by
    cases hw : w₀ with
    | unm u₀ => exact ⟨u₀, rfl⟩
    | mark d' =>
      have := huniq d' (hw ▸ hw₀H)
      exact (hw₀ne (hw.trans (congrArg QuotX.mark this))).elim
  obtain ⟨u₀, rfl⟩ := hw₀_unm
  let lam : TestIndex := u₀.val.1
  let x₀ : Cantor := projZ u₀.val.2
  have hpi_ne : data.h lam x₀ ≠ markedPt d := by
    intro hEq
    have h1 : piX data (.unm u₀) = markedPt d := hEq
    have h2 : (QuotX.unm u₀ : QuotX data) ∈ piX data ⁻¹' {markedPt d} := h1
    rw [piX_preimage_markedPt data d, mem_singleton_iff] at h2
    cases h2
  -- Pick a clopen cylinder `C₀ = cylinder word` around `x₀` whose `data.h lam`-image avoids
  -- `markedPt d`.
  have hopen_ne : IsOpen {x : Cantor | data.h lam x ≠ markedPt d} :=
    isClosed_singleton.isOpen_compl.preimage (data.h_emb lam).continuous
  obtain ⟨word, hx₀w, hword_ne⟩ := exists_cylinder_subset_of_isOpen hopen_ne hpi_ne
  let A₁ : Set K := data.h lam '' cylinder word
  let A₂ : Set K := insert (markedPt d) (data.h lam '' (cylinder word)ᶜ)
  have hA₁_comp : IsCompact A₁ :=
    (isClosed_cylinder word).isCompact.image (data.h_emb lam).continuous
  have hA₂_comp : IsCompact A₂ :=
    isCompact_singleton.union ((isOpen_cylinder word).isClosed_compl.isCompact.image
      (data.h_emb lam).continuous)
  have hdisj : Disjoint A₁ A₂ := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, hxC, rfl⟩ (hmk | ⟨y, hyC, hxy⟩)
    · exact hword_ne hxC hmk
    · exact hyC (((data.h_emb lam).injective hxy) ▸ hxC)
  obtain ⟨r, hr_pos, hsep⟩ := exists_pos_distK_sep hA₁_comp hA₂_comp
    ⟨data.h lam x₀, mem_image_of_mem _ hx₀w⟩ ⟨markedPt d, mem_insert _ _⟩ hdisj
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  let O : Set K := ⋃ a ∈ A₁, Metric.ball a r
  have hO_open : IsOpen O := isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball
  have hA₁_sub_O : A₁ ⊆ O := fun a ha ↦ mem_biUnion ha (Metric.mem_ball_self hr_pos)
  have hA₂_miss_clO : ∀ b ∈ A₂, b ∉ closure O := by
    intro b hb hcl
    obtain ⟨z, hzO, hzB⟩ := Metric.mem_closure_iff.mp hcl r hr_pos
    obtain ⟨a, haA₁, hza⟩ := mem_iUnion₂.mp hzO
    have htri : distK a b ≤ distK a z + distK z b := dist_triangle a z b
    have hza' : distK a z < r := by change dist a z < r; rw [dist_comm]; exact hza
    have hzb' : distK z b < r := by change dist z b < r; rw [dist_comm]; exact hzB
    linarith [hsep a haA₁ b hb]
  have hmk_not_clO : markedPt d ∉ closure O := hA₂_miss_clO _ (mem_insert _ _)
  have hlam_miss_fr : ∀ x : Cantor, data.h lam x ∉ frontier O := by
    intro x hfr
    by_cases hx : x ∈ cylinder word
    · exact hfr.2 (hO_open.interior_eq.symm ▸ hA₁_sub_O (mem_image_of_mem _ hx))
    · exact hA₂_miss_clO _ (mem_insert_of_mem _ (mem_image_of_mem _ hx)) hfr.1
  -- Tube lemma: find an open (hence clopen) neighborhood `N` of `lam` avoiding `frontier O`.
  let U_tube : Set (TestIndex × Cantor) := (fun p ↦ data.h p.1 p.2) ⁻¹' (frontier O)ᶜ
  have hUtube_open : IsOpen U_tube := isClosed_frontier.isOpen_compl.preimage data.h_cont
  have htube_sub : ({lam} : Set TestIndex) ×ˢ (univ : Set Cantor) ⊆ U_tube := by
    rintro ⟨μ, x⟩ ⟨hμ, -⟩
    dsimp only at hμ
    rw [mem_singleton_iff.mp hμ]
    exact hlam_miss_fr x
  obtain ⟨N₀, V₀, hN₀o, _, hlamN₀, hunivV₀, hNVsub⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hUtube_open htube_sub
  obtain ⟨N, hNclopen, hlamN, hNN₀⟩ :=
    exists_clopen_nhd_testIndex hN₀o (hlamN₀ (mem_singleton lam))
  have hN_miss_fr : ∀ μ ∈ N, ∀ x : Cantor, data.h μ x ∉ frontier O := fun μ hμ x ↦
    hNVsub (show (μ, x) ∈ N₀ ×ˢ V₀ from ⟨hNN₀ hμ, hunivV₀ (mem_univ x)⟩)
  -- Build the separating open sets `U₁, U₂` in `QuotX data`!
  let U₁ : Set (QuotX data) :=
    QuotX.unm '' {u : ↥(setAᶜ : Set BaseY) | u.val.1 ∈ N} ∩ piX data ⁻¹' O
  let U₂ : Set (QuotX data) :=
    QuotX.unm '' {u : ↥(setAᶜ : Set BaseY) | u.val.1 ∈ Nᶜ} ∪ piX data ⁻¹' (closure O)ᶜ
  have hU₁_open : IsOpen U₁ :=
    ((isOpenEmbedding_unm data).isOpenMap _
      ((hNclopen.2.preimage continuous_fst).preimage continuous_subtypeVal)).inter
      (hO_open.preimage (continuous_piX data))
  have hU₂_open : IsOpen U₂ :=
    ((isOpenEmbedding_unm data).isOpenMap _
      ((hNclopen.1.isOpen_compl.preimage continuous_fst).preimage continuous_subtypeVal)).union
      (isClosed_closure.isOpen_compl.preimage (continuous_piX data))
  have hH_sub : H ⊆ U₁ ∪ U₂ := by
    intro w hwH
    cases w with
    | mark d' =>
      right; right
      have hd' : d' = d := huniq d' hwH
      subst hd'
      exact hmk_not_clO
    | unm u =>
      by_cases huN : u.val.1 ∈ N
      · by_cases hpiO : piX data (.unm u) ∈ O
        · left; exact ⟨mem_image_of_mem _ huN, hpiO⟩
        · right; right
          intro hcl
          have hfr : piX data (.unm u) ∈ frontier O := ⟨hcl, hO_open.interior_eq.symm ▸ hpiO⟩
          exact hN_miss_fr u.val.1 huN (projZ u.val.2) hfr
      · right; left; exact mem_image_of_mem _ huN
  have hHU₁ : (H ∩ U₁).Nonempty :=
    ⟨.unm u₀, hw₀H, mem_image_of_mem _ hlamN, hA₁_sub_O (mem_image_of_mem _ hx₀w)⟩
  have hHU₂ : (H ∩ U₂).Nonempty := ⟨.mark d, hdH, Or.inr hmk_not_clO⟩
  obtain ⟨w, -, ⟨⟨u, huN, rfl⟩, hwO⟩, hwU₂⟩ :=
    hH.isPreconnected U₁ U₂ hU₁_open hU₂_open hH_sub hHU₁ hHU₂
  rcases hwU₂ with ⟨u', hu'Nc, huEq⟩ | hw_not_cl
  · exact hu'Nc ((QuotX.unm_injective huEq) ▸ huN)
  · exact hw_not_cl (subset_closure hwO)

/-! ### Section 7c: Biconnectedness and countable dispersion set -/

/-- Section 7, Step 3: any two nondegenerate connected subsets of `QuotX data` share a marked point
in `setDX data`. -/
theorem exists_common_mark_of_isConnected_nontrivial (data : TestFamilyData)
    {H₀ H₁ : Set (QuotX data)} (hH₀ : IsConnected H₀) (hnt₀ : H₀.Nontrivial)
    (hH₁ : IsConnected H₁) (hnt₁ : H₁.Nontrivial) :
    ∃ d : ℕ, QuotX.mark d ∈ H₀ ∧ QuotX.mark d ∈ H₁ := by
  -- For any nondegenerate connected `H`, `piX '' H` is dense in `K`.
  have hdense_pi : ∀ H : Set (QuotX data), IsConnected H → H.Nontrivial →
      Dense (piX data '' H) := fun H hH hnt ↦ by
    obtain ⟨d₁, d₂, hne, hd₁, hd₂⟩ := exists_two_marks_of_isConnected_nontrivial data hH hnt
    have hL₁ : markedPt d₁ ∈ leaf (pickPt d₁) :=
      (mem_leaf_iff_orbit (pickPt d₁) (pickPt d₁) _).mpr ⟨0, by simp⟩
    have hL₂ : markedPt d₂ ∈ leaf (pickPt d₂) :=
      (mem_leaf_iff_orbit (pickPt d₂) (pickPt d₂) _).mpr ⟨0, by simp⟩
    have hLne : leaf (pickPt d₁) ≠ leaf (pickPt d₂) := by
      intro hLeq
      have h1 : markedPt d₂ ∈ leaf (pickPt d₁) := hLeq ▸ hL₂
      have hEq := leaf_inter_D_subsingleton (pickPt d₁)
        ⟨hL₁, mem_range_self d₁⟩ ⟨h1, mem_range_self d₂⟩
      exact hne (markedPt_injective hEq)
    exact dense_of_isPreconnected_two_leaves
      (hH.isPreconnected.image (piX data) (continuous_piX data).continuousOn)
      hLne ⟨markedPt d₁, ⟨.mark d₁, hd₁, rfl⟩, hL₁⟩
      ⟨markedPt d₂, ⟨.mark d₂, hd₂, rfl⟩, hL₂⟩
  by_contra hno_common
  push Not at hno_common
  classical
  let c : ℕ → Bool := fun d ↦ decide (QuotX.mark d ∈ H₀)
  obtain ⟨J, hJM₀, b, hJb⟩ := data.hPair c
  have hmeet₀ := J.dense_connected_meets
    (hH₀.isPreconnected.image (piX data) (continuous_piX data).continuousOn)
    (hdense_pi H₀ hH₀ hnt₀)
  have hmeet₁ := J.dense_connected_meets
    (hH₁.isPreconnected.image (piX data) (continuous_piX data).continuousOn)
    (hdense_pi H₁ hH₁ hnt₁)
  obtain ⟨_, ⟨x₀, hx₀H₀, rfl⟩, hx₀J⟩ := hmeet₀
  obtain ⟨_, ⟨x₁, hx₁H₁, rfl⟩, hx₁J⟩ := hmeet₁
  have hx₀D : piX data x₀ ∈ D :=
    ((Set.ext_iff.mp hJM₀ (piX data x₀)).mp ⟨hx₀J, piX_mem_M0 data x₀⟩).2
  have hx₁D : piX data x₁ ∈ D :=
    ((Set.ext_iff.mp hJM₀ (piX data x₁)).mp ⟨hx₁J, piX_mem_M0 data x₁⟩).2
  obtain ⟨r₀, hr₀⟩ := hx₀D
  obtain ⟨r₁, hr₁⟩ := hx₁D
  have hx₀_eq : x₀ = .mark r₀ := by
    have : x₀ ∈ piX data ⁻¹' {markedPt r₀} := hr₀.symm
    rwa [piX_preimage_markedPt, mem_singleton_iff] at this
  have hx₁_eq : x₁ = .mark r₁ := by
    have : x₁ ∈ piX data ⁻¹' {markedPt r₁} := hr₁.symm
    rwa [piX_preimage_markedPt, mem_singleton_iff] at this
  have hr₀_H₀ : QuotX.mark r₀ ∈ H₀ := hx₀_eq ▸ hx₀H₀
  have hr₁_H₁ : QuotX.mark r₁ ∈ H₁ := hx₁_eq ▸ hx₁H₁
  have hr₁_notH₀ : QuotX.mark r₁ ∉ H₀ := fun h ↦ hno_common r₁ h hr₁_H₁
  have hb_true : true = b := by
    have := hJb r₀ (hr₀ ▸ hx₀J)
    simpa [c, hr₀_H₀] using this
  have hb_false : false = b := by
    have := hJb r₁ (hr₁ ▸ hx₁J)
    simpa [c, hr₁_notH₀] using this
  exact Bool.noConfusion (hb_true.trans hb_false.symm)

instance instBiconnectedSpaceQuotX (data : TestFamilyData) : BiconnectedSpace (QuotX data) where
  isPreconnected_univ := (instConnectedSpaceQuotX data).isPreconnected_univ
  partition_subsingleton s t hs ht hdisj _ := by
    by_contra hnot
    push Not at hnot
    obtain ⟨hsnt, htnt⟩ := hnot
    obtain ⟨d, hd_s, hd_t⟩ := exists_common_mark_of_isConnected_nontrivial data
      ⟨hsnt.nonempty, hs⟩ hsnt ⟨htnt.nonempty, ht⟩ htnt
    exact Set.disjoint_left.mp hdisj hd_s hd_t

instance instHasCountableDispersionSetQuotX (data : TestFamilyData) :
    HasCountableDispersionSet (QuotX data) where
  exists_set := by
    refine ⟨setDX data, Set.countable_range QuotX.mark, ?_⟩
    have hEq : (setDX data)ᶜ = range (QuotX.unm (data := data)) := by
      ext x
      cases x with
      | unm y => simp [setDX]
      | mark d => simp [setDX]
    rw [hEq, ← image_univ]
    have htd : TotallyDisconnectedSpace ↥(setAᶜ : Set BaseY) := inferInstance
    exact (isOpenEmbedding_unm data).isEmbedding.isTotallyDisconnected_image.mpr
      htd.isTotallyDisconnected_univ

/-- `QuotX data` is not compact (since `setDX data` is an infinite closed discrete subset). -/
theorem not_compactSpace_quotX (data : TestFamilyData) : ¬CompactSpace (QuotX data) := by
  intro hcomp
  have hDX_comp : IsCompact (setDX data) := (isClosed_setDX data).isCompact
  have hcov : setDX data ⊆ ⋃ d : ℕ, Metric.ball (QuotX.mark d : QuotX data) (1 / 2) := by
    rintro _ ⟨d, rfl⟩
    exact mem_iUnion.mpr ⟨d, Metric.mem_ball_self (by norm_num)⟩
  obtain ⟨t, ht⟩ := hDX_comp.elim_finite_subcover
    (fun d : ℕ ↦ Metric.ball (QuotX.mark d : QuotX data) (1 / 2))
    (fun _ ↦ Metric.isOpen_ball) hcov
  obtain ⟨d₀, hd₀⟩ := (Set.infinite_univ.sdiff t.finite_toSet).nonempty
  have hmem := ht (mem_range_self d₀)
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨d₁, hd₁t, hdist⟩ := hmem
  rw [Metric.mem_ball] at hdist
  have hne : d₀ ≠ d₁ := fun h ↦ hd₀.2 (h ▸ hd₁t)
  rw [dist_mark_mark data hne] at hdist
  norm_num at hdist

/-! ### Theorem 1: The space instantiated from `VidnyanszkyCoanalyticInduction` -/

/-- A fixed `TestFamilyData` witness extracted from `VidnyanszkyCoanalyticInduction`. -/
def spaceData (h : VidnyanszkyCoanalyticInduction) : TestFamilyData :=
  Classical.choice (nonempty_testFamilyData h)

/-- Rodrigues's Polish biconnected space without a dispersion point, constructed from
`VidnyanszkyCoanalyticInduction` (which holds under `V = L`). -/
abbrev Space (h : VidnyanszkyCoanalyticInduction) : Type :=
  QuotX (spaceData h)

namespace Space

variable (h : VidnyanszkyCoanalyticInduction)

/-- `Space h` is Polish. -/
theorem polishSpace : PolishSpace (Space h) := inferInstance

/-- `Space h` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace (Space h) := inferInstance

/-- `Space h` is separable. -/
theorem separableSpace : SeparableSpace (Space h) := inferInstance

/-- `Space h` is nonempty. -/
theorem nonempty : Nonempty (Space h) := inferInstance

/-- `Space h` is nondegenerate (has at least two points). -/
theorem nontrivial : Nontrivial (Space h) := inferInstance

/-- `Space h` is connected. -/
theorem connectedSpace : ConnectedSpace (Space h) := inferInstance

/-- `Space h` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace (Space h) := inferInstance

/-- `Space h` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (Space h) :=
  not_hasDispersionPoint_quotX (spaceData h)

/-- `Space h` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Space h) := inferInstance

/-- `Space h` is not compact. -/
theorem not_compactSpace : ¬CompactSpace (Space h) :=
  not_compactSpace_quotX (spaceData h)

end Space

end TopologyByExample.PolishBiconnectedVL

end

end _Consolidated_002
