/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Free
public import TopologyByExample.Forcing.Orbit.Separation
public import TopologyByExample.Forcing.OrbitGap.Result
public import TopologyByExample.Forcing.OrbitShield.Swap
import TopologyByExample.Forcing.OrbitSplit.Result
import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.OrbitStacks.Result

/-!
# A labelled tower along the moving branch

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitShield OrbitTree OrbitPair

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {R D π X z j t c : ZFSet.{u}}

variable (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
  (trans omega_mem (zfNat_mem_omega 1))) G)

local notation "V" => CTM.carrier (CTM.extend M _ hG)
local notation "W" => aleph1In V
local notation "C" => cohenReal1 M hG

variable {p : Orbit.Plan (M.extend _ hG)} {q : Scheme p} {B : Book (M.extend _ hG)}
  {U : ForcingPoset (M.extend _ hG).carrier}
  {L : Set ZFSet.{u}}

/-- Restrict the node sets to the Cohen real and read the label on the
generic branch at each height. The reserved stages solve all separation
problems needed for the ground clubs. -/
theorem labelled (hh : CHIn M.carrier) (h : Start M.carrier R D π X z j)
    (hx : p.N = X) (hz : p.z = z)
    (hQ : ∀ Q : ForcingPoset V, Q.P = W → Q.one = ∅ → Shield M.carrier C Q → Q.le ∈ q.X)
    (s : q.Runs B) (hu : q.Support U) (hl : IsGeneric (B.poset B.index_top) L) :
    OrbitUT.LabelledIn ((M.extend _ hG).extend _ hl).carrier := by
  have hv : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hm : V ⊆ ((M.extend _ hG).extend _ hl).carrier := B.subset_ext _ hl
  have hc := cohenPoset_hasCCC (trans (omega_mem (M := M.carrier)) (zfNat_mem_omega 1))
  have hw : W = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hG
  have hn := B.aleph1_stage _ hl
  have he := OrbitSplit.separates hv hm hw hh (cohenReal1_mem M hG)
    (fun Q hq ho hS ↦ s.supplies hu hl (hQ Q hq ho hS))
  obtain ⟨_, hb, hs⟩ := OrbitStacks.exists_stacks h hh
  have a := s.core hu
  obtain ⟨x, hx', hi, hval, -, hq⟩ := a.movingQSet hl
  refine OrbitGap.labelledIn hG hm (hn.trans hw) ?_ h hs hb
    (Orbit.Plan.branch_mem hl p) ?_ hx' ?_ hq ?_ he
  · intro Y hy hcy
    obtain ⟨E, he, hce, hey⟩ :=
      ccc_club_contains_ground_club (M.extend _ hG) _ (B.hasCCC B.index_top) hl hy hcy
    obtain ⟨F, hf, hcf, hfe⟩ := ccc_club_contains_ground_club M _ hc hG he hce
    exact ⟨F, hf, hcf, fun _ ht ↦ hey (hfe ht)⟩
  · rw [← hw, ← hx]
    exact fun _ hξ ↦ a.first.node_mem p.layout hl (omega_subset_alephNatIn 2 ZFSet.omega_zero) hξ
  · rwa [hn]
  rwa [← hw, ← hz]

end TopologyByExample.Forcing.OrbitReserve
