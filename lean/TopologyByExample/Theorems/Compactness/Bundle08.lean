/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01

/-!
# `TopologyByExample.Theorems.Compactness.Bundle08`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.UniformConeCovering
section _Consolidated_001

/-!
# Countability and compactness transfers for the uniform-height cone and products

This file establishes the exact transfer theorems for the uniform-height cone
`TopologyByExample.UniformCone` on the countability and compactness properties
(first countability, second-countability reflection, separability, Lindelöfness,
σ-compactness, countable compactness, sequential compactness, and weak local
compactness), together with continuous-projection reflection of countable
compactness for binary products.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The uniform-height cone is first countable if and only if its base is first countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (UniformCone X) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    exact isEmbedding_base.firstCountableTopology
  · intro _
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | none =>
      have hbasis : (𝓝 (apex : UniformCone X)).HasBasis (fun _ : ℕ ↦ True)
          (fun n : ℕ ↦ {w : UniformCone X | height w < 1 / (n + 1 : ℝ)}) := by
        refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
          exact ⟨n, trivial, fun w hw ↦ hstrip (lt_trans hw hn)⟩
        · exact mem_of_superset (strip_mem_nhds (by positivity)) hn
      exact hbasis.isCountablyGenerated
    | some p =>
      change (𝓝 (of p)).IsCountablyGenerated
      rw [← isOpenEmbedding_of.map_nhds_eq p]
      infer_instance

/-- Second countability of the uniform-height cone passes to its base. -/
theorem secondCountableTopology_of_uniformCone [SecondCountableTopology (UniformCone X)] :
    SecondCountableTopology X :=
  isEmbedding_base.secondCountableTopology

/-- The uniform-height cone is separable if and only if its base is separable. -/
theorem separableSpace_iff :
    SeparableSpace (UniformCone X) ↔ SeparableSpace X := by
  constructor
  · intro _
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (UniformCone X)
    have hcyl : SeparableSpace (X × ConeHeight) := by
      refine ⟨⟨of ⁻¹' D, hDc.preimage of_injective, ?_⟩⟩
      rw [dense_iff_inter_open]
      intro U hUo hUne
      obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty (of '' U) (isOpen_image_of hUo)
        (hUne.image of)
      obtain ⟨p, hpU, rfl⟩ := hzU
      exact ⟨p, hpU, hzD⟩
    let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
    exact separableSpace_of_prod_left (Y := ConeHeight)
  · intro _
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (X × ConeHeight)
    refine ⟨⟨insert apex (of '' D), (hDc.image of).insert apex, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_cases ha : apex ∈ U
    · exact ⟨apex, ha, mem_insert apex _⟩
    · obtain ⟨z, hzU⟩ := hUne
      cases z with
      | none => exact False.elim (ha hzU)
      | some p =>
        obtain ⟨q, hqU, hqD⟩ := hDd.inter_open_nonempty (of ⁻¹' U)
          ((isOpen_iff U).mp hUo).1 ⟨p, hzU⟩
        exact ⟨of q, hqU, mem_insert_of_mem apex (mem_image_of_mem of hqD)⟩

/-- The uniform-height cone is Lindelöf if and only if its base is Lindelöf. -/
theorem lindelofSpace_iff :
    LindelofSpace (UniformCone X) ↔ LindelofSpace X := by
  constructor
  · intro _
    rw [← isLindelof_univ_iff, isClosedEmbedding_base.isInducing.isLindelof_iff, image_univ]
    exact isClosedEmbedding_base.isClosed_range.isLindelof
  · intro _
    refine ⟨isLindelof_of_countable_subcover fun {ι} U hUo hU ↦ ?_⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hU (mem_univ (apex : UniformCone X)))
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset ((hUo i₀).mem_nhds hi₀)
    have hIcc : CompactSpace (Icc ε 1) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hSlind : IsLindelof {z : UniformCone X | ε ≤ height z} := by
      rw [← range_slabMap ε hε]
      exact isLindelof_range (isEmbedding_slabMap ε hε).continuous
    obtain ⟨t, htc, ht⟩ := hSlind.elim_countable_subcover U hUo fun z _ ↦ hU (mem_univ z)
    refine ⟨insert i₀ t, htc.insert i₀, fun z _ ↦ ?_⟩
    by_cases hz : height z < ε
    · exact mem_iUnion₂.2 ⟨i₀, mem_insert i₀ t, hstrip hz⟩
    · obtain ⟨i, hit, hzi⟩ := mem_iUnion₂.1 (ht (not_lt.mp hz))
      exact mem_iUnion₂.2 ⟨i, mem_insert_of_mem i₀ hit, hzi⟩

