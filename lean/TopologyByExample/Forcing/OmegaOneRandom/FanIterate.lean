/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.OmegaOneRandom.FanRandom
import TopologyByExample.Forcing.PartitionTight.Force
import TopologyByExample.Forcing.PartitionTight.Limit
import TopologyByExample.Forcing.PartitionTight.Successor
import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.OmegaOneRandom.FanName
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import all TopologyByExample.Forcing.PartitionTight.Iterate
import all TopologyByExample.Forcing.SouslinFree.Countable.Family

/-!
# Iterations add no fans

A countable support iteration of proper posets which preserve lines adds no fan for the family of
closed sets, if the ground model has a covering line for each suitable submodel. So the family is a
partition of the Cantor space of the extension, and remains one after adding any number of random
reals to this extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing
open LaverHitting.Successor (stage)
open ProperIteration (prod_mem_submodel)

variable {M : CTM.{u}} {κ α C Ω B X : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Iterations add no fans.** Suppose that the ground model has a covering line for each suitable
submodel. Then the extension by a countable support iteration of proper posets with the one-step
preservation property for lines has no fan. -/
theorem noFan_iterate (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hne : ∃ b, b ∈ Ω) (hC : C ∈ M.carrier) (hΩ : Ω ∈ M.carrier) (hX : X ∈ M.carrier)
    (hline : ∀ θ N, Model M.carrier θ N → X ∈ N → ArithModel M.carrier θ N ∧ C ∈ N ∧ Ω ∈ N ∧
      B ∈ N ∧ ∃ ℓ, IsLine M.carrier C Ω B N ℓ ∧ Fast C Ω ℓ (reals N) ∧ ℓ.Covers C Ω)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C Ω B X)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hα) G) :
    NoFan (M.extend _ hG).carrier C Ω := by
  intro T hT hf
  obtain ⟨σ, hσ, hσn, p, hpG, hbad⟩ := exists_forces_isFan hG hC hΩ hT hf
  have hpP := hG.subset hpG
  -- A submodel which contains the name.
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := M.carrier)
    [X, σ, p, (P S hα).P, (P S hα).le, powersetIn M.carrier (P S hα).P] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl
      exacts [hX, hσ, trans (P S hα).P_mem hpP, (P S hα).P_mem, (P S hα).le_mem,
        powersetIn_mem (P S hα).P_mem]
  simp only [List.forall_mem_cons] at hN
  obtain ⟨hXN, hσN, hpN, hPN, hLN, hpow, -⟩ := hN
  obtain ⟨A, hCN, hΩN, hBN, ℓ, hℓ, hF, hcov⟩ := hline θ N hm hXN
  have hpow := hm.elem.2.2.1 hpow
  have E : Ctx S hα C Ω θ N := ⟨A, hproper, hpow, hPN, hLN, hCN, hΩN, hne⟩
  obtain ⟨w, hw⟩ := exists_meets_univ A.arithClosed hF
  obtain ⟨y, hyp, hgen, hy⟩ := preservesLines_iterate hproper hlim hne hrow hα θ N ℓ A hpow hPN hLN
    hCN hΩN hBN hXN hℓ hF p hpN hpP _ (prod_mem_submodel hm hPN A.omega) w
    (posTable_full (P S hα).le_refl fun _ h ↦ h) fun l ↦ by
      obtain ⟨v, -, h2⟩ := hw l
      exact ⟨v, ⟨p, hpP, (P S hα).le_refl p hpP, ZFSet.pair_mem_prod.mpr ⟨hpP, nd_mem_omega v⟩⟩, h2⟩
  obtain ⟨K, hK, hyK⟩ := exists_generic M (P S hα) hgen.1
  have hf' := hbad K hK (hK.upward hyK hpP hyp)
  have A' := E.extend hK hgen hyK
  have hσK : val K σ ∈ genericSubmodel (P S hα) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨σ, hσN, hσn, rfl⟩
  have hne' := A'.nonempty
  have h2 : Ar (reals (genericSubmodel (P S hα) N K)) fun w : Node ↦ nd.{u} w ∈ val K σ :=
    A'.ar (R := fun x ↦ x ∈ val K σ) (by bdef hne') fun _ ↦ Iff.rfl
  have h3 : nums (val K σ) ∈ reals (genericSubmodel (P S hα) N K) := by
    have h := (ar_iff (S := {w : Node | nd.{u} w ∈ val K σ})).mp h2
    convert h using 1
    ext n
    obtain ⟨w, rfl⟩ := exists_encode n
    exact ⟨fun h ↦ ⟨w, h, rfl⟩, fun ⟨v, hv, he⟩ ↦ encode_injective he ▸ hv⟩
  obtain ⟨w', -, h4⟩ := (hy K hK hyK).1 _ (ar_iff.mp (ar_treeOf A'.arithClosed h3)) hf'.positive
  exact hf'.false_of_meets (M.countable.mono fun _ hb ↦ trans hΩ hb) hne hcov h4

end TopologyByExample.Forcing.PartitionTight

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight

variable {M : CTM.{u}} {C B A e X : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- A countable support iteration of length `ω₂` of proper forcings with the one-step preservation
property for lines adds no fan for the family given by the lines. -/
theorem Lines.noFan (h : Lines M.carrier C B A e X) (hproper : CSIterAllProper M S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C (Index M.carrier)
          B X) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    NoFan (M.extend _ hG).carrier C (Index M.carrier) := by
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  exact noFan_iterate hproper isLimitOrdinal_aleph2In.2.2 ⟨_, ZFSet.pair_mem_prod.mpr
    ⟨omega_subset_alephNatIn 1 h0, h0⟩⟩ h.memC (prod_mem aleph1In_mem omega_mem) h.memX h.line hrow
    (ZFSet.mem_insert _ _) hG

/-- **A partition survives an iteration and random reals.** Add any infinite number of random reals
after a countable support iteration of length `ω₂` of proper forcings with the one-step preservation
property for lines. Then the Cantor space is a union of `ℵ₁` pairwise disjoint nonempty closed
sets. -/
theorem Lines.closedPartitionIn_random (h : Lines M.carrier C B A e X)
    (hproper : CSIterAllProper M S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C (Index M.carrier)
          B X) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    {κ : ZFSet.{u}} (hκ : κ ∈ (M.extend _ hG).carrier) (hω : ZFSet.omega ⊆ κ) {H : Set ZFSet.{u}}
    (hH : IsGeneric (randomPoset (M.extend _ hG).carrier κ hκ hω) H) :
    ClosedPartitionIn ((M.extend _ hG).extend _ hH).carrier := by
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert _ _) hG
  refine randomPoset_closedPartitionIn_of_noFan hκ hω (hsub h.memC)
    (hsub (prod_mem aleph1In_mem omega_mem)) h.disjoint ?_ (h.noFan hproper hrow hG) hH
  obtain ⟨f, hf, hf'⟩ := hasInjectionIn_index (W := M.carrier)
  exact ⟨f, hsub hf, h1.symm ▸ hf'⟩

assert_standard_axioms Lines.closedPartitionIn_random

end TopologyByExample.Forcing.PartitionQSet
