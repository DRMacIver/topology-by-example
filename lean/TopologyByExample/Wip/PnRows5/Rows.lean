/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.GenericLSpace.GroundModel
public import TopologyByExample.Wip.PnRows4.Row
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Wip.PnRows5.KindBook
import TopologyByExample.Wip.PnRows5.Martin
import TopologyByExample.Wip.PnRows5.Values
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Three rows without Souslin trees and with a compact L-space

Let `Thins` be the statement that the extensions which keep a splitting system of nodes of the
ground model allow the thinning of families of finite sets. From this statement we get models of
`2 ^ ω = 2 ^ ω₁ = ω₂` without Souslin trees in which the principle of finite covers holds. In the
first one the tower number is greater than `ℵ₁`. In the second one the tower number is `ℵ₁`, the
splitting number is greater and there is an uncountable `Q`-set. In the third one the splitting
number is `ℵ₁`, the bounding number is greater and there is an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs GenericLSpace UniverseProfile
open TopologyByExample.Forcing.CompactLSpaces

/-- The extensions which keep a splitting system of nodes of the ground model allow the thinning of
families of finite sets. -/
@[expose] def Thins : Prop :=
  ∀ (M : CTM.{u}) (S : ZFSet.{u}), IsGroundNodes M.carrier S → IsSplittingNodes M.carrier S →
    CatchesTasks M.carrier S → IsThinning M (NodeClass M S)

/-- A model of the generalised continuum hypothesis with a system of nodes. -/
private theorem exists_start (h : Thins.{u}) : ∃ (M : CTM.{u}) (S : ZFSet.{u}), GCHIn M.carrier ∧
    IsGroundNodes M.carrier S ∧ IsThinning M (NodeClass M S) := by
  obtain ⟨M₀, -, hGCH₀, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨M, -, -, hGCH, S, hS, hs, hc⟩ := exists_ground M₀ hGCH₀
  exact ⟨M, S, hGCH, hS, h M S hS hs hc⟩

private theorem singleton_ne_empty (a : ZFSet.{u}) : ({a} : ZFSet.{u}) ≠ ∅ := fun h ↦
  ZFSet.notMem_empty a (h.subset (ZFSet.mem_singleton.mpr rfl))

/-- **The row with `𝔱 > ℵ₁`.** -/
theorem exists_ctm_coveredNodes_largeTowerNumber (h : Thins.{u}) :
    ∃ N : CTM.{u}, (largeTowerNumber true).Holds N.carrier ∧ CoveredNodesIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, S, hGCH, hS, hN⟩ := exists_start h
  obtain ⟨B, hB⟩ := exists_row_of_isThinning hS hGCH hN
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨hMA, hc, -, hT, hC⟩ := hB G hG
  have hCH := continuumEqAleph2In_implies_not_chIn hc
  refine ⟨M.extend _ hG, holds_largeTowerNumber (fun h ↦ ?_)
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH)
    hC.not_martinAxiomAleph1In true (by simp [hT]), hC, hMA, hc⟩
  exact not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA))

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

/-- **The row with `𝔱 = ℵ₁ < 𝔰, 𝔟, cov(ℳ), non(ℳ)` and an uncountable `Q`-set.** -/
theorem exists_ctm_coveredNodes_tower_qset (h : Thins.{u}) :
    ∃ N : CTM.{u}, (withQSet false true true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, S, hGCH, hS, hN⟩ := exists_start h
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨T, hT₀, hTt⟩ := chIn_implies_towerNumberEqAleph1In hCH
  obtain ⟨A, hA, hTA, hnar⟩ := Tower.exists_narrow hT₀ hTt
  obtain ⟨x, i, B₀, hB₀⟩ := Avoid.exists_codes (N := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have h1 : zfNat.{u} 1 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 1)
  let m : ZFSet.{u} := {ZFSet.pair (zfNat 1) ∅}
  have hm : m ∈ M.carrier :=
    singleton_mem (pair_mem (trans aleph1In_mem h1) (empty_mem M.carrier))
  obtain ⟨B, hP, hg, hst, hl⟩ := exists_kind_book hS hGCH hN hA hB₀.B_mem hm
  have hK : IsKindBook B A B₀ m := ⟨hg, hst, hl⟩
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨hc, hp, hb, hC⟩ := hK.large hGCH (singleton_ne_empty _) hG
  have hs := hK.not_splittingNumberEqAleph1In hCH hA hTA.increasing hnar hB₀.B_mem hm
    (fun z hz ↦ by
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨h1, h0⟩)
    (fun T hS ↦ by
      obtain ⟨a, -, b, -, he, hab⟩ := hS.lt _ (ZFSet.mem_singleton.mpr rfl)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.notMem_empty _ hab) hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1G : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hnG := hK.narrow hCH hA hTA.increasing hnar hB₀.B_mem B.index_top hG
  have ht := hnG.towerNumberEqAleph1In hsub h1G hT₀ hTt hTA
  exact ⟨M.extend _ hG, holds_withQSet (s := false) (by simp [hs]) ht hc hp hb hC
    (hK.existsQSetIn hB₀ (fun ξ h ↦
      empty_ne_zfNat_one (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1) hG)
    (hK.not_existsBinarySouslinTreeIn hG), B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG,
    hc⟩

/-- **The row with `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)` and an uncountable `Q`-set.** -/
theorem exists_ctm_coveredNodes_splitting_qset (h : Thins.{u}) :
    ∃ N : CTM.{u}, (withQSet true true true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, S, hGCH, hS, hN⟩ := exists_start h
  obtain ⟨x, i, B₀, hB₀⟩ := Avoid.exists_codes (N := M.carrier)
  have hpair (a b : ZFSet.{u}) : ∅ ≠ ZFSet.pair a b := fun h ↦
    ZFSet.notMem_empty {a} (h ▸ by simp [ZFSet.pair])
  obtain ⟨B, hP, hg, hst, hl⟩ := exists_kind_book hS hGCH hN (empty_mem M.carrier) hB₀.B_mem
    (singleton_mem (empty_mem M.carrier))
  have hK : IsKindBook B ∅ B₀ {∅} := ⟨hg, hst, hl⟩
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨hc, hp, hb, hC⟩ := hK.large hGCH (singleton_ne_empty _) hG
  have hs := hK.splittingNumberEqAleph1In (gchIn_implies_chIn hGCH) hB₀.B_mem (fun h ↦ by
    obtain ⟨a, -, b, -, he⟩ := ZFSet.mem_prod.mp (h (ZFSet.mem_singleton.mpr rfl))
    exact hpair a b he) hG
  exact ⟨M.extend _ hG, holds_withQSet (s := true) (by simp [hs])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) hc hp hb hC
    (hK.existsQSetIn hB₀ (fun ξ h ↦ hpair _ _ (ZFSet.mem_singleton.mp h).symm) hG)
    (hK.not_existsBinarySouslinTreeIn hG), B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG,
    hc⟩

assert_standard_axioms exists_ctm_coveredNodes_largeTowerNumber
assert_standard_axioms exists_ctm_coveredNodes_tower_qset
assert_standard_axioms exists_ctm_coveredNodes_splitting_qset

end TopologyByExample.Forcing.PnRows
