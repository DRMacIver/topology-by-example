/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageTree
public import TopologyByExample.Forcing.CaptureWideModels.WideStageFan
public import TopologyByExample.Forcing.CaptureRank.Boolean
public import TopologyByExample.Forcing.CaptureBranch.Value
public import TopologyByExample.Forcing.CaptureBorelStep.BuildTable

/-!
# Generic assembly, reflection, and concrete `hdecide` for `PairIter`

Mirroring `CaptureBranch/Reflect.lean` and `CapturePure/Reflect.lean` for
pattern-guided extra-vertex iterations `PairIter C B f (insert j j)` (zero
`GuideFixed`, zero `sorry`):

1. `PairIter.reflect_pair`: generic reflection lemma via `eventually_below`
   turning any generic forcing consequence over `(K.stage j hj).poset` into
   a forcing statement in `K.poset` at `ZFSet.pair a (insert (j, e) u)` for
   some `(a, u) ∈ G`.
2. `PairIter.assemble_of_table`: builds an `M`-generic filter on `K.poset`
   from a prefix generic `G` on `I = K.stage j hj` and a tail generic `H` on
   any table-defined second-stage poset `Q` in `M[normFilter I.poset G]`.
3. `PairIter.forces_tablePull`: reflects forcing of `tablePull` back to
   `K.poset` at `ZFSet.pair a (insert (j, e) u)` for some `(a, u) ∈ G`.
4. `PairIter.branch_decide` and `PairIter.fan_decide`: concrete `hdecide`
   witnesses ready to feed directly into
   `WideStageStepDecide.answers_succ_of_decide`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureWide CaptureBorelStep

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {j f U X m : ZFSet.{u}}

namespace PairIter

/-! ### 1. Basic coordinate helpers for `insert j j` -/

/-- `restrict (insert (j, e) u) j = u` for `Valid j u`. -/
theorem res_ins_eq_wsr {u e : ZFSet.{u}} (hu : C.Valid j u) :
    restrict (insert (ZFSet.pair j e) u) j = u := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hz1, l, hl, y, heq⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hz1 with h | h
    · exact (ZFSet.mem_irrefl j (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
    · exact h
  · obtain ⟨l, y, rfl⟩ := hu.fn.1 z hz
    exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hu.bound (mem_dom.mpr ⟨y, hz⟩)⟩

/-- `restrict (insert (j, e) u) l = restrict u l` for `l ∈ j`. -/
theorem res_ins_lt_wsr {u e l : ZFSet.{u}} (hord : ZFSet.IsOrdinal j) (hl : l ∈ j) :
    restrict (insert (ZFSet.pair j e) u) l = restrict u l := by
  refine ZFSet.ext fun z ↦ ?_
  simp only [mem_restrict]
  constructor
  · rintro ⟨hz, k, hk, y, heq⟩
    rcases ZFSet.mem_insert_iff.mp hz with h | h
    · exact (ZFSet.mem_irrefl j
        (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hord.isTransitive l hl hk)).elim
    · exact ⟨h, k, hk, y, heq⟩
  · rintro ⟨hz, k, hk, y, heq⟩
    exact ⟨ZFSet.mem_insert_of_mem _ hz, k, hk, y, heq⟩

/-- Reconstruct `v = insert (j, apply v j) (restrict v j)` when `j ∈ dom v`. -/
theorem eq_ins_app_res_wsr {v : ZFSet.{u}}
    (hv : C.Valid (insert j j) v) (hjv : j ∈ dom v) :
    v = insert (ZFSet.pair j (apply v j)) (restrict v j) := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨l, y, rfl⟩ := hv.fn.1 z hz
    rcases ZFSet.mem_insert_iff.mp (hv.bound (mem_dom.mpr ⟨y, hz⟩)) with hl | hl
    · rw [hl] at hz ⊢
      rw [hv.fn.2 j y (apply v j) hz (pair_apply_mem hv.fn hjv)]
      exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hl⟩)
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact pair_apply_mem hv.fn hjv
    · exact (mem_restrict.mp hz).1

/-- For `v` valid on `insert j j` with `j ∉ dom v`, `restrict v j = v`. -/
theorem res_eq_self_of_not_dom {v : ZFSet.{u}}
    (hv : C.Valid (insert j j) v) (hnj : j ∉ dom v) :
    restrict v j = v := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
  obtain ⟨k, y, rfl⟩ := hv.fn.1 z hz
  have hk : k ∈ dom v := mem_dom.mpr ⟨y, hz⟩
  exact pair_mem_restrict.mpr
    ⟨hz, (ZFSet.mem_insert_iff.mp (hv.bound hk)).resolve_left fun h ↦ hnj (h ▸ hk)⟩

/-- Inserting `(j, e)` below a condition with `j ∉ dom v` strengthens it. -/
theorem le_ins_of_not_dom (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {a b u v e : ZFSet.{u}}
    (hpre : (K.stage j hj).poset.Le (ZFSet.pair a u) (ZFSet.pair b v))
    (he : e ∈ entries M.carrier true) (_hnj : j ∉ dom v) :
    K.poset.Le (ZFSet.pair a (insert (ZFSet.pair j e) u)) (ZFSet.pair b v) := by
  have h1 := (K.stage j hj).le_iff.mp hpre
  have hu := mem_pool.mp h1.2.1
  have hv := mem_pool.mp h1.2.2.2.1
  have hu' := PairStageData.valid_insert_entry_pub (K.sub hj) hu he
  have hv' : C.Valid (insert j j) v :=
    ⟨hv.mem, hv.sub, hv.fn, fun l hl ↦ ZFSet.mem_insert_of_mem _ (hv.bound hl), hv.pattern⟩
  have hord_j : ZFSet.IsOrdinal j := K.ord.mem hj
  refine K.le_iff.mpr ⟨h1.1, mem_pool.mpr hu', h1.2.2.1, mem_pool.mpr hv',
    h1.2.2.2.2.1, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hl)
    exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
  · have hlj : l ∈ j := hv.bound hl
    have hlv := h1.2.2.2.2.2.1 hl
    rw [res_ins_lt_wsr hord_j hlj,
      apply_eq_of_mem hu'.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hu.fn hlv))]
    exact h1.2.2.2.2.2.2 l hl

/-- Monotonicity of inserting `(j, e)` into `u` over a prefix order `Le`. -/
theorem le_ins_of_le_wsr (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {a b u v e₁ e₂ : ZFSet.{u}}
    (hpre : (K.stage j hj).poset.Le (ZFSet.pair a u) (ZFSet.pair b v))
    (he₁ : e₁ ∈ entries M.carrier true) (he₂ : e₂ ∈ entries M.carrier true)
    (htop : PairTest f j a u e₁ e₂) :
    K.poset.Le (ZFSet.pair a (insert (ZFSet.pair j e₁) u))
      (ZFSet.pair b (insert (ZFSet.pair j e₂) v)) := by
  have h1 := (K.stage j hj).le_iff.mp hpre
  have hu := mem_pool.mp h1.2.1
  have hv := mem_pool.mp h1.2.2.2.1
  have hu' := PairStageData.valid_insert_entry_pub (K.sub hj) hu he₁
  have hv' := PairStageData.valid_insert_entry_pub (K.sub hj) hv he₂
  have hord_j : ZFSet.IsOrdinal j := K.ord.mem hj
  refine K.le_iff.mpr ⟨h1.1, mem_pool.mpr hu', h1.2.2.1, mem_pool.mpr hv',
    h1.2.2.2.2.1, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp hl
    rcases ZFSet.mem_insert_iff.mp hy with h | h
    · rw [(ZFSet.pair_inj.mp h).1]; exact mem_dom.mpr ⟨e₁, ZFSet.mem_insert _ _⟩
    · obtain ⟨y', hy'⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, h⟩))
      exact mem_dom.mpr ⟨y', ZFSet.mem_insert_of_mem _ hy'⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp hl
    rcases ZFSet.mem_insert_iff.mp hy with h | h
    · rw [(ZFSet.pair_inj.mp h).1, res_ins_eq_wsr hu,
        apply_eq_of_mem hu'.fn (ZFSet.mem_insert _ _),
        apply_eq_of_mem hv'.fn (ZFSet.mem_insert _ _)]
      exact htop
    · have hlv : l ∈ dom v := mem_dom.mpr ⟨y, h⟩
      have hlj : l ∈ j := hv.bound hlv
      rw [res_ins_lt_wsr hord_j hlj,
        apply_eq_of_mem hu'.fn (ZFSet.mem_insert_of_mem _
          (pair_apply_mem hu.fn (h1.2.2.2.2.2.1 hlv))),
        apply_eq_of_mem hv'.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hv.fn hlv))]
      exact h1.2.2.2.2.2.2 l hlv

/-! ### 2. Generic reflection lemma for `PairIter` -/

/-- Mirroring `CaptureBranch.Link.reflect` and `CaptureIteration.Plan.Link.reflect`:
any event holding in every assembled `K.poset`-generic extending `G` and `e` is
forced in `K.poset` at `ZFSet.pair a (insert (j, e) u)` for some `(a, u) ∈ G`. -/
theorem reflect_pair (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (K.stage j hj).poset G)
    {e T E t : ZFSet.{u}} (he : e ∈ entries M.carrier true)
    (ht : t ∈ M.carrier) (hE : Code K.poset T E)
    (hasm : ∀ a ∈ B.P, ∀ u ∈ C.pool j, ZFSet.pair a u ∈ G →
      ∀ p ∈ K.poset.P,
        (∃ v, p = ZFSet.pair a v ∧ restrict v j = u) →
        K.poset.Le p (ZFSet.pair B.one (insert (ZFSet.pair j e) ∅)) →
        ∃ G_K : Set ZFSet.{u}, IsGeneric K.poset G_K ∧ p ∈ G_K ∧
          ZFSet.pair B.one (insert (ZFSet.pair j e) ∅) ∈ G_K ∧
          Happens E G_K t) :
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧
      CaptureEvents.Forces K.poset E (ZFSet.pair a (insert (ZFSet.pair j e) u)) t := by
  let I := K.stage j hj
  have hjK : j ∈ C.κ := K.sub hj
  let p₀ := ZFSet.pair B.one (insert (ZFSet.pair j e) ∅)
  have hp₀_v : C.Valid (insert j j) (insert (ZFSet.pair j e) ∅) :=
    PairStageData.valid_insert_entry_pub hjK (C.empty_valid j) he
  have hp₀_P : p₀ ∈ K.poset.P := ZFSet.pair_mem_prod.mpr ⟨B.one_mem_P, mem_pool.mpr hp₀_v⟩
  have hp₀_m : p₀ ∈ M.carrier := TransitiveModel.trans K.poset.P_mem hp₀_P
  let Good (q : ZFSet.{u}) : Prop :=
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, q = ZFSet.pair a u ∧
      ∀ p ∈ K.poset.P,
        (∃ b ∈ B.P, ∃ v ∈ C.pool (insert j j), p = ZFSet.pair b v ∧
          b = a ∧ restrict v j = u) →
        K.poset.Le p p₀ → ¬ Refutes K.poset E p t
  have hGood_def : Definable1 M.carrier Good := by
    have _ := B.P_mem; have _ := C.pool_mem I.mem; have _ := C.pool_mem K.mem
    have _ := K.poset.P_mem; have _ := I.mem; have _ := hE.mem
    have hrm_m : ∀ x ∈ M.carrier, restrict x j ∈ M.carrier := fun _ hx ↦ restrict_mem hx I.mem
    have hres_def : Definable2 M.carrier fun u v ↦ u = restrict v j := by
      have h : Definable2 M.carrier fun u v ↦ ∀ z ∈ M.carrier,
          z ∈ u ↔ z ∈ v ∧ ∃ k ∈ j, ∃ y ∈ M.carrier, z = ZFSet.pair k y := by zfdef
      refine h.of_iff fun ρ hρ ↦ ?_
      have hrm := restrict_mem (hρ 1) I.mem
      dsimp only
      rw [internal_ext (hρ 0) hrm]
      exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
        rw [mem_restrict]
        exact and_congr_right fun hzv ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun ⟨_, heq⟩ ↦ heq, fun heq ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, heq ▸ hzv⟩), heq⟩⟩)
    unfold Good; zfdef [hres_def, hrm_m, le_def K.poset, def_refutes K.poset]
  have hgood : ∀ q ∈ G, Good q := by
    intro q hqG
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
    refine ⟨a, ha, u, hu, rfl, ?_⟩
    rintro p hp ⟨b, _, v, _, rfl, rfl, hres_v⟩ hlp hr
    obtain ⟨G_K, hG_K, hpK, -, hHap⟩ := hasm b ha u hu hqG (ZFSet.pair b v) hp ⟨v, rfl, hres_v⟩ hlp
    exact hr.false hE hG_K.toIsFilter hpK hHap
  obtain ⟨q, hqG, hG_ok⟩ := eventually_below hG hGood_def hgood
  obtain ⟨a, ha, u, hu, hq_eq, -⟩ := hG_ok q (hG.subset hqG) (I.poset.le_refl q (hG.subset hqG))
  refine ⟨a, ha, u, hu, hq_eq ▸ hqG, ?_⟩
  by_contra hn
  obtain ⟨p, hp, hlp, hr⟩ := refute_of_not hn
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hp
  have hv_v := mem_pool.mp hv
  have hres_v : restrict v j ∈ C.pool j := mem_pool.mpr (hv_v.cut I.mem)
  have hp_le_I : I.poset.Le (ZFSet.pair b (restrict v j)) (ZFSet.pair a u) := by
    have h1 := K.le_iff.mp hlp
    have hc := h1.2.2.2.2.2.cut hv_v.fn
      (PairStageData.valid_insert_entry_pub hjK (mem_pool.mp hu) he).fn I.ord
    rw [res_ins_eq_wsr (mem_pool.mp hu)] at hc
    exact I.le_iff.mpr ⟨hb, hres_v, ha, hu, h1.2.2.2.2.1, hc⟩
  have hlp0 : K.poset.Le (ZFSet.pair b v) p₀ := by
    have hpre : I.poset.Le (ZFSet.pair a u) (ZFSet.pair B.one ∅) :=
      I.le_iff.mpr ⟨ha, hu, B.one_mem_P, mem_pool.mpr (C.empty_valid j),
        B.le_one a ha, fun _ h ↦ (ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec).elim⟩
    have htop_r := (K.laws j hj).refl ha (mem_pool.mp hu) he
    exact hlp.trans (le_ins_of_le_wsr K hj hpre he he htop_r)
  have hle_q : I.poset.Le (ZFSet.pair b (restrict v j)) q := by
    rw [hq_eq]; exact hp_le_I
  obtain ⟨a', _, u', _, heq', hok'⟩ := hG_ok (ZFSet.pair b (restrict v j)) hp_le_I.mem_left hle_q
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
  exact hok' (ZFSet.pair b v) hp ⟨b, hb, v, hv, rfl, rfl, rfl⟩ hlp0 hr

