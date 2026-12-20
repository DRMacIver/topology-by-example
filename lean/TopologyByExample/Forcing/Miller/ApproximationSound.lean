/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.HitsGeneric
public import TopologyByExample.Forcing.Miller.Danger
public import TopologyByExample.Forcing.TreeIteration.Extract

/-!
# Soundness of quiet Miller approximation codes

If a quiet condition lies in the generic then its code cannot register a
fault along the chosen Miller branch at a true prefix of the target real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace MillerApprox.Site

variable (a : Site.{u}) {G : Set ZFSet.{u}}

variable {r v q s i x U V l k z : ZFSet.{u}}

/-- An extension of an initial condition has prefix below it. -/
theorem cut_le (hr : r ∈ a.P.P) (hv : a.R.Le v r) :
    a.P.Le (restrict v a.α) r := by
  have h := csIter_le_restrict a.S a.lo a.top hv
  have hs := (mem_csIterP a.S a.lo).mp hr
  rwa [CSIter.restrict_self hs.2.1 hs.2.2.1] at h

/-- Replacing the prefix of a generic condition by a stronger prefix
from the restricted generic preserves membership in the full generic. -/
theorem splice_mem (hG : IsGeneric a.R G) (hq : q ∈ G) (hr : r ∈ a.cut G)
    (hle : a.P.Le r (restrict q a.α)) : csIterConcat r a.α q ∈ G :=
  treeIter_concat_mem a.M a.lo hG hq hr hle

/-- No fault holds at the true pattern and a child of the actual
Miller branch under a quiet condition in the full generic. -/
theorem quiet_sound (hG : IsGeneric a.R G) (hq : q ∈ G)
    (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (hu : U ∈ a.pool) (hv : V ∈ a.pool) (hl : l ∈ ZFSet.omega)
    (hquiet : a.Quiet x s U V l q)
    (hi : i ∈ ZFSet.omega) (hhit : ∃ v ∈ G, ∀ w, a.R.Le w v → a.Hits s i (restrict w a.δ))
    (hk : k ∈ ZFSet.omega) (hz : z ∈ powersetIn a.M.carrier k) (hm : Match k z (val G x)) :
    ¬ Fault (val (a.cut G) U) (val (a.cut G) V) l i k z := by
  intro hfault
  have hω : ZFSet.omega ∈ a.M.carrier := omega_mem
  have hprod := prod_mem hω hω
  have hkm := trans hω hk
  obtain ⟨hzm, hzk⟩ := (mem_powersetIn hkm).mp hz
  have hzw : z ∈ powersetIn a.M.carrier ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hzm, fun _ hj ↦ isOrdinal_omega.isTransitive _ hk (hzk hj)⟩
  obtain ⟨r, hr, hforce⟩ := (forcesFault_truth a.M a.P (trans a.pool_mem hu)
    (isName_of_mem_subCheckPool a.P hprod hu) (trans a.pool_mem hv)
    (isName_of_mem_subCheckPool a.P hprod hv) (trans hω hl) (trans hω hi) hkm hzm
    (a.cut_generic hG)).mp hfault
  obtain ⟨p, hp, hagree⟩ := (forcesMatch_truth a.M a.R hxm hxn hkm hzm hG).mp hm
  obtain ⟨v, hvg, hhit⟩ := hhit
  obtain ⟨t, ht, htq, htr⟩ := hG.directed hq hr.2
  obtain ⟨b, hb, hbp, hbv⟩ := hG.directed hp hvg
  obtain ⟨u, huG, hut, hub⟩ := hG.directed ht hb
  obtain ⟨w, hw, hwu, hn⟩ := hquiet _ (hG.subset huG) (hut.trans htq)
  apply hn
  refine ⟨i, hi, k, hk, z, hzw, hzk, hhit w ((hwu.trans hub).trans hbv), ?_, ?_⟩
  · obtain ⟨K, hK, hwK⟩ := exists_generic a.M a.R hw
    exact ⟨K, hK, hwK, hagree.mono ((hwu.trans hub).trans hbp) K hK hwK⟩
  rw [restrict_restrict_of_subset a.sub]
  exact hforce.mono (a.cut_le hr.1 ((hwu.trans hut).trans htr))

end MillerApprox.Site

end TopologyByExample.Forcing
