/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Precision
public import TopologyByExample.Forcing.LaverMasks.Localize

/-!
# The table along the generic branch

At every sufficiently late node on the branch one of the finitely many
limit sets in the table agrees with the true set to the requested
precision. The precision may depend on the entire node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open AgreementSlalom ProperPreservation

variable {C d x A : ZFSet.{u}}

/-- Agreement on the branch for every ground-model assignment of precisions. -/
def Along (M : Set ZFSet.{u}) (d x A : ZFSet.{u}) : Prop :=
  ∀ f ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega f →
    ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      let t := restrict d n
      t ∈ finSeqs ZFSet.omega ∧ dom t = n ∧ apply f t ⊆ apply d n ∧
        ∃ u ∈ apply A t, ∀ j ∈ apply f t, j ∈ x ↔ j ∈ u

private theorem restrict_eq {t n : ZFSet.{u}} (hf : IsFunction d) (ht : IsFunction t)
    (he : dom t = n) (hs : t ⊆ d) : t = restrict d n := by
  refine ZFSet.ext fun p ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨i, j, rfl⟩ := ht.1 p h
    exact pair_mem_restrict.mpr ⟨hs h, he ▸ mem_dom.mpr ⟨_, h⟩⟩
  obtain ⟨hm, i, hi, j, rfl⟩ := mem_restrict.mp h
  obtain ⟨k, hk⟩ := mem_dom.mp (show i ∈ dom t from he.symm ▸ hi)
  exact (hf.2 _ _ _ (hs hk) hm) ▸ hk

variable (M : CTM.{u}) {G : Set ZFSet.{u}} {T s t k n : ZFSet.{u}}

