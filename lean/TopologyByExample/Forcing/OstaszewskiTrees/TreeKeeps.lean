/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import TopologyByExample.Forcing.TreePoset.Properness
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Destroying Souslin trees keeps countably compact dense systems

A countably compact dense system of neighbourhoods stays dense in the extension by the poset which
gives every Souslin tree an uncountable antichain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T D p : ZFSet.{u}}

/-- Below a condition which forces the set given by a table to be uncountable the set can be
settled. -/
theorem exists_settled (hT : T ∈ V) (h : IsDenseSystemIn V T) (hc : IsCompactIn V T)
    (hD : IsTable (treePoset V) D) (hp : p ∈ conds V) (hl : Late (treePoset V) D p) :
    ∃ q, (treePoset V).Le q p ∧ ∃ β ∈ aleph1In V, Settled T (treePoset V) D q β := by
  have hDV := hD.mem
  have hpV := trans conds_mem hp
  have h1 := aleph1In_mem (M := V)
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [conds V, T, D, p]
    (by simp [conds_mem, hT, hpV, hDV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hTK, hDK, hpK⟩ := hk
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  -- a natural number stands for the neighbourhood with this index
  let R (z q : ZFSet.{u}) : Prop := z ∈ ZFSet.omega.{u} → CondLe q p →
    ∀ y ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair z (ZFSet.pair y n) ∈ e →
      ∃ v ∈ aleph1In V, Nb T y n v ∧ ZFSet.pair q v ∈ D
  have hcle : Definable2 V CondLe :=
    ((pureDelta0_condLe 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hnb := definable_nb hT
  let E := ZFSet.pairSep R K (conds V)
  have hKV := hK.elem.1
  have hE : E ∈ V := pairSep_mem (by unfold R; zfdef [hcle, hnb]) hKV conds_mem
  have hEh : Handles (treePoset V) K E := fun z hz a F B hs ↦ by
    by_cases hno : ∃ b G, ZFSet.pair (ZFSet.pair b G) B ∈ stages (treePoset V) K
        (Model.height V K) ∧
        CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ CondLe (ZFSet.pair b G) p ∧ z ∈ ZFSet.omega
    · obtain ⟨b, G, hs', hle, hbp, hzω⟩ := hno
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hzω
      obtain ⟨⟨hq, hqK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages hKV).mp hs'
      obtain ⟨r, hr, hrK, hrq, hrB, v, hv, hxv, hrv⟩ := exists_put hK hPK hTK hDK h hc hD hq hqK
        (hl.mono (le_iff.mpr ⟨hq, hp, hbp⟩)) hBf hB
        (fun T x hx ↦ (ZFSet.pair_mem_prod.mp (hBs hx)).1) (fun a' F' he ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hfr) (hx j).1 (hx j).2 (zfNat_mem_omega (m j))
      obtain ⟨c, H, rfl⟩ := exists_of_mem_conds hr
      refine ⟨c, H, (mem_stages hKV).mpr ⟨⟨hr, hrK⟩, ⟨hBs, hBf⟩, hB, hrB c H rfl⟩, hrq.trans hle,
        pair_mem_pairSep.mpr ⟨hz, hr, fun _ _ y _ n _ hj ↦ ?_⟩⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hj)
      exact ⟨v, hv, hxv, hrv⟩
    · have hr := ((mem_stages hKV).mp hs).1.1
      have hle := (le_iff.mp ((treePoset V).le_refl _ hr)).2.2
      refine ⟨a, F, hs, hle, pair_mem_pairSep.mpr ⟨hz, hr, fun hzω hp' ↦ ?_⟩⟩
      exact (hno ⟨a, F, hs, hle, hp', hzω⟩).elim
  obtain ⟨i, I, hI⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  obtain ⟨r, rfl, hr, hrE, q, hq⟩ := exists_master_of_handles I hPK (hI _ hPK) hE hEh hp hpK
  refine ⟨q, (hq 0).1, β, hβ, fun a ha hβa n hn s hs hsq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  have hjK : zfNat j ∈ K :=
    hK.countable_subset (hK.omega_mem hPK) isCountableIn_omega (zfNat_mem_omega j)
  obtain ⟨k, hk⟩ := hrE _ hjK
  obtain ⟨-, -, hR⟩ := pair_mem_pairSep.mp hk
  have hkp : CondLe (r k) (r 0) := by
    clear hk hR
    induction k with
    | zero => exact (le_iff.mp ((treePoset V).le_refl _ hp)).2.2
    | succ k ih => exact (le_iff.mp (hr k).2).2.2.trans ih
  obtain ⟨v, hv, hxv, hrv⟩ := hR (zfNat_mem_omega j) hkp _ (hx j).1 _
    (zfNat_mem_omega (m j)) ((hxe j _).mpr rfl)
  exact ⟨s, hs, .refl hs, v, hv, hj v hxv, hD.down hrv (hsq.trans (hq k).1)⟩

/-- **Preservation.** The poset which destroys all Souslin trees keeps countably compact dense
systems of neighbourhoods. -/
theorem isDenseIn_treePoset {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hc : IsCompactIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (treePoset M.carrier) G) :
    IsDenseIn (M.extend _ hG).carrier T :=
  isDenseIn_extend hG (proper_preserves_aleph1 M _ isProperIn_treePoset hG) hT
    fun _ hD _ hp hl ↦ exists_settled hT h hc hD hp hl

end TopologyByExample.Forcing.SubOstaszewski
