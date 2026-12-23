/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.TowerSteps
public import TopologyByExample.Forcing.ProperPreservation.Splitting
import all TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Posets which preserve hitting sets keep towers

Suppose that a poset preserves the sets which meet all infinite sets of a countable elementary
submodel. If a tower of length `ω₁` has no infinite pseudointersection, then the complement of its
set at a place beyond the submodel is such a set. So the poset adds no infinite pseudointersection
of the tower. If all iterands of a countable support iteration of length `ω₂` over a model of CH
keep towers, then `𝔱 = ℵ₁` in the last model.

* `keepsTowers_of_rowPreservingFor`: the step for one poset.
* `towerNumberEqAleph1In_of_keepsTowers`: the last model of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel RowHitting MillerReflect ProperIteration PPointLimit
open LaverHitting (choices)
open ProperPreservation (mem_tailRows nonemptyRows_tailRows)

/-- A poset which preserves the sets meeting all infinite sets of a countable elementary submodel
adds no infinite pseudointersection to a tower of length `ω₁` which has none. -/
theorem keepsTowers_of_rowPreservingFor {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : RowPreservingFor N.carrier Q ProperPreservation.tailRows) : KeepsTowers N Q := by
  intro T hT ht hf H hH A hA hi
  by_contra! hno
  obtain ⟨E, hE, hmono, hAE⟩ := exists_decisions N Q hH hA omega_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hQ := Q.P_mem
  have hle := Q.le_mem
  have hκ : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  -- Some condition forces the new set to be infinite.
  obtain ⟨q₀, hq₀, hq₀i, -⟩ := hH.meets_definable_denseBelow hH.one_mem
    (Q := fun q ↦ (∀ m ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∃ s ∈ Q.P,
        ZFSet.pair s r ∈ Q.le ∧ ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair s j ∈ E) ∨
      ∃ m ∈ ZFSet.omega, ∀ s ∈ Q.P, ZFSet.pair s q ∈ Q.le → ∀ j ∈ ZFSet.omega, m ∈ j →
        ZFSet.pair s j ∉ E) (by zfdef) fun q hq _ ↦ by
      by_cases h : ∀ m ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∃ s ∈ Q.P,
        ZFSet.pair s r ∈ Q.le ∧ ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair s j ∈ E
      · exact ⟨q, hq, Q.le_refl q hq, .inl h⟩
      · push Not at h
        obtain ⟨m, hm, r, hr, hrq, h⟩ := h
        exact ⟨r, hr, hrq, .inr ⟨m, hm, h⟩⟩
  have hq₀i := hq₀i.resolve_right fun ⟨m, hm, h⟩ ↦ by
    obtain ⟨j, hj, hmj⟩ := hi.2 m hm
    obtain ⟨p, hp, hpj⟩ := (hAE j (hi.1 hj)).mp hj
    obtain ⟨r, -, hrq, hrp⟩ := hH.directed hq₀ hp
    exact h r hrq.mem_left hrq j (hi.1 hj) hmj (hmono p r j hrp hpj)
  -- A table which names the new set below this condition and the set `ω` elsewhere.
  let D := ZFSet.pairSep (fun p j ↦ ZFSet.pair p j ∈ E ∨
    ∀ r ∈ Q.P, ZFSet.pair r p ∈ Q.le → ZFSet.pair r q₀ ∉ Q.le) Q.P ZFSet.omega
  have hq₀N := trans hQ (hH.subset hq₀)
  have hD : D ∈ N.carrier := pairSep_mem (by zfdef) hQ hω
  have hmD {p j : ZFSet.{u}} : ZFSet.pair p j ∈ D ↔ p ∈ Q.P ∧ j ∈ ZFSet.omega ∧
      (ZFSet.pair p j ∈ E ∨ ∀ r ∈ Q.P, ZFSet.pair r p ∈ Q.le → ZFSet.pair r q₀ ∉ Q.le) :=
    Filling.pair_mem_pairSep
  have hDt (r) (hr : r ∈ Q.P) (m) (hm : m ∈ ZFSet.omega) :
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ ∃ a ∈ Q.P, Q.Le a r ∧ ZFSet.pair a j ∈ D := by
    by_cases hc : ∃ s ∈ Q.P, ZFSet.pair s r ∈ Q.le ∧ ZFSet.pair s q₀ ∈ Q.le
    · obtain ⟨s, hs, hsr, hsq⟩ := hc
      obtain ⟨a, ha, has, j, hj, hmj, haj⟩ := hq₀i m hm s hs hsq
      exact ⟨j, hj, hmj, a, ha, Q.le_trans has hsr, hmD.mpr ⟨ha, hj, .inl haj⟩⟩
    · push Not at hc
      exact ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, r, hr, .refl hr,
        hmD.mpr ⟨hr, ZFSet.omega_succ hm, .inr hc⟩⟩
  have hrT := ran_mem hT
  -- Densely many conditions put infinitely many elements outside one set of the tower.
  obtain ⟨S, hS, ⟨d, -, y, -, hy, hout⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem
    (Q := fun S ↦ ∃ d ∈ aleph1In N.carrier, ∃ y ∈ ran T, ZFSet.pair d y ∈ T ∧
      ∀ m ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair r S ∈ Q.le → ∃ a ∈ Q.P, ∃ i ∈ ZFSet.omega,
        m ∈ i ∧ i ∉ y ∧ ZFSet.pair a i ∈ D ∧ ∃ t ∈ Q.P, ZFSet.pair t r ∈ Q.le ∧
          ZFSet.pair t a ∈ Q.le) (by zfdef) fun p hp _ ↦ by
      obtain ⟨θ, hθ, hr, h1, hpow, K, hK, hPK, hlK, hTD, hpK⟩ :=
        exists_submodel Q (pair_mem (pair_mem hT hD) ProperPreservation.tailRows_mem) hp
      have hm : Model N.carrier θ K := ⟨hθ, hr, h1, hK⟩
      obtain ⟨hTD, htK⟩ := hm.unpair hTD
      obtain ⟨hTK, hDK⟩ := hm.unpair hTD
      have hωK := hm.omega_mem hTK
      have hd := hm.height_mem
      obtain ⟨y, hy⟩ := ht.total _ hd
      have hyN : y ∈ N.carrier := trans hrT (mem_ran.mpr ⟨_, hy⟩)
      obtain ⟨S, hSp, -, hS⟩ := h hθ hr h1 hpow hK hPK hlK htK
        ⟨fun _ h ↦ h, fun m hm ↦ ⟨_, ZFSet.omega_succ hm, mem_tailRows.mpr
          ⟨hm, ZFSet.omega_succ hm, ZFSet.mem_insert _ _⟩⟩⟩
        (H := ZFSet.omega \ y) (sdiff_mem hω hyN) (fun W hW hWm ↦ by
          have hWi : IsInfiniteSubOmega W := ⟨hWm.1, fun m hm ↦ by
            obtain ⟨i, hi, hmi⟩ := hWm.2 m hm
            exact ⟨i, hi, (mem_tailRows.mp hmi).2.2⟩⟩
          obtain ⟨i, hi, hiy⟩ := ht.exists_outside hf hm hTK
            (fun ξ hξ hξ1 ↦ ZFSet.mem_inter.mpr ⟨hξ, hξ1⟩) hy hW hWi
          exact ⟨i, hi, ZFSet.mem_sdiff.mpr ⟨hWm.1 hi, hiy⟩⟩) hpK hp
      refine ⟨S, hSp.mem_left, hSp, _, hd, y, mem_ran.mpr ⟨_, hy⟩, hy, fun m hmω r hrP hrS ↦ ?_⟩
      -- The part of the table with numbers beyond `m` belongs to the submodel.
      let F := ZFSet.sep (fun z ↦ ∃ a ∈ Q.P, ∃ i ∈ ZFSet.omega, m ∈ i ∧ z = ZFSet.pair a i) D
      have hmK := elemSubmodel_omega_subset hθ hr hm.omega hK.2.2 ⟨_, hPK⟩ hmω
      have hFK : F ∈ K := hm.sep hDK (((PureDelta0.mem 5 0).and
        (PureDelta0.isPair 1 0 2)).bex 3 |>.bex 1) [Q.P, ZFSet.omega, m]
          (by simp [hPK, hωK, hmK]) fun _ _ ↦ Iff.rfl
      obtain ⟨a, ha, t, ht, htr, hta⟩ := hS F hFK (fun r hr n hn ↦ by
        obtain ⟨c, hc, hmax⟩ := omega_max hmω hn
        obtain ⟨j, hj, hcj, a, ha, har, haj⟩ := hDt r hr c hc
        obtain ⟨hmj, hnj⟩ := hmax j hj hcj
        exact ⟨j, hj, mem_tailRows.mpr ⟨hn, hj, hnj⟩, a, ha, har,
          ZFSet.mem_sep.mpr ⟨haj, a, ha, j, hj, hmj, rfl⟩⟩) r hrS
      obtain ⟨haP, i, hi, hai⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨hiω, hiy⟩ := ZFSet.mem_sdiff.mp hi
      obtain ⟨haD, a', -, i', -, hmi, he⟩ := ZFSet.mem_sep.mp hai
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨a, haP, _, hiω, hmi, hiy, haD, t, ht, htr, hta⟩
  -- One of them belongs to the generic filter.
  obtain ⟨n, hn, hAy⟩ := hno d y hy
  have hyN : y ∈ N.carrier := trans hrT (mem_ran.mpr ⟨_, hy⟩)
  have hnN := trans hω hn
  obtain ⟨t, htH, ⟨a, ha, i, hi, hni, hiy, hai, hta⟩, -⟩ := hH.meets_definable_denseBelow hS
    (Q := fun t ↦ ∃ a ∈ Q.P, ∃ i ∈ ZFSet.omega, n ∈ i ∧ i ∉ y ∧ ZFSet.pair a i ∈ D ∧
      ZFSet.pair t a ∈ Q.le) (by zfdef) fun r hr hrS ↦ by
      obtain ⟨a, ha, i, hi, hni, hiy, hai, t, ht, htr, hta⟩ := hout n hn r hr hrS
      exact ⟨t, ht, htr, a, ha, i, hi, hni, hiy, hai, hta⟩
  have haH := hH.upward htH ha hta
  obtain ⟨r, hr, hra, hrq⟩ := hH.directed haH hq₀
  exact hiy (hAy i ((hAE i hi).mpr ⟨a, haH, (hmD.mp hai).2.2.resolve_right fun h ↦
    h r (hH.subset hr) hra hrq⟩) hni)

