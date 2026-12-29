/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Outputs
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.Random.ChainCondition
import TopologyByExample.Forcing.Preservation.Antichains
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# Countably many readings of a random name

On a dense set of conditions the image of a fixed input is read by a single sequence of
clopen events. Choose a maximal antichain in that dense set and enumerate its readings in
the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns

variable {M : CTM.{u}} {κ p τ a r : ZFSet.{u}}
  {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}

private theorem Reports.dense {D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hD : Reports hκ hω p τ a false D) (h : FixesGround hκ hω p τ)
    (ha : a ∈ M.carrier) (hi : IsInjection ZFSet.omega κ a)
    (hr : r ∈ powersetIn M.carrier ZFSet.omega) {q : ZFSet.{u}}
    (hqp : (randomPoset M.carrier κ hκ hω).Le q p) :
    ∃ t, (randomPoset M.carrier κ hκ hω).Le t q ∧ ∃ z ∈ outputs M.carrier κ, D t r z := by
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨G, hG, hq⟩ := exists_generic M P hqp.mem_left
  obtain ⟨x, rfl⟩ := exists_point hκ hω hG
  have hxp := randomSet_mono hκ hω hqp hq.2
  have hA := real_sec_events hκ hω hG ha hi ((mem_powersetIn omega_mem).mp hr).1
  have hB := (h.acts _ hG hxp).2.1.mem _ hA
  obtain ⟨e, he, hei, c, hc, hl, hv⟩ := exists_value M hκ hω hG hB
  obtain ⟨s, hs, hsx⟩ := exists_events_value hc hl
  let z := ZFSet.pair e s
  have hz : z ∈ outputs M.carrier κ := (mem_outputs hκ).mpr ⟨_, he, hei, _, hs, rfl⟩
  obtain ⟨u, hu, hus⟩ := hD.truth r hr z hz x hG hxp (by
    rw [show z = ZFSet.pair e s from rfl, seqOf_pair]
    exact Set.ext fun n ↦ (hsx _ _ _).trans ((hv n).symm.trans en_mem_st))
  obtain ⟨t, -, htq, htu⟩ := hG.directed hq hu
  exact ⟨t, htq, z, hz, (hD.forces r hr z hz t (htq.trans hqp)).mpr
    fun y hy hyt ↦ hus y hy (randomSet_mono hκ hω (htq.trans hqp) hyt)
      (randomSet_mono hκ hω htu hyt)⟩

/-- Enumerate a family of conditions and their associated readings. Every generic
point in the original condition meets some member of the family. -/
theorem FixesGround.exists_readings (h : FixesGround hκ hω p τ)
    (ha : a ∈ M.carrier) (hi : IsInjection ZFSet.omega κ a)
    (hr : r ∈ powersetIn M.carrier ZFSet.omega) :
    ∃ T ∈ M.carrier, ZFSet.IsFunc ZFSet.omega (randomPoset M.carrier κ hκ hω).P T ∧
      ∃ U ∈ M.carrier, ZFSet.IsFunc ZFSet.omega (outputs M.carrier κ) U ∧
        ∀ x, Gen hκ hω x → x ∈ randomSet p → (∃ i : ℕ, x ∈ randomSet (place T i)) ∧
          ∀ i : ℕ, x ∈ randomSet (place T i) → sec (seqOf (place U i)) x =
            mapOf (val (pointFilter M hκ hω x) τ) (sec (events (place a) r) x) := by
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨D, hD⟩ := h.exists_reports ha hi false
  let S := ZFSet.sep (fun q ↦ P.Le q p ∧ ∃ z ∈ outputs M.carrier κ, D q r z) P.P
  have ho := outputs_mem hκ
  have hS : S ∈ M.carrier := by
    refine sep_mem_of_definable ?_ P.P_mem
    refine .and ?_ (.bex' (.const ho) ?_)
    · exact (definable_le P).app (.var 0) (.const (trans P.P_mem h.cond))
    · exact hD.definable.app (.var 1) (.const ((mem_powersetIn omega_mem).mp hr).1) (.var 0)
  obtain ⟨A, hA, hAS, hmax⟩ := exists_max_antichain_in_subset P hS ZFSet.sep_subset
  obtain ⟨hAM, hanti⟩ := (mem_antichainsIn P).mp hA
  have hpred (q) (_ : q ∈ P.P) (hqp : P.Le q p) : ∃ v ∈ A, P.Compat q v := by
    obtain ⟨t, htq, ht⟩ := hD.dense h ha hi hr hqp
    obtain ⟨v, hv, u, hu, hut, huv⟩ := hmax t
      (ZFSet.mem_sep.mpr ⟨htq.mem_left, htq.trans hqp, ht⟩)
    exact ⟨v, hv, u, hu, hut.trans htq, huv⟩
  obtain ⟨v, hv, -⟩ := hpred p h.cond (.refl h.cond)
  have hc := randomPoset_hasCCC hκ hω A hAM hanti
  obtain ⟨T, ht, htf, hts⟩ := hasSurjectionIn_of_hasInjectionIn hAM omega_mem hv hc
  have htf' := isFunc_mono htf hanti.1
  obtain ⟨U, hu, huf, hud⟩ := exists_selector_of_definable (M := M.carrier) omega_mem ho
    (P := fun n z ↦ D (apply T n) r z)
    (hD.definable.app ((DefTerm.const ht).apply (.var 0))
      (.const ((mem_powersetIn omega_mem).mp hr).1) (.var 1))
    fun n hn ↦ (ZFSet.mem_sep.mp (hAS (apply_mem_codomain htf hn))).2.2
  refine ⟨T, ht, htf', U, hu, huf, fun x hx hxp ↦ ⟨?_, fun i hxi ↦ ?_⟩⟩
  · obtain ⟨q, hq, v, hv, hqv⟩ := hx.exists_le_of_predense ⟨h.cond, hxp⟩ hAM hpred
    obtain ⟨n, hn, hnv⟩ := hts _ hv
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨i, by rw [place, apply_eq_of_mem (isFunction_of_isFunc htf) hnv]
                 exact (hx.upward hq (hanti.1 hv) hqv).2⟩
  · have hi := zfNat_mem_omega.{u} i
    have htp := (ZFSet.mem_sep.mp (hAS (apply_mem_codomain htf hi))).2.1
    exact (hD.forces _ hr _ (apply_mem_codomain huf hi) _ htp).mp (hud _ hi) _ hx hxi

end TopologyByExample.RandomAutomorphisms
