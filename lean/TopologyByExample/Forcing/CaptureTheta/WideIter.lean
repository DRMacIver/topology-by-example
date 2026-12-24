/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DirectLimitClosure
public import TopologyByExample.Forcing.CaptureIteration.Projection
public import TopologyByExample.Forcing.CaptureWide.Limit

/-!
# Bridging wide `CaptureIteration.Plan` iterations with `DirectSystem`

We connect `CaptureIteration.Plan M.carrier true` (which supplies
`CaptureWide.Safe`, `CaptureWide.coverage`, and `CaptureWide.limit_ccc`)
with `CaptureTheta.DirectSystem` (which supplies `DirectLimitClosure` and
`CaptureWideModels.Endpoints.realised_qset_noTree_of_directSystem`):

1. `Iter.pushLaw`: extends any `J : C.Iter f j` (`j ∈ C.κ`) by a single row
   `y` satisfying `C.Law (insert (ZFSet.pair j y) (restrict f j)) j`.
2. `law_of_preorder_row`: builds a `C.Law` row from any reflexive, transitive,
   monotonic, meet-closed triple relation on `entries M.carrier true`.
3. `rowOfTree`: builds the comparison row for a Case 1 Souslin-tree coordinate
   indexed by `aleph1In M.carrier`, satisfying `C.Law` with `meet` witnessed
   by `ζ := ∅`.
