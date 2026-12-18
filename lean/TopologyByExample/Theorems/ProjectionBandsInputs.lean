/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBandsGroup
public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionTagGroups
public import TopologyByExample.Theorems.ProjectionTagTopology
import all TopologyByExample.Theorems.ProjectionFanNormal
import all TopologyByExample.Theorems.ProjectionFanCovers
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic.FinCases

/-!
# Attaching a sphere at the centre of a star with bands

Regularity at one additional point suffices to preserve paracompactness
and complete normality. After attaching a sphere at that point one can
cover the whole sphere by finitely many assigned neighbourhoods and
choose a closed discrete kernel on the metrizable remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Bands

open CWComplexes CWManifolds WedgeAt Space

private theorem kernel {X Z : Type} [TopologicalSpace X] [T1Space X]
    [TopologicalSpace Z] [MetrizableSpace Z] {K : Set X} (hk : IsCompact K)
    {f : Z → X} (hf : IsEmbedding f) (h : ∀ x, x ∈ K ∨ x ∈ range f) :
    VanDouwenDSpace X := by
  classical
  intro N hn
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover N (fun z ↦ (hn z).2)
    (fun z _ ↦ mem_iUnion.mpr ⟨z, (hn z).1⟩)
  let C := (⋃ x ∈ t, N x)ᶜ
  have hc : IsClosed C := (isOpen_biUnion fun x _ ↦ (hn x).2).isClosed_compl
  have hr : C ⊆ range f := fun x hx ↦ (h x).resolve_left (fun hy ↦ hx (ht hy))
  have : MetrizableSpace (range f) := hf.toHomeomorph.symm.isEmbedding.metrizableSpace
  have : MetrizableSpace C := (IsEmbedding.inclusion hr).metrizableSpace
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := C)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := C)
  have := SigmaLocallyFiniteKNetwork.network (X := C)
  have hd : VanDouwenDSpace C := vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  obtain ⟨D, hcl, hi, hcov⟩ := hd (fun z ↦ Subtype.val ⁻¹' N z.val)
    (fun z ↦ ⟨(hn z.val).1, (hn z.val).2.preimage continuous_subtypeVal⟩)
  have he := hc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hcl
  have ht' := t.finite_toSet
  refine ⟨_, ht'.isClosed.union he,
    ht'.isDiscrete.union (hi.image IsInducing.subtypeVal) ht'.isClosed he, ?_⟩
  refine eq_univ_of_forall fun z ↦ mem_iUnion₂.mpr ?_
  by_cases hz : z ∈ C
  · obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp
      (show (⟨z, hz⟩ : C) ∈ ⋃ x ∈ D, Subtype.val ⁻¹' N x.val by rw [hcov]; trivial)
    exact ⟨x.val, .inr (mem_image_of_mem _ hx), h⟩
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (not_not.mp hz)
  exact ⟨x, .inl hx, h⟩

variable {X : Type} [TopologicalSpace X] [MetrizableSpace X]
  {a : OmegaOne → Arm X} {s : Tag.S}

local notation "Y" => Space a
local notation "W" => WedgeAt Tag.S Y s hub

private theorem away_metric : MetrizableSpace (Away a) := by
  have : MetrizableSpace (WithDiscreteTopology OmegaOne × X) := inferInstance
  exact IsEmbedding.subtypeVal.metrizableSpace

private theorem attached_kernel [T1Space W] : VanDouwenDSpace W := by
  have : MetrizableSpace (Away a) := away_metric
  have hf : IsEmbedding ((inr : Y → W) ∘ away) :=
    (isClosedEmbedding_inr isClosed_singleton).isEmbedding.comp away_open.isEmbedding
  refine kernel (isCompact_range (WedgeAt.continuous_inl (x₀ := s) (y₀ := (hub : Y)))) hf ?_
  intro z
  rcases Tag.parts z with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · exact .inl (mem_range_self _)
  rcases cover b with rfl | ⟨x, rfl⟩
  · exact .inl ⟨s, by simp⟩
  exact .inr (mem_range_self _)

/-- Assemble the projection from the local, cardinal and convergence
properties of the star and its sphere attachment. -/
theorem inputs [CompactSpace X] [∀ i, ConnectedSpace {x // x ≠ (a i).o}]
    [RegularSpace Y] [T2Space Y] [Nontrivial Y] [CountablePiCharacter Y]
    [BaireSpace Y] [FiniteDimensionalSpace Y] [CountableDimensionalSpace Y]
    [LocallyPathConnectedSpace Y] [RadialSpace W] [ha : Alpha.Space .one W]
    [WeightAtMostContinuum W] [CozeroComplementedSpace W]
    (rigid : ∀ i j (e : X ≃ₜ X), e (a i).o = (a j).o → i = j ∧ e = Homeomorph.refl X)
    (hh : ∀ K : Set Y, IsCompact K → K ∉ 𝓝 hub)
    (H : Tag.Contraction (hub : Y)) (nk : ¬ CompactlyCoherentSpace W)
    (nw : ¬ WeaklyLindelofSpace W)
    (nd : ¬ ∃ D : Set W, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) (hs : #W ≤ 𝔠) :
    Inputs (Generators.changes [26, 29]) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have : ContractibleSpace Y :=
    (contractible_iff_id_nullhomotopic Y).mpr ⟨hub, ⟨H.toHomotopy.symm⟩⟩
  have emb : IsClosedEmbedding (fun z : W ↦ (retractLeft z, retractRight z)) := Tag.axes
  have : T2Space W := emb.isEmbedding.t2Space
  have : LocallyPathConnectedSpace W :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : MetrizableSpace (Away a) := away_metric
  let := metrizableSpaceMetric (Away a)
  have : CompletelyNormalSpace Y := Fan.extend away_open hub cover
  have : ParacompactSpace Y := Fan.para away_open hub cover
  have : ParacompactSpace W := emb.paracompactSpace
  have : CompactOpenHomeoGroup Y := group rigid hh
  let e := Tag.equiv (s := s) H
  have : SimplyConnectedSpace W := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  suffices h : Inputs (fun i ↦ i = 25 ∨ i = 28) by
    convert h using 1
    funext i
    fin_cases i <;> simp [Generators.changes]
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite H, fun i h ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte,
      iff_true, iff_false] at h ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · have := para_of_paracompact (X := W)
    exact meta_of_para
  · exact attached_kernel
  · exact (inferInstance : RadialSpace W)
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.one_two ha)
  · exact Tag.not_hSpace H
  · exact hs.trans_lt (cantor _)
  · exact nd
  · exact (inferInstance : WeightAtMostContinuum W)
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact Tag.pi
  · exact simplyConnected_trivialFirstHomology
  · exact (inferInstance : CozeroComplementedSpace W)
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact nw
  · exact (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  · exact nk
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact Tag.compactOpen

end TopologyByExample.IndependentProjection.Bands
