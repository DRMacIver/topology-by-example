/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.ApproximationSteps
public import TopologyByExample.Forcing.CompactLSpaces.Transfer
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Compact L-spaces in iterations

Let `S` be a set of nodes of the ground model as in `IsGroundNodes`. Consider a proper countable
support iteration which gives a bounding extension and whose iterands keep tight approximation
systems tight. Then the extension satisfies the internal form of the principle of compact L-spaces,
and so does each further extension without new sequences of length `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel ProperIteration Approximation NoNewReals PPointLimit
open TopologyByExample.Forcing.PartitionForcing.Different

variable {M N : CTM.{u}} {κ S b : ZFSet.{u}} {A : CSIterSpec M κ} {G : Set ZFSet.{u}}

/-- The systems of sequences of nodes stay tight in the iterations. -/
theorem IsGroundNodes.isTight_iteration (h : IsGroundNodes M.carrier S)
    (hprop : CSIterAllProper M A)
    (hA : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P A (ZFSet.mem_insert_of_mem κ hγ)) K),
      KeepsTight (M.extend _ hK) ((csIterStageQ M A hγ).eval hK))
    (hG : IsGeneric (P A (ZFSet.mem_insert κ κ)) G) (hb : b ∈ aleph1In M.carrier) :
    IsTight (M.extend _ hG).carrier (finSeqs ZFSet.omega) (objects M.carrier S b)
      (lefts M.carrier S b) (rights M.carrier S b) :=
  Approximation.isTight_iteration hprop
    (isApprox h.mem (trans aleph1In_mem hb) h.nodes.coherent) (h.tight b hb) hA _ _ G hG

/-- **Iterations.** The internal form of the principle holds in the extension by the iteration, if
this extension is bounding, and in its extensions without new sequences of length `ω₁`. -/
theorem IsGroundNodes.compactLSpaceIn_iteration (h : IsGroundNodes M.carrier S)
    (hprop : CSIterAllProper M A)
    (hA : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P A (ZFSet.mem_insert_of_mem κ hγ)) K),
      KeepsTight (M.extend _ hK) ((csIterStageQ M A hγ).eval hK))
    (hG : IsGeneric (P A (ZFSet.mem_insert κ κ)) G)
    (hb : Bounding M.carrier (M.extend _ hG).carrier) :
    CompactLSpaceIn (M.extend _ hG).carrier ∧ ∀ N : CTM.{u},
      NoNewAleph1Sequences (M.extend _ hG).carrier N.carrier → CompactLSpaceIn N.carrier := by
  have h1 := aleph1_stage hprop _ hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have ht := h.isTight_iteration hprop hA hG h0
  have hO : HasInjectionIn (M.extend _ hG).carrier (objects M.carrier S ∅)
      (aleph1In (M.extend _ hG).carrier) := by
    rw [h1]
    obtain ⟨i, hi, hin⟩ := objects_small h.mem (empty_mem M.carrier)
    exact ⟨i, hsub hi, hin⟩
  refine ⟨h.compactLSpaceIn hsub h1 hb ht, fun N hN ↦ ?_⟩
  refine h.compactLSpaceIn (hsub.trans hN.subset) (hN.aleph1In_eq.trans h1)
    (fun X hX f hf hfX ↦ hb X hX f (hN.func_mem omega_mem
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) (hsub hX) hf hfX) hfX)
    (hN.isTight ((isApprox h.mem (empty_mem _) h.nodes.coherent).mono hsub h1) hO ht)

/-- **Iterations with a last step.** The internal form of the principle holds after the last step if
there are no Souslin trees before it. -/
theorem IsGroundNodes.compactLSpaceIn_lastStep (h : IsGroundNodes M.carrier S)
    (hprop : CSIterAllProper M A)
    (hA : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P A (ZFSet.mem_insert_of_mem κ hγ)) K),
      KeepsTight (M.extend _ hK) ((csIterStageQ M A hγ).eval hK))
    (hG : IsGeneric (P A (ZFSet.mem_insert κ κ)) G)
    (hb : Bounding M.carrier (M.extend _ hG).carrier) (hN : LastStep (M.extend _ hG) N)
    (hS : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) : CompactLSpaceIn N.carrier := by
  obtain ⟨h₁, h₂⟩ := h.compactLSpaceIn_iteration hprop hA hG hb
  cases hN with
  | refl => exact h₁
  | souslinTree hS' hT hG => exact (hS ⟨_, hS', hT⟩).elim
  | collapse hG => exact h₂ _ (collapseAleph2_noNewAleph1Sequences _ _ hG)

assert_standard_axioms IsGroundNodes.compactLSpaceIn_lastStep
assert_standard_axioms supplies_promise_keepsTight
assert_standard_axioms supplies_miller_keepsTight
assert_standard_axioms supplies_wide_keepsTight

end TopologyByExample.Forcing.CompactLSpaces
