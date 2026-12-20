/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ApproxCone
public import TopologyByExample.Forcing.Miller.Lift
public import TopologyByExample.Forcing.TreeIteration.MixRange
import TopologyByExample.Forcing.PPoint.Limit

/-!
# Choosing safe continuations over a prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

variable (a : Site.{u}) {K : Set ZFSet.{u}} {p s x U V l C t u b T : ZFSet.{u}}

/-- The successor condition admits a refinement which selects one safe continuation. -/
def Ready (x s U V l C t : ZFSet.{u}) : Prop :=
  ∃ w ∈ a.Q.P, a.Q.Le w t ∧ ∃ c ∈ C, a.Q.Le w (restrict c a.δ) ∧ a.Safe x s U V l w c

theorem ready_def (hC : C ∈ a.M.carrier) (hs : Definable2 a.M.carrier (a.Safe x s U V l)) :
    Definable1 a.M.carrier (a.Ready x s U V l C) := by
  have hr := ((PPointLimit.definable_le_res a.Q).reindex
    (fun | 0 => 2 | 1 => 1 | _ => 0)).spec a.dm
  have hd := hs.reindex (fun | 0 => 1 | _ => 0)
  exact DefinablePred.bex_const a.M.model.trans a.Q.P_mem
    ((a.Q.delta0_le 0 1).toDefinable.and
      (DefinablePred.bex_const a.M.model.trans hC (hr.and hd)))

theorem post_order (hK : IsGeneric a.P K) (htu : a.Q.Le t u)
    (ha : a.α ∈ dom u) (hg : restrict t a.α ∈ K) :
    (millerPoset (a.M.extend _ hK).carrier).Le (val K (apply t a.α))
      (val K (apply u a.α)) := by
  have h := TreeIterLocal.eval_order (hξ := a.hα) hK htu ha hg
  rw [TreeIteration.eval] at h
  exact h

/-- Find one continuation above the given prefix filter. Either every
child lies below the threshold or we can restrict to a single high child. -/
theorem ready_of_converges (hK : IsGeneric a.P K) (ha : a.α ∈ dom p)
    (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (hs : s ∈ finSeqs ZFSet.omega) (hu : U ∈ a.M.carrier)
    (hv : V ∈ a.M.carrier) (hl : l ∈ a.M.carrier)
    (hpC : p ∈ C) (hle : ∀ c ∈ C, a.R.Le c p)
    (h : a.Converges K x s T U V l C b)
    (ht : a.Q.Le t (restrict p a.δ)) (htg : restrict t a.α ∈ K)
    (hsub : val K (apply t a.α) ⊆ T) : a.Ready x s U V l C t := by
  have hta := active_post ht (post_active ha)
  have hsm := a.M.model.trans (finSeqs_mem_of_mem omega_mem) hs
  have hd := ((((a.danger_def hxm hxn).spec hsm).spec hu).spec hv).spec hl
  have select (c) (hc : c ∈ C) (w) (hw : a.Q.Le w t)
      (hwc : a.Q.Le w (restrict c a.δ)) (hg : restrict w a.α ∈ K)
      (hgood : ∀ i ∈ ZFSet.omega, b ∈ i → snoc s i ∈ val K (apply w a.α) →
        ∀ k ∈ ZFSet.omega, ∀ z ∈ powersetIn a.M.carrier ZFSet.omega, z ⊆ k →
          Possible a.R x k z c → ¬ Fault (val K U) (val K V) l i k z) :
      a.Ready x s U V l C t := by
    have hcm := a.M.model.trans a.R.P_mem (hle c hc).mem_left
    have hdc : Definable1 a.M.carrier (fun v ↦ a.Danger x s U V l v c) :=
      (hd.reindex (fun | 0 => 1 | _ => 0)).spec hcm
    have hwa := active_post hw hta
    have havo (v) (hvw : a.Q.Le v w) (hg' : restrict v a.α ∈ K) :
        ¬ a.Danger x s U V l v c := by
      rintro ⟨i, hi, k, hk, z, hz, hzk, hits, hpos, ff⟩
      have hf := ff.2.2.2 K hK hg'
      have hinc := (millerPoset_le_iff.mp (a.post_order hK hvw hwa hg')).2.2
      exact hgood i hi (h.late i hi k hk z hf) (hinc (hits.mem hK hvw.mem_left hg' hs hi))
        k hk z hz hzk hpos hf
    obtain ⟨w', hw', -, -, hall, -⟩ := a.avoid_post hK hw.mem_left hwa hg hdc havo
    exact ⟨w', hw'.mem_left, hw'.trans hw, c, hc, hw'.trans hwc, fun _ _ hle ↦ hall _ hle⟩
  by_cases he : ∃ i ∈ ZFSet.omega, b ∈ i ∧ snoc s i ∈ val K (apply t a.α)
  · obtain ⟨i, hi, hbi, hit⟩ := he
    obtain ⟨c, hc, hcg, hcone, hgood⟩ := h.branch i hi hbi (hsub hit)
    have hcp := hle c hc
    have hca := active hcp ha
    have htt := (millerPoset_le_iff.mp (a.post_order hK ht (post_active ha) htg)).1
    have htree := millerSubtree_le htt hit
    have hct := a.eval_tree hK hcp.mem_left hca hcg
    have hct' : (millerPoset (a.M.extend _ hK).carrier).Le
        (millerSubtree (val K (apply t a.α)) (snoc s i))
        (val K (apply (restrict c a.δ) a.α)) := by
      rw [post_apply hcp.mem_left hca]
      refine millerPoset_le_iff.mpr ⟨htt.subtree hit, hct, fun z hz ↦ hcone ?_⟩
      exact ZFSet.mem_sep.mpr ⟨hsub (ZFSet.mem_sep.mp hz).1, (ZFSet.mem_sep.mp hz).2⟩
    obtain ⟨w, hw, hwc, hwg, heq⟩ := a.lift_both hK ht.mem_left hta htg
      (post_mem hcp.mem_left) (post_active hca) (by rwa [post_prev]) htree hct'
    refine select c hc w hw hwc hwg ?_
    intro j hj _ hjw
    rw [heq] at hjw
    have hji : j = i := by
      rcases (ZFSet.mem_sep.mp hjw).2 with hsji | hsij
      · exact snoc_index_eq_of_subset (snoc_mem_finSeqs hs hi) hsji (fun _ hx ↦ hx)
      exact snoc_index_eq_of_subset (snoc_mem_finSeqs hs hj) (fun _ hx ↦ hx) hsij
    subst j
    exact hgood
  exact select p hpC t (.refl ht.mem_left) ht htg fun i hi hbi hit ↦
    (he ⟨i, hi, hbi, hit⟩).elim

end Site

end MillerApprox

end TopologyByExample.Forcing