private theorem branch (hG : IsGeneric (laverPoset M.carrier) G)
    (hT : T ∈ G) (hs : IsLaverStem T s) (ht : t ∈ T) (hst : s ⊆ t)
    (hd : dom t = n) (hkt : snoc t k ∈ T)
    {W : ZFSet.{u}} (hw : W ∈ G) (hle : W ⊆ subtreeAt T (snoc t k)) :
    t = restrict (val G (laverRealName M.carrier)) n := by
  have htree := mem_laverP.mp (hG.subset hT)
  have htf := htree.2.1 ht
  obtain ⟨hs', hu⟩ := isLaverTree_laverSubtree htree hs hkt
    fun _ hx ↦ subset_snoc t k (hst hx)
  have hg := hG.upward hw (mem_laverP.mpr hs')
    (laverPoset_le_iff.mpr ⟨mem_laverP.mp (hG.subset hw), hs', hle⟩)
  have hf := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  refine restrict_eq (isFunction_of_isFunc hf) (finSeqs_isFunction htf) hd fun p hp ↦ ?_
  obtain ⟨i, j, rfl⟩ := (finSeqs_isFunction htf).1 p hp
  have hi : i ∈ dom t := mem_dom.mpr ⟨_, hp⟩
  have hj := finSeqs_apply_mem_omega htf hi
  rw [apply_eq_of_mem (finSeqs_isFunction htf) hp] at hj
  exact (mem_val_laverRealName hG).mpr ⟨i, isOrdinal_omega.isTransitive _
    (finSeqs_dom_mem_omega htf) hi, j, hj, rfl, _, hg, _, hu.1, hu, subset_snoc t k hp⟩

private theorem read_branch (hG : IsGeneric (laverPoset M.carrier) G)
    (hc : C ∈ M.carrier) (hi : IsInjection (finSubsetsIn M.carrier ZFSet.omega) ZFSet.omega C)
    {Z w S : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hw : w ∈ M.carrier)
    (hS : S ∈ G) (ha : Approximates M.carrier C Z w S)
    (hr : AgreementNode.Reads M G (powersetIn M.carrier ZFSet.omega) Z A)
    (hrec : ∀ n ∈ ZFSet.omega, ∃ i ∈ apply A n,
      Records C x (apply (val G (laverRealName M.carrier)) n) i) :
    ∃ B ∈ Tables M.carrier, Along M.carrier (val G (laverRealName M.carrier)) x B := by
  obtain ⟨s, -, ⟨-, hs⟩, B, hB, ht⟩ := ha
  refine ⟨B, hB, fun f hf hff ↦ ?_⟩
  obtain ⟨T, hT, hsub, u, hu, he⟩ :=
    precision hG hS hs hc hi hZ hw (mem_tables.mp hB).1 ht hf hff
  have htree := mem_laverP.mp (hG.subset hT)
  refine ⟨dom u, finSeqs_dom_mem_omega (htree.2.1 hu.1), fun n hn hun ↦ ?_⟩
  obtain ⟨t, htt, hut, hd, k, hk, hv, hkt, W, hW, hle⟩ :=
    AgreementNode.generic_successor M hG hT hu hn hun
  have hbr := branch M hG hT hu htt hut hd hkt hW hle
  obtain ⟨hm, a, ha, ⟨-, V, hV, hcone, -, hdec⟩, hnear⟩ := he t htt hut k hk hkt
  have hv' : W ⊆ V := by
    intro v h
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_sep.mp (hle h)
    exact hcone v (hsub h₁) h₂
  have hvg := hG.upward hW hV
    (laverPoset_le_iff.mpr ⟨mem_laverP.mp (hG.subset hW), mem_laverP.mp hV, hv'⟩)
  rw [hd] at hdec
  obtain ⟨i, hi', hc'⟩ := hrec n hn
  rw [hr _ hn k hk hv _ hvg _ ha hdec] at hi'
  rw [hv] at hc'
  obtain ⟨v, hv', hu'⟩ := hnear _ hi'
  have hm' := hc'.2 _ (apply_mem_codomain hff (htree.2.1 htt)) hm
  dsimp only
  rw [← hbr, hv]
  exact ⟨htree.2.1 htt, hd, hm.1, v, hv', fun j hj ↦ (hm' j hj).symm.trans (hu' j hj)⟩

/-- The table for a real in a localization extension of a Laver step. -/
theorem table {L W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel W]
    (hLM : L ⊆ M.carrier) (hG : IsGeneric (laverPoset M.carrier) G)
    (hle : (M.extend _ hG).carrier ⊆ W) (hloc : Localizes L (M.extend _ hG).carrier W)
    (hc : C ∈ M.carrier) (hi : IsInjection (finSubsetsIn M.carrier ZFSet.omega) ZFSet.omega C)
    (hx : x ∈ W) :
    ∃ B ∈ Tables M.carrier, Along M.carrier (val G (laverRealName M.carrier)) x B := by
  have hM := subset_genericExtension _ hG.one_mem
  obtain ⟨w, hw, A, hA, ha, hdom, he⟩ := localize hle hloc (hle (hM hc)) hi
    (laverReal_mem_omegaFunsIn M hG) hx
  have hw' := mem_omegaFunsIn.mpr ⟨hLM (mem_omegaFunsIn.mp hw).1, (mem_omegaFunsIn.mp hw).2⟩
  obtain ⟨τ, hτ, hname, hval⟩ := hA
  obtain ⟨T, hTG, ht⟩ := eventually_below hG
    (definable_refinable hτ (mem_omegaFunsIn.mp hw').1)
    (refinable_of_generic M hG hτ hname hval ha hdom hw'
      (fun n hn ↦ ⟨(he n hn).1, (he n hn).2.1⟩))
  obtain ⟨S, hS, hp⟩ := generic_table hG hTG hc hτ hw' ht
  exact read_branch M hG hc hi (decisions_mem hτ) (mem_omegaFunsIn.mp hw').1
    hS hp (reads M hG hτ hname hval ha) fun n hn ↦ (he n hn).2.2

end LaverMasks

end TopologyByExample.Forcing