/-- The uniform-height cone is σ-compact if and only if its base is σ-compact. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (UniformCone X) ↔ SigmaCompactSpace X := by
  constructor
  · intro _
    exact isClosedEmbedding_base.sigmaCompactSpace
  · intro _
    let δ (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
    have hδ (n : ℕ) : 0 < δ n := by dsimp [δ]; positivity
    refine ⟨⟨fun n ↦ insert apex
        (slabMap (X := X) (δ n) (hδ n) '' (compactCovering X n ×ˢ univ)),
      fun n ↦ ?_, ?_⟩⟩
    · have hIcc : IsCompact (univ : Set (Icc (δ n) 1)) :=
        isCompact_univ_iff.2 (isCompact_iff_compactSpace.mp isCompact_Icc)
      exact ((isCompact_compactCovering X n).prod hIcc).image
        (isEmbedding_slabMap (X := X) (δ n) (hδ n)).continuous |>.insert apex
    · refine eq_univ_of_forall fun z ↦ ?_
      cases z with
      | none => exact mem_iUnion.2 ⟨0, mem_insert apex _⟩
      | some p =>
        obtain ⟨m, hm⟩ := mem_iUnion.1 (iUnion_compactCovering X ▸ mem_univ p.1)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt p.2.property.1
        let n := max m k
        refine mem_iUnion.2 ⟨n, mem_insert_of_mem apex ?_⟩
        have hdn : δ n ≤ p.2.val := by
          have hle : δ n ≤ δ k :=
            one_div_le_one_div_of_le (by positivity)
              (by exact_mod_cast Nat.add_le_add_right (le_max_right m k) 1)
          exact hle.trans hk.le
        refine ⟨(p.1, ⟨p.2.val, hdn, p.2.property.2⟩),
          ⟨compactCovering_subset X (le_max_left m k) hm, mem_univ _⟩, rfl⟩

/-- The uniform-height cone is countably compact if and only if its base is countably compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (UniformCone X) ↔ CountablyCompactSpace X := by
  constructor
  · intro _
    exact isClosedEmbedding_base.countablyCompactSpace
  · intro _
    rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover]
    intro U hUo hU
    obtain ⟨n₀, hn₀⟩ := mem_iUnion.1 (hU (mem_univ (apex : UniformCone X)))
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset ((hUo n₀).mem_nhds hn₀)
    have hIcc : CompactSpace (Icc ε 1) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hprod : CountablyCompactSpace (X × Icc ε 1) :=
      countablyCompactSpace_prod_of_compact_right
    have hScc : IsCountablyCompact {z : UniformCone X | ε ≤ height z} := by
      rw [← range_slabMap ε hε, ← image_univ]
      exact CountablyCompactSpace.isCountablyCompact_univ.image
        (isEmbedding_slabMap ε hε).continuous
    obtain ⟨t, ht⟩ := (isCountablyCompact_iff_countable_open_cover.1 hScc) U hUo
      fun z _ ↦ hU (mem_univ z)
    refine ⟨insert n₀ t, fun z _ ↦ ?_⟩
    by_cases hz : height z < ε
    · exact mem_iUnion₂.2 ⟨n₀, Finset.mem_insert_self _ _, hstrip hz⟩
    · obtain ⟨n, hnt, hzn⟩ := mem_iUnion₂.1 (ht (not_lt.mp hz))
      exact mem_iUnion₂.2 ⟨n, Finset.mem_insert_of_mem hnt, hzn⟩