/-- **The tower number in the last model.** If all iterands of an iteration over a model of CH keep
towers, then `𝔱 = ℵ₁` in the last model. -/
theorem towerNumberEqAleph1In_of_keepsTowers {M : CTM.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hS : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        KeepsTowers (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    TowerNumberEqAleph1In (M.extend _ hG).carrier := by
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  let N := StageReflect.stage hG h0
  have hK := generic_upTo hG h0
  have hNCH : CHIn N.carrier := ProperIteration.csIter_ch S hCH hAll h0 hK
  obtain ⟨T, hT, hTo, hTf, hTi, hTa, hTp⟩ := chIn_implies_towerNumberEqAleph1In hNCH
  have hsub : N.carrier ⊆ (M.extend _ hG).carrier := StageReflect.stage_subset hG h0
  have e1 : aleph1In (M.extend _ hG).carrier = aleph1In N.carrier :=
    (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG).trans
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ h0) hK).symm
  have hp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N.carrier) : ZFSet.pair ξ (apply T ξ) ∈ T :=
    pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ hξ)
  have hT' {ξ x : ZFSet.{u}} (hx : ZFSet.pair ξ x ∈ T) :
      ξ ∈ aleph1In N.carrier ∧ apply T ξ = x :=
    ⟨(ZFSet.pair_mem_prod.mp (hTf.1 hx)).1, apply_eq_of_mem (isFunction_of_isFunc hTf) hx⟩
  have ht : IsTowerOn (aleph1In N.carrier) T := by
    refine ⟨fun ξ x hx ↦ ?_, fun ξ hξ ↦ ⟨_, hp hξ⟩, fun ξ η x y hx hy h ↦ ?_⟩
    · obtain ⟨hξ, rfl⟩ := hT' hx
      exact ⟨hξ, hTi ξ hξ⟩
    · obtain ⟨hξ, rfl⟩ := hT' hx
      obtain ⟨hη, rfl⟩ := hT' hy
      obtain h | rfl := h
      · exact (hTa ξ hξ η hη h).1
      · exact ⟨∅, ZFSet.omega_zero, fun _ h _ ↦ h⟩
  have hf : FreeIn N.carrier T := fun A hA hAi ↦ by
    obtain ⟨ξ, hξ, h⟩ := hTp A ((mem_powersetIn omega_mem).mpr ⟨hA, hAi.1⟩) hAi
    exact ⟨ξ, _, hp hξ, h⟩
  have hf' := freeIn_csIter hAll.proper hS hG h0 hT ht hf
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  refine ⟨T, hsub hT, ?_⟩
  rw [e1]
  refine ⟨hTo, ⟨fun z hz ↦ ?_, hTf.2⟩, hTi, hTa, fun A hA hAi ↦ ?_⟩
  · obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hTf.1 hz)
    obtain ⟨hxN, hxω⟩ := (mem_powersetIn omega_mem).mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_powersetIn hω).mpr ⟨hsub hxN, hxω⟩⟩
  · obtain ⟨ξ, x, hx, h⟩ := hf' A ((mem_powersetIn hω).mp hA).1 hAi
    obtain ⟨hξ, rfl⟩ := hT' hx
    exact ⟨ξ, hξ, h⟩

end TopologyByExample.Forcing.BranchingTower
