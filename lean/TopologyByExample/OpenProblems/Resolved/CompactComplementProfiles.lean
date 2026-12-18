/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.PuncturedFedorchuk
import TopologyByExample.Spaces.TinyBundle011
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import TopologyByExample.Theorems.CompactSplitting
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.LeafBundle009
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Theorems.UniformConeSequentialLimits
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Well-filteredness obstructions from compact complements and cones

On a noncompact locally compact Hausdorff space, the compact-complement
topology is locally compact and coherent but fails KC. Well-filteredness
would force it to be Hausdorff. This observation applies both to the open
ordinal interval below ω₁ and to punctured compacta without convergent
injective sequences. Embedding the examples at height one of a uniform
cone allows us to add arcs while retaining the obstruction.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactComplementProfiles

open FrontierMined CompactHausdorff OrdinalCombinatorics CompactComplementCopy
  CoherentTotallyDisconnected UniformConeSequentialLimits

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A noncompact base obstructs well-filteredness in its compact-complement copy. -/
public theorem obstruction [T2Space X] [LocallyCompactSpace X]
    [UniqueSequentialLimitsSpace (CompactComplementCopy X)] (hn : ¬ CompactSpace X) :
    ¬ WellFilteredSpace (CompactComplementCopy X) := by
  intro hw
  have : T1Space (CompactComplementCopy X) := t1Space_of_uniqueSequentialLimitsSpace
  have : T2Space (CompactComplementCopy X) :=
    t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact
  exact CompactComplementCopy.not_kcSpace hn kcSpace_of_t2Space

private theorem unique_omegaOne : UniqueSequentialLimitsSpace (CompactComplementCopy OmegaOne) where
  eq_of_tendsto {u a b} ha hb := by
    have lift (x : CompactComplementCopy OmegaOne) (h : Tendsto u atTop (𝓝 x)) :
        Tendsto (of.symm ∘ u) atTop (𝓝 (of.symm x)) := by
      let A := insert (of.symm x) (range (of.symm ∘ u))
      have hk := OmegaOne.omegaBounded A ((countable_range _).insert _)
      have hx : x ∈ of '' closure A :=
        ⟨_, subset_closure (mem_insert _ _), of.apply_symm_apply x⟩
      have ht : Tendsto u atTop (𝓝[of '' closure A] x) :=
        tendsto_nhdsWithin_iff.mpr ⟨h, Eventually.of_forall fun n ↦
          ⟨_, subset_closure (mem_insert_of_mem _ (mem_range_self n)), of.apply_symm_apply _⟩⟩
      exact (continuousOn_symm hk x hx).tendsto.comp ht
    exact of.symm.injective (tendsto_nhds_unique (lift a ha) (lift b hb))

