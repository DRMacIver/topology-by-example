/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairDirectSystem
public import TopologyByExample.Forcing.CaptureTheta.PullName

/-!
# Extending `PairIter` and `StepProjData` across identity-projected (`S`) coordinates

When a `PairIter` tower is extended at coordinate `j ∈ C.κ` by a stage-0
comparison row `y₀` (such as a Case 1 Souslin tree step `S` whose comparison
test lives in `I₀.poset` and does not depend on the extra vertices), we pull
the row `y₀` directly along `(g, π)` via

> `PairTest f₁ j a u e e' ↔ PairTest f₀ j (apply g a) (PairIter.mapCond M π u) e e'`.

We prove:
1. `PairIter.pushPullRow`: extends `I₁ : PairIter C B₁ f₁ j` by the pulled row
   `y₁`, satisfying `PairLaw` directly from `I₀`'s `PairLaw` and `S.mono`.
2. `StepProjData.push_id`: extends `StepProjData I₀ I₁ g π` from `j` to
   `insert j j` with `apply π' j = idFunc (entries M.carrier true)` (and
   preserves `onto` on `C.pool`).
3. `PairIter.push_id_generic_iff`: for any `pairBorelTest` row `y₀` over a
   `I₀.poset`-name `μ₀`, evaluating `pullName I₁.poset I₀.poset graph μ₀` at
   `G₁` agrees strictly with evaluating `μ₀` at `projImage I₀.poset graph G₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
  {j f₀ f₁ g π y₀ : ZFSet.{u}}

/-- Helper: `entries M.carrier true` identity function. -/
def idEntries (M : CTM.{u}) : ZFSet.{u} :=
  idFunc (entries M.carrier true)

/-- `idEntries M` belongs to `M.carrier`. -/
theorem idEntries_mem (M : CTM.{u}) : idEntries M ∈ M.carrier :=
  idFunc_mem (entries_mem (V := M.carrier) true)

/-- `idEntries M` is a total function on `entries M.carrier true`. -/
theorem idEntries_isFunc (M : CTM.{u}) :
    ZFSet.IsFunc (entries M.carrier true) (entries M.carrier true) (idEntries M) :=
  (isBijection_idFunc (entries M.carrier true)).1.1

/-- `idEntries M` acts as the identity on `entries M.carrier true`. -/
theorem apply_idEntries {e : ZFSet.{u}} (he : e ∈ entries M.carrier true) :
    apply (idEntries M) e = e :=
  CapturePatterns.System.eval_id he

/-- Extend a coordinate projection map `π` at coordinate `j` by `idEntries M`. -/
def extendProjId (M : CTM.{u}) (π j : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair j (idEntries M)) (restrict π j)

/-- Helper: `extendProjId` is a function when `π` is. -/
private theorem isFunction_extendProjId {π j : ZFSet.{u}} (hfn : IsFunction π) :
    IsFunction (extendProjId M π j) := by
  refine ⟨fun z hz ↦ ?_, fun x v₁ v₂ h₁ h₂ ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨j, idEntries M, rfl⟩
    · exact hfn.1 z (mem_restrict.mp hz).1
  · rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
    rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
    · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
    · exact (ZFSet.mem_irrefl j ((ZFSet.pair_inj.mp h₁).1 ▸ (pair_mem_restrict.mp h₂).2)).elim
    · exact (ZFSet.mem_irrefl j ((ZFSet.pair_inj.mp h₂).1 ▸ (pair_mem_restrict.mp h₁).2)).elim
    · exact hfn.2 x v₁ v₂ (mem_restrict.mp h₁).1 (mem_restrict.mp h₂).1

/-- Evaluating `extendProjId M π j` below `j` agrees with `π` (when `j ⊆ dom π`). -/
theorem apply_extendProjId_lt {π j k : ZFSet.{u}} (hfn : IsFunction π)
    (hdom : k ∈ dom π) (hk : k ∈ j) :
    apply (extendProjId M π j) k = apply π k :=
  apply_eq_of_mem (isFunction_extendProjId hfn)
    (ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨pair_apply_mem hfn hdom, hk⟩))

/-- Evaluating `extendProjId M π j` at `j` returns `idEntries M`. -/
theorem apply_extendProjId_self {π j : ZFSet.{u}} (hfn : IsFunction π) :
    apply (extendProjId M π j) j = idEntries M :=
  apply_eq_of_mem (isFunction_extendProjId hfn) (ZFSet.mem_insert _ _)

/-- Helper: `mapCond` depends only on `apply π k` for `k ∈ dom p`. -/
theorem mapCond_congr {π₁ π₂ p : ZFSet.{u}}
    (h : ∀ k ∈ dom p, apply π₁ k = apply π₂ k) :
    PairIter.mapCond M π₁ p = PairIter.mapCond M π₂ p :=
  ZFSet.ext fun z ↦ by
    simp only [PairIter.mapCond, ZFSet.mem_pairSep]
    refine exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun e' ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    rw [h k hk]

/-- Pull a coordinate row `y₀` from `I₀ : PairIter C B₀ f₀ j` along `StepProjData`. -/
def pullRow (_I₀ : PairIter C B₀ f₀ j) (I₁ : PairIter C B₁ f₁ j)
    (g π y₀ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦
    ∃ a ∈ B₁.P, ∃ u ∈ C.pool j, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
      z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∧
      ZFSet.pair (ZFSet.pair (apply g a) (PairIter.mapCond M π u)) (ZFSet.pair e e') ∈ y₀)
    (ZFSet.prod I₁.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))

/-- Definability of `q = PairIter.mapCond M π p` inside `M.carrier`. -/
theorem def_mapCond {I₀ : PairIter C B₀ f₀ j} {I₁ : PairIter C B₁ f₁ j}
    (S : I₀.StepProjData I₁ g π) :
    Definable2 M.carrier fun q p ↦ p ∈ C.pool j ∧ q = PairIter.mapCond M π p := by
  have _ := C.pool_mem I₁.mem; have _ := S.mem
  have _ := entries_mem (V := M.carrier) true
  have h1 : Definable2 M.carrier fun q p ↦ p ∈ C.pool j ∧
      ∀ z ∈ M.carrier, z ∈ q ↔
        ∃ k ∈ dom p, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair k e' ∧ e' = apply (apply π k) (apply p k) := by
    zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  refine h1.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ ?_
  have hmp := (S.mapCond_valid (mem_pool.mp hp)).1.mem
  exact ⟨fun hall ↦ ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_
        rw [PairIter.mapCond, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun e' ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, And.right⟩
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
          fun h ↦ (hz (TransitiveModel.trans hmp h)).elim⟩,
    fun he z _ ↦ by
      rw [he, PairIter.mapCond, ZFSet.mem_pairSep]
      exact exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun e' ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨And.right, fun h ↦ ⟨hk, h⟩⟩⟩

set_option linter.longDeclaration false in
/-- Extend both `I₀` and `I₁` (plus `StepProjData`) across a stage-0 row `y₀`
with identity coordinate projection `idEntries M`. -/
theorem StepProjData.push_id
    {I₀ : PairIter C B₀ f₀ j} {I₁ : PairIter C B₁ f₁ j}
    (S : I₀.StepProjData I₁ g π) (hπ_fn : IsFunction π) (hπ_dom : j ⊆ dom π)
    (honto : ∀ q ∈ C.pool j, ∃ p ∈ C.pool j, PairIter.mapCond M π p = q)
    (hj : j ∈ C.κ) (hy₀_mem : y₀ ∈ M.carrier)
    (hlaw₀ : PairLaw C B₀ (insert (ZFSet.pair j y₀) (restrict f₀ j)) j) :
    let f₀' := insert (ZFSet.pair j y₀) (restrict f₀ j)
    let y₁ := pullRow I₀ I₁ g π y₀
    let f₁' := insert (ZFSet.pair j y₁) (restrict f₁ j)
    let π' := extendProjId M π j
    ∃ (I₀' : PairIter C B₀ f₀' (insert j j)) (I₁' : PairIter C B₁ f₁' (insert j j)),
      I₀'.StepProjData I₁' g π' ∧
      (∀ q ∈ C.pool (insert j j), ∃ p ∈ C.pool (insert j j), PairIter.mapCond M π' p = q) ∧
      ∀ a ∈ B₁.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
        ∀ e' ∈ entries M.carrier true,
        PairTest f₁' j a u e e' ↔ PairTest f₀' j (apply g a) (PairIter.mapCond M π u) e e' := by
  intro f₀' y₁ f₁' π'
  have hy₁_mem : y₁ ∈ M.carrier := by
    have _ := B₁.P_mem; have _ := C.pool_mem I₁.mem
    have _ := C.pool_mem I₀.mem; have _ := S.base.mem; have _ := hy₀_mem
    have hE := entries_mem (V := M.carrier) true
    have hd_mc := def_mapCond S
    have hdef : Definable1 M.carrier fun z ↦
        ∃ a ∈ B₁.P, ∃ u ∈ C.pool j, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∧
          ∃ v ∈ C.pool j, (u ∈ C.pool j ∧ v = PairIter.mapCond M π u) ∧
          ZFSet.pair (ZFSet.pair (apply g a) v) (ZFSet.pair e e') ∈ y₀ := by
      zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier), hd_mc]
    refine (show y₁ = ZFSet.sep (fun z ↦
        ∃ a ∈ B₁.P, ∃ u ∈ C.pool j, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∧
          ∃ v ∈ C.pool j, (u ∈ C.pool j ∧ v = PairIter.mapCond M π u) ∧
          ZFSet.pair (ZFSet.pair (apply g a) v) (ZFSet.pair e e') ∈ y₀)
        (ZFSet.prod I₁.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
      from ZFSet.ext fun z ↦ by
        simp only [y₁, pullRow, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
          exists_congr fun u ↦ and_congr_right fun hu ↦
          exists_congr fun e ↦ and_congr_right fun _ ↦
          exists_congr fun e' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        exact ⟨fun h ↦ ⟨PairIter.mapCond M π u, mem_pool.mpr (S.mapCond_valid (mem_pool.mp hu)).1,
            ⟨hu, rfl⟩, h⟩,
          fun ⟨_, _, ⟨_, rfl⟩, h⟩ ↦ h⟩) ▸
      sep_mem_of_definable hdef (prod_mem I₁.poset.P_mem (prod_mem hE hE))
  have hmem_y₁ : ∀ {a u e e'}, a ∈ B₁.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (PairTest f₁' j a u e e' ↔ PairTest f₀' j (apply g a) (PairIter.mapCond M π u) e e') := by
    intro a u e e' ha hu he he'
    rw [PairTest, PairTest, apply_insert_restrict_self_pp I₁, apply_insert_restrict_self_pp I₀]
    simp only [y₁, pullRow, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, a₁, _, u₁, _, e₁, _, e₁', _, hp, ht⟩
      obtain ⟨hpu, hee⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpu
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hee
      exact ht
    · intro ht
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        a, ha, u, hu, e, he, e', he', rfl, ht⟩
  have hlaw₁ : PairLaw C B₁ f₁' j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [hmem_y₁ ha (mem_pool.mpr hu) he he]
      exact hlaw₀.refl (apply_mem_codomain S.base.func ha) (S.mapCond_valid hu).1 he
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [hmem_y₁ ha (mem_pool.mpr hu) he he'']
      rw [hmem_y₁ ha (mem_pool.mpr hu) he he'] at h1
      rw [hmem_y₁ ha (mem_pool.mpr hu) he' he''] at h2
      exact hlaw₀.trans (apply_mem_codomain S.base.func ha) (S.mapCond_valid hu).1
        he he' he'' h1 h2
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [hmem_y₁ hab.mem_left (mem_pool.mpr hu) he he']
      rw [hmem_y₁ hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hmu := S.mapCond_valid hu
      have hmv := S.mapCond_valid hv
      have hExt : PairExtends f₀' (apply g a)
          (PairIter.mapCond M π u) (PairIter.mapCond M π v) := by
        refine ⟨by rw [hmu.2.1, hmv.2.1]; exact huv.1, fun k hk ↦ ?_⟩
        rw [hmv.2.1] at hk
        have hkj := hv.bound hk
        have h1' : PairTest f₁ k a (restrict u k) (apply u k) (apply v k) := by
          have := huv.2 k hk
          rwa [PairTest, apply_insert_restrict_lt_pp I₁ hkj] at this
        have h2' := S.mono k hkj a hab.mem_left (restrict u k)
          (mem_pool.mpr (hu.cut (TransitiveModel.trans I₁.mem hkj)))
          (apply u k) (hu.entry (huv.1 hk)) (apply v k) (hv.entry hk) h1'
        rw [PairTest, apply_insert_restrict_lt_pp I₀ hkj, S.mapCond_restrict hu,
          S.apply_mapCond hu (huv.1 hk), S.apply_mapCond hv hk]
        exact h2'
      exact hlaw₀.mono (S.base.mono a hab.mem_left b hab.mem_right hab)
        hmu.1 hmv.1 hExt he he' h1
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hm⟩ := hlaw₀.meet hn hξ hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe : ZFSet.pair n η ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe : ZFSet.pair n ζ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      rw [hmem_y₁ ha hu hζe hξe, hmem_y₁ ha hu hζe hηe]
      exact hm (apply g a) (apply_mem_codomain S.base.func ha)
        (PairIter.mapCond M π u) (mem_pool.mpr (S.mapCond_valid (mem_pool.mp hu)).1)
  let I₀' := I₀.pushLaw hj hy₀_mem hlaw₀
  let I₁' := I₁.pushLaw hj hy₁_mem hlaw₁
  have hmc_lt : ∀ {u : ZFSet.{u}}, C.Valid j u → PairIter.mapCond M π' u = PairIter.mapCond M π u :=
    fun hu ↦ mapCond_congr fun k hk ↦
      apply_extendProjId_lt hπ_fn (hπ_dom (hu.bound hk)) (hu.bound hk)
  have hS'_func : ∀ k ∈ insert j j,
      ZFSet.IsFunc (entries M.carrier true) (entries M.carrier true) (apply π' k) := by
    intro k hk
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    · rw [apply_extendProjId_self hπ_fn]; exact idEntries_isFunc M
    · rw [apply_extendProjId_lt hπ_fn (hπ_dom hk) hk]; exact S.func k hk
  have hS'_pg : ∀ k ∈ insert j j, ∀ n ∈ letters M.carrier true, ∀ ξ ∈ aleph1In M.carrier,
      ∃ ξ' ∈ aleph1In M.carrier,
        apply (apply π' k) (ZFSet.pair n ξ) = ZFSet.pair n ξ' := by
    intro k hk n hn ξ hξ
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    · rw [apply_extendProjId_self hπ_fn]
      exact ⟨ξ, hξ, apply_idEntries (ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩)⟩
    · rw [apply_extendProjId_lt hπ_fn (hπ_dom hk) hk]
      exact S.pres_guide k hk n hn ξ hξ
  have hS'_mem : π' ∈ M.carrier :=
    insert_mem (pair_mem I₁.mem (idEntries_mem M)) (restrict_mem S.mem I₁.mem)
  have hdom_push : ∀ r e : ZFSet.{u}, dom (push j r e) = insert j (dom r) := fun r e ↦
    ZFSet.ext fun k ↦ by
      rw [push, mem_dom, ZFSet.mem_insert_iff, mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases ZFSet.mem_union.mp hy with hy | hy
        · exact .inr ⟨y, hy⟩
        · exact .inl (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1
      · rintro (rfl | ⟨y, hy⟩)
        · exact ⟨e, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩
        · exact ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩
  have hmc_push : ∀ {r e : ZFSet.{u}}, C.Valid j r → e ∈ entries M.carrier true →
      PairIter.mapCond M π' (push j r e) = push j (PairIter.mapCond M π r) e := by
    intro r e hr he
    have hmc_r : C.Valid j (PairIter.mapCond M π r) := (S.mapCond_valid hr).1
    have hpr_v : C.Valid (insert j j) (push j r e) := hr.push hj he
    have hpm_v : C.Valid (insert j j) (push j (PairIter.mapCond M π r) e) := hmc_r.push hj he
    have hmc_fn : IsFunction (PairIter.mapCond M π' (push j r e)) :=
      ⟨fun z hz ↦ by
          obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦
          (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
            (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
    have hdom_mc : dom (PairIter.mapCond M π' (push j r e)) = dom (push j r e) :=
      ZFSet.ext fun k ↦ by
        rw [mem_dom]; constructor
        · rintro ⟨_, hk⟩; exact (Filling.pair_mem_pairSep.mp hk).1
        · intro hk
          have hke := hpr_v.entry hk
          exact ⟨apply (apply π' k) (apply (push j r e) k),
            Filling.pair_mem_pairSep.mpr
              ⟨hk, apply_mem_codomain (hS'_func k (hpr_v.bound hk)) hke, hk, rfl⟩⟩
    have hdom_eq : dom (PairIter.mapCond M π' (push j r e)) =
        dom (push j (PairIter.mapCond M π r) e) := by
      rw [hdom_mc, hdom_push, hdom_push, (S.mapCond_valid hr).2.1]
    have hval : ∀ k ∈ dom (push j r e),
        apply (PairIter.mapCond M π' (push j r e)) k =
          apply (push j (PairIter.mapCond M π r) e) k := fun k hkp ↦ by
      have happ_l : apply (PairIter.mapCond M π' (push j r e)) k =
          apply (apply π' k) (apply (push j r e) k) :=
        apply_eq_of_mem hmc_fn (Filling.pair_mem_pairSep.mpr
          ⟨hkp, apply_mem_codomain (hS'_func k (hpr_v.bound hkp)) (hpr_v.entry hkp), hkp, rfl⟩)
      rw [happ_l]
      rw [hdom_push] at hkp
      rcases ZFSet.mem_insert_iff.mp hkp with rfl | hkr
      · rw [apply_extendProjId_self hπ_fn, push_apply hr hj he, push_apply hmc_r hj he,
          apply_idEntries he]
      · have hkj : k ∈ j := hr.bound hkr
        rw [apply_extendProjId_lt hπ_fn (hπ_dom hkj) hkj]
        have hap1 : apply (push j r e) k = apply r k := by
          rw [← apply_restrict hpr_v.fn
            (by rw [hdom_push]; exact ZFSet.mem_insert_of_mem _ hkr) hkj, push_cut hr]
        have hap2 : apply (push j (PairIter.mapCond M π r) e) k =
            apply (PairIter.mapCond M π r) k := by
          rw [← apply_restrict hpm_v.fn
            (by rw [hdom_push, (S.mapCond_valid hr).2.1]; exact ZFSet.mem_insert_of_mem _ hkr) hkj,
            push_cut hmc_r]
        rw [hap1, hap2, S.apply_mapCond hr hkr]
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨k, y, rfl⟩ := hmc_fn.1 z hz
      have hkm : k ∈ dom (PairIter.mapCond M π' (push j r e)) := mem_dom.mpr ⟨y, hz⟩
      have hkp : k ∈ dom (push j r e) := hdom_mc ▸ hkm
      have hkr : k ∈ dom (push j (PairIter.mapCond M π r) e) := hdom_eq ▸ hkm
      rw [← apply_eq_of_mem hmc_fn hz, hval k hkp]
      exact pair_apply_mem hpm_v.fn hkr
    · obtain ⟨k, y, rfl⟩ := hpm_v.fn.1 z hz
      have hkr : k ∈ dom (push j (PairIter.mapCond M π r) e) := mem_dom.mpr ⟨y, hz⟩
      have hkm : k ∈ dom (PairIter.mapCond M π' (push j r e)) := hdom_eq.symm ▸ hkr
      have hkp : k ∈ dom (push j r e) := hdom_mc ▸ hkm
      rw [← apply_eq_of_mem hpm_v.fn hz, ← hval k hkp]
      exact pair_apply_mem hmc_fn hkm
  have hmc_eq_any : ∀ {p : ZFSet.{u}}, C.Valid (insert j j) p →
      PairIter.mapCond M π' p = by
        classical
        exact if j ∈ dom p then push j (PairIter.mapCond M π (restrict p j)) (apply p j)
          else PairIter.mapCond M π (restrict p j) := by
    intro p hp
    classical
    by_cases hjp : j ∈ dom p
    · simp only [hjp, ↓reduceIte]
      have hpe : p = push j (restrict p j) (apply p j) := by
        ext z; rw [push, ZFSet.mem_union, ZFSet.mem_singleton, mem_restrict]; constructor
        · intro hz
          obtain ⟨k, y, rfl⟩ := hp.fn.1 z hz
          have hki := hp.bound (mem_dom.mpr ⟨y, hz⟩)
          rcases ZFSet.mem_insert_iff.mp hki with rfl | hkj
          · exact .inr (by rw [apply_eq_of_mem hp.fn hz])
          · exact .inl ⟨hz, k, hkj, y, rfl⟩
        · rintro (⟨hz, _⟩ | rfl)
          · exact hz
          · exact pair_apply_mem hp.fn hjp
      conv_lhs => rw [hpe]
      exact hmc_push (hp.cut I₁.mem) (hp.entry hjp)
    · simp only [hjp, ↓reduceIte]
      have hpe : restrict p j = p := ZFSet.ext fun z ↦
        ⟨fun h ↦ (mem_restrict.mp h).1, fun hz ↦ by
          obtain ⟨k, y, rfl⟩ := hp.fn.1 z hz
          have hk := mem_dom.mpr ⟨y, hz⟩
          have hkj := (ZFSet.mem_insert_iff.mp (hp.bound hk)).resolve_left fun he ↦ hjp (he ▸ hk)
          exact pair_mem_restrict.mpr ⟨hz, hkj⟩⟩
      rw [hpe]; exact hmc_lt (hpe ▸ hp.cut I₁.mem)
  refine ⟨I₀', I₁', ?_, ?_, fun a ha u hu e he e' he' ↦ hmem_y₁ ha hu he he'⟩
  · exact {
      base := S.base
      mem := hS'_mem
      func := hS'_func
      pres_guide := hS'_pg
      mono := fun k hk a ha u hu e he e' he' ht ↦ by
        rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
        · rw [apply_extendProjId_self hπ_fn, apply_idEntries he, apply_idEntries he',
            hmc_lt (mem_pool.mp hu)]
          exact (hmem_y₁ ha hu he he').mp ht
        · rw [PairTest, apply_insert_restrict_lt_pp I₁ hk] at ht
          rw [PairTest, apply_insert_restrict_lt_pp I₀ hk,
            apply_extendProjId_lt hπ_fn (hπ_dom hk) hk,
            hmc_lt ((mem_pool.mp hu).mono fun _ h ↦ I₁.ord.isTransitive k hk h)]
          exact S.mono k hk a ha u hu e he e' he' ht
      lift_cond := fun a ha p hp b₀ hb₀ q hq hle ↦ by
        have hpv := mem_pool.mp hp
        have hqv := mem_pool.mp hq
        have hpr_v := hpv.cut I₁.mem
        have hqr_v := hqv.cut I₀.mem
        obtain ⟨_, _, _, _, hb₀ga, hqp⟩ := I₀'.le_iff.mp hle
        have hle_j : I₀.poset.Le (ZFSet.pair b₀ (restrict q j))
            (ZFSet.pair (apply g a) (PairIter.mapCond M π (restrict p j))) := by
          refine I₀.le_iff.mpr ⟨hb₀, mem_pool.mpr hqr_v, apply_mem_codomain S.base.func ha,
            mem_pool.mpr (S.mapCond_valid hpr_v).1, hb₀ga, ?_⟩
          have hmc_fn_p : IsFunction (PairIter.mapCond M π' p) :=
            ⟨fun z hz ↦ by
                obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
              fun _ _ _ h1 h2 ↦
                (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
                  (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
          have hcut := hqp.cut hqv.fn hmc_fn_p I₀.ord
          have hres_mc : restrict (PairIter.mapCond M π' p) j =
              PairIter.mapCond M π (restrict p j) := by
            rw [hmc_eq_any hpv]
            classical
            by_cases hjp : j ∈ dom p
            · simp only [hjp, ↓reduceIte, push_cut (S.mapCond_valid hpr_v).1]
            · simp only [hjp, ↓reduceIte]
              have hmv := (S.mapCond_valid hpr_v).1
              exact ZFSet.ext fun z ↦ ⟨fun h ↦ (mem_restrict.mp h).1, fun hz ↦ by
                obtain ⟨k, y, rfl⟩ := hmv.fn.1 z hz
                exact pair_mem_restrict.mpr ⟨hz, hmv.bound (mem_dom.mpr ⟨y, hz⟩)⟩⟩
          rw [hres_mc] at hcut
          exact (pairExtends_congr_lt (fun k hk ↦ apply_insert_restrict_lt_pp I₀ hk)
            (S.mapCond_valid hpr_v).1).mp hcut
        obtain ⟨c, hc, r, hr, hcr_ap, hcr_b₀q⟩ :=
          S.lift_cond a ha (restrict p j) (mem_pool.mpr hpr_v) b₀ hb₀
            (restrict q j) (mem_pool.mpr hqr_v) hle_j
        have hr_v := mem_pool.mp hr
        obtain ⟨_, _, _, _, hca, hr_ext_p⟩ := I₁.le_iff.mp hcr_ap
        obtain ⟨_, _, _, _, hgc_b₀, hr_ext_q⟩ := I₀.le_iff.mp hcr_b₀q
        have hdom_mc_p : dom (PairIter.mapCond M π' p) = dom p := ZFSet.ext fun k ↦ by
          rw [mem_dom]; constructor
          · rintro ⟨_, hk⟩; exact (Filling.pair_mem_pairSep.mp hk).1
          · intro hk
            exact ⟨apply (apply π' k) (apply p k), Filling.pair_mem_pairSep.mpr
              ⟨hk, apply_mem_codomain (hS'_func k (hpv.bound hk)) (hpv.entry hk), hk, rfl⟩⟩
        have hmk : ∀ (e_val : ZFSet.{u}), e_val ∈ entries M.carrier true →
            (∀ hjp : j ∈ dom p, PairTest f₁' j c r e_val (apply p j)) →
            (∀ hjq : j ∈ dom q,
              PairTest f₀' j (apply g c) (PairIter.mapCond M π r) e_val (apply q j)) →
            ∃ r' ∈ C.pool (insert j j),
              I₁'.poset.Le (ZFSet.pair c r') (ZFSet.pair a p) ∧
              I₀'.poset.Le (ZFSet.pair (apply g c) (PairIter.mapCond M π' r'))
                (ZFSet.pair b₀ q) := by
          intro e_val he_val htp htq
          let r' := push j r e_val
          have hr'_v : C.Valid (insert j j) r' := hr_v.push hj he_val
          have hmc_r' : PairIter.mapCond M π' r' = push j (PairIter.mapCond M π r) e_val :=
            hmc_push hr_v he_val
          have hmc_r'_v : C.Valid (insert j j) (PairIter.mapCond M π' r') :=
            hmc_r' ▸ (S.mapCond_valid hr_v).1.push hj he_val
          refine ⟨r', mem_pool.mpr hr'_v, ?_, ?_⟩
          · refine I₁'.le_iff.mpr ⟨hc, mem_pool.mpr hr'_v, ha, hp, hca,
              fun k hk ↦ ?_, fun k hk ↦ ?_⟩
            · rw [hdom_push]
              rcases ZFSet.mem_insert_iff.mp (hpv.bound hk) with rfl | hkj
              · exact ZFSet.mem_insert _ _
              · exact ZFSet.mem_insert_of_mem _ (hr_ext_p.1
                  (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩))
            · rcases ZFSet.mem_insert_iff.mp (hpv.bound hk) with rfl | hkj
              · rw [push_cut hr_v, push_apply hr_v hj he_val]; exact htp hk
              · rw [PairTest, apply_insert_restrict_lt_pp I₁ hkj]
                have hres : restrict r' k = restrict r k := by
                  rw [show restrict r' k = restrict (restrict r' j) k from ZFSet.ext fun z ↦ by
                    rw [mem_restrict, mem_restrict]
                    constructor
                    · rintro ⟨h, l, hl, y, he⟩
                      exact ⟨he ▸ pair_mem_restrict.mpr ⟨he ▸ h, I₁.ord.isTransitive k hkj hl⟩,
                        l, hl, y, he⟩
                    · rintro ⟨h, rest⟩
                      exact ⟨(mem_restrict.mp h).1, rest⟩, push_cut hr_v]
                have hap : apply r' k = apply r k := by
                  rw [← apply_restrict hr'_v.fn (by
                    rw [hdom_push]; exact ZFSet.mem_insert_of_mem _ (hr_ext_p.1
                      (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩))) hkj,
                    push_cut hr_v]
                rw [hres, hap]
                have := hr_ext_p.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
                rwa [apply_restrict hpv.fn hk hkj] at this
          · refine I₀'.le_iff.mpr ⟨apply_mem_codomain S.base.func hc, mem_pool.mpr hmc_r'_v,
              hb₀, hq, hgc_b₀, fun k hk ↦ ?_, fun k hk ↦ ?_⟩
            · rw [hmc_r', hdom_push]
              rcases ZFSet.mem_insert_iff.mp (hqv.bound hk) with rfl | hkj
              · exact ZFSet.mem_insert _ _
              · exact ZFSet.mem_insert_of_mem _ (hr_ext_q.1
                  (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩))
            · rcases ZFSet.mem_insert_iff.mp (hqv.bound hk) with rfl | hkj
              · rw [hmc_r', push_cut (S.mapCond_valid hr_v).1,
                  push_apply (S.mapCond_valid hr_v).1 hj he_val]; exact htq hk
              · rw [PairTest, apply_insert_restrict_lt_pp I₀ hkj, hmc_r']
                have hres : restrict (push j (PairIter.mapCond M π r) e_val) k =
                    restrict (PairIter.mapCond M π r) k := by
                  rw [show restrict (push j (PairIter.mapCond M π r) e_val) k =
                      restrict (restrict (push j (PairIter.mapCond M π r) e_val) j) k from
                    ZFSet.ext fun z ↦ by
                      rw [mem_restrict, mem_restrict]
                      constructor
                      · rintro ⟨h, l, hl, y, he⟩
                        exact ⟨he ▸ pair_mem_restrict.mpr ⟨he ▸ h, I₀.ord.isTransitive k hkj hl⟩,
                          l, hl, y, he⟩
                      · rintro ⟨h, rest⟩
                        exact ⟨(mem_restrict.mp h).1, rest⟩,
                    push_cut (S.mapCond_valid hr_v).1]
                have hap : apply (push j (PairIter.mapCond M π r) e_val) k =
                    apply (PairIter.mapCond M π r) k := by
                  rw [← apply_restrict (hmc_r' ▸ hmc_r'_v.fn) (by
                    rw [hdom_push]; exact ZFSet.mem_insert_of_mem _ (hr_ext_q.1
                      (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩))) hkj,
                    push_cut (S.mapCond_valid hr_v).1]
                rw [hres, hap]
                have := hr_ext_q.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
                rwa [apply_restrict hqv.fn hk hkj] at this
        by_cases hjq : j ∈ dom q
        · obtain ⟨r', hr', h1, h2⟩ := hmk (apply q j) (hqv.entry hjq)
            (fun hjp ↦ by
              rw [hmem_y₁ hc hr (hqv.entry hjq) (hpv.entry hjp)]
              have hqp_j := hqp.2 j (hdom_mc_p.symm ▸ hjp)
              have hmc_eq := hmc_eq_any hpv
              classical
              simp only [hjp, ↓reduceIte] at hmc_eq
              rw [hmc_eq, push_apply (S.mapCond_valid hpr_v).1 hj (hpv.entry hjp)] at hqp_j
              exact hlaw₀.mono hgc_b₀ (S.mapCond_valid hr_v).1 hqr_v
                ((pairExtends_congr_lt (fun k hk ↦ apply_insert_restrict_lt_pp I₀ hk)
                  hqr_v).mpr hr_ext_q)
                (hqv.entry hjq) (hpv.entry hjp) hqp_j)
            (fun _ ↦ hlaw₀.refl (apply_mem_codomain S.base.func hc)
              (S.mapCond_valid hr_v).1 (hqv.entry hjq))
          exact ⟨c, hc, r', hr', h1, h2⟩
        · by_cases hjp : j ∈ dom p
          · exfalso; exact hjq (hqp.1 (hdom_mc_p.symm ▸ hjp))
          · have hr_i : r ∈ C.pool (insert j j) :=
              mem_pool.mpr (hr_v.mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
            have hmc_eq_r : PairIter.mapCond M π' r = PairIter.mapCond M π r := hmc_lt hr_v
            refine ⟨c, hc, r, hr_i,
              I₁'.le_iff.mpr ⟨hc, hr_i, ha, hp, hca,
                fun k hk ↦ by
                  have hkj := (ZFSet.mem_insert_iff.mp (hpv.bound hk)).resolve_left
                    fun he ↦ hjp (he ▸ hk)
                  exact hr_ext_p.1 (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩),
                fun k hk ↦ by
                  have hkj := (ZFSet.mem_insert_iff.mp (hpv.bound hk)).resolve_left
                    fun he ↦ hjp (he ▸ hk)
                  rw [PairTest, apply_insert_restrict_lt_pp I₁ hkj]
                  have := hr_ext_p.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
                  rwa [apply_restrict hpv.fn hk hkj] at this⟩,
              I₀'.le_iff.mpr ⟨apply_mem_codomain S.base.func hc,
                hmc_eq_r ▸ mem_pool.mpr ((S.mapCond_valid hr_v).1.mono fun _ h ↦
                  ZFSet.mem_insert_of_mem _ h),
                hb₀, hq, hgc_b₀,
                fun k hk ↦ by
                  have hkj := (ZFSet.mem_insert_iff.mp (hqv.bound hk)).resolve_left
                    fun he ↦ hjq (he ▸ hk)
                  rw [hmc_eq_r]
                  exact hr_ext_q.1 (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩),
                fun k hk ↦ by
                  have hkj := (ZFSet.mem_insert_iff.mp (hqv.bound hk)).resolve_left
                    fun he ↦ hjq (he ▸ hk)
                  rw [PairTest, apply_insert_restrict_lt_pp I₀ hkj, hmc_eq_r]
                  have := hr_ext_q.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
                  rwa [apply_restrict hqv.fn hk hkj] at this⟩⟩ }
  · intro q hq
    have hqv := mem_pool.mp hq
    obtain ⟨p₀, hp₀, hmp₀⟩ := honto (restrict q j) (mem_pool.mpr (hqv.cut I₀.mem))
    by_cases hjq : j ∈ dom q
    · refine ⟨push j p₀ (apply q j), mem_pool.mpr ((mem_pool.mp hp₀).push hj (hqv.entry hjq)), ?_⟩
      rw [hmc_push (mem_pool.mp hp₀) (hqv.entry hjq), hmp₀]
      ext z; rw [push, ZFSet.mem_union, ZFSet.mem_singleton, mem_restrict]; constructor
      · rintro (⟨hz, _⟩ | rfl)
        · exact hz
        · exact pair_apply_mem hqv.fn hjq
      · intro hz
        obtain ⟨k, y, rfl⟩ := hqv.fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp (hqv.bound (mem_dom.mpr ⟨y, hz⟩)) with rfl | hkj
        · exact .inr (by rw [apply_eq_of_mem hqv.fn hz])
        · exact .inl ⟨hz, k, hkj, y, rfl⟩
    · have hqe : restrict q j = q := ZFSet.ext fun z ↦
        ⟨fun h ↦ (mem_restrict.mp h).1, fun hz ↦ by
          obtain ⟨k, y, rfl⟩ := hqv.fn.1 z hz
          have hk := mem_dom.mpr ⟨y, hz⟩
          have hkj := (ZFSet.mem_insert_iff.mp (hqv.bound hk)).resolve_left fun he ↦ hjq (he ▸ hk)
          exact pair_mem_restrict.mpr ⟨hz, hkj⟩⟩
      refine ⟨p₀, mem_pool.mpr ((mem_pool.mp hp₀).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h), ?_⟩
      rw [hmc_lt (mem_pool.mp hp₀), hmp₀, hqe]

end TopologyByExample.Forcing.CaptureWideModels
