/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Spaces.MichaelLine
public import Mathlib.Topology.Separation.AlexandrovDiscrete

/-!
# Pseudometrizability and partition topologies

An Alexandrov topology satisfying R₀ is induced by the map to its discrete
Kolmogorov quotient. In particular the resulting partition topology admits
a pseudometric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample

/-- Each point has a pseudometrizable neighbourhood. -/
class LocallyPseudoMetrizableSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A neighbourhood with pseudometrizable subspace topology. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, PseudoMetrizableSpace s

/-- Every open set is closed, equivalently the topology admits a partition as a base. -/
class PartitionTopologySpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Open sets are also closed. -/
  closed : ∀ s : Set X, IsOpen s → IsClosed s

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pseudometrizability is invariant under homeomorphism. -/
theorem Homeomorph.pseudoMetrizable_iff (e : X ≃ₜ Y) :
    PseudoMetrizableSpace X ↔ PseudoMetrizableSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.pseudoMetrizableSpace, fun _ ↦ e.isInducing.pseudoMetrizableSpace⟩

/-- Preregularity is invariant under homeomorphism. -/
theorem Homeomorph.r1_iff (e : X ≃ₜ Y) : R1Space X ↔ R1Space Y :=
  ⟨fun _ ↦ e.symm.isInducing.r1Space, fun _ ↦ e.isInducing.r1Space⟩

namespace LocallyPseudoMetrizableSpace

/-- The whole space is a neighbourhood of each point. -/
theorem of_pseudoMetrizable [PseudoMetrizableSpace X] : LocallyPseudoMetrizableSpace X :=
  ⟨fun _ ↦ ⟨univ, univ_mem, inferInstance⟩⟩

/-- Locally metrizable spaces are locally pseudometrizable. -/
theorem of_locallyMetrizable [h : LocallyMetrizableSpace X] : LocallyPseudoMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  exact ⟨s, hs, inferInstance⟩

/-- A pseudometrizable neighbourhood in a T₀ space is metrizable. -/
theorem locallyMetrizable [h : LocallyPseudoMetrizableSpace X] [T0Space X] :
    LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  exact ⟨s, hs, inferInstance⟩

/-- Countability of neighbourhood bases passes from neighbourhoods to the space. -/
theorem firstCountable [h : LocallyPseudoMetrizableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  let z : s := ⟨x, mem_of_mem_nhds hs⟩
  rw [← nhdsWithin_eq_nhds.mpr hs, ← show map Subtype.val (𝓝 z) = 𝓝[s] x from
    map_nhds_subtypeVal z]
  infer_instance

/-- Pseudometrizable neighbourhoods pull back along embeddings. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [h : LocallyPseudoMetrizableSpace Y] :
    LocallyPseudoMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out (f x)
  exact ⟨f ⁻¹' s, hf.continuous.continuousAt.preimage_mem_nhds hs,
    (hf.restrictPreimage s).isInducing.pseudoMetrizableSpace⟩

/-- Products of pseudometrizable neighbourhoods are pseudometrizable. -/
theorem prod [h : LocallyPseudoMetrizableSpace X] [k : LocallyPseudoMetrizableSpace Y] :
    LocallyPseudoMetrizableSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hm⟩ := h.out x
  obtain ⟨t, ht, hn⟩ := k.out y
  exact ⟨s ×ˢ t, prod_mem_nhds hs ht, (Homeomorph.Set.prod s t).isInducing.pseudoMetrizableSpace⟩

/-- Nonempty products reflect local pseudometrizability in both factors. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LocallyPseudoMetrizableSpace (X × Y) ↔
      LocallyPseudoMetrizableSpace X ∧ LocallyPseudoMetrizableSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  · rintro ⟨_, _⟩
    exact prod

end LocallyPseudoMetrizableSpace

/-- Local pseudometrizability is invariant under homeomorphism. -/
theorem Homeomorph.locallyPseudoMetrizable_iff (e : X ≃ₜ Y) :
    LocallyPseudoMetrizableSpace X ↔ LocallyPseudoMetrizableSpace Y :=
  ⟨fun _ ↦ LocallyPseudoMetrizableSpace.of_embedding e.symm.isEmbedding,
    fun _ ↦ LocallyPseudoMetrizableSpace.of_embedding e.isEmbedding⟩

namespace PartitionTopologySpace

/-- Partition topologies pull back along inducing maps. -/
theorem of_inducing {f : X → Y} (hf : IsInducing f) [PartitionTopologySpace Y] :
    PartitionTopologySpace X := by
  constructor
  intro s hs
  obtain ⟨t, ht, rfl⟩ := hf.isOpen_iff.mp hs
  exact (closed _ ht).preimage hf.continuous

/-- Discrete spaces have partition topologies. -/
theorem of_discrete [DiscreteTopology X] : PartitionTopologySpace X :=
  ⟨fun _ _ ↦ isClosed_discrete _⟩

/-- Indiscrete spaces have partition topologies. -/
theorem of_indiscrete [IndiscreteTopology X] : PartitionTopologySpace X := by
  constructor
  intro s hs
  rw [IndiscreteTopology.eq_top X, isOpen_top_iff] at hs
  rcases hs with rfl | rfl
  · exact isClosed_empty
  · exact isClosed_univ

/-- Intersections of open sets are open, being closed. -/
theorem alexandrov [PartitionTopologySpace X] : AlexandrovDiscrete X := by
  constructor
  intro S h
  have hc := isClosed_sInter fun s hs ↦ closed s (h s hs)
  exact isClosed_compl_iff.mp (closed _ hc.isOpen_compl)

/-- An open neighbourhood is already closed. -/
theorem regular [PartitionTopologySpace X] : RegularSpace X := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x s hs
  exact ⟨interior s, interior_mem_nhds.mpr hs, closed _ isOpen_interior, interior_subset⟩

private theorem quotientDiscrete [R0Space X] [AlexandrovDiscrete X] :
    DiscreteTopology (SeparationQuotient X) := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  infer_instance

/-- The Kolmogorov quotient is discrete. -/
theorem of_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] : PartitionTopologySpace X := by
  have := quotientDiscrete (X := X)
  have := of_discrete (X := SeparationQuotient X)
  exact of_inducing SeparationQuotient.isInducing_mk

