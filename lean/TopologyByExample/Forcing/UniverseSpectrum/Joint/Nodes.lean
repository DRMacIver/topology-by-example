/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.KindBook
public import TopologyByExample.Forcing.PnRows.Martin
public import TopologyByExample.Forcing.PnRows.Row
public import TopologyByExample.Forcing.PnRows.Thin
public import TopologyByExample.Forcing.PnRows.Values
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Ground
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Trees
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Three applications of the node forcing

Keep the first stage in the recipe even though it preserves GCH.
One preparation can feed each of the three iterations. They give models
of covered nodes with `𝔱 > ℵ₁`, with `𝔱 = ℵ₁ < 𝔰` and with `𝔰 = ℵ₁ < 𝔟`.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open TransitiveModel Runs GenericLSpace UniverseProfile PnRows
open TopologyByExample.Forcing.CompactLSpaces

/-- The same preparation is used in all three iterations. -/
def HasNodes (M : CTM.{u}) : Prop :=
  GCHIn M.carrier ∧ ∃ S, IsGroundNodes M.carrier S ∧ IsThinning M (NodeClass M S)

theorem prepare_nodes : CTM.Builds.{u} Ground HasNodes := by
  apply CTM.Builds.single
  intro M hM
  refine ⟨treePoset M.carrier, fun G hG => ⟨treePoset_splits.strict hG,
    ccc_small_preserves_gchIn M _ treePoset_hasCCC treePoset_small hM.1 hG, _,
    isGroundNodes hG, isThinning_nodeClass (isGroundNodes hG) (isSplittingNodes hG)
      (catchesTasks hG)⟩⟩

/-- The large tower number and the finite cover principle in the same extension. -/
theorem nodes_large : CTM.Builds Ground fun N : CTM.{u} =>
    (largeTowerNumber true).Holds N.carrier ∧ CoveredNodesIn N.carrier ∧
    MartinAxiomSigmaCentredIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  apply prepare_nodes.step
  rintro M ⟨hg, S, hS, hN⟩
  obtain ⟨B, hB⟩ := exists_row_of_isThinning hS hg hN
  refine CTM.Next.of_change M (B.poset B.index_top)
    (fun h => continuumEqAleph2In_implies_not_chIn h.2.2.2 (gchIn_implies_chIn hg)) ?_
  intro G hG
  obtain ⟨hMA, hc, -, hT, hC⟩ := hB G hG
  have hCH := continuumEqAleph2In_implies_not_chIn hc
  refine ⟨holds_largeTowerNumber (fun h => ?_)
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH)
    hC.not_martinAxiomAleph1In true (by simp [hT]), hC, hMA, hc⟩
  exact not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA))

private theorem singleton_ne_empty (a : ZFSet.{u}) : ({a} : ZFSet.{u}) ≠ ∅ := fun h ↦
  ZFSet.notMem_empty a (h.subset (ZFSet.mem_singleton.mpr rfl))

/-- The profile of a model with an uncountable `Q`-set, `𝔱 = ℵ₁` and large `𝔟` and `cov(ℳ)`. -/
private theorem holds_withQSet {N : Set ZFSet.{u}} [TransitiveModel N] {s : Bool}
    (hs : s ↔ SplittingNumberEqAleph1In N) (ht : TowerNumberEqAleph1In N)
    (h : ContinuumEqAleph2In N) (hp : PowerAleph1EqContinuumIn N)
    (hb : ¬ BoundingNumberEqAleph1In N) (hc : ¬ MeagreCoveringEqAleph1In N)
    (hQ : ExistsQSetIn N) (hT : ¬ ExistsBinarySouslinTreeIn N) :
    (withQSet s true true true true false false true).Holds N := by
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ (by simp [withQSet, hT]) (by simp [withQSet, hQ]) ht rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- Joint endpoint for either choice of the splitting number. -/
def NodesQSet (s : Bool) (N : CTM.{u}) : Prop :=
  (withQSet s true true true true false false true).Holds N.carrier ∧
    CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier

theorem nodes_qset_absent {M : CTM.{u}} {s : Bool} (h : GCHIn M.carrier) :
    ¬ NodesQSet s M := fun hc =>
  continuumEqAleph2In_implies_not_chIn hc.2.2 (gchIn_implies_chIn h)

