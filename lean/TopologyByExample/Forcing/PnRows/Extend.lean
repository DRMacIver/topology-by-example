/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.Nodes
public import TopologyByExample.Forcing.GenericLSpace.GroundModel
public import TopologyByExample.Forcing.PnRows.FamilyPoset
public import TopologyByExample.Forcing.PnRows.CatchStep
import TopologyByExample.Forcing.GenericLSpace.NodeSystems
import TopologyByExample.Forcing.PnRows.OnePoset

/-!
# Keeping the nodes while thinning a family of blocks

At each step we keep all the original catching relations on pairs of integers.
Only the column beginning at zero is needed for reading. This lets us use the
original tasks and exhaustions even if the intermediate extension adds reals.
The tightness of the systems of nodes is proved afresh using the block order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs Approximation SubOstaszewski GenericLSpace
open TopologyByExample.Forcing.CompactLSpaces

variable {M N : CTM.{u}} {S R I g : ZFSet.{u}} {m : ℕ}

private theorem keep_nodes {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hS : IsGroundNodes V S) (hc : CatchesTasks V S) (hs : V ⊆ W)
    (h1 : aleph1In W = aleph1In V)
    (ht : ∀ b ∈ aleph1In W, IsTight W (finSeqs ZFSet.omega)
      (objects W S b) (lefts W S b) (rights W S b))
    (hr : ∀ r ∈ caughtRows V, Catches (aleph1In V) r (starts V ∅) W) :
    IsGroundNodes W S := by
  obtain ⟨p, hp, hpT, he⟩ := hc
  have h0 : ∅ ∈ aleph1In W := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have ht0 := ht ∅ h0
  rw [objects_congr h1, lefts_congr h1, rights_congr h1] at ht0
  refine ⟨hs hS.mem, isLSpaceNodes_of_catches hS hs h1 ht0 hp hpT ?_,
    fun d hd ↦ hS.twin d (h1 ▸ hd), ht⟩
  intro e heV
  obtain ⟨F, hF, hFe, h⟩ := he e heV
  refine ⟨F, hF, hFe, hr _ (ZFSet.mem_sep.mpr ⟨?_, h ∅ ZFSet.omega_zero⟩)⟩
  refine (mem_powersetIn (prod_mem aleph1In_mem (prod_mem omega_mem omega_mem))).mpr
    ⟨fitRows_mem hS.mem hF finSets_mem hp (trans aleph1In_mem heV), fun z hz ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- A generic extension by the block poset still belongs to the node class, provided that
the poset has countable traces. -/
theorem NodeClass.extend_blocks (hS : IsGroundNodes M.carrier S) (hc : CatchesTasks M.carrier S)
    (hN : NodeClass M S N) (h : IsBlocks N.carrier I g m)
    (hD : IsCopyData N.carrier S (blockSet N.carrier I g) (blockOrder N.carrier R I g))
    {hR : R ∈ N.carrier} {hI : I ∈ N.carrier} {hg : g ∈ N.carrier}
    (htr : HasCountableTraces N.carrier (familyPoset N.carrier hR hI hg))
    {G : Set ZFSet.{u}} (hG : IsGeneric (familyPoset N.carrier hR hI hg) G) :
    ∃ L, NodeClass M S L ∧ L.carrier = (N.extend _ hG).carrier := by
  obtain ⟨P, H, hH, rfl, h1, -, hr⟩ := hN
  let N := M.extend P hH
  let Q := familyPoset N.carrier hR hI hg
  let W := (N.extend Q hG).carrier
  have hccc : HasCCC N.carrier Q := hasCCC_familyPoset h hD
  have h2 : aleph1In W = aleph1In N.carrier := ccc_aleph1In_eq N Q hccc hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hH.one_mem
  have hNW : N.carrier ⊆ W := subset_genericExtension Q hG.one_mem
  have hc' : ∀ r ∈ caughtRows M.carrier, Catches (aleph1In M.carrier) r
      (starts M.carrier ∅) W := by
    intro r hrM
    have ht := hr r hrM
    rw [← h1] at ht ⊢
    exact catches_extend_of_traces hccc htr hG (prod_mem omega_mem omega_mem)
      (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
      (hMN (trans caughtRows_mem hrM)) (hMN (starts_mem ZFSet.omega_zero))
      (fun _ he ↦ subset_of_mem_starts he) ht
  have hW : IsGroundNodes W S := by
    refine keep_nodes hS hc (hMN.trans hNW) (h2.trans h1) ?_ hc'
    intro b hb
    rw [objects_congr h2, lefts_congr h2, rights_congr h2]
    rw [h2] at hb
    refine isTight_extend (hD.approx hb) hG h2 fun D hF p hp ↦ ?_
    obtain ⟨β, hβ, hq⟩ := exists_settles h hD hb hF
    exact ⟨p, Q.le_refl p hp, β, hβ, hq p⟩
  obtain ⟨T, F, hF, he⟩ := exists_extend_eq hH Q hG
  refine ⟨_, ⟨T, F, hF, rfl, ?_⟩, he⟩
  exact ⟨by simpa only [he] using h2.trans h1, by simpa only [he] using hW,
    by simpa only [he] using hc'⟩

assert_standard_axioms NodeClass.extend_blocks

end TopologyByExample.Forcing.PnRows