/-- Pull the discrete metric back from the Kolmogorov quotient. -/
theorem pseudoMetrizable [PartitionTopologySpace X] : PseudoMetrizableSpace X := by
  have := regular (X := X)
  have := alexandrov (X := X)
  have := quotientDiscrete (X := X)
  exact SeparationQuotient.isInducing_mk.pseudoMetrizableSpace

/-- The product of two partition topologies is a partition topology. -/
theorem prod [PartitionTopologySpace X] [PartitionTopologySpace Y] :
    PartitionTopologySpace (X × Y) := by
  have := regular (X := X)
  have := regular (X := Y)
  have := alexandrov (X := X)
  have := alexandrov (X := Y)
  exact of_alexandrov_r0

/-- A disjoint sum of two partition spaces has a partition topology. -/
theorem sum [PartitionTopologySpace X] [PartitionTopologySpace Y] :
    PartitionTopologySpace (X ⊕ Y) :=
  ⟨fun _ hs ↦ isClosed_sum_iff.mpr
    ⟨closed _ (isOpen_sum_iff.mp hs).1, closed _ (isOpen_sum_iff.mp hs).2⟩⟩

end PartitionTopologySpace

/-- Having a partition topology is invariant under homeomorphism. -/
theorem Homeomorph.partitionTopology_iff (e : X ≃ₜ Y) :
    PartitionTopologySpace X ↔ PartitionTopologySpace Y :=
  ⟨fun _ ↦ PartitionTopologySpace.of_inducing e.symm.isInducing,
    fun _ ↦ PartitionTopologySpace.of_inducing e.isInducing⟩


