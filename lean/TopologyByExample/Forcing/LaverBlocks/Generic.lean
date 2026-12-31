/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Prune

/-!
# Capturing the slalom along the generic branch

For a slalom bounded by the Laver real with a ground-model width, a
single member of the capturing family contains every entry strictly
above the previous value of the real, at all sufficiently large levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel AgreementSlalom

variable (M : CTM.{u}) {G : Set ZFSet.{u}} {T Z w A D F : ZFSet.{u}}

private theorem along_branch (hG : IsGeneric (laverPoset M.carrier) G) (hT : T ∈ G)
    (hp : Pruned M.carrier Z w F T)
    (hread : AgreementNode.Reads M G (powersetIn M.carrier ZFSet.omega) Z A) :
    ∃ B ∈ F, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      ∀ i ∈ apply A (insert n n), apply (val G (laverRealName M.carrier)) n ∈ i → i ∈ B := by
  obtain ⟨s, _, ⟨-, hs⟩, B, hb, R, -, hr⟩ := hp
  have ht := mem_laverP.mp (hG.subset hT)
  have hreal := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  refine ⟨B, hb, dom s, finSeqs_dom_mem_omega (ht.2.1 hs.1), fun n hn hsn ↦ ?_⟩
  obtain ⟨u, hu, hsu, hdom, l, hl, hval, hul, W, hw, hW⟩ :=
    AgreementNode.generic_successor M hG hT hs (ZFSet.omega_succ hn)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ (hsn h))
  have huf := ht.2.1 hu
  have hnu : n ∈ dom u := hdom.symm ▸ ZFSet.mem_insert n n
  let t := restrict u n
  let k := apply u n
  have htk : snoc t k = u := (restrict_succ_eq_snoc huf hnu).symm.trans
    ((congrArg (restrict u) hdom.symm).trans (finSeqs_restrict_self huf))
  have ht' : t ∈ T := ht.2.2.1 u hu _ hnu
  have hst : s ⊆ t := by
    intro x hx
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (ht.2.1 hs.1)).1 x hx
    exact pair_mem_restrict.mpr ⟨hsu hx, hsn (mem_dom.mpr ⟨_, hx⟩)⟩
  have hk : k ∈ ZFSet.omega := finSeqs_apply_mem_omega huf hnu
  have hroot := (hr t ht' hst k hk (htk.symm ▸ hu)).2
  rw [htk] at hroot
  obtain ⟨a, ha, ⟨-, V, hv, hcone, -, hz⟩, hpetal⟩ := (hr u hu hsu l hl hul).1
  have hWV : W ⊆ V := fun _ hx ↦ (ZFSet.mem_sep.mp (hW hx)).elim (hcone _)
  have hWG := mem_laverP.mp (hG.subset hw)
  have hVG := hG.upward hw hv (laverPoset_le_iff.mpr ⟨hWG, mem_laverP.mp hv, hWV⟩)
  rw [hdom] at hz
  have hA := hread _ (ZFSet.omega_succ hn) l hl hval V hVG a ha hz
  obtain ⟨hc, hsc⟩ := isLaverTree_laverSubtree ht hs hul
    (fun _ hx ↦ subset_snoc u l (hsu hx))
  have hcg := hG.upward hw (mem_laverP.mpr hc) (laverPoset_le_iff.mpr ⟨hWG, hc, hW⟩)
  have hnk : ZFSet.pair n k ∈ val G (laverRealName M.carrier) :=
    (mem_val_laverRealName hG).mpr ⟨n, hn, k, hk, rfl, _, hcg, _, hsc.1, hsc,
      subset_snoc u l (pair_apply_mem (finSeqs_isFunction huf) hnu)⟩
  rw [hA, apply_eq_of_mem (isFunction_of_isFunc hreal) hnk]
  intro i hi hki
  by_cases hir : i ∈ apply R u
  · exact hroot _ hir hki
  exact hpetal i hi hir

/-- A slalom bounded by the generic real has all its entries in the successive
intervals eventually covered by one member of a ground-model capturing family. -/
theorem generic_capture (hG : IsGeneric (laverPoset M.carrier) G)
    (hd : D ∈ M.carrier) (hb : Blocks D) (hf : F ∈ M.carrier) (hc : Captures M.carrier D F)
    (hA : A ∈ (M.extend _ hG).carrier) (ha : IsFunction A) (hdom : dom A = ZFSet.omega)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega,
      let k := apply (val G (laverRealName M.carrier)) n
      apply A n ⊆ insert k k ∧ HasInjectionIn (M.extend _ hG).carrier (apply A n) (apply w n)) :
    ∃ B ∈ F, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      ∀ i ∈ apply A (insert n n), apply (val G (laverRealName M.carrier)) n ∈ i → i ∈ B := by
  obtain ⟨τ, hτ, hname, hval⟩ := hA
  obtain ⟨T, hTG, ht⟩ := eventually_below hG
    (definable_refinable hτ (mem_omegaFunsIn.mp hw).1)
    (refinable_of_generic M hG hτ hname hval ha hdom hw hsl)
  obtain ⟨U, hu, hp⟩ := generic_pruned hG hTG hτ hw ht hd hb hf hc
  exact along_branch M hG hu hp (reads M hG hτ hname hval ha)

end TopologyByExample.Forcing.LaverBlocks
