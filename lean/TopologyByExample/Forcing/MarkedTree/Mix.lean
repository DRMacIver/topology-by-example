/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Reflection
public import TopologyByExample.Forcing.ProperIteration.Master
public import TopologyByExample.Forcing.Iteration.LabelledFusion.Rules
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PPoint.LimitMixture
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# Mixing conditions moving a pair of submodels

An exact comparison of conditions follows from a prefix comparison and a
comparison on every branch of a predense family over the prefix. In applications
the two comparisons come from the same isomorphism of elementary submodels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PPointLimit.Setup RandomGuess ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {θ N N' h i j δ A q q' k l β w B p v s γ : ZFSet.{u}}
  {hk : k ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

private theorem le_of_branches (hB : B ∈ M.carrier) (hd : IsPredenseBelow (P S hk) B q)
    (hv : v ∈ (P S hβ).P) (hs : s ∈ (P S hβ).P) (hvq : (P S hk).Le (restrict v k) q)
    (hle : (P S hk).Le (restrict v k) (restrict s k))
    (hb : ∀ a ∈ B, ∀ z, (P S hβ).Le z v → (P S hk).Le (restrict z k) a → (P S hβ).Le z s) :
    (P S hβ).Le v s := by
  refine le_of_tail hv hs hle fun γ hg hn hgs K hK hvg ↦ ?_
  have hi := csIter_subset_kappa S hβ hg
  have hγ := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hi
  have hkγ := CSIter.ordinal_subset S hk hi hn
  have hγβ := (csIter_isOrdinal S hβ).isTransitive _ hg
  have hkM := csIter_mem_M S hk
  have hL := (P S hk).le_mem
  obtain ⟨u, huK, ⟨a, ha, hua⟩, huv⟩ := hK.meets_definable_denseBelow hvg
    (Q := fun u ↦ ∃ a ∈ B, ZFSet.pair (restrict u k) a ∈ (P S hk).le) (by zfdef)
    fun t ht htv ↦ by
      have h := csIter_le_restrict S hk hγ htv
      rw [restrict_restrict_of_subset hkγ] at h
      obtain ⟨z, hzt, a, ha, hza⟩ := splice_predense hkγ hd ht (h.trans hvq)
      exact ⟨z, hzt.mem_left, hzt, a, ha, hza⟩
  let z := csIterConcat u γ v
  obtain ⟨hz, he, hzv, -⟩ := csIterConcat_props S hγ hβ hγβ huv.mem_left hv huv
  have hza : (P S hk).Le (restrict z k) a := by
    rw [← restrict_restrict_of_subset hkγ, he]
    exact hua
  have hzs := hb a ha z hzv hza
  have hzg : restrict z γ ∈ K := he.symm ▸ huK
  obtain ⟨hdz, hval⟩ := eval_le hzs hg hgs hK hzg
  have hdv : γ ∈ dom v := by
    obtain ⟨σ, hσ⟩ := mem_dom.mp hdz
    rcases ZFSet.mem_union.mp hσ with h | h
    · exact (ZFSet.mem_irrefl _ (((mem_csIterP S hγ).mp huv.mem_left).2.2.1
        (mem_dom.mpr ⟨_, h⟩))).elim
    exact mem_dom.mpr ⟨_, (ZFSet.mem_sep.mp h).1⟩
  rw [CSIter.concat_apply ((mem_csIterP S hβ).mp hv).2.1
    ((mem_csIterP S hβ).mp hz).2.1 hdv (ZFSet.mem_irrefl _)] at hval
  exact ⟨hdv, hval⟩

/-- The paired master condition satisfies both requirements. -/
def Paired (S : CSIterSpec M (aleph2In M.carrier)) (N h i δ A : ZFSet.{u})
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (q : ZFSet.{u}) : Prop :=
  Keeps (P S hβ) N δ A q ∧ MovesUpTo S N h i β q

theorem paired_of_branches (F : Frame S θ N N' h i j) (hki : k ∈ i) (hkN : k ∈ N)
    (hkl : k ⊆ l) (hg : Paired S N h i δ A hk q) (hq' : q' ∈ (P S hl).P)
    (he : restrict q' k = q) (hB : B ∈ M.carrier) (hd : IsPredenseBelow (P S hk) B q)
    (hb : ∀ a ∈ B, ∃ e ∈ (P S hl).P, Paired S N h i δ A hl e ∧
      ∀ v, (P S hl).Le v q' → (P S hk).Le (restrict v k) a → (P S hl).Le v e) :
    Paired S N h i δ A hl q' := by
  subst q
  constructor
  · intro D hD p hp hδ v hv hvr hvp
    obtain ⟨w, hwv, a, ha, hwa⟩ := splice_predense hkl hd hv (csIter_le_restrict S hk hl hvr)
    obtain ⟨e, -, hm, he⟩ := hb a ha
    obtain ⟨b, hA, u, hu, hub, z, hz, hzw, hzu⟩ :=
      hm.1 D hD p hp hδ w hwv.mem_left (he w (hwv.trans hvr) hwa) (hwv.trans hvp)
    exact ⟨b, hA, u, hu, hub, z, hz, hzw.trans hwv, hzu⟩
  intro γ hγ hγi hγN hγl
  have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  by_cases hkg : k ∈ γ
  · have hsub := (csIter_isOrdinal S hγ').isTransitive _ hkg
    intro s hsN hs v hvr hvs
    obtain ⟨hrN, hmap⟩ := F.map_restrict hki hkN hsN
    have hvq := csIter_le_restrict S hk hγ' hvr
    rw [restrict_restrict_of_subset hsub] at hvq
    have hm := hg.2 k (F.idx hki) hki hkN (fun _ h ↦ h)
    rw [res_self (res_mem hk hq')] at hm
    have hle := hm _ hrN (res_mem hk hs) _ hvq (csIter_le_restrict S hk hγ' hvs)
    rw [hmap] at hle
    refine le_of_branches hB hd hvr.mem_left (F.map_cond hγi hγN hsN hs)
      hvq hle fun a ha z hzv hza ↦ ?_
    obtain ⟨e, -, hme, he⟩ := hb a ha
    obtain ⟨-, hw, hwq, -⟩ := csIterConcat_props S hγ' hl hγl hzv.mem_left hq' (hzv.trans hvr)
    have hwa := hza
    rw [← hw, restrict_restrict_of_subset hsub] at hwa
    have hw' := csIter_le_restrict S hγ' hl (he _ hwq hwa)
    rw [hw] at hw'
    exact hme.2 γ hγ hγi hγN hγl s hsN hs z hw' (hzv.trans hvs)
  have hsub : γ ⊆ k := by
    rcases (csIter_isOrdinal S hγ').mem_trichotomous (csIter_isOrdinal S hk) with h | h | h
    · exact (csIter_isOrdinal S hk).isTransitive _ h
    · rw [h]
    exact (hkg h).elim
  have hm := hg.2 γ hγ hγi hγN hsub
  rwa [restrict_restrict_of_subset hsub] at hm

end TopologyByExample.Forcing.MarkedTree
