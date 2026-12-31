/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitGap.Branch
public import TopologyByExample.Forcing.OrbitGap.Choice
public import TopologyByExample.Forcing.NSVTower.CohenTower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A labelled tower from the moving Q-set

In the final extension, take the rows on the chosen branch restricted to the first
Cohen real. Refine each club by a ground club with zero adjoined. The bit and interval
tests for this club come from separating orthogonal pairs of ground families on the
Cohen real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitGap

open TransitiveModel OrbitTree OrbitStacks OrbitUT

private theorem adjoin_zero {V : Set ZFSet.{u}} [TransitiveModel V] {E : ZFSet.{u}}
    (he : IsClubIn V E) : IsClubIn V (insert ∅ E) := by
  refine ⟨fun x hx ↦ ?_, fun α ha ↦ ?_, fun α ha hn h ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | h
    · exact zero_mem_aleph1
    exact he.1 h
  · obtain ⟨β, hb, hl⟩ := he.2.1 α ha
    exact ⟨β, ZFSet.mem_insert_of_mem _ hb, hl⟩
  refine ZFSet.mem_insert_of_mem _ (he.2.2 _ ha hn fun β hb ↦ ?_)
  obtain ⟨γ, hg, hl, hu⟩ := h β hb
  exact ⟨γ, (ZFSet.mem_insert_iff.mp hg).resolve_left
    (fun e ↦ ZFSet.notMem_empty _ (e ▸ hl)), hl, hu⟩

/-- The separation problems can all be fixed before the Cohen real or the branch
is added. Their solutions give the labelled tower in the final model. -/
theorem labelledIn {M : CTM.{u}} {G : Set ZFSet.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]
    {R D π X z j B b x : ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1) (trans omega_mem (zfNat_mem_omega 1))) G)
    (hM : (M.extend _ hG).carrier ⊆ N) (ho : aleph1In N = aleph1In M.carrier)
    (hclub : ∀ C ∈ N, IsClubIn N C → ∃ E ∈ M.carrier, IsClubIn M.carrier E ∧ E ⊆ C)
    (h : Start M.carrier R D π X z j) (hst : Stacks M.carrier X B) (hB : B ∈ M.carrier)
    (hb : b ∈ N) (ht : ∀ ξ ∈ aleph1In M.carrier, node b ξ ∈ X)
    (hx : x ∈ N) (hi : IsInjection (aleph1In N) (cantorRealsIn N) x) (hq : IsQSetIn N (ran x))
    (he : ∀ ξ ∈ aleph1In M.carrier, apply x ξ = apply z (node b ξ))
    (hs : Separates M.carrier N (cohenReal1 M hG)) : LabelledIn N := by
  have hsub : M.carrier ⊆ N := fun _ hv ↦ hM (subset_genericExtension _ hG.one_mem hv)
  obtain ⟨A, hA, hAt, r⟩ := exists_tower hsub ho h.nodes hst hB hb ht
    (hM (cohenReal1_mem M hG)) fun _ hp ↦ isInfiniteSubOmega_inter_cohenReal1 M hG hp
  refine ⟨A, hA, hAt, x, hx, hi, hq, fun C hC hc ↦ ?_⟩
  obtain ⟨E, hE, hEc, hEs⟩ := hclub C hC hc
  have hm := insert_mem (empty_mem _) hE
  have hd := adjoin_zero hEc
  have hd' : IsClubIn N (insert ∅ E) := by rwa [IsClubIn, ho]
  refine ⟨_, hsub hm, hd', ZFSet.mem_insert _ _, fun _ h ↦ ?_,
    r.tests hs hsub ho h.labels hA hx he hm hd.1⟩
  exact ZFSet.mem_insert_iff.mpr ((ZFSet.mem_insert_iff.mp h).imp_right (fun h ↦ hEs h))

assert_standard_axioms labelledIn

end TopologyByExample.Forcing.OrbitGap