/-! ### 3. Canonical filter & table-evaluation names in `M[G']` -/

/-- Canonical name for the filter `G` in `M[normFilter P G]`. -/
private def dotUnnorm (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.pairSep (fun c x ↦ ∃ p ∈ P.P, c = check ∅ p ∧ x = normElem P.one p)
    (RandomGuess.checks ∅ P.P) (normPoset P).P

private theorem dotUnnorm_mem (P : ForcingPoset M.carrier) : dotUnnorm P ∈ M.carrier := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have _ := P.P_mem; have _ := P.one_mem
  have hck : Definable2 M.carrier fun c p ↦ c = check ∅ p :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
  have hne : Definable2 M.carrier fun x p ↦ x = normElem P.one p :=
    (by zfdef [hsing] : Definable2 M.carrier fun x p ↦
      (p = P.one ∧ x = ∅) ∨ (p ≠ P.one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p)).of_iff fun ρ hρ ↦ by
      have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
      change (_ ∨ _) ↔ ρ 0 = normElem P.one (ρ 1)
      unfold normElem
      by_cases h1 : ρ 1 = P.one
      · simp [h1]
      · simp [h1, hs_iff]
  exact pairSep_mem (by zfdef [hck, hne]) (RandomGuess.checks_mem (empty_mem _) P.P_mem)
    (normDom_mem P)

private theorem dotUnnorm_isName (P : ForcingPoset M.carrier) :
    IsName (normPoset P).P (dotUnnorm P) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨c, hc, x, hx, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
  obtain ⟨_, _, p, hp, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp hz
  exact ⟨check ∅ p, normElem P.one p, rfl, hx,
    (check_name (normPoset_one P) (TransitiveModel.trans P.P_mem hp)).isName⟩

private theorem val_dotUnnorm {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {x : ZFSet.{u}} :
    x ∈ val (normFilter P G) (dotUnnorm P) ↔ x ∈ G := by
  have hG' := normFilter_generic hG
  have h0 : (∅ : ZFSet.{u}) ∈ normFilter P G := (normPoset_one P) ▸ hG'.one_mem
  rw [Forcing.mem_val]
  constructor
  · rintro ⟨c, q, hcq, hqG, heq⟩
    obtain ⟨_, _, p, hp, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp hcq
    rw [val_check h0] at heq
    obtain ⟨p', hp'G, hp'eq⟩ := hqG
    have heq' : p = p' := normElem_inj (by rw [← hp'eq])
    have hx' : x = p := by simpa using heq.symm
    exact (hx'.trans heq') ▸ hp'G
  · intro hx
    have hp := hG.subset hx
    exact ⟨check ∅ x, normElem P.one x,
      Filling.pair_mem_pairSep.mpr ⟨RandomGuess.mem_checks.mpr ⟨x, hp, rfl⟩,
        mem_normDom.mpr ⟨x, hp, rfl⟩, x, hp, rfl, rfl⟩,
      ⟨x, hx, rfl⟩, val_check h0 x⟩

/-- Direct construction of the evaluated graph `e ↦ val G' (apply X e)` inside `M[G']`. -/
private theorem exists_tableEval_mem {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {X : ZFSet.{u}} (hXm : X ∈ M.carrier)
    (hXname : ∀ e ∈ entries M.carrier true, Name (normPoset P) (apply X e)) :
    ∃ ev ∈ (M.extend _ (normFilter_generic hG)).carrier,
      ∀ e q, ZFSet.pair e q ∈ ev ↔
        e ∈ entries M.carrier true ∧ q = val (normFilter P G) (apply X e) := by
  let Q₀ := normPoset P
  let G' := normFilter P G
  have hG' : IsGeneric Q₀ G' := normFilter_generic hG
  have h0 : Q₀.one = ∅ := normPoset_one P
  have hE := entries_mem (V := M.carrier) true
  have hpair_mem : ∀ e ∈ entries M.carrier true,
      opairName Q₀.one (check ∅ e) (apply X e) ∈ M.carrier := fun e he ↦
    opairName_mem Q₀.one_mem (check_mem (empty_mem _) (TransitiveModel.trans hE he))
      (hXname e he).mem
  have hpair_def : Definable2 M.carrier fun τ e ↦
      τ = opairName Q₀.one (check ∅ e) (apply X e) := by
    have _ := Q₀.one_mem; have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
    have _ := hXm
    have hck : Definable2 M.carrier fun c e ↦ c = check ∅ e :=
      ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hnm : Definable3 M.carrier fun τ c b ↦
        ∀ z ∈ M.carrier, z ∈ τ ↔
          (∃ s ∈ M.carrier, (∀ w ∈ M.carrier, w ∈ s ↔
              w = ZFSet.pair c Q₀.one) ∧ z = ZFSet.pair s Q₀.one) ∨
          (∃ p ∈ M.carrier, (∀ w ∈ M.carrier, w ∈ p ↔
              w = ZFSet.pair c Q₀.one ∨ w = ZFSet.pair b Q₀.one) ∧
            z = ZFSet.pair p Q₀.one) := by zfdef
    have hd : Definable2 M.carrier fun τ e ↦
        ∃ c ∈ M.carrier, ∃ b ∈ M.carrier, c = check ∅ e ∧ b = apply X e ∧
          ∀ z ∈ M.carrier, z ∈ τ ↔
            (∃ s ∈ M.carrier, (∀ w ∈ M.carrier, w ∈ s ↔
                w = ZFSet.pair c Q₀.one) ∧ z = ZFSet.pair s Q₀.one) ∨
            (∃ p ∈ M.carrier, (∀ w ∈ M.carrier, w ∈ p ↔
                w = ZFSet.pair c Q₀.one ∨ w = ZFSet.pair b Q₀.one) ∧
              z = ZFSet.pair p Q₀.one) := by
      zfdef [hck, def_app, app_mem, hnm]
    refine hd.of_iff fun ρ hρ ↦ ?_
    have hcm := check_mem (empty_mem M.carrier) (hρ 1)
    have hbm := apply_mem hXm (hρ 1)
    have hsc : ∀ c ∈ M.carrier, ∀ s ∈ M.carrier,
        (∀ w ∈ M.carrier, w ∈ s ↔ w = ZFSet.pair c Q₀.one) ↔
          s = upairName Q₀.one c c := fun c hc s hs ↦ by
      have hm : upairName Q₀.one c c ∈ M.carrier :=
        upair_mem (pair_mem hc Q₀.one_mem) (pair_mem hc Q₀.one_mem)
      constructor
      · intro h; refine (internal_ext hs hm).mpr fun w hw ↦ ?_
        simp only [upairName, ZFSet.mem_pair, or_self]; exact h w hw
      · intro he w _; rw [he]; simp only [upairName, ZFSet.mem_pair, or_self]
    have hpb : ∀ c ∈ M.carrier, ∀ b ∈ M.carrier, ∀ p ∈ M.carrier,
        (∀ w ∈ M.carrier, w ∈ p ↔ w = ZFSet.pair c Q₀.one ∨ w = ZFSet.pair b Q₀.one) ↔
          p = upairName Q₀.one c b := fun c hc b hb p hp ↦ by
      have hm : upairName Q₀.one c b ∈ M.carrier :=
        upair_mem (pair_mem hc Q₀.one_mem) (pair_mem hb Q₀.one_mem)
      constructor
      · intro h; refine (internal_ext hp hm).mpr fun w hw ↦ ?_
        simp only [upairName, ZFSet.mem_pair]; exact h w hw
      · intro he w _; rw [he]; simp only [upairName, ZFSet.mem_pair]
    constructor
    · rintro ⟨c, hc, b, hb, rfl, rfl, hiff⟩
      have hopm := opairName_mem Q₀.one_mem hc hb
      refine (internal_ext (hρ 0) hopm).mpr fun z hz ↦ ?_
      rw [hiff z hz]
      have : z ∈ opairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1)) ↔
          z = ZFSet.pair (upairName Q₀.one (check ∅ (ρ 1)) (check ∅ (ρ 1))) Q₀.one ∨
          z = ZFSet.pair (upairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1))) Q₀.one := by
        unfold opairName; rw [upairName, ZFSet.mem_pair]
      rw [this]
      constructor
      · rintro (⟨s, hs, hs', rfl⟩ | ⟨p, hp, hp', rfl⟩)
        · left; rw [(hsc _ hcm s hs).mp hs']
        · right; rw [(hpb _ hcm _ hbm p hp).mp hp']
      · rintro (rfl | rfl)
        · left
          have hm : upairName Q₀.one (check ∅ (ρ 1)) (check ∅ (ρ 1)) ∈ M.carrier :=
            upair_mem (pair_mem hcm Q₀.one_mem) (pair_mem hcm Q₀.one_mem)
          exact ⟨_, hm, (hsc _ hcm _ hm).mpr rfl, rfl⟩
        · right
          have hm : upairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1)) ∈ M.carrier :=
            upair_mem (pair_mem hcm Q₀.one_mem) (pair_mem hbm Q₀.one_mem)
          exact ⟨_, hm, (hpb _ hcm _ hbm _ hm).mpr rfl, rfl⟩
    · intro heq
      refine ⟨check ∅ (ρ 1), hcm, apply X (ρ 1), hbm, rfl, rfl, fun z _ ↦ ?_⟩
      rw [show ρ 0 = opairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1)) from heq]
      have : z ∈ opairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1)) ↔
          z = ZFSet.pair (upairName Q₀.one (check ∅ (ρ 1)) (check ∅ (ρ 1))) Q₀.one ∨
          z = ZFSet.pair (upairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1))) Q₀.one := by
        unfold opairName; rw [upairName, ZFSet.mem_pair]
      rw [this]
      constructor
      · rintro (rfl | rfl)
        · left
          have hm : upairName Q₀.one (check ∅ (ρ 1)) (check ∅ (ρ 1)) ∈ M.carrier :=
            upair_mem (pair_mem hcm Q₀.one_mem) (pair_mem hcm Q₀.one_mem)
          exact ⟨_, hm, (hsc _ hcm _ hm).mpr rfl, rfl⟩
        · right
          have hm : upairName Q₀.one (check ∅ (ρ 1)) (apply X (ρ 1)) ∈ M.carrier :=
            upair_mem (pair_mem hcm Q₀.one_mem) (pair_mem hbm Q₀.one_mem)
          exact ⟨_, hm, (hpb _ hcm _ hbm _ hm).mpr rfl, rfl⟩
      · rintro (⟨s, hs, hs', rfl⟩ | ⟨p, hp, hp', rfl⟩)
        · left; rw [(hsc _ hcm s hs).mp hs']
        · right; rw [(hpb _ hcm _ hbm p hp).mp hp']
  have hpair_def_swap : Definable2 M.carrier fun e τ ↦
      τ = opairName Q₀.one (check ∅ e) (apply X e) :=
    (hpair_def.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨W, hWm, hW⟩ :=
    TransitiveModel.replacement_of_definable hpair_def_swap hE fun e he ↦
      ⟨_, ⟨hpair_mem e he, rfl⟩, fun _ ⟨_, h⟩ ↦ h⟩
  have hpair_m_all : ∀ x ∈ M.carrier, opairName Q₀.one (check ∅ x) (apply X x) ∈ M.carrier :=
    fun x hx ↦ opairName_mem Q₀.one_mem (check_mem (empty_mem _) hx) (apply_mem hXm hx)
  let S := ZFSet.sep (fun z ↦ ∃ e ∈ entries M.carrier true,
      z = ZFSet.pair (opairName Q₀.one (check ∅ e) (apply X e)) Q₀.one)
    (ZFSet.prod W {Q₀.one})
  have hS_m : S ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hpair_def, hpair_m_all])
      (prod_mem hWm (singleton_mem Q₀.one_mem))
  have hS_name : IsName Q₀.P S := by
    rw [isName_iff]
    intro z hz
    obtain ⟨_, e, he, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, Q₀.one, rfl, Q₀.one_mem_P,
      opairName_isName Q₀.one_mem_P
        (check_name h0 (TransitiveModel.trans hE he)).isName (hXname e he).isName⟩
  refine ⟨val G' S, ⟨S, hS_m, hS_name, rfl⟩, fun e q ↦ ?_⟩
  rw [Forcing.mem_val]
  constructor
  · rintro ⟨τ, p, hτp, -, heq⟩
    obtain ⟨_, e₀, he₀, hpair⟩ := ZFSet.mem_sep.mp hτp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rw [val_opairName hG'.one_mem, val_check (h0 ▸ hG'.one_mem)] at heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨he₀, rfl⟩
  · rintro ⟨he, rfl⟩
    have hτW : opairName Q₀.one (check ∅ e) (apply X e) ∈ W :=
      (hW _).mpr ⟨hpair_mem e he, e, he, rfl⟩
    exact ⟨opairName Q₀.one (check ∅ e) (apply X e), Q₀.one,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτW, ZFSet.mem_singleton.mpr rfl⟩, e, he, rfl⟩,
      hG'.one_mem, by rw [val_opairName hG'.one_mem, val_check (h0 ▸ hG'.one_mem)]⟩

/-! ### 4. Table-based generic assembly over `I = K.stage j hj` -/

/-- The assembled filter on `K.poset` from a prefix generic `G` on
`I = K.stage j hj` and a second-stage filter `H` on a table-interpreted
forcing `Q` in `M[normFilter I.poset G]`. -/
def tableAssembled (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (G : Set ZFSet.{u}) (X : ZFSet.{u}) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p ∈ K.poset.P | ∃ a ∈ B.P, ∃ v ∈ C.pool (insert j j), p = ZFSet.pair a v ∧
    ZFSet.pair a (restrict v j) ∈ G ∧
    ((j ∈ dom v ∧ val (normFilter (K.stage j hj).poset G) (apply X (apply v j)) ∈ H) ∨
      j ∉ dom v) }

set_option linter.longDeclaration false in
/-- Helper: assembled generic filter on `K.poset` from a prefix generic `G` on
`I = K.stage j hj` and a tail generic `H` on any table-defined forcing `Q` in
`M[normFilter I.poset G]` whose ordering agrees with `PairTest f j`. -/
theorem assemble_of_table (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (K.stage j hj).poset G)
    {X : ZFSet.{u}} (hXm : X ∈ M.carrier)
    (hXname : ∀ e ∈ entries M.carrier true, Name (normPoset (K.stage j hj).poset) (apply X e))
    (Q : ForcingPoset (M.extend _ (normFilter_generic hG)).carrier)
    (hX_mem : ∀ e ∈ entries M.carrier true,
      val (normFilter (K.stage j hj).poset G) (apply X e) ∈ Q.P)
    (hX_le : ∀ {a u e₁ e₂ : ZFSet.{u}}, a ∈ B.P → u ∈ C.pool j →
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      PairTest f j a u e₁ e₂ → ZFSet.pair a u ∈ G →
      Q.Le (val (normFilter (K.stage j hj).poset G) (apply X e₁))
           (val (normFilter (K.stage j hj).poset G) (apply X e₂)))
    (hX_le_iff : ∀ {e₁ e₂ : ZFSet.{u}},
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      Q.Le (val (normFilter (K.stage j hj).poset G) (apply X e₁))
           (val (normFilter (K.stage j hj).poset G) (apply X e₂)) →
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ PairTest f j a u e₁ e₂)
    (hX_onto : ∀ q ∈ Q.P, ∃ e ∈ entries M.carrier true,
      val (normFilter (K.stage j hj).poset G) (apply X e) = q)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsGeneric K.poset (K.tableAssembled hj G X H) := by
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hG' : IsGeneric (normPoset I.poset) G' := normFilter_generic hG
  have hjK : j ∈ C.κ := K.sub hj
  have hsub : K.tableAssembled hj G X H ⊆ K.poset.P := fun _ h ↦ h.1
  have hone : K.poset.one ∈ K.tableAssembled hj G X H := by
    refine ⟨K.poset.one_mem_P, B.one, B.one_mem_P, ∅, mem_pool.mpr (C.empty_valid _), rfl, ?_,
      .inr fun h ↦ by obtain ⟨y, hy⟩ := mem_dom.mp h; exact ZFSet.notMem_empty _ hy⟩
    have : restrict (∅ : ZFSet.{u}) j = ∅ :=
      ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.notMem_empty z (mem_restrict.mp hz).1).elim,
        fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    rw [this]; exact hG.one_mem
  have hup : ∀ {p q}, p ∈ K.tableAssembled hj G X H → q ∈ K.poset.P → K.poset.Le p q →
      q ∈ K.tableAssembled hj G X H := by
    rintro p q ⟨hp, a, ha, v, hv, rfl, hpreG, htop⟩ hq hle
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp hq
    have hv_v := mem_pool.mp hv
    have hw_v := mem_pool.mp hw
    have h1 := K.le_iff.mp hle
    have hpre_le : I.poset.Le (ZFSet.pair a (restrict v j)) (ZFSet.pair b (restrict w j)) :=
      I.le_iff.mpr ⟨ha, mem_pool.mpr (hv_v.cut I.mem), hb, mem_pool.mpr (hw_v.cut I.mem),
        h1.2.2.2.2.1, h1.2.2.2.2.2.cut hv_v.fn hw_v.fn I.ord⟩
    refine ⟨hq, b, hb, w, hw, rfl, hG.upward hpreG hpre_le.mem_right hpre_le, ?_⟩
    by_cases hjw : j ∈ dom w
    · left
      have hjv : j ∈ dom v := h1.2.2.2.2.2.1 hjw
      have hpt := h1.2.2.2.2.2.2 j hjw
      rcases htop with ⟨-, hvH⟩ | hnjv
      · have hev := (ZFSet.pair_mem_prod.mp (hv_v.sub (pair_apply_mem hv_v.fn hjv))).2
        have hew := (ZFSet.pair_mem_prod.mp (hw_v.sub (pair_apply_mem hw_v.fn hjw))).2
        exact ⟨hjw, hH.upward hvH (hX_mem _ hew)
          (hX_le ha (mem_pool.mpr (hv_v.cut I.mem)) hev hew hpt hpreG)⟩
      · exact (hnjv hjv).elim
    · exact .inr hjw
  have hdir : ∀ {p q}, p ∈ K.tableAssembled hj G X H → q ∈ K.tableAssembled hj G X H →
      ∃ r ∈ K.tableAssembled hj G X H, K.poset.Le r p ∧ K.poset.Le r q := by
    rintro p q ⟨hp, a, ha, v, hv, rfl, hpre1, htop1⟩ ⟨hq, b, hb, w, hw, rfl, hpre2, htop2⟩
    have hv_v := mem_pool.mp hv
    have hw_v := mem_pool.mp hw
    obtain ⟨r₀, hr₀G, hr₀1, hr₀2⟩ := hG.directed hpre1 hpre2
    obtain ⟨c, hc, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₀G)
    have hu_v := mem_pool.mp hu
    by_cases hjv : j ∈ dom v
    · by_cases hjw : j ∈ dom w
      · have h1H := (htop1.resolve_right (not_not.mpr hjv)).2
        have h2H := (htop2.resolve_right (not_not.mpr hjw)).2
        have he1 := (ZFSet.pair_mem_prod.mp (hv_v.sub (pair_apply_mem hv_v.fn hjv))).2
        have he2 := (ZFSet.pair_mem_prod.mp (hw_v.sub (pair_apply_mem hw_v.fn hjw))).2
        obtain ⟨q_c, hq_cH, hq1, hq2⟩ := hH.directed h1H h2H
        obtain ⟨e₃, he₃, he₃_eq⟩ := hX_onto q_c (hH.subset hq_cH)
        obtain ⟨a₁, ha₁, u₁, hu₁, h1G, ht1⟩ := hX_le_iff he₃ he1 (he₃_eq.symm ▸ hq1)
        obtain ⟨a₂, ha₂, u₂, hu₂, h2G, ht2⟩ := hX_le_iff he₃ he2 (he₃_eq.symm ▸ hq2)
        obtain ⟨r₃, hr₃G, hr₃0, hr₃1⟩ := hG.directed hr₀G h1G
        obtain ⟨r₄, hr₄G, hr₄3, hr₄2⟩ := hG.directed hr₃G h2G
        obtain ⟨c₄, hc₄, u₄, hu₄, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₄G)
        have hu₄_v := mem_pool.mp hu₄
        have ht1' := (K.laws j hj).mono (I.le_iff.mp (hr₄3.trans hr₃1)).2.2.2.2.1
          hu₄_v (mem_pool.mp hu₁) (I.le_iff.mp (hr₄3.trans hr₃1)).2.2.2.2.2 he₃ he1 ht1
        have ht2' := (K.laws j hj).mono (I.le_iff.mp hr₄2).2.2.2.2.1
          hu₄_v (mem_pool.mp hu₂) (I.le_iff.mp hr₄2).2.2.2.2.2 he₃ he2 ht2
        let v_r := insert (ZFSet.pair j e₃) u₄
        have hvr_v := PairStageData.valid_insert_entry_pub hjK hu₄_v he₃
        refine ⟨ZFSet.pair c₄ v_r, ⟨ZFSet.pair_mem_prod.mpr ⟨hc₄, mem_pool.mpr hvr_v⟩,
          c₄, hc₄, v_r, mem_pool.mpr hvr_v, rfl, (res_ins_eq_wsr hu₄_v).symm ▸ hr₄G,
          .inl ⟨mem_dom.mpr ⟨e₃, ZFSet.mem_insert _ _⟩,
            by rw [apply_eq_of_mem hvr_v.fn (ZFSet.mem_insert _ _), he₃_eq]; exact hq_cH⟩⟩, ?_, ?_⟩
        · rw [eq_ins_app_res_wsr hv_v hjv]
          exact le_ins_of_le_wsr K hj ((hr₄3.trans hr₃0).trans hr₀1) he₃ he1 ht1'
        · rw [eq_ins_app_res_wsr hw_v hjw]
          exact le_ins_of_le_wsr K hj ((hr₄3.trans hr₃0).trans hr₀2) he₃ he2 ht2'
      · have h1H := (htop1.resolve_right (not_not.mpr hjv)).2
        have he1 := (ZFSet.pair_mem_prod.mp (hv_v.sub (pair_apply_mem hv_v.fn hjv))).2
        let v_r := insert (ZFSet.pair j (apply v j)) u
        have hvr_v := PairStageData.valid_insert_entry_pub hjK hu_v he1
        refine ⟨ZFSet.pair c v_r, ⟨ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr hvr_v⟩,
          c, hc, v_r, mem_pool.mpr hvr_v, rfl, (res_ins_eq_wsr hu_v).symm ▸ hr₀G,
          .inl ⟨mem_dom.mpr ⟨apply v j, ZFSet.mem_insert _ _⟩,
            by rw [apply_eq_of_mem hvr_v.fn (ZFSet.mem_insert _ _)]; exact h1H⟩⟩, ?_, ?_⟩
        · rw [eq_ins_app_res_wsr hv_v hjv]
          exact le_ins_of_le_wsr K hj hr₀1 he1 he1 ((K.laws j hj).refl hc hu_v he1)
        · exact le_ins_of_not_dom K hj (res_eq_self_of_not_dom hw_v hjw ▸ hr₀2) he1 hjw
    · by_cases hjw : j ∈ dom w
      · have h2H := (htop2.resolve_right (not_not.mpr hjw)).2
        have he2 := (ZFSet.pair_mem_prod.mp (hw_v.sub (pair_apply_mem hw_v.fn hjw))).2
        let v_r := insert (ZFSet.pair j (apply w j)) u
        have hvr_v := PairStageData.valid_insert_entry_pub hjK hu_v he2
        refine ⟨ZFSet.pair c v_r, ⟨ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr hvr_v⟩,
          c, hc, v_r, mem_pool.mpr hvr_v, rfl, (res_ins_eq_wsr hu_v).symm ▸ hr₀G,
          .inl ⟨mem_dom.mpr ⟨apply w j, ZFSet.mem_insert _ _⟩,
            by rw [apply_eq_of_mem hvr_v.fn (ZFSet.mem_insert _ _)]; exact h2H⟩⟩, ?_, ?_⟩
        · exact le_ins_of_not_dom K hj (res_eq_self_of_not_dom hv_v hjv ▸ hr₀1) he2 hjv
        · rw [eq_ins_app_res_wsr hw_v hjw]
          exact le_ins_of_le_wsr K hj hr₀2 he2 he2 ((K.laws j hj).refl hc hu_v he2)
      · have hu_v' : C.Valid (insert j j) u :=
          ⟨hu_v.mem, hu_v.sub, hu_v.fn, fun l hl ↦ ZFSet.mem_insert_of_mem _ (hu_v.bound hl),
            hu_v.pattern⟩
        have hnj_u : j ∉ dom u := fun h ↦ ZFSet.mem_irrefl j (hu_v.bound h)
        refine ⟨ZFSet.pair c u, ⟨ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr hu_v'⟩,
          c, hc, u, mem_pool.mpr hu_v', rfl, (res_eq_self_of_not_dom hu_v' hnj_u).symm ▸ hr₀G,
          .inr hnj_u⟩, ?_, ?_⟩
        · have h1 := I.le_iff.mp (res_eq_self_of_not_dom hv_v hjv ▸ hr₀1)
          exact K.le_iff.mpr ⟨hc, mem_pool.mpr hu_v', ha, hv, h1.2.2.2.2.1, h1.2.2.2.2.2⟩
        · have h2 := I.le_iff.mp (res_eq_self_of_not_dom hw_v hjw ▸ hr₀2)
          exact K.le_iff.mpr ⟨hc, mem_pool.mpr hu_v', hb, hw, h2.2.2.2.2.1, h2.2.2.2.2.2⟩
  refine ⟨⟨hsub, hone, @hup, @hdir⟩, ?_⟩
  intro D hDm hdense
  have hsubV : M.carrier ⊆ (M.extend _ hG').carrier := subset_genericExtension _ hG'.one_mem
  have hGset_m : val G' (dotUnnorm I.poset) ∈ (M.extend _ hG').carrier :=
    ⟨dotUnnorm I.poset, dotUnnorm_mem I.poset, dotUnnorm_isName I.poset, rfl⟩
  obtain ⟨ev, hev_m, hev_iff⟩ := exists_tableEval_mem hG hXm hXname
  let gset := val G' (dotUnnorm I.poset)
  let D_H := ZFSet.sep (fun q ↦ ∃ e ∈ entries M.carrier true, ZFSet.pair e q ∈ ev ∧
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ gset ∧
      (ZFSet.pair a (insert (ZFSet.pair j e) u) ∈ D ∨ ZFSet.pair a u ∈ D)) Q.P
  have hD_H_m : D_H ∈ (M.extend _ hG').carrier := by
    have _ := hsubV (entries_mem (V := M.carrier) true)
    have _ := hsubV B.P_mem; have _ := hsubV (C.pool_mem I.mem)
    have _ := hsubV I.mem; have _ := hsubV hDm
    have _ := hev_m; have _ := hGset_m
    have hins_def : Definable3 (M.extend _ hG').carrier fun a u e ↦
        ZFSet.pair a (insert (ZFSet.pair j e) u) ∈ D := by
      have h : Definable3 (M.extend _ hG').carrier fun a u e ↦
          ∃ w ∈ (M.extend _ hG').carrier,
            (∀ z ∈ (M.extend _ hG').carrier, z ∈ w ↔ z = ZFSet.pair j e ∨ z ∈ u) ∧
              ZFSet.pair a w ∈ D := by zfdef
      refine h.of_iff fun ρ hρ ↦ ?_
      have hw := insert_mem (pair_mem (hsubV I.mem) (hρ 2)) (hρ 1)
      constructor
      · rintro ⟨w, hwm, hiff, hmem⟩
        have heq : w = insert (ZFSet.pair j (ρ 2)) (ρ 1) :=
          (internal_ext hwm hw).mpr fun z hz ↦ by rw [ZFSet.mem_insert_iff]; exact hiff z hz
        exact heq ▸ hmem
      · intro hmem; exact ⟨_, hw, fun _ _ ↦ ZFSet.mem_insert_iff, hmem⟩
    exact sep_mem_of_definable (by zfdef [hins_def]) Q.P_mem
  have hD_H_dense : Q.IsDense D_H := fun q hq ↦ by
    obtain ⟨e, he, heq⟩ := hX_onto q hq
    let S_e := ZFSet.sep (fun r ↦ ∃ a ∈ B.P, ∃ u ∈ C.pool j, r = ZFSet.pair a u ∧
      ((∃ e' ∈ entries M.carrier true, PairTest f j a u e' e ∧
          ZFSet.pair a (insert (ZFSet.pair j e') u) ∈ D) ∨
        ZFSet.pair a u ∈ D)) I.poset.P
    have hS_e_m : S_e ∈ M.carrier := by
      have _ := B.P_mem; have _ := C.pool_mem I.mem; have _ := entries_mem (V := M.carrier) true
      have _ := TransitiveModel.trans (entries_mem (V := M.carrier) true) he
      have _ := hDm; have _ := I.mem; have _ := K.book
      have hpt_def : Definable3 M.carrier fun a u e' ↦ PairTest f j a u e' e := by
        unfold PairTest
        zfdef [def_app, app_mem]
      have hins_def : Definable3 M.carrier fun a u e' ↦
          ZFSet.pair a (insert (ZFSet.pair j e') u) ∈ D := by
        have h : Definable3 M.carrier fun a u e' ↦
            ∃ w ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ w ↔ z = ZFSet.pair j e' ∨ z ∈ u) ∧
              ZFSet.pair a w ∈ D := by zfdef
        refine h.of_iff fun ρ hρ ↦ ?_
        have hw := insert_mem (pair_mem I.mem (hρ 2)) (hρ 1)
        constructor
        · rintro ⟨w, hwm, hiff, hmem⟩
          have heq' : w = insert (ZFSet.pair j (ρ 2)) (ρ 1) :=
            (internal_ext hwm hw).mpr fun z hz ↦ by rw [ZFSet.mem_insert_iff]; exact hiff z hz
          exact heq' ▸ hmem
        · intro hmem; exact ⟨_, hw, fun _ _ ↦ ZFSet.mem_insert_iff, hmem⟩
      exact sep_mem_of_definable (by zfdef [hpt_def, hins_def]) I.poset.P_mem
    have hS_e_dense : I.poset.IsDense S_e := fun r hr ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hr
      have hu_v := mem_pool.mp hu
      have hp_v := PairStageData.valid_insert_entry_pub hjK hu_v he
      have hp_P : ZFSet.pair a (insert (ZFSet.pair j e) u) ∈ K.poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hp_v⟩
      obtain ⟨p', hp'D, hle⟩ := hdense _ hp_P
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hle.mem_left
      have hv_v := mem_pool.mp hv
      have hres_v : restrict v j ∈ C.pool j := mem_pool.mpr (hv_v.cut I.mem)
      have h1 := K.le_iff.mp hle
      have hpre_le : I.poset.Le (ZFSet.pair b (restrict v j)) (ZFSet.pair a u) := by
        have hc := h1.2.2.2.2.2.cut hv_v.fn hp_v.fn I.ord
        rw [res_ins_eq_wsr hu_v] at hc
        exact I.le_iff.mpr ⟨hb, hres_v, ha, hu, h1.2.2.2.2.1, hc⟩
      by_cases hjv : j ∈ dom v
      · have he' := (ZFSet.pair_mem_prod.mp (hv_v.sub (pair_apply_mem hv_v.fn hjv))).2
        have htop := h1.2.2.2.2.2.2 j (mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩)
        rw [apply_eq_of_mem hp_v.fn (ZFSet.mem_insert _ _)] at htop
        have hveq := eq_ins_app_res_wsr hv_v hjv
        exact ⟨ZFSet.pair b (restrict v j), ZFSet.mem_sep.mpr
          ⟨hpre_le.mem_left, b, hb, restrict v j, hres_v, rfl,
            .inl ⟨apply v j, he', htop, by rwa [← hveq]⟩⟩, hpre_le⟩
      · have hres_eq := res_eq_self_of_not_dom hv_v hjv
        exact ⟨ZFSet.pair b (restrict v j), ZFSet.mem_sep.mpr
          ⟨hpre_le.mem_left, b, hb, restrict v j, hres_v, rfl,
            .inr (by rwa [hres_eq])⟩, hpre_le⟩
    obtain ⟨r, hrG, hrS⟩ := hG.meets_dense S_e hS_e_m hS_e_dense
    obtain ⟨_, a, ha, u, hu, rfl, ⟨e', he', hpt, hpD⟩ | huD⟩ := ZFSet.mem_sep.mp hrS
    · refine ⟨val G' (apply X e'), ZFSet.mem_sep.mpr
        ⟨hX_mem e' he', e', he', (hev_iff _ _).mpr ⟨he', rfl⟩,
          a, ha, u, hu, (val_dotUnnorm hG).mpr hrG, .inl hpD⟩,
        by rw [← heq]; exact hX_le ha hu he' he hpt hrG⟩
    · refine ⟨q, ZFSet.mem_sep.mpr
        ⟨hq, e, he, (hev_iff _ _).mpr ⟨he, heq.symm⟩,
          a, ha, u, hu, (val_dotUnnorm hG).mpr hrG, .inr huD⟩,
        Q.le_refl q hq⟩
  obtain ⟨q, hqH, hqD⟩ := hH.meets_dense D_H hD_H_m hD_H_dense
  obtain ⟨_, e, he, hqev, a, ha, u, hu, hauG', hpD | huD⟩ := ZFSet.mem_sep.mp hqD
  · obtain ⟨-, hqeq⟩ := (hev_iff _ _).mp hqev
    have hu_v := mem_pool.mp hu
    have hv := PairStageData.valid_insert_entry_pub hjK hu_v he
    refine ⟨ZFSet.pair a (insert (ZFSet.pair j e) u),
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hv⟩, a, ha, insert (ZFSet.pair j e) u,
        mem_pool.mpr hv, rfl, (res_ins_eq_wsr hu_v).symm ▸ (val_dotUnnorm hG).mp hauG',
        .inl ⟨mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩, ?_⟩⟩, hpD⟩
    rw [apply_eq_of_mem hv.fn (ZFSet.mem_insert _ _), ← hqeq]; exact hqH
  · have hu_v := mem_pool.mp hu
    have hu_v' : C.Valid (insert j j) u :=
      ⟨hu_v.mem, hu_v.sub, hu_v.fn, fun l hl ↦ ZFSet.mem_insert_of_mem _ (hu_v.bound hl),
        hu_v.pattern⟩
    have hnj_u : j ∉ dom u := fun h ↦ ZFSet.mem_irrefl j (hu_v.bound h)
    exact ⟨ZFSet.pair a u,
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu_v'⟩, a, ha, u, mem_pool.mpr hu_v', rfl,
        (res_eq_self_of_not_dom hu_v' hnj_u).symm ▸ (val_dotUnnorm hG).mp hauG', .inr hnj_u⟩, huD⟩

/-! ### 5. Pullback code and reflection -/

/-- Pull an event `E` on `K.poset` to a table-defined forcing `Q` in `M[G']`. -/
def tablePull (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (K.stage j hj).poset G)
    (Q : ForcingPoset (M.extend _ (normFilter_generic hG)).carrier)
    (X T E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun q t ↦
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧
    ∃ e ∈ entries M.carrier true,
      At E (ZFSet.pair a (insert (ZFSet.pair j e) u)) t ∧
      Q.Le q (val (normFilter (K.stage j hj).poset G) (apply X e))) Q.P T

/-- Helper: definability of the `tablePull` predicate over any transitive model `W`. -/
private theorem tablePull_pred_def {W : Set ZFSet.{u}} [TransitiveModel W]
    {BP CP ENT j gset E QP QL ev : ZFSet.{u}}
    (hBP : BP ∈ W) (hCP : CP ∈ W) (hENT : ENT ∈ W) (hj : j ∈ W)
    (hgset : gset ∈ W) (hE : E ∈ W) (hQP : QP ∈ W) (hQL : QL ∈ W) (hev : ev ∈ W) :
    Definable2 W fun q t ↦
      ∃ a ∈ BP, ∃ u ∈ CP, ZFSet.pair a u ∈ gset ∧
      ∃ e ∈ ENT,
        (∃ w ∈ W, (∀ z ∈ W, z ∈ w ↔ z = ZFSet.pair j e ∨ z ∈ u) ∧
            ZFSet.pair (ZFSet.pair a w) t ∈ E) ∧
        ∃ r ∈ QP, ZFSet.pair e r ∈ ev ∧ ZFSet.pair q r ∈ QL := by
  zfdef

/-- `tablePull` is a valid code in `M[normFilter I.poset G]`. -/
theorem tablePull_code (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (K.stage j hj).poset G)
    {X T E : ZFSet.{u}} (hXm : X ∈ M.carrier)
    (hXname : ∀ e ∈ entries M.carrier true, Name (normPoset (K.stage j hj).poset) (apply X e))
    (Q : ForcingPoset (M.extend _ (normFilter_generic hG)).carrier)
    (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code Q T (K.tablePull hj hG Q X T E) := by
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hG' : IsGeneric (normPoset I.poset) G' := normFilter_generic hG
  have hsubV : M.carrier ⊆ (M.extend _ hG').carrier := subset_genericExtension _ hG'.one_mem
  let gset := val G' (dotUnnorm I.poset)
  have hgset_m : gset ∈ (M.extend _ hG').carrier :=
    ⟨dotUnnorm I.poset, dotUnnorm_mem I.poset, dotUnnorm_isName I.poset, rfl⟩
  obtain ⟨ev, hev_m, hev_iff⟩ := exists_tableEval_mem hG hXm hXname
  have hdef : Definable2 (M.extend _ hG').carrier fun q t ↦
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧
      ∃ e ∈ entries M.carrier true,
        At E (ZFSet.pair a (insert (ZFSet.pair j e) u)) t ∧
        Q.Le q (val G' (apply X e)) := by
    let W := (M.extend _ hG').carrier
    have hd : Definable2 W fun q t ↦
        ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ gset ∧
        ∃ e ∈ entries M.carrier true,
          (∃ w ∈ W, (∀ z ∈ W, z ∈ w ↔ z = ZFSet.pair j e ∨ z ∈ u) ∧
              ZFSet.pair (ZFSet.pair a w) t ∈ E) ∧
          ∃ r ∈ Q.P, ZFSet.pair e r ∈ ev ∧ ZFSet.pair q r ∈ Q.le :=
      tablePull_pred_def (hsubV B.P_mem) (hsubV (C.pool_mem I.mem))
        (hsubV (entries_mem (V := M.carrier) true)) (hsubV I.mem) hgset_m (hsubV hE)
        Q.P_mem Q.le_mem hev_m
    have htrans_ext : ∀ {x y : ZFSet.{u}}, x ∈ W → y ∈ x → y ∈ W :=
      fun hx hy ↦ (M.extend _ hG').model.trans hx hy
    exact hd.of_iff fun ρ hρ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦
      and_congr (val_dotUnnorm hG) (exists_congr fun e ↦ and_congr_right fun he ↦ by
        have hum := htrans_ext (hsubV (C.pool_mem I.mem)) hu
        have hem := htrans_ext (hsubV (entries_mem (V := M.carrier) true)) he
        have hw := insert_mem (pair_mem (hsubV I.mem) hem) hum
        exact and_congr
          ⟨fun ⟨w, hwm, hiff, hmem⟩ ↦
              ((internal_ext hwm hw).mpr fun z hz ↦ by
                rw [ZFSet.mem_insert_iff]; exact hiff z hz) ▸ hmem,
            fun hmem ↦ ⟨_, hw, fun _ _ ↦ ZFSet.mem_insert_iff, hmem⟩⟩
          ⟨fun ⟨r, _, hrev, hle⟩ ↦ ((hev_iff e r).mp hrev).2 ▸ hle,
           fun hle ↦ ⟨_, hle.mem_right, (hev_iff e _).mpr ⟨he, rfl⟩, hle⟩⟩)
  refine Code.of_pred (hsubV hT) hdef ?_
  rintro q₁ _ q₂ _ hle t _ ⟨a, ha, u, hu, hauG, e, he, hat, hqle⟩
  exact ⟨a, ha, u, hu, hauG, e, he, hat, hle.trans hqle⟩

/-- Truth equivalence between `tablePull` in `H` and `E` in `tableAssembled`. -/
theorem happens_tablePull (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (K.stage j hj).poset G)
    (Q : ForcingPoset (M.extend _ (normFilter_generic hG)).carrier)
    {X T E t : ZFSet.{u}} (hE : Code K.poset T E) (ht : t ∈ T)
    (hX_onto : ∀ q ∈ Q.P, ∃ e ∈ entries M.carrier true,
      val (normFilter (K.stage j hj).poset G) (apply X e) = q)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    Happens (K.tablePull hj hG Q X T E) H t ↔ Happens E (K.tableAssembled hj G X H) t := by
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hjK : j ∈ C.κ := K.sub hj
  constructor
  · rintro ⟨q, hqH, hat⟩
    obtain ⟨_, _, a, ha, u, hu, hauG, e, he, hAt, hqle⟩ := Filling.pair_mem_pairSep.mp hat
    have hu_v := mem_pool.mp hu
    have hv := PairStageData.valid_insert_entry_pub hjK hu_v he
    refine ⟨ZFSet.pair a (insert (ZFSet.pair j e) u),
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hv⟩, a, ha, insert (ZFSet.pair j e) u,
        mem_pool.mpr hv, rfl, (res_ins_eq_wsr hu_v).symm ▸ hauG,
        .inl ⟨mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩, ?_⟩⟩, hAt⟩
    rw [apply_eq_of_mem hv.fn (ZFSet.mem_insert _ _)]
    exact hH.upward hqH hqle.mem_right hqle
  · rintro ⟨p, ⟨hp, a, ha, v, hv, rfl, hauG, htop⟩, hAt⟩
    have hv_v := mem_pool.mp hv
    have hu : restrict v j ∈ C.pool j := mem_pool.mpr (hv_v.cut I.mem)
    by_cases hjv : j ∈ dom v
    · have hH_in := (htop.resolve_right (not_not.mpr hjv)).2
      have he := (ZFSet.pair_mem_prod.mp (hv_v.sub (pair_apply_mem hv_v.fn hjv))).2
      have hveq := eq_ins_app_res_wsr hv_v hjv
      refine ⟨val G' (apply X (apply v j)), hH_in,
        Filling.pair_mem_pairSep.mpr ⟨hH.subset hH_in, ht, a, ha, restrict v j, hu, hauG,
          apply v j, he, by rwa [← hveq], Q.le_refl _ (hH.subset hH_in)⟩⟩
    · let q₀ := Q.one
      have hq₀H : q₀ ∈ H := hH.one_mem
      obtain ⟨e, he, heq⟩ := hX_onto q₀ (hH.subset hq₀H)
      have hreq := res_eq_self_of_not_dom hv_v hjv
      have hle_ins := le_ins_of_not_dom K hj
        (I.poset.le_refl (ZFSet.pair a (restrict v j)) (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)) he
        (by rwa [hreq])
      exact ⟨q₀, hq₀H, Filling.pair_mem_pairSep.mpr ⟨hH.subset hq₀H, ht,
        a, ha, restrict v j, hu, hauG, e, he,
        hE.down hle_ins (by rwa [hreq]),
        by rw [heq]; exact Q.le_refl q₀ (hH.subset hq₀H)⟩⟩

/-- General table-based reflection of forcing events from `Q` to `K.poset`. -/
theorem forces_tablePull (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (K.stage j hj).poset G)
    {X T E t e : ZFSet.{u}} (hXm : X ∈ M.carrier)
    (hXname : ∀ e' ∈ entries M.carrier true, Name (normPoset (K.stage j hj).poset) (apply X e'))
    (Q : ForcingPoset (M.extend _ (normFilter_generic hG)).carrier)
    (hX_mem : ∀ e' ∈ entries M.carrier true,
      val (normFilter (K.stage j hj).poset G) (apply X e') ∈ Q.P)
    (hX_le : ∀ {a u e₁ e₂ : ZFSet.{u}}, a ∈ B.P → u ∈ C.pool j →
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      PairTest f j a u e₁ e₂ → ZFSet.pair a u ∈ G →
      Q.Le (val (normFilter (K.stage j hj).poset G) (apply X e₁))
           (val (normFilter (K.stage j hj).poset G) (apply X e₂)))
    (hX_le_iff : ∀ {e₁ e₂ : ZFSet.{u}},
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      Q.Le (val (normFilter (K.stage j hj).poset G) (apply X e₁))
           (val (normFilter (K.stage j hj).poset G) (apply X e₂)) →
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ PairTest f j a u e₁ e₂)
    (hX_onto : ∀ q ∈ Q.P, ∃ e' ∈ entries M.carrier true,
      val (normFilter (K.stage j hj).poset G) (apply X e') = q)
    (he : e ∈ entries M.carrier true)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K.poset T E)
    (hf : CaptureEvents.Forces Q (K.tablePull hj hG Q X T E)
      (val (normFilter (K.stage j hj).poset G) (apply X e)) t) :
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧
      CaptureEvents.Forces K.poset E (ZFSet.pair a (insert (ZFSet.pair j e) u)) t := by
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hG' : IsGeneric (normPoset I.poset) G' := normFilter_generic hG
  have hpull_c := K.tablePull_code hj hG hXm hXname Q hT hE.mem
  have htV : t ∈ (M.extend _ hG').carrier :=
    subset_genericExtension _ hG'.one_mem (TransitiveModel.trans hT ht)
  have htruth := (CaptureEvents.forces_iff (M := M.extend _ hG') hpull_c htV).mp hf
  refine K.reflect_pair hj hG he (TransitiveModel.trans hT ht) hE ?_
  rintro a ha u hu hauG p hp ⟨v, rfl, hres_v⟩ hlp
  have h1 := K.le_iff.mp hlp
  have hv_mem : v ∈ C.pool (insert j j) := (ZFSet.pair_mem_prod.mp (by exact hp)).2
  have hv_v := mem_pool.mp hv_mem
  have hp_v_top := PairStageData.valid_insert_entry_pub (K.sub hj) (C.empty_valid j) he
  have htop_pair : j ∈ dom v ∧ PairTest f j a u (apply v j) e := by
    have hjd := h1.2.2.2.2.2.1 (mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩)
    refine ⟨hjd, ?_⟩
    have := h1.2.2.2.2.2.2 j (mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩)
    rw [hres_v, apply_eq_of_mem hp_v_top.fn (ZFSet.mem_insert _ _)] at this
    exact this
  have hev := (ZFSet.pair_mem_prod.mp (hv_v.sub (pair_apply_mem hv_v.fn htop_pair.1))).2
  have hq_le := hX_le ha hu hev he htop_pair.2 hauG
  obtain ⟨H, hH, hqH⟩ := exists_generic (M.extend _ hG') Q (hX_mem _ hev)
  have heH : val G' (apply X e) ∈ H := hH.upward hqH (hX_mem _ he) hq_le
  have hGK := K.assemble_of_table hj hG hXm hXname Q hX_mem hX_le hX_le_iff hX_onto hH
  refine ⟨K.tableAssembled hj G X H, hGK,
    ⟨hp, a, ha, v, hv_mem, rfl, hres_v.symm ▸ hauG, .inl ⟨htop_pair.1, hqH⟩⟩,
    ⟨hlp.mem_right, B.one, B.one_mem_P, _, mem_pool.mpr hp_v_top, rfl,
      (res_ins_eq_wsr (C.empty_valid j)).symm ▸ hG.one_mem,
      .inl ⟨mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩,
        by rw [apply_eq_of_mem hp_v_top.fn (ZFSet.mem_insert _ _)]; exact heH⟩⟩,
    (K.happens_tablePull hj hG Q hE ht hX_onto hH).mp (htruth H hH heH)⟩

/-! ### 6. Concrete `hdecide` for Case 1 `S` and `L` -/

/-- Concrete `hdecide` premise of `WideStageStepDecide.answers_succ_of_decide`
for a Case 1 Souslin-tree (`S`) row pushed by `PairIter.pushBranch`. -/
theorem branch_decide (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (H : CaptureBranch.Table (normPoset (K.stage j hj).poset) U X)
    (htest_iff : ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔
        ZFSet.pair (normElem (K.stage j hj).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row M.carrier (normPoset (K.stage j hj).poset).P
            (normPoset (K.stage j hj).poset).le X true) :
    ∀ n ∈ C.indices, ∀ G, IsGeneric (K.stage j hj).poset G →
      ∀ T E t, T ∈ M.carrier → t ∈ T → Code K.poset T E →
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset E
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) ∨
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset (opposite K.poset T E)
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) := by
  intro n hn G hG T E t hT ht hE
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hG' : IsGeneric (normPoset I.poset) G' := normFilter_generic hG
  let Q := (H.tree.system hG').poset
  have hX_mem : ∀ e ∈ entries M.carrier true, val G' (apply X e) ∈ Q.P :=
    fun _ he ↦ H.condition hG' he
  have hX_le : ∀ {a u e₁ e₂ : ZFSet.{u}}, a ∈ B.P → u ∈ C.pool j →
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      PairTest f j a u e₁ e₂ → ZFSet.pair a u ∈ G →
      Q.Le (val G' (apply X e₁)) (val G' (apply X e₂)) := by
    intro a u e₁ e₂ ha hu he₁ he₂ hpt hauG
    have hp : ZFSet.pair a u ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
    have hnp := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
    have hr := (htest_iff a ha u hu e₁ he₁ e₂ he₂).mp hpt
    have hsub := (H.row_iff hnp he₁ he₂).mp hr G' hG'
      ⟨ZFSet.pair a u, hauG, rfl⟩
    exact (CaptureBranch.le_order (H.tree.system hG').levels).mpr
      ⟨H.condition hG' he₁, H.condition hG' he₂, hsub⟩
  have hX_le_iff : ∀ {e₁ e₂ : ZFSet.{u}},
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      Q.Le (val G' (apply X e₁)) (val G' (apply X e₂)) →
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ PairTest f j a u e₁ e₂ := by
    intro e₁ e₂ he₁ he₂ hle
    have hsub := ((CaptureBranch.le_order (H.tree.system hG').levels).mp hle).2.2
    obtain ⟨x, hxG', hr⟩ := (H.row_truth hG' he₁ he₂).mp hsub
    obtain ⟨p, hpG, rfl⟩ := hxG'
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hpG)
    exact ⟨a, ha, u, hu, hpG, (htest_iff a ha u hu e₁ he₁ e₂ he₂).mpr hr⟩
  have hX_onto : ∀ q ∈ Q.P, ∃ e ∈ entries M.carrier true, val G' (apply X e) = q :=
    fun _ hq ↦ H.entry hG' hq
  have hT' : T ∈ (M.extend _ hG').carrier := subset_genericExtension _ hG'.one_mem hT
  have hYes := K.tablePull_code hj hG H.mem (fun _ he ↦ H.name he) Q hT hE.mem
  have hN := opposite_code K.poset hT hE.mem
  have hNo := K.tablePull_code hj hG H.mem (fun _ he ↦ H.name he) Q hT hN.mem
  obtain ⟨_, _, panel⟩ := (H.tree.data _ hG').guides
  rcases (H.tree.system hG').decides (panel.family _ hn) hT' hYes ht with
    ⟨q, hq, hm, hf⟩ | ⟨q, hq, hm, hf⟩
  · left
    obtain ⟨ξ, hξ, rfl⟩ := H.tag hG' hn hq hm
    obtain ⟨a, ha, u, hu, hauG, hf'⟩ := K.forces_tablePull hj hG H.mem (fun _ he ↦ H.name he)
      Q hX_mem hX_le hX_le_iff hX_onto ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩) hT ht hE hf
    exact ⟨a, ha, u, hu, hauG, ξ, hξ, hf'⟩
  · right
    obtain ⟨ξ, hξ, rfl⟩ := H.tag hG' hn hq hm
    have hhf_no : CaptureEvents.Forces Q (K.tablePull hj hG Q X T (opposite K.poset T E))
        (val G' (apply X (ZFSet.pair n ξ))) t := by
      refine (CaptureEvents.forces_iff (M := M.extend _ hG') hNo
        (TransitiveModel.trans hT' ht)).mpr fun H_f hHf hqH ↦ ?_
      have hnot := hf.truth (opposite_code Q hT' hYes.mem).mem
        (TransitiveModel.trans hT' ht) hHf hqH
      have hGK := K.assemble_of_table hj hG H.mem (fun _ he ↦ H.name he)
        Q hX_mem hX_le hX_le_iff hX_onto hHf
      exact (K.happens_tablePull hj hG Q hN ht hX_onto hHf).mpr
        ((happens_opposite hT hE hGK ht).mpr fun hpos ↦
          (happens_opposite hT' hYes hHf ht).mp hnot
            ((K.happens_tablePull hj hG Q hE ht hX_onto hHf).mpr hpos))
    obtain ⟨a, ha, u, hu, hauG, hf'⟩ := K.forces_tablePull hj hG H.mem (fun _ he ↦ H.name he)
      Q hX_mem hX_le hX_le_iff hX_onto ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩) hT ht hN hhf_no
    exact ⟨a, ha, u, hu, hauG, ξ, hξ, hf'⟩

/-- Concrete `hdecide` premise of `WideStageStepDecide.answers_succ_of_decide`
for a Laver-fan (`L`) row pushed by `PairIter.pushFan`. -/
theorem fan_decide (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (L : CaptureIteration.Table (normPoset (K.stage j hj).poset) m U X true)
    (htest_iff : ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔
        ZFSet.pair (normElem (K.stage j hj).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row M.carrier (normPoset (K.stage j hj).poset).P
            (normPoset (K.stage j hj).poset).le X true) :
    ∀ n ∈ C.indices, ∀ G, IsGeneric (K.stage j hj).poset G →
      ∀ T E t, T ∈ M.carrier → t ∈ T → Code K.poset T E →
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset E
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) ∨
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset (opposite K.poset T E)
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) := by
  intro n hn G hG T E t hT ht hE
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hG' : IsGeneric (normPoset I.poset) G' := normFilter_generic hG
  let Q := (L.fan.system hG').poset
  have hX_mem : ∀ e ∈ entries M.carrier true, val G' (apply X e) ∈ Q.P := fun e he ↦ by
    obtain ⟨n', hn', ξ', hξ', rfl⟩ := ZFSet.mem_prod.mp he
    exact (L.tree hG' hn' hξ').1
  have hX_le : ∀ {a u e₁ e₂ : ZFSet.{u}}, a ∈ B.P → u ∈ C.pool j →
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      PairTest f j a u e₁ e₂ → ZFSet.pair a u ∈ G →
      Q.Le (val G' (apply X e₁)) (val G' (apply X e₂)) := by
    intro a u e₁ e₂ ha hu he₁ he₂ hpt hauG
    have hp : ZFSet.pair a u ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
    have hnp := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
    have hr := (htest_iff a ha u hu e₁ he₁ e₂ he₂).mp hpt
    have hsub := (L.row_iff hnp he₁ he₂).mp hr G' hG'
      ⟨ZFSet.pair a u, hauG, rfl⟩
    exact (L.fan.system hG').le_iff.mpr ⟨hX_mem e₁ he₁, hX_mem e₂ he₂, hsub⟩
  have hX_le_iff : ∀ {e₁ e₂ : ZFSet.{u}},
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      Q.Le (val G' (apply X e₁)) (val G' (apply X e₂)) →
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ PairTest f j a u e₁ e₂ := by
    intro e₁ e₂ he₁ he₂ hle
    have hsub := ((L.fan.system hG').le_iff.mp hle).2.2
    obtain ⟨x, hxG', hr⟩ := (L.row_truth hG' he₁ he₂).mp hsub
    obtain ⟨p, hpG, rfl⟩ := hxG'
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hpG)
    exact ⟨a, ha, u, hu, hpG, (htest_iff a ha u hu e₁ he₁ e₂ he₂).mpr hr⟩
  have hX_onto : ∀ q ∈ Q.P, ∃ e ∈ entries M.carrier true, val G' (apply X e) = q := by
    intro q hq
    obtain ⟨hql, s, hqs⟩ := (L.fan.system hG').mem_poset.mp hq
    have hs : s ∈ finSeqs ZFSet.omega := hql.2.1 hqs.1
    obtain ⟨k, hk, hmk⟩ := L.numbering.onto s hs
    have hk_l : k ∈ letters M.carrier true := by
      simp only [letters]
      exact omega_subset_aleph1In hk
    obtain ⟨τ, hτ, hτg, hτeq⟩ := L.fan.represent (normPoset_one I.poset) hG' hq
      (hmk.symm ▸ hqs)
    obtain ⟨ξ, hξ, hξeq⟩ := L.indexes.2.2 k hk_l τ hτ hτg
    exact ⟨ZFSet.pair k ξ, (mem_entries (wide := true)).mpr ⟨hk_l, hξ⟩,
      by rw [hξeq, hτeq]⟩
  have hT' : T ∈ (M.extend _ hG').carrier := subset_genericExtension _ hG'.one_mem hT
  have hYes := K.tablePull_code hj hG L.mem (fun _ he ↦ L.name he) Q hT hE.mem
  have hN := opposite_code K.poset hT hE.mem
  have hNo := K.tablePull_code hj hG L.mem (fun _ he ↦ L.name he) Q hT hN.mem
  obtain ⟨q, hq, hqstem, hdec⟩ :=
    CaptureRank.value_decide hYes (TransitiveModel.trans hT' ht) (L.numbering.stem_at n)
  obtain ⟨τ, hτ, hτg, hτeq⟩ := L.fan.represent (normPoset_one I.poset) hG' hq hqstem
  obtain ⟨ξ, hξ, hξeq⟩ := L.indexes.2.2 n hn τ hτ hτg
  have hq_eq : val G' (apply X (ZFSet.pair n ξ)) = q := by rw [hξeq, hτeq]
  rcases hdec with hf | hr
  · left
    obtain ⟨a, ha, u, hu, hauG, hf'⟩ := K.forces_tablePull hj hG L.mem (fun _ he ↦ L.name he)
      Q hX_mem hX_le hX_le_iff hX_onto ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩) hT ht hE
      (hq_eq.symm ▸ hf)
    exact ⟨a, ha, u, hu, hauG, ξ, hξ, hf'⟩
  · right
    have hhf_no : CaptureEvents.Forces Q (K.tablePull hj hG Q X T (opposite K.poset T E))
        (val G' (apply X (ZFSet.pair n ξ))) t := by
      rw [hq_eq]
      refine (CaptureEvents.forces_iff (M := M.extend _ hG') hNo
        (TransitiveModel.trans hT' ht)).mpr fun H_f hHf hqH ↦ ?_
      have hnot := hr.false hYes hHf.toIsFilter hqH
      have hGK := K.assemble_of_table hj hG L.mem (fun _ he ↦ L.name he)
        Q hX_mem hX_le hX_le_iff hX_onto hHf
      exact (K.happens_tablePull hj hG Q hN ht hX_onto hHf).mpr
        ((happens_opposite hT hE hGK ht).mpr fun hpos ↦
          hnot ((K.happens_tablePull hj hG Q hE ht hX_onto hHf).mpr hpos))
    obtain ⟨a, ha, u, hu, hauG, hf'⟩ := K.forces_tablePull hj hG L.mem (fun _ he ↦ L.name he)
      Q hX_mem hX_le hX_le_iff hX_onto ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩) hT ht hN hhf_no
    exact ⟨a, ha, u, hu, hauG, ξ, hξ, hf'⟩

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