/-- TBE-OP-9382. The compact-complement topology on ω₁ is a witness when CH fails. -/
public theorem op9382 (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : Curated100Frontier9382 := by
  have := unique_omegaOne
  exact ⟨CompactComplementCopy OmegaOne, inferInstance,
    OrdinalCardinalities.less_of_not_ch OrdinalCardinalities.omegaOne h,
    unique_omegaOne, obstruction OmegaOne.not_compactSpace⟩

/-- TBE-OP-7821. Use the compact complement of the punctured Fedorchuk space. -/
public theorem op7821 (d : Diamond) : Curated100Frontier7821 := by
  have := PuncturedFedorchuk.coSequentiallyDiscreteSpace d
  have : UniqueSequentialLimitsSpace (PuncturedFedorchuk.CoSpace d) :=
    uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
  exact ⟨PuncturedFedorchuk.CoSpace d, inferInstance,
    CompactComplementCopy.hereditarilySeparableSpace,
    inferInstance, obstruction (PuncturedFedorchuk.not_compactSpace d)⟩

/-- TBE-OP-7985. Sequential discreteness precludes injective convergent sequences. -/
public theorem op7985 (d : Diamond) : Curated100Frontier7985 := by
  obtain ⟨X, t, hh, hd, hn⟩ := op7821 d
  exact ⟨X, t, hh, sequentiallyDiscrete_not_hasNontrivialConvergentSequence, hn⟩

/-- TBE-OP-9695. Sequential discreteness implies uniqueness of sequential limits. -/
public theorem op9695 (d : Diamond) : Curated100Frontier9695 := by
  obtain ⟨X, t, hh, hd, hn⟩ := op7821 d
  exact ⟨X, t, hh, uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace, hn⟩

private theorem puncture [T2Space X] [CompactSpace X] [SequentiallyDiscreteSpace X]
    (p : X) (hp : ¬ IsOpen {p}) (hc : Cardinal.mk X ≤ Cardinal.continuum) :
    Curated100Frontier7996 := by
  let S := ({p}ᶜ : Set X)
  have : LocallyCompactSpace S :=
    isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : CountablyCompactSpace S := countablyCompactSpace_puncture p
  have := SequentiallyDiscreteSpace.subtype S
  have hn : ¬ CompactSpace S := fun h ↦
    hp (isClosed_compl_iff.mp (isCompact_iff_compactSpace.mpr h).isClosed)
  have hd : SequentiallyDiscreteSpace (CompactComplementCopy S) :=
    CompactComplementCopy.sequentiallyDiscreteSpace_of_countablyCompact
  have : UniqueSequentialLimitsSpace (CompactComplementCopy S) :=
    uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
  have hu : Infinite S := by
    by_contra! h
    exact hn (by infer_instance)
  have : Infinite (CompactComplementCopy S) := hu
  exact ⟨CompactComplementCopy S, inferInstance,
    le_antisymm (show Cardinal.mk S ≤ Cardinal.continuum from
      (Cardinal.mk_le_of_injective Subtype.val_injective).trans hc)
      (CompactSplitting.lower sequentiallyDiscrete_not_hasNontrivialConvergentSequence),
    hd, obstruction hn⟩

/-- TBE-OP-7996. Puncture Fedorchuk's connected example of size at most continuum. -/
public theorem op7996 (h : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) : Curated100Frontier7996 := by
  let X := Fedorchuk77Conn.Space h.1 h.2
  have : SequentiallyDiscreteSpace X :=
    not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      (Fedorchuk77Conn.not_hasNontrivialConvergentSequence h.1 h.2)
  have : Nontrivial X := Fedorchuk77Conn.nontrivial h.1 h.2
  have : PreconnectedSpace X := Fedorchuk77Conn.preconnectedSpace h.1 h.2
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  apply puncture p _ (Fedorchuk77Conn.cardinalityAtMostContinuum h.1 h.2)
  intro hp
  obtain ⟨q, hq⟩ := exists_ne p
  exact hq ((isClopen_iff.mp ⟨isClosed_singleton, hp⟩).resolve_left
    ((singleton_nonempty p).ne_empty) ▸ (mem_univ q) : q ∈ ({p} : Set X))

/-- Every subspace of a well-filtered T1 space is well-filtered. -/
public theorem reflects_wellFiltered [T1Space Y] {f : X → Y} (hf : IsEmbedding f)
    (h : WellFilteredSpace Y) : WellFilteredSpace X := by
  refine ⟨fun C hc hd hk U hu hs ↦ ?_⟩
  obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  let D := (fun K ↦ f '' K) '' C
  have hdir : DirectedOn (· ⊇ ·) D := by
    rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
    obtain ⟨M, hM, h₁, h₂⟩ := hd K hK L hL
    exact ⟨_, ⟨M, hM, rfl⟩, image_mono h₁, image_mono h₂⟩
  have hint : ⋂₀ D ⊆ V := by
    intro y hy
    obtain ⟨K, hK⟩ := hc
    obtain ⟨x, _, rfl⟩ := mem_sInter.mp hy (f '' K) ⟨K, hK, rfl⟩
    apply hs
    apply mem_sInter.mpr
    intro L hL
    obtain ⟨z, hz, he⟩ := mem_sInter.mp hy (f '' L) ⟨L, hL, rfl⟩
    exact hf.injective he ▸ hz
  obtain ⟨_, ⟨K, hK, rfl⟩, ht⟩ := h.exists_subset_of_sInter_subset D
    (hc.image _) hdir (by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨(hk K hK).1.image hf.continuous, isSaturated_of_t1 _⟩) V hv hint
  exact ⟨K, hK, image_subset_iff.mp ht⟩

/-- Every subspace of a coherent T1 space is coherent. -/
public theorem reflects_coherent [T1Space Y] {f : X → Y} (hf : IsEmbedding f)
    (h : CoherentSpace Y) : CoherentSpace X := by
  refine ⟨fun K L hK _ hL _ ↦ hf.isInducing.isCompact_iff.mpr ?_⟩
  rw [image_inter hf.injective]
  exact h.isCompact_inter _ _ (hK.image hf.continuous) (isSaturated_of_t1 _)
    (hL.image hf.continuous) (isSaturated_of_t1 _)

/-- TBE-OP-11215. The cone contains a copy of the non-well-filtered base. -/
public theorem op11215 : Curated100Frontier11215 := by
  have := unique_omegaOne
  have : T1Space (CompactComplementCopy OmegaOne) := t1Space_of_uniqueSequentialLimitsSpace
  have : UniqueSequentialLimitsSpace (UniformCone (CompactComplementCopy OmegaOne)) :=
    uniqueSequentialLimitsSpace_uniformCone
  have : T1Space (UniformCone (CompactComplementCopy OmegaOne)) :=
    t1Space_of_uniqueSequentialLimitsSpace
  exact ⟨UniformCone (CompactComplementCopy OmegaOne), inferInstance,
    SatW1.uniformCone_embeddedArcs_connected_iff.mpr inferInstance, inferInstance,
    fun h ↦ obstruction OmegaOne.not_compactSpace
      (reflects_wellFiltered UniformCone.isEmbedding_base h)⟩

/-- TBE-OP-11230. The cone contains a copy of the noncoherent doubled endpoint. -/
public theorem op11230 : Curated100Frontier11230 := by
  have := OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
  have : UniqueSequentialLimitsSpace (UniformCone OmegaOnePlusOneDoubledEndpoint) :=
    uniqueSequentialLimitsSpace_uniformCone
  have : T1Space (UniformCone OmegaOnePlusOneDoubledEndpoint) :=
    t1Space_of_uniqueSequentialLimitsSpace
  exact ⟨UniformCone OmegaOnePlusOneDoubledEndpoint, inferInstance,
    SatW1.uniformCone_embeddedArcs_connected_iff.mpr OmegaOnePlusOneDoubledEndpoint.t1Space,
    inferInstance, fun h ↦ OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
      (reflects_coherent UniformCone.isEmbedding_base h)⟩

assert_standard_axioms op9382
assert_standard_axioms op7821
assert_standard_axioms op7985
assert_standard_axioms op9695
assert_standard_axioms op7996
assert_standard_axioms op11215
assert_standard_axioms op11230

end TopologyByExample.OpenProblems.Solutions.CompactComplementProfiles
