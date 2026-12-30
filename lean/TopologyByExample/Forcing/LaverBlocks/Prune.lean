/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Capture
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Thinning a tree to the captured edges

All the edges above the stem of a stronger tree have the same capturing
set. On an edge and its successor, this set contains every element of the
second list above the first successor index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel AgreementSlalom Hechler

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {D T S s Z w R B F τ : ZFSet.{u}}

/-- A tree all of whose immediate successors above the stem satisfy the
joint requirement. -/
def Pruned (M : Set ZFSet.{u}) [TransitiveModel M] (Z w F T : ZFSet.{u}) : Prop :=
  ∃ s ∈ T, ((laverPoset M).Le T (laverPoset M).one ∧ IsLaverStem T s) ∧
    ∃ B ∈ F, ∃ R ∈ M, ∀ t ∈ T, s ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k ∈ T →
      Covers M Z w T R B t k

theorem def_pruned (hZ : Z ∈ M) (hw : w ∈ M) (hF : F ∈ M) :
    Definable1 M (Pruned M Z w F) := by
  have ht : IsLaverTree M (laverPoset M).one := mem_laverP.mp (laverPoset M).one_mem_P
  have hp : laverP M ∈ M := laverP_mem
  have hb : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  unfold Pruned Covers Label ListAt snoc HasInjectionIn IsInjection
  zfdef [definable2_laver_le_stem ht]

private theorem snoc_eq {t r k j : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega)
    (hr : r ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (he : snoc t k = snoc r j) : t = r ∧ k = j := by
  obtain ⟨hd, hkj⟩ := dom_eq_and_eq_of_snoc_eq he
  refine ⟨?_, hkj⟩
  rw [← restrict_snoc_dom ht hk, he, hd, restrict_snoc_dom hr hj]

theorem prune_edges (hS : IsLaverTree M S) (hs : IsLaverStem S s)
    (hZ : Z ∈ M) (hw : w ∈ M) (hF : F ∈ M) (hB : B ∈ F) (hR : R ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → Often (fun k ↦ Covers M Z w S R B t k)) :
    ∃ T, (laverPoset M).Le T S ∧ Pruned M Z w F T := by
  let P (v : ZFSet.{u}) := ∀ t ∈ S, s ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k = v →
    Covers M Z w S R B t k
  have hsM := trans hS.1 hs.1
  have hSM := hS.1
  have hBM := trans hF hB
  have hdef : Definable1 M P := by
    have hp : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
    unfold P Covers snoc
    zfdef
    exact (def_label hZ hw hSM).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)
  have hps : P s := by
    intro t _ hst k _ he
    have hk : ZFSet.pair (dom t) k ∈ s := he ▸ mem_snoc.mpr (.inl rfl)
    exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, hst hk⟩)).elim
  obtain ⟨T, ht, hsT, hT⟩ := laver_prune hS hs hdef hps fun t ht hst _ m hm ↦ by
    obtain ⟨k, hk, hmk, hc⟩ := h t ht hst m hm
    obtain ⟨_, _, hl, -⟩ := hc.1
    refine ⟨k, hk, hmk, hl.1, fun r hr _ j hj he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := snoc_eq (hS.2.1 hr) (hS.2.1 ht) hj hk he
    exact hc
  have hsub := (laverPoset_le_iff.mp ht).2.2
  refine ⟨T, ht, s, hsT.1, ⟨ForcingPoset.le_one' ht.mem_left, hsT⟩, B, hB, R, hR,
    fun t htt hst k hk hkt ↦ ?_⟩
  obtain ⟨⟨a, ha, ⟨-, V, hv, hsub', hl⟩, hp⟩, hr⟩ :=
    hT _ hkt (fun _ hx ↦ subset_snoc t k (hst hx)) t (hsub htt) hst k hk rfl
  exact ⟨⟨a, ha, ⟨hkt, V, hv, fun x hx ↦ hsub' x (hsub hx), hl⟩, hp⟩, hr⟩

/-- Meeting the dense set of pruned trees. -/
theorem generic_pruned {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (ht : T ∈ G) (hτ : τ ∈ M) (hw : w ∈ omegaFunsIn M)
    (h : ∀ U, (laverPoset M).Le U T → Refinable M τ w U)
    (hd : D ∈ M) (hb : Blocks D) (hf : F ∈ M) (hc : Captures M D F) :
    ∃ V ∈ G, Pruned M (decisions M τ) w F V := by
  have hz := decisions_mem hτ
  obtain ⟨V, hv, hp, -⟩ := hG.meets_definable_denseBelow ht
    (def_pruned hz (mem_omegaFunsIn.mp hw).1 hf) fun U hu hut ↦ by
      have hU := mem_laverP.mp hu
      obtain ⟨s, hs⟩ := hU.2.2.2
      obtain ⟨S, hsu, hss, hl⟩ := read_lists hτ hw (fun _ hu ↦ h _ (hu.trans hut)) hU hs
      have hS := (laverPoset_le_iff.mp hsu).1
      obtain ⟨R, hR, hr, hroot⟩ := roots hb hS hss hw hz hl
      obtain ⟨B, hB, he⟩ := capture_edges hb hd hS hw hz hR hr hroot hc
      obtain ⟨V, hV, hp⟩ := prune_edges hS hss hz (mem_omegaFunsIn.mp hw).1 hf hB hR he
      exact ⟨V, hV.mem_left, hV.trans hsu, hp⟩
  exact ⟨V, hv, hp⟩

end TopologyByExample.Forcing.LaverBlocks