/-- The uniform-height cone is sequentially compact if and only if its base is sequentially
compact. -/
theorem seqCompactSpace_iff :
    SeqCompactSpace (UniformCone X) ↔ SeqCompactSpace X := by
  constructor
  · intro _
    exact isClosedEmbedding_base.seqCompactSpace
  · intro _
    refine ⟨fun z _ ↦ ?_⟩
    have hmem : ∀ n, height (z n) ∈ Icc (0 : ℝ) 1 := fun n ↦ by
      cases hzn : z n with
      | none => exact ⟨le_rfl, zero_le_one⟩
      | some p => exact ⟨p.2.property.1.le, p.2.property.2⟩
    obtain ⟨t, ht, φ, hφ, hlim⟩ := isCompact_Icc.isSeqCompact hmem
    by_cases ht0 : t = 0
    · subst ht0
      refine ⟨apex, mem_univ _, φ, hφ, ?_⟩
      rw [tendsto_nhds]
      intro U hUo ha
      obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset (hUo.mem_nhds ha)
      exact ((tendsto_order.1 hlim).2 ε hε).mono fun k hk ↦ hstrip hk
    · have htpos : 0 < t := lt_of_le_of_ne ht.1 (Ne.symm ht0)
      have hev : ∀ᶠ k in atTop, 0 < height (z (φ k)) :=
        (tendsto_order.1 hlim).1 0 htpos
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      have hsome : ∀ k, ∃ p : X × ConeHeight, z (φ (k + N)) = of p := fun k ↦ by
        have hk := hN (k + N) (Nat.le_add_left N k)
        cases hz : z (φ (k + N)) with
        | none => rw [hz] at hk; exact False.elim (lt_irrefl (0 : ℝ) hk)
        | some p => exact ⟨p, rfl⟩
      choose p hp using hsome
      obtain ⟨x₀, -, ψ, hψ, hxlim⟩ :=
        isSeqCompact_univ (X := X) (x := fun k ↦ (p k).1) (fun _ ↦ mem_univ _)
      let t' : ConeHeight := ⟨t, htpos, ht.2⟩
      have hsl : Tendsto (fun j ↦ (p (ψ j)).2) atTop (𝓝 t') := by
        rw [tendsto_subtype_rng]
        have hshift : Tendsto (fun j ↦ height (z (φ (ψ j + N)))) atTop (𝓝 t) :=
          hlim.comp ((tendsto_add_atTop_nat N).comp hψ.tendsto_atTop)
        exact hshift.congr fun j ↦ by rw [hp (ψ j), height_of]
      refine ⟨of (x₀, t'), mem_univ _, fun j ↦ φ (ψ j + N),
        hφ.comp (fun a b hab ↦ Nat.add_lt_add_right (hψ hab) N), ?_⟩
      have hcomb : Tendsto (fun j ↦ of (p (ψ j))) atTop (𝓝 (of (x₀, t'))) :=
        (continuous_of.tendsto (x₀, t')).comp (hxlim.prodMk_nhds hsl)
      exact hcomb.congr fun j ↦ (hp (ψ j)).symm

/-- The uniform-height cone is weakly locally compact if and only if its base is compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (UniformCone X) ↔ CompactSpace X := by
  constructor
  · intro _
    obtain ⟨K, hK, hKnhds⟩ := exists_compact_mem_nhds (apex : UniformCone X)
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hKnhds
    let c : ℝ := min (ε / 2) 1
    have hcpos : 0 < c := lt_min (half_pos hε) zero_lt_one
    have hcle : c ≤ 1 := min_le_right _ _
    have hclt : c < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    let c' : ConeHeight := ⟨c, hcpos, hcle⟩
    let slice : X → UniformCone X := fun x ↦ of (x, c')
    have hemb : IsEmbedding slice :=
      isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft c')
    have hrange : range slice = height ⁻¹' {c} := by
      ext z
      constructor
      · rintro ⟨x, rfl⟩; rfl
      · intro hz
        cases z with
        | none => exact False.elim (ne_of_lt hcpos hz)
        | some p =>
          refine ⟨p.1, ?_⟩
          have hpeq : p.2 = c' := Subtype.ext hz
          cases p with
          | mk x t =>
            dsimp only at hpeq
            subst hpeq
            rfl
    have hclosed : IsClosed (range slice) := by
      rw [hrange]
      exact isClosed_singleton.preimage continuous_height
    have hsub : range slice ⊆ K := by
      rintro _ ⟨x, rfl⟩
      exact hstrip hclt
    have hcomp : IsCompact (range slice) := hK.of_isClosed_subset hclosed hsub
    rw [← isCompact_univ_iff, hemb.isInducing.isCompact_iff, image_univ]
    exact hcomp
  · intro hX
    have : CompactSpace (UniformCone X) := compactSpace_iff.mpr hX
    infer_instance

end UniformCone

/-! ### Countable compactness of product factors -/

section ProductCountablyCompact

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X × Y` is countably compact and `Y` is nonempty, then `X` is countably compact. -/
theorem countablyCompactSpace_of_prod_left [Nonempty Y] [CountablyCompactSpace (X × Y)] :
    CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff,
    ← image_univ_of_surjective (Prod.fst_surjective (α := X) (β := Y))]
  exact CountablyCompactSpace.isCountablyCompact_univ.image continuous_fst

/-- If `X × Y` is countably compact and `X` is nonempty, then `Y` is countably compact. -/
theorem countablyCompactSpace_of_prod_right [Nonempty X] [CountablyCompactSpace (X × Y)] :
    CountablyCompactSpace Y := by
  rw [← isCountablyCompact_univ_iff,
    ← image_univ_of_surjective (Prod.snd_surjective (α := X) (β := Y))]
  exact CountablyCompactSpace.isCountablyCompact_univ.image continuous_snd

end ProductCountablyCompact

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeaklyLindelof
section _Consolidated_002

/-!
# Weakly Lindelöf spaces

The weak Lindelöf property suffices to make every locally finite family of nonempty
open sets countable. Conversely, increasing covers indexed by the countable ordinals
provide obstructions in Pol's space and the long line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every open cover contains a countable subfamily with dense union. -/
class WeaklyLindelofSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Extract a countable subfamily. -/
  out : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ V ⊆ U, V.Countable ∧ Dense (⋃₀ V)

namespace WeaklyLindelofSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A version for covers indexed in an arbitrary universe. -/
theorem elim [WeaklyLindelofSpace X] {ι : Type*} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ s : Set ι, s.Countable ∧ Dense (⋃ i ∈ s, U i) := by
  have he : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)
  obtain ⟨V, hv, hvc, hd⟩ := out (range U) (forall_mem_range.mpr ho) he
  have : Countable V := hvc.to_subtype
  choose i hi using (fun v : V ↦ (show ∃ j, U j = v.val from hv v.property))
  refine ⟨range i, countable_range _, hd.mono fun x hx ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hx
  exact mem_iUnion₂.mpr ⟨i ⟨v, hv⟩, mem_range_self _, (hi ⟨v, hv⟩).symm ▸ hxv⟩

/-- A continuous surjective image of a weakly Lindelöf space is weakly Lindelöf. -/
theorem image [WeaklyLindelofSpace X] {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : WeaklyLindelofSpace Y := by
  constructor
  intro U ho hc
  obtain ⟨s, hsc, hd⟩ := elim (fun u : U ↦ f ⁻¹' u.val)
    (fun u ↦ (ho _ u.property).preimage hf) fun x ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (f x) : f x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, hxu⟩
  refine ⟨Subtype.val '' s, image_subset_iff.mpr (fun u _ ↦ u.property), hsc.image _,
    (hs.denseRange.dense_image hf hd).mono ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp hx
  exact mem_sUnion.mpr ⟨u.val, mem_image_of_mem _ hu, hxu⟩

/-- Weak Lindelöfness is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : WeaklyLindelofSpace X ↔ WeaklyLindelofSpace Y :=
  ⟨fun _ ↦ image e.continuous e.surjective, fun _ ↦ image e.symm.continuous e.symm.surjective⟩

/-- For a nonempty product both factors inherit the property. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (WeaklyLindelofSpace (X × Y) → WeaklyLindelofSpace X) ∧
    (WeaklyLindelofSpace (X × Y) → WeaklyLindelofSpace Y) :=
  ⟨fun _ ↦ image (f := (Prod.fst : X × Y → X)) continuous_fst Prod.fst_surjective,
    fun _ ↦ image (f := (Prod.snd : X × Y → Y)) continuous_snd Prod.snd_surjective⟩

/-- A dense Lindelöf subspace suffices. -/
theorem of_dense {s : Set X} (hd : Dense s) (hl : IsLindelof s) : WeaklyLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hvc, he⟩ := hl.elim_countable_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  simp only [id] at he
  refine ⟨V, hv, hvc, ?_⟩
  rw [sUnion_eq_biUnion]
  exact hd.mono he

/-- A countable subcover in particular has dense union. -/
theorem of_lindelof [LindelofSpace X] : WeaklyLindelofSpace X :=
  of_dense dense_univ isLindelof_univ

/-- The countable chain condition gives a countable partial refinement with dense union. -/
theorem of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : WeaklyLindelofSpace X := by
  constructor
  intro U ho hc
  let G : Set (Set X) := {v | IsOpen v ∧ v.Nonempty ∧ ∃ u ∈ U, v ⊆ u}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set X) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  have : Countable D := (hccc D
    (fun _ h ↦ ⟨(hD.prop.1 h).1, (hD.prop.1 h).2.1⟩) hD.prop.2).to_subtype
  choose f hf hsub using (fun d : D ↦ (hD.prop.1 d.property).2.2)
  refine ⟨range f, range_subset_iff.mpr hf, countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro W hw ⟨x, hx⟩
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  by_contra h
  have hv : W ∩ u ∈ G := ⟨hw.inter (ho _ hu), ⟨x, hx, hxu⟩, u, hu, inter_subset_right⟩
  have hd : ∀ d ∈ D, Disjoint (W ∩ u) d := by
    intro d hd
    exact disjoint_left.mpr fun y hy hyd ↦ h ⟨y, hy.1, mem_sUnion.mpr
      ⟨f ⟨d, hd⟩, mem_range_self _, hsub ⟨d, hd⟩ hyd⟩⟩
  have hi : insert (W ∩ u) D ⊆ G ∧ (insert (W ∩ u) D).PairwiseDisjoint id :=
    ⟨insert_subset hv hD.prop.1, hD.prop.2.insert fun d h _ ↦ hd d h⟩
  have hm := hD.2 hi (subset_insert _ _) (mem_insert (W ∩ u) D)
  exact hv.2.1.ne_empty (disjoint_self.mp (hd _ hm))

/-- A locally finite family of open sets has only countably many nonempty members. -/
theorem countable_nonempty [WeaklyLindelofSpace X] {ι : Type*} {f : ι → Set X}
    (hl : LocallyFinite f) (ho : ∀ i, IsOpen (f i)) : {i | (f i).Nonempty}.Countable := by
  choose U hu hf using hl
  obtain ⟨s, hs, hd⟩ := elim (fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  refine (hs.biUnion fun x _ ↦ (hf x).countable).mono fun i hi ↦ ?_
  obtain ⟨y, hy, hym⟩ := hd.inter_open_nonempty _ (ho i) hi
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hym
  exact mem_iUnion₂.mpr ⟨x, hx, y, hy, interior_subset hyx⟩

/-- A weakly Lindelöf paracompact space is Lindelöf. -/
theorem lindelof [WeaklyLindelofSpace X] [ParacompactSpace X] : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := precise_refinement U hUo (univ_subset_iff.mp hU)
  refine ⟨_, countable_nonempty hVf hVo, fun x _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hV.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
  exact mem_iUnion₂.mpr ⟨i, ⟨x, hi⟩, hVU i hi⟩

/-- A sigma-locally finite base in a weakly Lindelöf space gives a countable base. -/
theorem second_countable [WeaklyLindelofSpace X] [SigmaLocallyFiniteBase X] :
    SecondCountableTopology X := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have hc (n : ℕ) : (Subtype.val '' {b : B n | (b : Set X).Nonempty}).Countable :=
    (countable_nonempty (hlf n) (fun b ↦ hB.isOpen (mem_iUnion.mpr ⟨n, b.property⟩))).image _
  apply hB.sdiff_empty.secondCountableTopology
  apply (countable_iUnion hc).mono
  rintro s ⟨hs, hne⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  exact mem_iUnion.mpr ⟨n, ⟨⟨s, hn⟩, ne_empty_iff_nonempty.mp hne, rfl⟩⟩

/-- Open initial rays witness failure when every countable subset is bounded above. -/
theorem not_of_bounded [LinearOrder X] [OrderTopology X] [NoMaxOrder X]
    (hb : ∀ {s : Set X}, s.Countable → BddAbove s) : ¬ WeaklyLindelofSpace X := by
  intro h
  obtain ⟨s, hs, hd⟩ := elim (Iio : X → Set X) (fun _ ↦ isOpen_Iio) exists_gt
  obtain ⟨b, hbs⟩ := hb hs
  obtain ⟨y, hy⟩ := exists_gt b
  have hsub : (⋃ i ∈ s, Iio i) ⊆ Iic b := by
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact (mem_Iio.mp hxi).le.trans (hbs hi)
  exact hy.not_ge (closure_minimal hsub isClosed_Iic (hd y))

end WeaklyLindelofSpace

/-- No countable family of initial segments of Pol's space has dense union. -/
theorem Pol.not_weaklyLindelof : ¬ WeaklyLindelofSpace Pol.Space := by
  intro h
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim Pol.initial Pol.isOpen_initial
    Pol.exists_mem_initial
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  have hsub : (⋃ a ∈ s, Pol.initial a) ⊆ Pol.initial b := by
    intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
    exact fun n ↦ (hxa n).trans_le (hb ha)
  have hh := closure_minimal hsub (Pol.isClopen_initial b).isClosed
    (hd (⟨fun _ ↦ b⟩ : Pol.Space))
  exact lt_irrefl b (hh 0)

namespace CohenModifiedPlank

/-- Projection onto the first coordinate gives a continuous surjection onto omega one. -/
theorem not_weaklyLindelof : ¬ WeaklyLindelofSpace CohenModifiedPlank := by
  intro h
  apply WeaklyLindelofSpace.not_of_bounded OmegaOne.bddAbove_of_countable
  exact WeaklyLindelofSpace.image continuous_toProd.fst
    (fun x ↦ ⟨edge x, by simp [edge]⟩)

end CohenModifiedPlank

namespace MysiorPlane

/-- An open cover separating all the isolated points at height one. -/
theorem not_weaklyLindelof : ¬ WeaklyLindelofSpace MysiorPlane := by
  intro h
  let U (x : ℝ) := {p : MysiorPlane | vertical p = 1}ᶜ ∪ {point x 1}
  have ho (x : ℝ) : IsOpen (U x) :=
    isClosed_horizontal_one.isOpen_compl.union (isOpen_singleton (by simp [point, vertical]))
  have hc (p : MysiorPlane) : ∃ x, p ∈ U x := by
    refine ⟨horizontal p, ?_⟩
    by_cases hp : vertical p = 1
    · exact .inr (Prod.ext rfl hp)
    · exact .inl hp
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim U ho hc
  apply not_countable_univ (α := ℝ)
  refine hs.mono fun x _ ↦ ?_
  obtain ⟨y, hy, hym⟩ := hd.inter_open_nonempty {point x 1}
    (isOpen_singleton (by simp [vertical, point])) (singleton_nonempty _)
  obtain rfl := mem_singleton_iff.mp hy
  obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp hym
  have he : point x 1 = point z 1 := hz'.resolve_left (fun h ↦ h rfl)
  exact (show x = z from congrArg horizontal he).symm ▸ hz

end MysiorPlane

open _root_.OnePoint DeletedTychonoffPlank

private theorem dense_rows :
    Dense (range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)) := by
  intro x
  by_cases hx : x ∈ range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  · exact subset_closure hx
  obtain ⟨a, rfl⟩ := (show x ∈ range (fun a : OmegaOne ↦ mkCoe a ∞) by
    rw [← compl_range_rows]; exact hx)
  exact map_mem_closure (continuous_mkCoe_right a) (denseRange_coe ∞)
    (by rintro _ ⟨n, rfl⟩; exact ⟨(a, n), rfl⟩)

/-- The finite-height rows form a dense sigma-compact subset. -/
theorem DeletedTychonoffPlank.weaklyLindelof : WeaklyLindelofSpace DeletedTychonoffPlank :=
  WeaklyLindelofSpace.of_dense dense_rows
    (isSigmaCompact_range isOpenEmbedding_rows.continuous).isLindelof

namespace TychonoffCorkscrew

/-- Take the images of all the finite-height rows together with the two ideal points. -/
theorem weaklyLindelof : WeaklyLindelofSpace Space := by
  let rows := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  have hl : IsLindelof (gluing.levels rows) :=
    (gluing.isSigmaCompact_levels (isSigmaCompact_range isOpenEmbedding_rows.continuous)).isLindelof
  refine WeaklyLindelofSpace.of_dense ?_ ((hl.insert .neg).insert .pos)
  intro x
  obtain ⟨z, rfl⟩ := gluing.surjective_quotient x
  cases z with
  | neg => exact subset_closure (Or.inr (Or.inl rfl))
  | pos => exact subset_closure (Or.inl rfl)
  | layer n y =>
    refine map_mem_closure (f := gluing.chart n) (gluing.continuous_chart n) (dense_rows y) ?_
    exact fun z hz ↦ Or.inr (Or.inr (mem_iUnion.mpr ⟨n, z, hz, rfl⟩))

end TychonoffCorkscrew

/-- Removing a corner leaves a dense countable union of Lindelöf rows. -/
theorem WeaklyLindelofSpace.deleted_plank {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    [T1Space X] (p : X) : WeaklyLindelofSpace ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)) := by
  let D := ({(p, ∞)}ᶜ : Set (X × OnePoint ℕ))
  let row (n : ℕ) (x : X) : D :=
    ⟨(x, n), fun h ↦ coe_ne_infty n (congrArg Prod.snd h)⟩
  have hrow (n : ℕ) : Continuous (row n) :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  have hd : Dense ((fun z : D ↦ z.val.2) ⁻¹' range ((↑) : ℕ → OnePoint ℕ)) :=
    (show Dense (range ((↑) : ℕ → OnePoint ℕ)) from denseRange_coe).preimage
      (isOpenMap_snd.comp isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal)
  refine of_dense (hd.mono ?_) (isLindelof_iUnion fun n ↦ isLindelof_range (hrow n))
  rintro ⟨⟨x, y⟩, _⟩ ⟨n, hn⟩
  exact mem_iUnion.mpr ⟨n, x, Subtype.ext (Prod.ext rfl hn)⟩

namespace AlteredLongRay

open LongRay Prod.Lex

private theorem zero_mem_closure_upper (a b : OmegaOne) (hab : a ≤ b) :
    toLex (b, icoZero) ∈ closure (upper a) := by
  have h : toLex (b, icoZero) < toLex (b, icoHalf) :=
    toLex_lt_toLex.mpr (.inr ⟨rfl, icoZero_lt_icoHalf⟩)
  have hsub : Ioo (toLex (b, icoZero)) (toLex (b, icoHalf)) ⊆ upper a := by
    rintro x ⟨hl, hr⟩
    obtain ⟨⟨c, s⟩, rfl⟩ := toLex.surjective x
    rcases toLex_lt_toLex.mp hl with hbc | ⟨rfl, hs⟩
    · rcases toLex_lt_toLex.mp hr with hcb | ⟨hcb, -⟩
      · exact (hbc.not_ge hcb.le).elim
      · exact (hbc.ne hcb.symm).elim
    · exact ⟨hab, hs⟩
  apply closure_mono hsub
  rw [closure_Ioo h.ne]
  exact ⟨le_rfl, h.le⟩

/-- The set at infinity together with a compact initial interval has dense union. -/
theorem weaklyLindelof : WeaklyLindelofSpace AlteredLongRay := by
  constructor
  intro V ho hv
  obtain ⟨v, hV, hvv⟩ := mem_sUnion.mp (hv.symm ▸ mem_univ infty : infty ∈ ⋃₀ V)
  obtain ⟨a, ha⟩ := (isOpen_iff.mp (ho _ hV)).2 hvv
  have hk : IsCompact (ofLongRay '' Iic (toLex (a, icoZero))) :=
    (Icc_bot (a := (toLex (a, icoZero) : LongRay)) ▸ isCompact_Icc :
      IsCompact (Iic (toLex (a, icoZero)))).image continuous_ofLongRay
  obtain ⟨W, hw, hwc, hwk⟩ := hk.isLindelof.elim_countable_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hv, subset_univ])
  simp only [id, ← sUnion_eq_biUnion] at hwk
  refine ⟨insert v W, insert_subset hV hw, hwc.insert _, ?_⟩
  rw [sUnion_insert]
  intro z
  rcases eq_infty_or_exists z with rfl | ⟨p, rfl⟩
  · exact subset_closure (.inl hvv)
  obtain ⟨⟨b, t⟩, rfl⟩ := toLex.surjective p
  rcases lt_or_ge b a with h | h
  · exact subset_closure (.inr (hwk ⟨_, toLex_le_toLex.mpr (.inl h), rfl⟩))
  have hm : toLex (b, t) ∈ closure (upper a) := by
    rcases (icoZero_le t).eq_or_lt with rfl | ht
    · exact zero_mem_closure_upper a b h
    · exact subset_closure ⟨h, ht⟩
  exact map_mem_closure continuous_ofLongRay hm fun x hx ↦ .inl (ha (.inr ⟨x, hx, rfl⟩))

end AlteredLongRay

end TopologyByExample

end

end _Consolidated_002
