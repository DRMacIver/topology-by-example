/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.CommonPoints
public import TopologyByExample.Forcing.CompactLSpaces.Iteration
public import TopologyByExample.Forcing.CompactLSpaces.SouslinThin
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CompactLSpaces.ApproximationLimit
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Copy data at a tree stage

Splitting of the ground nodes and the triple systems persist when `ω₁` is unchanged. If an
extension keeps the systems tight, they supply the copy data for the side nodes of a binary
Souslin tree in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel ProperIteration Approximation PPointLimit

/-- Ground splitting nodes give copy data for a thin tree in an extension with the same `ω₁`
whenever the extension keeps the associated approximation systems tight. -/
theorem IsSplittingNodes.copyData_of_extension {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] {S T R : ZFSet.{u}} (hs : IsSplittingNodes V S)
    (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) (htree : IsThinTree W T R)
    (ht : ∀ b ∈ aleph1In V,
      IsTight W (finSeqs ZFSet.omega) (objects V S b) (lefts V S b) (rights V S b)) :
    IsCopyData W S T R where
  nodes := hs.mono hVW h1
  tree := htree
  tight b hb := by
    rw [objects_congr h1, lefts_congr h1, rights_congr h1]
    exact ht b (h1 ▸ hb)

/-- After a proper countable support iteration preserving tightness, any binary Souslin tree
in the extension gives copy data for the system forcing on its side nodes. -/
theorem IsGroundNodes.copyData_sideNodes_iteration {M : CTM.{u}} {κ S T : ZFSet.{u}}
    {A : CSIterSpec M κ} (h : IsGroundNodes M.carrier S) (hs : IsSplittingNodes M.carrier S)
    (hprop : CSIterAllProper M A)
    (hA : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P A (ZFSet.mem_insert_of_mem κ hγ)) K),
      KeepsTight (M.extend _ hK) ((csIterStageQ M A hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (P A (ZFSet.mem_insert κ κ)) G)
    (hTM : T ∈ (M.extend _ hG).carrier) (hT : IsBinarySouslinTreeIn (M.extend _ hG).carrier T) :
    IsCopyData (M.extend _ hG).carrier S (sideNodes T) (inclusionOn (sideNodes T)) :=
  hs.copyData_of_extension (subset_genericExtension _ hG.one_mem)
    (NoNewReals.aleph1_stage hprop _ hG)
    (isRoomy_sideNodes hTM hT).toIsThinTree (fun _ hb ↦ h.isTight_iteration hprop hA hG hb)

/-- Simultaneous tightness at all bases is preserved by a proper countable support iteration
whose successor steps preserve these systems whenever all of them are tight. -/
theorem IsGroundNodes.isTight_iteration_of_step {M : CTM.{u}} {κ S : ZFSet.{u}}
    {A : CSIterSpec M κ} (h : IsGroundNodes M.carrier S) (hprop : CSIterAllProper M A)
    (hstep : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P A (ZFSet.mem_insert_of_mem κ hγ)) K),
      (∀ b ∈ aleph1In M.carrier, IsTight (M.extend _ hK).carrier (finSeqs ZFSet.omega)
        (objects M.carrier S b) (lefts M.carrier S b) (rights M.carrier S b)) →
      ∀ H (hH : IsGeneric ((csIterStageQ M A hγ).eval hK) H), ∀ b ∈ aleph1In M.carrier,
        IsTight ((M.extend _ hK).extend _ hH).carrier (finSeqs ZFSet.omega)
          (objects M.carrier S b) (lefts M.carrier S b) (rights M.carrier S b)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P A hβ) G), ∀ b ∈ aleph1In M.carrier,
      IsTight (M.extend _ hG).carrier (finSeqs ZFSet.omega)
        (objects M.carrier S b) (lefts M.carrier S b) (rights M.carrier S b) :=
  ProperPreservation.extension_induction (C := fun N ↦ ∀ b ∈ aleph1In M.carrier,
    IsTight N.carrier (finSeqs ZFSet.omega)
      (objects M.carrier S b) (lefts M.carrier S b) (rights M.carrier S b)) h.tight hstep
    (fun _ _ hne hl ih _ hG b hb ↦
      isTight_limit hprop (isApprox h.mem (trans aleph1In_mem hb) h.nodes.coherent)
        hne hl (fun α hα hα' K hK ↦ ih α hα hα' K hK b hb) hG)

assert_standard_axioms IsSplittingNodes.copyData_of_extension
assert_standard_axioms IsGroundNodes.copyData_sideNodes_iteration
assert_standard_axioms IsGroundNodes.isTight_iteration_of_step

end TopologyByExample.Forcing.CompactLSpaces
