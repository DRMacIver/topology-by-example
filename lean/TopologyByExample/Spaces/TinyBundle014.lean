/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.SparseTwin062

/-!
# `TopologyByExample.Spaces.TinyBundle014`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.NovakSquare
section _Consolidated_001

/-!
# The square of Novak's space is not countably compact

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- A point is principal exactly when its image under the involution is principal. -/
theorem extension_mem_principals_iff (p : Ultrafilter ℕ) :
    extension p ∈ principals ↔ p ∈ principals := by
  constructor
  · rintro ⟨n, hn⟩
    have he := congrArg extension hn
    rw [extension_pure, extension_involutive] at he
    exact ⟨swap n, he⟩
  · rintro ⟨n, rfl⟩
    rw [extension_pure]
    exact mem_range_self _

/-- The involution graph restricted to the square. -/
def graph : Set (Carrier × Carrier) := {z | extension z.1.val = z.2.val}

/-- The restricted graph is closed. -/
theorem isClosed_graph : IsClosed graph :=
  isClosed_eq (continuous_extension.comp (continuous_subtypeVal.comp continuous_fst))
    (continuous_subtypeVal.comp continuous_snd)

/-- The first coordinates on the restricted graph are precisely the principal ultrafilters. -/
theorem image_graph : (fun z : Carrier × Carrier ↦ z.1.val) '' graph = principals := by
  apply Subset.antisymm
  · rintro p ⟨⟨x, y⟩, hxy, rfl⟩
    change extension x.val = y.val at hxy
    rcases x.property with hx | hx
    · exact hx
    · rcases y.property with hy | hy
      · exact (extension_mem_principals_iff x.val).mp (hxy ▸ hy)
      · exact False.elim (disjoint_left.mp selected_disjoint_image hy ⟨x.val, hx, hxy⟩)
  · rintro p ⟨n, rfl⟩
    refine ⟨(⟨pure n, Or.inl (mem_range_self n)⟩,
      ⟨pure (swap n), Or.inl (mem_range_self (swap n))⟩), ?_, rfl⟩
    exact extension_pure n

/-- Novak's square is not countably compact. -/
theorem not_countablyCompactSpace_square : ¬CountablyCompactSpace (Carrier × Carrier) := by
  intro h
  let := h
  have hp : IsCountablyCompact principals := by
    rw [← image_graph]
    exact isClosed_graph.isCountablyCompact.image
      (continuous_subtypeVal.comp continuous_fst)
  have hn : IsCountablyCompact (univ : Set ℕ) := by
    apply isDenseEmbedding_pure.isEmbedding.isCountablyCompact_iff.mpr
    simpa only [principals, image_univ] using hp
  exact DiscreteNat.not_countablyCompactSpace (isCountablyCompact_univ_iff.mp hn)

end TopologyByExample.NovakSpace
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteErdosInfinity
section _Consolidated_002

/-!
# Adjoining a point at infinity to complete dyadic Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample

