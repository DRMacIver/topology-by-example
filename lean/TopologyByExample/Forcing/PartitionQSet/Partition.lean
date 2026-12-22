/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Ground
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.PartitionTight.Cover
import TopologyByExample.Forcing.PartitionTight.Iterate
import TopologyByExample.Forcing.ProperIteration.Stages

/-!
# A partition which survives an iteration

Under the continuum hypothesis there is a partition of the Cantor space into `ℵ₁` closed sets which
is still a partition of the Cantor space after each countable support iteration of length `ω₂` of
proper forcings which have the one-step preservation property for lines.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight PPointLimit
open BoundedQSet (Setting)

/-- The family given by `C`, the tower given by `B`, `A` and `e`, and the parameter `X` belong to
the model `V`, there is a good line for each suitable submodel with the element `X`, and each such
submodel contains the tower. -/
structure Lines (V : Set ZFSet.{u}) [TransitiveModel V] (C B A e X : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  memC : C ∈ V
  /-- The parameter belongs to the model. -/
  memX : X ∈ V
  /-- The sets of the family are pairwise disjoint or equal. -/
  disjoint : IsDisjoint C (Index V)
  /-- The sets `B`, `A` and `e` form a tower with a code. -/
  setting : Setting V B A e ∅
  /-- There is a good line for each suitable submodel. -/
  line : ∀ θ N, Model V θ N → X ∈ N → ArithModel V θ N ∧ C ∈ N ∧ Index V ∈ N ∧ B ∈ N ∧
    ∃ ℓ, IsLine V C (Index V) B N ℓ ∧ Fast C (Index V) ℓ (reals N) ∧ ℓ.Covers C (Index V)
  /-- Each suitable submodel, also of another model, contains the tower. -/
  params : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N →
    A ∈ N ∧ e ∈ N ∧ rndBinSeqs.{u} ∈ N

/-- Under the continuum hypothesis there are a tower and a family with good lines. -/
theorem exists_lines {V : Set ZFSet.{u}} [TransitiveModel V] (hCH : CHIn V) :
    ∃ C B A e X, Lines V C B A e X := by
  obtain ⟨C, hC, B, A, e, hd, hs, X, hX, h⟩ := exists_ground hCH
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N x y : ZFSet.{u}} (hm : Model W θ N)
      (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  refine ⟨C, B, A, e, ZFSet.pair X (ZFSet.pair A (ZFSet.pair e rndBinSeqs)), hC,
    pair_mem hX (pair_mem hs.memA (pair_mem hs.meme rndBinSeqs_mem)), hd, hs, fun θ N hm hN ↦ ?_,
    fun W _ θ N hm hN ↦ ?_⟩
  · obtain ⟨A', hC, hΩ, hB, -, -, ℓ, hℓ, hk⟩ := h θ N hm (hp V hm hN).1
    exact ⟨A', hC, hΩ, hB, ℓ, ⟨hℓ.idx, hℓ.steep, hℓ.arith, hℓ.mono, fun j ↦ (hℓ.bound j).2, hk⟩,
      hℓ.fast, hℓ.covers⟩
  · obtain ⟨hA, h1⟩ := hp W hm.model (hp W hm.model hN).2
    exact ⟨hA, hp W hm.model h1⟩

/-- A further element of the model can be made available in all submodels with the parameter. -/
theorem Lines.withParam {V : Set ZFSet.{u}} [TransitiveModel V] {C B A e X J : ZFSet.{u}}
    (h : Lines V C B A e X) (hJ : J ∈ V) : ∃ Y, Lines V C B A e Y ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ θ N, ArithModel W θ N → Y ∈ N → J ∈ N := by
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N : ZFSet.{u}} (hm : Model W θ N)
      (h : ZFSet.pair J X ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  exact ⟨ZFSet.pair J X, ⟨h.memC, pair_mem hJ h.memX, h.disjoint, h.setting,
    fun θ N hm hN ↦ h.line θ N hm (hp V hm hN).2,
    fun W _ θ N hm hN ↦ h.params W θ N hm (hp W hm.model hN).2⟩,
    fun W _ θ N hm hN ↦ (hp W hm.model hN).1⟩

/-- **Preservation of a partition.** After a countable support iteration of length `ω₂` of proper
forcings with the one-step preservation property for lines, the Cantor space is a union of `ℵ₁`
pairwise disjoint nonempty closed sets. -/
theorem Lines.closedPartitionIn {M : CTM.{u}} {C B A e X : ZFSet.{u}}
    (h : Lines M.carrier C B A e X) {S : CSIterSpec M (aleph2In M.carrier)}
    (hproper : CSIterAllProper M S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C (Index M.carrier)
          B X) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ClosedPartitionIn (M.extend _ hG).carrier := by
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert _ _) hG
  have hΩ : Index M.carrier ∈ M.carrier := prod_mem aleph1In_mem omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  refine closedPartitionIn_of_covered (hsub h.memC) (hsub hΩ) h.disjoint ?_ fun y hy ↦
    covered_iterate hproper isLimitOrdinal_aleph2In.2.2 ⟨_, ZFSet.pair_mem_prod.mpr
      ⟨omega_subset_alephNatIn 1 h0, h0⟩⟩ h.memC hΩ h.memX h.line hrow (ZFSet.mem_insert _ _) hG hy
  obtain ⟨f, hf, hf'⟩ := hasInjectionIn_index (W := M.carrier)
  exact ⟨f, hsub hf, h1.symm ▸ hf'⟩

end TopologyByExample.Forcing.PartitionQSet