/-- In a regular locally pseudometrizable space every closed countable set is Gδ. -/
theorem isGδ_of_countable_closed_locallyPseudoMetrizable [RegularSpace X]
    [h : LocallyPseudoMetrizableSpace X] {A : Set X} (ha : IsClosed A) (hc : A.Countable) :
    IsGδ A := by
  classical
  have hn (x : A) : ∃ F ∈ 𝓝 x.val, IsClosed F ∧ IsGδ (A ∪ Fᶜ) := by
    obtain ⟨s, hs, hm⟩ := h.out x
    obtain ⟨F, hf, hfc, hfs⟩ := exists_mem_nhds_isClosed_subset hs
    have : PseudoMetrizableSpace F := (IsEmbedding.inclusion hfs).isInducing.pseudoMetrizableSpace
    obtain ⟨U, ho, he⟩ := (ha.preimage (continuous_subtypeVal (p := (· ∈ F)))).isGδ.eq_iInter_nat
    choose V hv hV using fun i ↦ isOpen_induced_iff.mp (ho i)
    refine ⟨F, hf, hfc, isGδ_iff_eq_iInter_nat.mpr
      ⟨fun i ↦ V i ∪ Fᶜ, fun i ↦ (hv i).union hfc.isOpen_compl, ?_⟩⟩
    ext y
    by_cases hy : y ∈ F
    · have he' := Set.ext_iff.mp he (⟨y, hy⟩ : F)
      simpa [mem_iInter, ← hV, hy] using he'
    · simp [hy]
  choose F hf hfc hg using hn
  have : Countable A := hc.to_subtype
  have he : A = (⋃ x, interior (F x)) ∩ ⋂ x, (A ∪ (F x)ᶜ) := by
    ext y
    constructor
    · intro hy
      exact ⟨mem_iUnion.mpr ⟨⟨y, hy⟩, mem_interior_iff_mem_nhds.mpr (hf ⟨y, hy⟩)⟩,
        mem_iInter.mpr fun _ ↦ Or.inl hy⟩
    · rintro ⟨hy, hy'⟩
      obtain ⟨x, hx⟩ := mem_iUnion.mp hy
      exact (mem_iInter.mp hy' x).resolve_right fun h' ↦ h' (interior_subset hx)
  exact he.symm ▸ (isOpen_iUnion fun _ ↦ isOpen_interior).isGδ.inter (IsGδ.iInter hg)

/-- The closed rational subspace obstructs local pseudometrizability. -/
theorem MichaelLine.not_locallyPseudoMetrizable : ¬LocallyPseudoMetrizableSpace MichaelLine := by
  intro _
  apply not_isGδ_rationals
  apply isGδ_of_countable_closed_locallyPseudoMetrizable isClosed_rationals
  exact ((Set.countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective).mono
    fun x hx ↦ by simpa [Irrational] using hx

/-- A preregular T₀ space is Hausdorff. -/
theorem t2_of_r1_t0 [R1Space X] [T0Space X] : T2Space X :=
  R1Space.t2Space_iff_t0Space.mpr inferInstance

/-- Pseudometrizability passes to and from nonempty products. -/
theorem pseudoMetrizable_prod_iff [Nonempty X] [Nonempty Y] :
    PseudoMetrizableSpace (X × Y) ↔ PseudoMetrizableSpace X ∧ PseudoMetrizableSpace Y := by
  constructor
  · intro h
    exact ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.pseudoMetrizableSpace,
      (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.pseudoMetrizableSpace⟩
  · rintro ⟨_, _⟩
    infer_instance

/-- Preregularity passes to and from nonempty products. -/
theorem r1_prod_iff [Nonempty X] [Nonempty Y] :
    R1Space (X × Y) ↔ R1Space X ∧ R1Space Y := by
  constructor
  · intro h
    exact ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.r1Space,
      (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.r1Space⟩
  · rintro ⟨_, _⟩
    infer_instance


namespace IndiscreteExtension
open RealExtension

/-- Adjoining a dense, codense open set to the real line leaves each point of the
complement without a regular neighbourhood. -/
theorem not_locallyPseudoMetrizable {D : Set ℝ} (hd : Dense D) (hc : Dense Dᶜ) :
    ¬LocallyPseudoMetrizableSpace (IndiscreteExtension D) := by
  intro h
  let e := (toReal : IndiscreteExtension D ≃ ℝ)
  obtain ⟨r, hr⟩ := hc.nonempty
  let x := e.symm r
  have hx : e x ∉ D := by simpa [x] using hr
  obtain ⟨s, hs, hm⟩ := h.out x
  have he : 𝓝 x = comap e (𝓝 (e x)) := by
    have hn : 𝓝 x = @nhds _ (induced e inferInstance) x ⊓
        @nhds _ (generateFrom {e ⁻¹' D}) x :=
      nhds_inf (t₁ := induced e inferInstance) (t₂ := generateFrom {e ⁻¹' D})
    rw [hn, nhds_induced, nhds_generateFrom]
    refine inf_eq_left.mpr (le_iInf₂ fun t ht ↦ ?_)
    obtain rfl := mem_singleton_iff.mp ht.2
    exact (hx ht.1).elim
  rw [he, mem_comap] at hs
  obtain ⟨V, hv, hvs⟩ := hs
  obtain ⟨t, ht, htv⟩ := hd.inter_nhds_nonempty (interior_mem_nhds.mpr hv)
  let y := e.symm t
  have hy : e y ∈ interior V := by simpa [y] using htv
  have hyd : e y ∈ D := by simpa [y] using ht
  have hys : s ∈ 𝓝 y := mem_of_superset
    (continuous_toReal.continuousAt.preimage_mem_nhds
      (mem_interior_iff_mem_nhds.mp hy)) hvs
  let z : s := ⟨y, mem_of_mem_nhds hys⟩
  have ho : IsOpen (Subtype.val ⁻¹' (e ⁻¹' D) : Set s) :=
    isOpen_preimage.preimage continuous_subtypeVal
  obtain ⟨C, hC, hCc, hCD⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds (x := z) hyd)
  obtain ⟨F, hF, hFC⟩ := isClosed_induced_iff.mp hCc
  have hFn : F ∈ 𝓝 y := by
    rw [← nhdsWithin_eq_nhds.mpr hys]
    exact mem_of_superset (mem_nhds_subtype_iff_nhdsWithin.mp hC)
      (by rintro _ ⟨a, ha, rfl⟩; exact show a ∈ Subtype.val ⁻¹' F from hFC.symm ▸ ha)
  have hreg : y ∈ interior (closure (interior F)) :=
    interior_mono subset_closure (mem_interior_iff_mem_nhds.mpr (interior_mem_nhds.mpr hFn))
  rw [(denseTrace hd).closure_eq isOpen_interior, (denseTrace hd).interior_preimage
    isClosed_closure] at hreg
  obtain ⟨b, hb, hbV, hbF⟩ := hc.inter_nhds_nonempty (inter_mem
    (mem_interior_iff_mem_nhds.mp hy) (mem_interior_iff_mem_nhds.mp hreg))
  have hbs : e.symm b ∈ s := hvs (show e (e.symm b) ∈ V by simpa using hbV)
  have hb' : e.symm b ∈ closure (interior F) := by
    rw [(denseTrace hd).closure_eq isOpen_interior]
    simpa [e] using hbF
  have hbC : (⟨e.symm b, hbs⟩ : s) ∈ C := by
    rw [← hFC]
    exact closure_minimal interior_subset hF hb'
  exact hb (by simpa using (show e (e.symm b) ∈ D from hCD hbC))

end IndiscreteExtension

/-- The indiscrete rational extension is not locally pseudometrizable. -/
theorem IndiscreteRationalExtension.not_locallyPseudoMetrizable :
    ¬LocallyPseudoMetrizableSpace IndiscreteRationalExtension :=
  IndiscreteExtension.not_locallyPseudoMetrizable RealExtension.dense_range_ratCast
    RealExtension.dense_compl_range_ratCast

/-- The indiscrete irrational extension is not locally pseudometrizable. -/
theorem IndiscreteIrrationalExtension.not_locallyPseudoMetrizable :
    ¬LocallyPseudoMetrizableSpace IndiscreteIrrationalExtension :=
  IndiscreteExtension.not_locallyPseudoMetrizable dense_irrational
    RealExtension.dense_compl_setOf_irrational


/-- Local pseudometrizability suffices for symmetry of specialization. -/
theorem LocallyPseudoMetrizableSpace.r0 [h : LocallyPseudoMetrizableSpace X] : R0Space X := by
  refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
  obtain ⟨s, hs, hm⟩ := h.out y
  let a : s := ⟨x, interior_subset (hxy.mem_open isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hs))⟩
  let b : s := ⟨y, mem_of_mem_nhds hs⟩
  have hab : a ⤳ b := IsInducing.subtypeVal.specializes_iff.mp hxy
  exact IsInducing.subtypeVal.specializes_iff.mpr hab.symm

end TopologyByExample