4. `directSystemOfIter`: turns any `I : C.Iter f δ` over a nonempty ordinal
   `δ ∈ M.carrier` (`∅ ∈ δ`) into a `CaptureTheta.DirectSystem M δ` whose
   stages are `(I.stage i hi).poset` and whose transition embeddings are
   `Iter.inclusion`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {f g δ i j k p q r y u e e' e'' n ξ η : ZFSet.{u}}

/-! ### 1. Extending a `Plan.Iter` by a single `Law`-satisfying row -/

/-- Inserting a new value at `j` above a restriction to `j` stays functional. -/
private theorem isFunction_insert_restrict (J : C.Iter f j) (y : ZFSet.{u}) :
    IsFunction (insert (ZFSet.pair j y) (restrict f j)) := by
  refine ⟨fun z hz ↦ ?_, fun a b c h₁ h₂ ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | h
    · exact ⟨j, y, rfl⟩
    · exact (isFunction_restrict J.fn).1 z h
  · rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
    rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
    · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
    · obtain ⟨_, a', ha', b', hb'⟩ := mem_restrict.mp h₂
      have he1 := (ZFSet.pair_inj.mp h₁).1
      have he2 := (ZFSet.pair_inj.mp hb').1
      have hjmem : j ∈ j := by
        have hja : j = a' := he1.symm.trans he2
        exact hja ▸ ha'
      exact (ZFSet.mem_asymm hjmem hjmem).elim
    · obtain ⟨_, a', ha', b', hb'⟩ := mem_restrict.mp h₁
      have he1 := (ZFSet.pair_inj.mp h₂).1
      have he2 := (ZFSet.pair_inj.mp hb').1
      have hjmem : j ∈ j := by
        have hja : j = a' := he1.symm.trans he2
        exact hja ▸ ha'
      exact (ZFSet.mem_asymm hjmem hjmem).elim
    · exact (isFunction_restrict J.fn).2 a b c h₁ h₂

/-- Agreement of `insert (ZFSet.pair j y) (restrict f j)` with `f` strictly below `j`. -/
theorem apply_insert_restrict_lt (J : C.Iter f j) {k : ZFSet.{u}} (hk : k ∈ j) :
    apply (insert (ZFSet.pair j y) (restrict f j)) k = apply f k := by
  have hpair : ZFSet.pair k (apply f k) ∈ insert (ZFSet.pair j y) (restrict f j) :=
    ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨pair_apply_mem J.fn (J.domain hk), hk⟩)
  exact apply_eq_of_mem (isFunction_insert_restrict J y) hpair

/-- Evaluation of `insert (ZFSet.pair j y) (restrict f j)` at `j` itself equals `y`. -/
theorem apply_insert_restrict_self (J : C.Iter f j) :
    apply (insert (ZFSet.pair j y) (restrict f j)) j = y :=
  apply_eq_of_mem (isFunction_insert_restrict J y) (ZFSet.mem_insert _ _)

/-- Extend a valid `C.Iter f j` by one coordinate `j ∈ C.κ` using any row
`y ∈ M.carrier` that satisfies `C.Law` at `j`. -/
theorem iter_pushLaw (J : C.Iter f j) (hj : j ∈ C.κ) (hy : y ∈ M.carrier)
    (hlaw : C.Law (insert (ZFSet.pair j y) (restrict f j)) j) :
    C.Iter (insert (ZFSet.pair j y) (restrict f j)) (insert j j) := by
  let f' := insert (ZFSet.pair j y) (restrict f j)
  refine ⟨insert_mem J.mem J.mem,
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
      ⟨fun x hx y hy ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact ZFSet.mem_insert_of_mem _ hy
        · exact ZFSet.mem_insert_of_mem _ (J.ord.isTransitive x hx hy),
       fun x hx ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact J.ord
        · exact J.ord.mem hx⟩, ?_,
    insert_mem (pair_mem J.mem hy) (restrict_mem J.book J.mem),
    isFunction_insert_restrict J y, ?_, ?_⟩
  · intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hj
    · exact J.sub hx
  · intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact mem_dom.mpr ⟨y, ZFSet.mem_insert _ _⟩
    · exact mem_dom.mpr ⟨apply f x,
        ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨pair_apply_mem J.fn (J.domain hx), hx⟩)⟩
  · intro k hk
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    · exact hlaw
    · exact (J.laws k hk).congr (apply_insert_restrict_lt J hk).symm
        fun l hl ↦ (apply_insert_restrict_lt J (J.ord.isTransitive k hk hl)).symm

/-! ### 2. `DirectSystem` induced by a wide `Plan.Iter` -/

/-- Turn any `I : C.Iter f δ` over a nonempty ordinal `δ ∈ M.carrier` (`∅ ∈ δ`)
into a `CaptureTheta.DirectSystem M δ` whose stages are `(I.stage i hi).poset`
and whose transition embeddings are `Iter.inclusion`. -/
def directSystemOfIter (I : C.Iter f δ) (h0 : (∅ : ZFSet.{u}) ∈ δ) :
    DirectSystem M δ := by
  let P_fn := ZFSet.pairSep (fun i P ↦ P = C.pool i) δ (powersetIn M.carrier C.reservoir)
  let le_fn := ZFSet.pairSep (fun i R ↦ R = C.rel f i) δ
    (powersetIn M.carrier (ZFSet.prod C.reservoir C.reservoir))
  let one_fn := ZFSet.pairSep (fun _ o ↦ o = ∅) δ {(∅ : ZFSet.{u})}
  let emb_fn := ZFSet.pairSep (fun pr g ↦ ∃ i ∈ δ, ∃ j ∈ δ, i ⊆ j ∧
      pr = ZFSet.pair i j ∧ g = idFunc (C.pool i))
    (ZFSet.prod δ δ) (powersetIn M.carrier (ZFSet.prod C.reservoir C.reservoir))
  have hP_func : ZFSet.IsFunc δ (powersetIn M.carrier C.reservoir) P_fn :=
    ⟨Filling.pairSep_subset, fun i hi ↦
      ⟨C.pool i, Filling.pair_mem_pairSep.mpr ⟨hi,
        (mem_powersetIn C.reservoir_mem).mpr ⟨C.pool_mem (trans I.mem hi), ZFSet.sep_subset⟩, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hle_func : ZFSet.IsFunc δ
      (powersetIn M.carrier (ZFSet.prod C.reservoir C.reservoir)) le_fn :=
    ⟨Filling.pairSep_subset, fun i hi ↦
      ⟨C.rel f i, Filling.pair_mem_pairSep.mpr ⟨hi,
        (mem_powersetIn (prod_mem C.reservoir_mem C.reservoir_mem)).mpr
          ⟨C.rel_mem I.book (trans I.mem hi), fun _ hz ↦ by
            obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hp, ZFSet.sep_subset hq⟩⟩, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hP_mem : P_fn ∈ M.carrier :=
    pairSep_mem (by zfdef [C.pool_def]) I.mem (powersetIn_mem C.reservoir_mem)
  have hle_mem : le_fn ∈ M.carrier := by
    have _ := I.book
    exact pairSep_mem (by zfdef [C.rel_def]) I.mem
      (powersetIn_mem (prod_mem C.reservoir_mem C.reservoir_mem))
  have hone_mem : one_fn ∈ M.carrier := by
    have _ := empty_mem M.carrier
    exact pairSep_mem (by zfdef) I.mem (singleton_mem (empty_mem M.carrier))
  have hmem_id {A z : ZFSet.{u}} : z ∈ idFunc A ↔ ∃ p ∈ A, z = ZFSet.pair p p := by
    rw [idFunc, ZFSet.mem_sep]
    exact ⟨fun h ↦ h.2, fun ⟨p, hp, hz⟩ ↦ ⟨hz ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, hz⟩⟩
  have hemb_fn_m : emb_fn ∈ M.carrier := by
    have _ := I.mem
    have hdef_id : Definable2 M.carrier fun i g ↦
        ∀ z ∈ M.carrier, z ∈ g ↔ ∃ p ∈ C.pool i, z = ZFSet.pair p p := by
      have _ := C.reservoir_mem
      zfdef [C.pool_def, C.pool_internal]
    have hdef_id_eq : Definable2 M.carrier fun i g ↦ i ∈ δ ∧ g = idFunc (C.pool i) := by
      refine (hdef_id.and (by zfdef : Definable2 M.carrier fun i _ ↦ i ∈ δ)).of_iff
        fun ρ hρ ↦ ?_
      change _ ↔ ρ 0 ∈ δ ∧ ρ 1 = idFunc (C.pool (ρ 0))
      rw [and_comm]
      refine and_congr_right fun hi ↦ ?_
      have hPm := C.pool_mem (trans I.mem hi)
      have hidm := idFunc_mem hPm
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [hall z hz, hmem_id]
        · exact ⟨fun h1 ↦ (hz (trans (hρ 1) h1)).elim, fun h1 ↦ (hz (trans hidm h1)).elim⟩
      · intro he z _; rw [he, hmem_id]
    have hdef_emb : Definable2 M.carrier fun pr g ↦
        ∃ i ∈ δ, ∃ j ∈ δ, i ⊆ j ∧ pr = ZFSet.pair i j ∧
          (i ∈ δ ∧ g = idFunc (C.pool i)) := by
      zfdef [hdef_id_eq]
    have hdef_emb' : Definable2 M.carrier fun pr g ↦
        ∃ i ∈ δ, ∃ j ∈ δ, i ⊆ j ∧ pr = ZFSet.pair i j ∧ g = idFunc (C.pool i) :=
      hdef_emb.of_iff fun _ _ ↦
        exists_congr fun _ ↦ and_congr_right fun hi ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h ↦ h.2, fun h ↦ ⟨hi, h⟩⟩
    exact pairSep_mem hdef_emb' (prod_mem I.mem I.mem)
      (powersetIn_mem (prod_mem C.reservoir_mem C.reservoir_mem))
  have hemb_fn_func : IsFunction emb_fn :=
    ⟨fun z hz ↦ by
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
        exact ⟨a, b, rfl⟩,
     fun pr g₁ g₂ h₁ h₂ ↦ by
      obtain ⟨i₁, -, j₁, -, -, he₁, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨i₂, -, j₂, -, -, he₂, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he₁.symm.trans he₂)
      rfl⟩
  exact {
    δ_mem := I.mem
    δ_ord := I.ord
    zero_mem := h0
    P_fn := P_fn
    P_fn_mem := hP_mem
    P_fn_func := isFunction_of_isFunc hP_func
    P_fn_dom := by rw [dom_eq_of_isFunc hP_func]
    le_fn := le_fn
    le_fn_mem := hle_mem
    le_fn_func := isFunction_of_isFunc hle_func
    le_fn_dom := by rw [dom_eq_of_isFunc hle_func]
    one_fn := one_fn
    one_fn_mem := hone_mem
    emb_fn := emb_fn
    emb_fn_mem := hemb_fn_m
    emb_fn_func := hemb_fn_func
    stage := fun i hi ↦ (I.stage i hi).poset
    apply_P := fun i hi ↦ apply_eq_of_mem (isFunction_of_isFunc hP_func)
      (Filling.pair_mem_pairSep.mpr ⟨hi,
        (mem_powersetIn C.reservoir_mem).mpr ⟨C.pool_mem (trans I.mem hi),
          show C.pool i ⊆ C.reservoir from ZFSet.sep_subset⟩, rfl⟩)
    apply_le := fun i hi ↦ apply_eq_of_mem (isFunction_of_isFunc hle_func)
      (Filling.pair_mem_pairSep.mpr ⟨hi,
        (mem_powersetIn (prod_mem C.reservoir_mem C.reservoir_mem)).mpr
          ⟨C.rel_mem I.book (trans I.mem hi), fun _ hz ↦ by
            obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hp, ZFSet.sep_subset hq⟩⟩, rfl⟩)
    apply_one := fun i hi ↦ by
      have hf : ZFSet.IsFunc δ {(∅ : ZFSet.{u})} one_fn :=
        ⟨Filling.pairSep_subset, fun x hx ↦
          ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl, rfl⟩,
            fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hf)
        (Filling.pair_mem_pairSep.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl, rfl⟩)
    emb := fun i hi j hj hij ↦ (I.stage j hj).inclusion (I.stage i hi) hij
    apply_emb := fun i hi j hj hij ↦
      apply_eq_of_mem hemb_fn_func (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩,
          (mem_powersetIn (prod_mem C.reservoir_mem C.reservoir_mem)).mpr
            ⟨idFunc_mem (C.pool_mem (trans I.mem hi)), fun _ hz ↦ by
              obtain ⟨p, hp, rfl⟩ := hmem_id.mp hz
              have hp' : p ∈ C.pool i := hp
              exact ZFSet.pair_mem_prod.mpr
                ⟨(ZFSet.mem_sep.mp hp').1, (ZFSet.mem_sep.mp hp').1⟩⟩,
          i, hi, j, hj, hij, rfl, rfl⟩)
    emb_dom := fun i hi j hj hij ↦ mem_dom.mpr ⟨idFunc (C.pool i),
      Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩,
          (mem_powersetIn (prod_mem C.reservoir_mem C.reservoir_mem)).mpr
            ⟨idFunc_mem (C.pool_mem (trans I.mem hi)), fun _ hz ↦ by
              obtain ⟨p, hp, rfl⟩ := hmem_id.mp hz
              have hp' : p ∈ C.pool i := hp
              exact ZFSet.pair_mem_prod.mpr
                ⟨(ZFSet.mem_sep.mp hp').1, (ZFSet.mem_sep.mp hp').1⟩⟩,
          i, hi, j, hj, hij, rfl, rfl⟩⟩
    emb_refl := fun i hi p hp ↦ CapturePatterns.System.eval_id hp
    emb_trans := fun i hi j hj k hk hij hjk p hp ↦ by
      have hp' : p ∈ C.pool i := hp
      have hpj : p ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hp').mono hij)
      change apply (idFunc (C.pool j)) (apply (idFunc (C.pool i)) p) =
        apply (idFunc (C.pool i)) p
      rw [CapturePatterns.System.eval_id hp', CapturePatterns.System.eval_id hpj] }

end TopologyByExample.Forcing.CaptureTheta