/-- Preserve a narrow tower but destroy small splitting families. -/
theorem nodes_tower : CTM.Builds.{u} Ground (NodesQSet false) := by
  apply prepare_nodes.step
  rintro M ⟨hg, S, hS, hN⟩
  have hCH := gchIn_implies_chIn hg
  obtain ⟨T, hT₀, hTt⟩ := chIn_implies_towerNumberEqAleph1In hCH
  obtain ⟨A, hA, hTA, hnar⟩ := Tower.exists_narrow hT₀ hTt
  obtain ⟨x, i, B₀, hB₀⟩ := Avoid.exists_codes (N := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have h1 : zfNat.{u} 1 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 1)
  let m : ZFSet.{u} := {ZFSet.pair (zfNat 1) ∅}
  have hm : m ∈ M.carrier :=
    singleton_mem (pair_mem (trans aleph1In_mem h1) (empty_mem M.carrier))
  obtain ⟨B, hP, hg', hst, hl⟩ := exists_kind_book hS hg hN hA hB₀.B_mem hm
  have hK : IsKindBook B A B₀ m := ⟨hg', hst, hl⟩
  refine CTM.Next.of_change M (B.poset B.index_top) (nodes_qset_absent hg) ?_
  intro G hG
  obtain ⟨hc, hp, hb, hC⟩ := hK.large hg (singleton_ne_empty _) hG
  have hs := hK.not_splittingNumberEqAleph1In hCH hA hTA.increasing hnar hB₀.B_mem hm
    (fun z hz => by
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨h1, h0⟩)
    (fun T hS => by
      obtain ⟨a, -, b, -, he, hab⟩ := hS.lt _ (ZFSet.mem_singleton.mpr rfl)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.notMem_empty _ hab) hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1G : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hnG := hK.narrow hCH hA hTA.increasing hnar hB₀.B_mem B.index_top hG
  have ht := hnG.towerNumberEqAleph1In hsub h1G hT₀ hTt hTA
  exact ⟨holds_withQSet (s := false) (by simp [hs]) ht hc hp hb hC
    (hK.existsQSetIn hB₀ (fun ξ h =>
      empty_ne_zfNat_one (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1) hG)
    (hK.not_existsBinarySouslinTreeIn hG), B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG,
    hc⟩

/-- Preserve a small splitting family. -/
theorem nodes_splitting : CTM.Builds.{u} Ground (NodesQSet true) := by
  apply prepare_nodes.step
  rintro M ⟨hg, S, hS, hN⟩
  obtain ⟨x, i, B₀, hB₀⟩ := Avoid.exists_codes (N := M.carrier)
  have hpair (a b : ZFSet.{u}) : ∅ ≠ ZFSet.pair a b := fun h =>
    ZFSet.notMem_empty {a} (h ▸ by simp [ZFSet.pair])
  obtain ⟨B, hP, hg', hst, hl⟩ := exists_kind_book hS hg hN (empty_mem M.carrier) hB₀.B_mem
    (singleton_mem (empty_mem M.carrier))
  have hK : IsKindBook B ∅ B₀ {∅} := ⟨hg', hst, hl⟩
  refine CTM.Next.of_change M (B.poset B.index_top) (nodes_qset_absent hg) ?_
  intro G hG
  obtain ⟨hc, hp, hb, hC⟩ := hK.large hg (singleton_ne_empty _) hG
  have hs := hK.splittingNumberEqAleph1In (gchIn_implies_chIn hg) hB₀.B_mem (fun h => by
    obtain ⟨a, -, b, -, he⟩ := ZFSet.mem_prod.mp (h (ZFSet.mem_singleton.mpr rfl))
    exact hpair a b he) hG
  exact ⟨holds_withQSet (s := true) (by simp [hs])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) hc hp hb hC
    (hK.existsQSetIn hB₀ (fun ξ h => hpair _ _ (ZFSet.mem_singleton.mp h).symm) hG)
    (hK.not_existsBinarySouslinTreeIn hG), B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG,
    hc⟩

end Signed

namespace PnRows

open UniverseProfile
open TopologyByExample.Forcing.CompactLSpaces

/-- **The row with `𝔱 > ℵ₁`.** -/
theorem exists_ctm_coveredNodes_largeTowerNumber :
    ∃ N : CTM.{u}, (largeTowerNumber true).Holds N.carrier ∧ CoveredNodesIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  (Signed.byRecipe Signed.nodes_large).exists_model

/-- **The row with `𝔱 = ℵ₁ < 𝔰, 𝔟, cov(ℳ), non(ℳ)` and an uncountable `Q`-set.** -/
theorem exists_ctm_coveredNodes_tower_qset :
    ∃ N : CTM.{u}, (withQSet false true true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  (Signed.byRecipe Signed.nodes_tower).exists_model

/-- **The row with `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)` and an uncountable `Q`-set.** -/
theorem exists_ctm_coveredNodes_splitting_qset :
    ∃ N : CTM.{u}, (withQSet true true true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  (Signed.byRecipe Signed.nodes_splitting).exists_model

end PnRows

end TopologyByExample.Forcing
