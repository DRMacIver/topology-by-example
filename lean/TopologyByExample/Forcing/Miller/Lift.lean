/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Coordinate

/-!
# Lifting refinements through a Miller coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox.Site

open TransitiveModel

attribute [local instance] millerTreeIteration

variable (a : Site.{u}) {K : Set ZFSet.{u}} {t u r S n : ZFSet.{u}}

/-- Replacing the initial segment does not change the last active name. -/
private theorem splice_post (ht : t ∈ a.Q.P) (htA : a.α ∈ dom t)
    (hr : a.P.Le r (restrict t a.α)) :
    ∃ w, a.Q.Le w t ∧ restrict w a.α = r ∧ apply w a.α = apply t a.α := by
  obtain ⟨hw, he, hwt, -⟩ := csIterConcat_props a.S a.lo a.hi a.sub hr.mem_left ht hr
  exact ⟨_, hwt, he, TreeIterLocal.concat_apply ((mem_csIterP a.S a.hi).mp ht).2.1
    ((mem_csIterP a.S a.hi).mp hw).2.1 htA (ZFSet.mem_irrefl _)⟩

/-- Lift a prescribed common Miller refinement of two last entries,
keeping the initial segment in the chosen generic. -/
theorem lift_both (hK : IsGeneric a.P K)
    (ht : t ∈ a.Q.P) (htA : a.α ∈ dom t) (htg : restrict t a.α ∈ K)
    (hu : u ∈ a.Q.P) (huA : a.α ∈ dom u) (hug : restrict u a.α ∈ K)
    (hT : (millerPoset (a.M.extend _ hK).carrier).Le S (val K (apply t a.α)))
    (hU : (millerPoset (a.M.extend _ hK).carrier).Le S (val K (apply u a.α))) :
    ∃ w, a.Q.Le w t ∧ a.Q.Le w u ∧ restrict w a.α ∈ K ∧ val K (apply w a.α) = S := by
  obtain ⟨v, hvt, hvg, he⟩ := TreeIterLocal.lift_tree (hξ := a.hα) hK ht htA htg
    (v := S) (by rw [TreeIteration.eval]; exact hT)
  have hvA := active_post hvt htA
  have hvn := TreeIterLocal.last_mem (hξ := a.hα) hvt.mem_left hvA
  obtain ⟨b, hbg, hbu, hle⟩ := TreeIterLocal.force_order (hξ := a.hα) hK hu huA hug hvn
    (by rw [TreeIteration.eval, he]; exact hU)
  obtain ⟨c, hcg, hcv, hcb⟩ := hK.directed hvg hbg
  obtain ⟨w, hwv, hwc, hw⟩ := a.splice_post hvt.mem_left hvA hcv
  refine ⟨w, hwv.trans hvt, ?_, hwc.symm ▸ hcg, by rw [hw, he]⟩
  refine TreeIterLocal.order_of_last (hξ := a.hα) hwv.mem_left hu (active_post hwv hvA) ?_ ?_
  · rw [hwc]
    exact hcb.trans hbu
  rw [hwc, hw]
  exact hle.mono hcb

/-- If no bad extension of t has prefix in K, one can avoid all bad
extensions by strengthening the prefix alone. -/
theorem avoid_post (hK : IsGeneric a.P K)
    (ht : t ∈ a.Q.P) (htA : a.α ∈ dom t) (htg : restrict t a.α ∈ K)
    {D : ZFSet.{u} → Prop} (hD : Definable1 a.M.carrier D)
    (havo : ∀ u, a.Q.Le u t → restrict u a.α ∈ K → ¬ D u) :
    ∃ w, a.Q.Le w t ∧ restrict w a.α ∈ K ∧ val K (apply w a.α) = val K (apply t a.α) ∧
      (∀ u, a.Q.Le u w → ¬ D u) ∧ ∀ G, IsGeneric a.P G → restrict w a.α ∈ G →
        val G (apply w a.α) = val G (apply t a.α) := by
  let Bad (r) := ∃ u ∈ a.Q.P, a.Q.Le u t ∧ D u ∧ r = restrict u a.α
  have hle := ((a.Q.delta0_le 1 0).spec (trans a.Q.P_mem ht)).toDefinable
  have hr := ((Delta0Pred.isRestrict trans nonempty 1 0 2).spec a.hm).toDefinable
  have hb : Definable1 a.M.carrier Bad := DefinablePred.bex_const trans a.Q.P_mem
    (hle.and (hD.and hr))
  have hm := sep_mem_of_definable hb a.P.P_mem
  obtain ⟨v, hvg, hvt, havoid⟩ := TreeIterLocal.avoid hK htg hm fun r h ↦ by
    obtain ⟨-, u, -, hu, hD, rfl⟩ := ZFSet.mem_sep.mp h
    exact fun h ↦ havo u hu h hD
  obtain ⟨w, hw, he, ha⟩ := a.splice_post ht htA hvt
  refine ⟨w, hw, he.symm ▸ hvg, by rw [ha], fun u hu hdu ↦ ?_, fun _ _ _ ↦ by rw [ha]⟩
  have hl := csIter_le_restrict a.S a.lo a.hi hu
  rw [he] at hl
  exact havoid _ (ZFSet.mem_sep.mpr ⟨hl.mem_left, u, hu.mem_left, hu.trans hw, hdu, rfl⟩)
    (ForcingPoset.Compat.of_le hl).symm

/-- Lift an n-refinement so the comparison holds over every generic
through the new prefix, also requiring that prefix to refine r. -/
theorem lift_keep (hK : IsGeneric a.P K)
    (ht : t ∈ a.Q.P) (htA : a.α ∈ dom t) (htg : restrict t a.α ∈ K)
    (hn : n ∈ ZFSet.omega) (hT : MillerLeAt (a.M.extend _ hK).carrier n S (val K (apply t a.α)))
    (hrg : r ∈ K) :
    ∃ w, a.Q.Le w t ∧ restrict w a.α ∈ K ∧ val K (apply w a.α) = S ∧
      a.P.Le (restrict w a.α) r ∧ TreeIterKeep a.M a.hα n w t := by
  obtain ⟨v, hvt, hvg, he⟩ := TreeIterLocal.lift_tree (hξ := a.hα) hK ht htA htg
    (v := S) (by rw [TreeIteration.eval]; exact hT.1)
  have hvA := active_post hvt htA
  have htN := TreeIterLocal.last_mem (hξ := a.hα) ht htA
  have hvN := TreeIterLocal.last_mem (hξ := a.hα) hvt.mem_left hvA
  obtain ⟨b, hbg, hkeep⟩ := (TreeIterLocal.keep_formula n (trans omega_mem hn) htN).2
    _ hvN K hK (by rw [he]; exact hT)
  obtain ⟨c, hcg, hcv, hcb⟩ := hK.directed hvg hbg
  obtain ⟨d, hdg, hdc, hdr⟩ := hK.directed hcg hrg
  obtain ⟨w, hwv, hwd, hw⟩ := a.splice_post hvt.mem_left hvA (hdc.trans hcv)
  refine ⟨w, hwv.trans hvt, hwd.symm ▸ hdg, by rw [hw, he], by rwa [hwd], fun G hG hg ↦ ?_⟩
  rw [hw]
  rw [hwd] at hg
  exact hkeep G hG (hG.upward hg (hK.subset hbg) (hdc.trans hcb))

end TopologyByExample.Forcing.MillerApprox.Site