/-- The normalized image of dyadic Erdős space together with the origin. -/
def CompleteErdosInfinity :=
  {z : ℓ²(ℕ, ℝ) × ℝ // z ∈ NormInfinity.extension {x | ∀ n, x n ∈ dyadicValues}}

namespace CompleteErdosInfinity

instance : MetricSpace CompleteErdosInfinity := inferInstanceAs (MetricSpace (Subtype _))


instance : CompleteSpace CompleteErdosInfinity :=
  (NormInfinity.isClosed_extension CompleteErdosSpace.isClosed_carrier).isComplete.completeSpace_coe

/-- The added point at infinity. -/
def point : CompleteErdosInfinity := ⟨0, Or.inl rfl⟩

instance : Nonempty CompleteErdosInfinity := ⟨point⟩

/-- Include a dyadic Erdős point in the extension. -/
def ofErdos (x : CompleteErdosSpace) : CompleteErdosInfinity :=
  ⟨NormInfinity.embed x.val, Or.inr ⟨x.val, x.property, rfl⟩⟩

/-- The inclusion is continuous. -/
theorem continuous_ofErdos : Continuous ofErdos :=
  (NormInfinity.continuous_embed.comp continuous_subtypeVal).subtype_mk _

/-- The inclusion is injective. -/
theorem ofErdos_injective : Function.Injective ofErdos := by
  intro x y h
  apply Subtype.ext
  exact NormInfinity.embed_injective (congrArg Subtype.val h)

/-- No original point equals the added point. -/
theorem ofErdos_ne_point (x : CompleteErdosSpace) : ofErdos x ≠ point := by
  intro h
  exact NormInfinity.embed_ne_zero x.val (congrArg Subtype.val h)

/-- Every point is either the added point or an original Erdős point. -/
theorem eq_point_or_mem_range (z : CompleteErdosInfinity) : z = point ∨ z ∈ range ofErdos := by
  rcases z.property with hz | ⟨x, hx, he⟩
  · exact Or.inl (Subtype.ext hz)
  · exact Or.inr ⟨⟨x, hx⟩, Subtype.ext he⟩

instance : SeparableSpace CompleteErdosInfinity := by
  let f : CompleteErdosSpace ⊕ Unit → CompleteErdosInfinity := Sum.elim ofErdos (fun _ ↦ point)
  have hf : Continuous f := continuous_sum_dom.mpr ⟨continuous_ofErdos, continuous_const⟩
  have hs : Function.Surjective f := by
    intro z
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · exact ⟨Sum.inr (), rfl⟩
    · exact ⟨Sum.inl x, rfl⟩
  exact hs.denseRange.separableSpace hf

instance : SecondCountableTopology CompleteErdosInfinity := inferInstance

/-- Distance to infinity decreases as the original norm increases. -/
theorem dist_ofErdos_point (x : CompleteErdosSpace) :
    dist (ofErdos x) point = (1 + ‖x.val‖)⁻¹ := by
  change dist (NormInfinity.embed x.val) 0 = _
  rw [dist_zero_right, NormInfinity.norm_embed]
  rfl

/-- A clopen set omitting infinity must be empty. -/
theorem eq_empty_of_isClopen_of_notMem {U : Set CompleteErdosInfinity} (hU : IsClopen U)
    (hp : point ∉ U) : U = ∅ := by
  apply eq_empty_of_forall_notMem
  intro z hz
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU.compl.isOpen point hp
  obtain hzp | ⟨a, rfl⟩ := eq_point_or_mem_range z
  · exact hp (hzp ▸ hz)
  · let V := ofErdos ⁻¹' U
    have hV : IsClopen V := hU.preimage continuous_ofErdos
    apply CompleteErdosSpace.not_clopen_bounded hV ⟨a, hz⟩ r⁻¹
    intro x hx
    have hd : r ≤ dist (ofErdos x) point := by
      by_contra h
      exact hball (lt_of_not_ge h) hx
    rw [dist_ofErdos_point] at hd
    have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
    have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
    change ‖x.val‖ ≤ r⁻¹
    linarith

instance : PreconnectedSpace CompleteErdosInfinity := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases hp : point ∈ U
  · right
    have he := eq_empty_of_isClopen_of_notMem hU.compl (by simpa using hp)
    apply Set.eq_univ_of_forall
    intro x
    by_contra hx
    have hc : x ∈ Uᶜ := hx
    rw [he] at hc
    exact hc
  · exact Or.inl (eq_empty_of_isClopen_of_notMem hU hp)

/-- A point other than infinity has nonzero height. -/
theorem snd_ne_zero {z : CompleteErdosInfinity} (hz : z ≠ point) : z.val.2 ≠ 0 := by
  obtain h | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · exact (hz h).elim
  · exact ne_of_gt (NormInfinity.height_pos x.val)

/-- Recover an Erdős point from the punctured extension. -/
def punctureRecover (z : {z : CompleteErdosInfinity // z ≠ point}) : CompleteErdosSpace :=
  ⟨NormInfinity.recover z.val.val, by
    obtain h | ⟨x, hx⟩ := eq_point_or_mem_range z.val
    · exact (z.property h).elim
    · rw [← hx]
      change ∀ n, NormInfinity.recover (NormInfinity.embed x.val) n ∈ dyadicValues
      rw [NormInfinity.recover_embed]
      exact x.property⟩

/-- Recovery inverts inclusion on the punctured extension. -/
theorem ofErdos_punctureRecover (z : {z : CompleteErdosInfinity // z ≠ point}) :
    ofErdos (punctureRecover z) = z.val := by
  apply Subtype.ext
  exact NormInfinity.embed_recover (snd_ne_zero z.property)
    (NormInfinity.norm_eq_of_mem_extension z.val.property)

/-- Recovery is continuous on the punctured extension. -/
theorem continuous_punctureRecover : Continuous punctureRecover := by
  apply Continuous.subtype_mk
  apply continuous_iff_continuousAt.mpr
  intro z
  exact ((NormInfinity.continuousAt_recover (snd_ne_zero z.property)).comp
    continuous_subtypeVal.continuousAt).comp continuous_subtypeVal.continuousAt

/-- Recovery is injective on the punctured extension. -/
theorem punctureRecover_injective : Function.Injective punctureRecover := by
  intro x y h
  apply Subtype.ext
  exact (ofErdos_punctureRecover x).symm.trans
    ((congrArg ofErdos h).trans (ofErdos_punctureRecover y))

/-- Removing infinity leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl_point :
    IsTotallyDisconnected ({point}ᶜ : Set CompleteErdosInfinity) := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  constructor
  exact isTotallyDisconnected_of_image continuous_punctureRecover.continuousOn
    punctureRecover_injective (isTotallyDisconnected_of_totallyDisconnectedSpace _)

instance : HasDispersionPoint CompleteErdosInfinity where
  exists_point := ⟨point, isTotallyDisconnected_compl_point⟩

/-- The extension has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CompleteErdosInfinity := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective ofErdos_injective
  rw [show Cardinal.mk CompleteErdosSpace = Cardinal.continuum from
    CompleteErdosSpace.cardinalityContinuum] at h
  exact h

end CompleteErdosInfinity
end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.CardinalInvariants
section _Consolidated_003

/-!
# Cellularity and weight of `RowSpace κ`

For every infinite cardinal `κ`, the space `RowSpace κ` has cellularity exactly `κ`
(`topCellularity_rowSpace`) and weight exactly `2^κ` (`topWeight_rowSpace`). Hence
(`exists_homogeneous_compact_cellularity`) for every infinite cardinal `κ` there is a
zero-dimensional, homogeneous and 2-homogeneous compact Hausdorff space of cellularity `κ` and
weight `2^κ`; in particular the cellularity of homogeneous compacta is unbounded.

For `HomogeneousCellularityAlephOne` this gives cellularity `ℵ₁` and weight `2^{ℵ₁}`.

The mathematical proof was originally written by GPT-6.3 Astra and formalized in Lean 4 by
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.HomogeneousCellularity

/-- The topological weight of `RowSpace κ` is `2^κ`. -/
theorem topWeight_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    topWeight (RowSpace κ) = (2 : Cardinal.{0}) ^ κ := by
  apply le_antisymm
  · obtain ⟨ℬ, hℬ_basis, _, hℬ_card⟩ := exists_clopen_basis_rowSpace hκ
    have hmem : #ℬ ∈ {c : Cardinal.{0} |
        ∃ ℬ' : Set (Set (RowSpace κ)), TopologicalSpace.IsTopologicalBasis ℬ' ∧ #ℬ' = c} :=
      ⟨ℬ, hℬ_basis, rfl⟩
    exact (csInf_le (OrderBot.bddBelow _) hmem).trans hℬ_card
  · apply le_csInf
    · refine ⟨#({U : Set (RowSpace κ) | IsOpen U}), {U : Set (RowSpace κ) | IsOpen U}, ?_, rfl⟩
      refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h) ?_
      intro x u hx hu
      exact ⟨u, hu, hx, Subset.rfl⟩
    · rintro c ⟨ℬ, hℬ_basis, rfl⟩
      exact weight_basis_ge_lambda hκ hℬ_basis

/-- The cellularity of `RowSpace κ` is `κ`. -/
theorem topCellularity_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    topCellularity (RowSpace κ) = κ := by
  apply le_antisymm
  · apply csSup_le
    · exact ⟨0, ∅, by simp, by simp, by simp⟩
    · rintro c ⟨𝒰, hne, hdisj, rfl⟩
      exact cellularity_le_kappa hκ hne hdisj
  · obtain ⟨𝒰, hne, hdisj, hcard⟩ := exists_pairwiseDisjoint_open_kappa hκ
    have hmem : #𝒰 ∈ {c : Cardinal.{0} |
        ∃ 𝒰' : Set (Set (RowSpace κ)), (∀ U ∈ 𝒰', IsOpen U ∧ U.Nonempty) ∧
          𝒰'.PairwiseDisjoint id ∧ #𝒰' = c} :=
      ⟨𝒰, hne, hdisj, rfl⟩
    have hbdd : BddAbove {c : Cardinal.{0} |
        ∃ 𝒰' : Set (Set (RowSpace κ)), (∀ U ∈ 𝒰', IsOpen U ∧ U.Nonempty) ∧
          𝒰'.PairwiseDisjoint id ∧ #𝒰' = c} := by
      refine ⟨#(Set (RowSpace κ)), ?_⟩
      rintro c ⟨𝒰', _, _, rfl⟩
      exact Cardinal.mk_subtype_le _
    exact hcard.ge.trans (le_csSup hbdd hmem)

/-- For every infinite cardinal `κ`, there exists a zero-dimensional homogeneous (in fact,
strongly 2-homogeneous) compact Hausdorff space of cellularity `κ` and weight `2^κ`. -/
theorem exists_homogeneous_compact_cellularity (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      IsHomogeneousSpace X ∧
      TwoHomogeneous X ∧
      topCellularity X = κ ∧
      topWeight X = (2 : Cardinal.{0}) ^ κ := by
  refine ⟨RowSpace κ, inferInstance, inferInstance, inferInstance, ?_, ?_,
    topCellularity_rowSpace hκ, topWeight_rowSpace hκ⟩
  · exact (homogeneousSpace_rowSpace hκ).out
  · exact (stronglyTwoHomogeneousSpace_rowSpace hκ).out

namespace HomogeneousCellularityAlephOne

/-- The cellularity of `HomogeneousCellularityAlephOne` is `ℵ₁` and its weight is `2^{ℵ₁}`. -/
theorem topCellularity_eq_and_topWeight_eq :
    topCellularity HomogeneousCellularityAlephOne = Order.succ ℵ₀ ∧
      topWeight HomogeneousCellularityAlephOne = (2 : Cardinal.{0}) ^ Order.succ ℵ₀ :=
  ⟨topCellularity_rowSpace aleph0_le, topWeight_rowSpace aleph0_le⟩

end HomogeneousCellularityAlephOne

end TopologyByExample.HomogeneousCellularity
end

end _Consolidated_003
