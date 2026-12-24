/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairDirectSystem
public import TopologyByExample.Forcing.CaptureTheta.WideBorelRow

/-!
# `DirectSystem` induced by a `PairIter` at `δ = aleph2In M.carrier`

We mirror `CaptureTheta/WideIter.lean` and `CaptureTheta/WideBorelRow.lean`
for pattern-guided extra-vertex iterations `PairIter C B f δ`:

1. `PairIter.inclusion`: the identity map is a complete embedding
   `J.poset ↪ I.poset` whenever `j ⊆ i`.
2. `PairIter.support_bounded_omega2`: at `δ = aleph2In M.carrier`, every
   condition `(a, p) ∈ I.poset.P` already belongs to `(I.stage γ hγ).poset.P`
   for some `γ ∈ δ` (since `dom p` is countable).
3. `PairIter.directSystem`: turns any `I : PairIter C B f δ` (`∅ ∈ δ`) into
   a `CaptureTheta.DirectSystem M δ` whose stages are `(I.stage i hi).poset`.
4. `PairIter.directSystem_le_iff` and `PairIter.directSystem_generic_eq`:
   exact forcing equivalence between `I.poset` and `(I.directSystem h0).poset`
   at `δ = aleph2In M.carrier`, ready to feed directly into
   `Endpoints.realised_qset_noTree_of_directSystem`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {δ i j f : ZFSet.{u}}

namespace PairIter

/-- The identity map is a complete embedding from `J.poset` to `I.poset`
whenever `j ⊆ i`. -/
def inclusion (I : PairIter C B f i) (J : PairIter C B f j) (h : j ⊆ i) :
    CompleteEmbedding J.poset I.poset where
  fn := idFunc J.poset.P
  fn_mem := idFunc_mem J.poset.P_mem
  isFunc := by
    have hf := (isBijection_idFunc J.poset.P).1.1
    refine ⟨fun x hx ↦ ?_, hf.2⟩
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
    obtain ⟨a, ha, r, hr, rfl⟩ := ZFSet.mem_prod.mp hq
    exact ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hr).mono h)⟩⟩
  map_one := CapturePatterns.System.eval_id J.poset.one_mem_P
  mono := fun x hx y hy hl ↦ by
    rw [CapturePatterns.System.eval_id hx, CapturePatterns.System.eval_id hy]
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨_, _, _, _, hab, hpq⟩ := J.le_iff.mp hl
    exact I.le_iff.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hp).mono h),
      hb, mem_pool.mpr ((mem_pool.mp hq).mono h), hab, hpq⟩
  incompat := fun x hx y hy hn ↦ by
    rw [CapturePatterns.System.eval_id hx, CapturePatterns.System.eval_id hy]
    rintro ⟨z, hz, hzx, hzy⟩
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨c, hc, r, hr, rfl⟩ := ZFSet.mem_prod.mp hz
    have h1 := I.le_iff.mp hzx
    have h2 := I.le_iff.mp hzy
    have hrc : restrict r j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hr).cut J.mem)
    have hcp : PairExtends f c (restrict r j) p := by
      have h' := h1.2.2.2.2.2.cut (mem_pool.mp hr).fn (mem_pool.mp hp).fn J.ord
      have hpe : restrict p j = p := (mem_pool.mp hp).cut_eq (fun _ x ↦ x)
      rwa [hpe] at h'
    have hcq : PairExtends f c (restrict r j) q := by
      have h' := h2.2.2.2.2.2.cut (mem_pool.mp hr).fn (mem_pool.mp hq).fn J.ord
      have hqe : restrict q j = q := (mem_pool.mp hq).cut_eq (fun _ x ↦ x)
      rwa [hqe] at h'
    exact hn ⟨ZFSet.pair c (restrict r j), ZFSet.pair_mem_prod.mpr ⟨hc, hrc⟩,
      J.le_iff.mpr ⟨hc, hrc, ha, hp, h1.2.2.2.2.1, hcp⟩,
      J.le_iff.mpr ⟨hc, hrc, hb, hq, h2.2.2.2.2.1, hcq⟩⟩
  reduction := fun x hx ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    have hpr : restrict p j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hp).cut J.mem)
    refine ⟨ZFSet.pair a (restrict p j), ZFSet.pair_mem_prod.mpr ⟨ha, hpr⟩, fun y hy hl ↦ ?_⟩
    obtain ⟨b, hb, r, hr, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨_, _, _, _, hba, hrext⟩ := J.le_iff.mp hl
    obtain ⟨hsp_v, hsp_ext⟩ := I.splice_le J h hb (mem_pool.mp hp) hrext (mem_pool.mp hr)
    refine ⟨ZFSet.pair b (splice i j p r), ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hsp_v⟩, ?_, ?_⟩
    · rw [CapturePatterns.System.eval_id hy]
      refine I.le_iff.mpr ⟨hb, mem_pool.mpr hsp_v, hb, mem_pool.mpr ((mem_pool.mp hr).mono h),
        B.le_refl b hb, I.extends_of_subset hb hsp_v ((mem_pool.mp hr).mono h) ?_⟩
      exact fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)
    · exact I.le_iff.mpr ⟨hb, mem_pool.mpr hsp_v, ha, hp, hba, hsp_ext⟩

/-- Helper: definability of `PairExtends f a p q` inside `M.carrier`. -/
private theorem def_pairExtends_pi (I : PairIter C B f δ) :
    Definable3 M.carrier fun a p q ↦ PairExtends f a p q := by
  have _ := I.book
  have h1 : Definable3 M.carrier fun a p q ↦
      (∀ l ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair l y ∈ q) →
        ∃ y ∈ M.carrier, ZFSet.pair l y ∈ p) ∧
      ∀ l ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair l y ∈ q) →
        ∃ r ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ r ↔
          z ∈ p ∧ ∃ k ∈ l, ∃ y ∈ M.carrier, z = ZFSet.pair k y) ∧
        ZFSet.pair (ZFSet.pair a r) (ZFSet.pair (apply p l) (apply q l)) ∈ apply f l := by
    zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  refine h1.of_iff fun ρ hρ ↦ ?_
  have hmem_dom_iff : ∀ x ∈ M.carrier, ∀ l ∈ M.carrier,
      l ∈ dom x ↔ ∃ y ∈ M.carrier, ZFSet.pair l y ∈ x := fun x hx l _ ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans (ran_mem hx) (mem_ran.mpr ⟨l, hy⟩), hy⟩,
      fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩
  have hres_iff : ∀ l ∈ M.carrier, ∀ r ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ r ↔ z ∈ ρ 1 ∧ ∃ k ∈ l, ∃ y ∈ M.carrier, z = ZFSet.pair k y) ↔
      r = restrict (ρ 1) l := fun l _ r hr ↦ by
    have hrm := restrict_mem (hρ 1) ‹l ∈ M.carrier›
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_
        rw [mem_restrict]
        exact and_congr_right fun hzp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
            fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, he ▸ hzp⟩), he⟩⟩
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans hr h)).elim,
          fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦
          ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, he' ▸ hzp⟩), he'⟩,
           And.right⟩
  constructor
  · rintro ⟨hd, hall⟩
    refine ⟨fun l hl ↦ ?_, fun l hl ↦ ?_⟩
    · have hlm : l ∈ M.carrier := TransitiveModel.trans (dom_mem (hρ 2)) hl
      exact (hmem_dom_iff (ρ 1) (hρ 1) l hlm).mpr
        (hd l hlm ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mp hl))
    · have hlm : l ∈ M.carrier := TransitiveModel.trans (dom_mem (hρ 2)) hl
      obtain ⟨r, hrm, hriff, hmem⟩ := hall l hlm ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mp hl)
      rw [← (hres_iff l hlm r hrm).mp hriff]
      exact hmem
  · rintro ⟨hd, hall⟩
    refine ⟨fun l hlm hl ↦ (hmem_dom_iff (ρ 1) (hρ 1) l hlm).mp
        (hd ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mpr hl)),
      fun l hlm hl ↦ ⟨restrict (ρ 1) l, restrict_mem (hρ 1) hlm,
        (hres_iff l hlm _ (restrict_mem (hρ 1) hlm)).mpr rfl,
        hall l ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mpr hl)⟩⟩

/-- For `δ = aleph2In M.carrier`, every condition `x ∈ I.poset.P` already
belongs to `(I.stage γ hγ).poset.P` for some earlier cut `γ ∈ δ`. -/
theorem support_bounded_omega2 (I : PairIter C B f δ)
    (hδ : δ = aleph2In M.carrier) {x : ZFSet.{u}} (hx : x ∈ I.poset.P) :
    ∃ γ ∈ δ, x ∈ ZFSet.prod B.P (C.pool γ) := by
  obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
  have hpv := mem_pool.mp hp
  have hdm : dom p ∈ M.carrier := dom_mem hpv.mem
  have hdc : IsCountableIn M.carrier (dom p) := hpv.countable
  have hsub : dom p ⊆ aleph2In M.carrier := hδ ▸ hpv.bound
  have hinj : HasInjectionIn M.carrier (dom p) (aleph1In M.carrier) :=
    hasInjectionIn_trans hdm omega_mem aleph1In_mem hdc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hdm hsub hinj
  exact ⟨γ, hδ.symm ▸ hγ, ZFSet.pair_mem_prod.mpr
    ⟨ha, mem_pool.mpr ⟨hpv.mem, hpv.sub, hpv.fn, hbound, hpv.pattern⟩⟩⟩

set_option linter.longDeclaration false in
/-- Turn any `I : PairIter C B f δ` over a nonempty ordinal `δ ∈ M.carrier`
(`∅ ∈ δ`) into a `CaptureTheta.DirectSystem M δ` whose stages are
`(I.stage i hi).poset` and whose transition embeddings are `PairIter.inclusion`. -/
def directSystem (I : PairIter C B f δ) (h0 : (∅ : ZFSet.{u}) ∈ δ) :
    DirectSystem M δ where
  δ_mem := I.mem
  δ_ord := I.ord
  zero_mem := h0
  P_fn := ZFSet.pairSep (fun k P ↦ P = ZFSet.prod B.P (C.pool k)) δ
    (powersetIn M.carrier (ZFSet.prod B.P C.reservoir))
  P_fn_mem := by
    have _ := B.P_mem; have _ := C.reservoir_mem
    have hdef_Pset : Definable2 M.carrier fun k P ↦ P = ZFSet.prod B.P (C.pool k) := by
      have h1 : Definable2 M.carrier fun k P ↦ ∀ z ∈ M.carrier, z ∈ P ↔
          ∃ a ∈ B.P, ∃ p ∈ C.pool k, z = ZFSet.pair a p := by
        zfdef [C.pool_def, C.pool_internal]
      refine h1.of_iff fun ρ hρ ↦ ?_
      have hpm : ZFSet.prod B.P (C.pool (ρ 0)) ∈ M.carrier := prod_mem B.P_mem (C.pool_mem (hρ 0))
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · exact (hall z hz).trans ZFSet.mem_prod.symm
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hz (TransitiveModel.trans hpm h)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_prod]
    exact pairSep_mem hdef_Pset I.mem (powersetIn_mem (prod_mem B.P_mem C.reservoir_mem))
  P_fn_func := ⟨fun z hz ↦ by
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
      exact ⟨a, b, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
  P_fn_dom := fun k hk ↦ by
    rw [mem_dom]
    have hRm := prod_mem B.P_mem C.reservoir_mem
    refine ⟨ZFSet.prod B.P (C.pool k), Filling.pair_mem_pairSep.mpr ⟨hk,
      (mem_powersetIn hRm).mpr
        ⟨prod_mem B.P_mem (C.pool_mem (TransitiveModel.trans I.mem hk)), fun z hz ↦ by
          obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hp).1⟩⟩, rfl⟩⟩
  le_fn := ZFSet.pairSep (fun k rel ↦
      rel = ZFSet.pairSep (fun x y ↦
        ∃ a ∈ B.P, ∃ p ∈ C.pool k, ∃ b ∈ B.P, ∃ q ∈ C.pool k,
          x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
        (ZFSet.prod B.P (C.pool k)) (ZFSet.prod B.P (C.pool k)))
    δ (powersetIn M.carrier (ZFSet.prod (ZFSet.prod B.P C.reservoir) (ZFSet.prod B.P C.reservoir)))
  le_fn_mem := by
    have _ := I.mem; have _ := B.P_mem; have _ := B.le_mem; have _ := C.reservoir_mem
    have hRm := prod_mem B.P_mem C.reservoir_mem
    have h1 : Definable2 M.carrier fun k rel ↦ k ∈ δ ∧ ∀ z ∈ M.carrier, z ∈ rel ↔
        ∃ a ∈ B.P, ∃ p ∈ C.pool k, ∃ b ∈ B.P, ∃ q ∈ C.pool k,
          z = ZFSet.pair (ZFSet.pair a p) (ZFSet.pair b q) ∧ B.Le a b ∧ PairExtends f a p q := by
      zfdef [C.pool_def, C.pool_internal, CapturePatterns.le_def B, I.def_pairExtends_pi]
    have hdef_le : Definable2 M.carrier fun k rel ↦ k ∈ δ ∧
        rel = ZFSet.pairSep (fun x y ↦
          ∃ a ∈ B.P, ∃ p ∈ C.pool k, ∃ b ∈ B.P, ∃ q ∈ C.pool k,
            x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
          (ZFSet.prod B.P (C.pool k)) (ZFSet.prod B.P (C.pool k)) :=
      h1.of_iff fun ρ hρ ↦ and_congr_right fun hk ↦ by
        have hrm := (I.stage (ρ 0) hk).poset.le_mem
        have hiff : ∀ z, (∃ a ∈ B.P, ∃ p ∈ C.pool (ρ 0), ∃ b ∈ B.P, ∃ q ∈ C.pool (ρ 0),
              z = ZFSet.pair (ZFSet.pair a p) (ZFSet.pair b q) ∧ B.Le a b ∧ PairExtends f a p q) ↔
            z ∈ ZFSet.pairSep (fun x y ↦
              ∃ a ∈ B.P, ∃ p ∈ C.pool (ρ 0), ∃ b ∈ B.P, ∃ q ∈ C.pool (ρ 0),
                x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
              (ZFSet.prod B.P (C.pool (ρ 0))) (ZFSet.prod B.P (C.pool (ρ 0))) := fun z ↦ by
          rw [ZFSet.mem_pairSep]; constructor
          · rintro ⟨a, ha, p, hp, b, hb, q, hq, rfl, hab, hpq⟩
            exact ⟨ZFSet.pair a p, ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩,
              ZFSet.pair b q, ZFSet.pair_mem_prod.mpr ⟨hb, hq⟩, rfl,
              a, ha, p, hp, b, hb, q, hq, rfl, rfl, hab, hpq⟩
          · rintro ⟨_, _, _, _, rfl, a, ha, p, hp, b, hb, q, hq, rfl, rfl, hab, hpq⟩
            exact ⟨a, ha, p, hp, b, hb, q, hq, rfl, hab, hpq⟩
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · exact (hall z hz).trans (hiff z)
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
        · intro he z _; rw [he]; exact (hiff z).symm
    have heq : ZFSet.pairSep (fun k rel ↦
        rel = ZFSet.pairSep (fun x y ↦
          ∃ a ∈ B.P, ∃ p ∈ C.pool k, ∃ b ∈ B.P, ∃ q ∈ C.pool k,
            x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
          (ZFSet.prod B.P (C.pool k)) (ZFSet.prod B.P (C.pool k)))
        δ (powersetIn M.carrier
          (ZFSet.prod (ZFSet.prod B.P C.reservoir) (ZFSet.prod B.P C.reservoir))) =
      ZFSet.pairSep (fun k rel ↦ k ∈ δ ∧
        rel = ZFSet.pairSep (fun x y ↦
          ∃ a ∈ B.P, ∃ p ∈ C.pool k, ∃ b ∈ B.P, ∃ q ∈ C.pool k,
            x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
          (ZFSet.prod B.P (C.pool k)) (ZFSet.prod B.P (C.pool k)))
        δ (powersetIn M.carrier
          (ZFSet.prod (ZFSet.prod B.P C.reservoir) (ZFSet.prod B.P C.reservoir))) :=
      ZFSet.ext fun z ↦ by
        simp only [ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, And.right⟩
    rw [heq]; exact pairSep_mem hdef_le I.mem (powersetIn_mem (prod_mem hRm hRm))
  le_fn_func := ⟨fun z hz ↦ by
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
      exact ⟨a, b, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
  le_fn_dom := fun k hk ↦ by
    rw [mem_dom]
    have hRm := prod_mem B.P_mem C.reservoir_mem
    refine ⟨(I.stage k hk).rel, Filling.pair_mem_pairSep.mpr ⟨hk,
      (mem_powersetIn (prod_mem hRm hRm)).mpr
        ⟨(I.stage k hk).poset.le_mem, fun _ hz ↦ by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
          obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
          exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hp).1⟩,
             ZFSet.pair_mem_prod.mpr ⟨hb, (ZFSet.mem_sep.mp hq).1⟩⟩⟩, rfl⟩⟩
  one_fn := ZFSet.pairSep (fun _ o ↦ o = I.poset.one) δ {I.poset.one}
  one_fn_mem := by
    have _ := I.poset.one_mem
    exact pairSep_mem (by zfdef) I.mem (singleton_mem I.poset.one_mem)
  emb_fn := ZFSet.pairSep (fun pr g ↦ ∃ i₁ ∈ δ, ∃ i₂ ∈ δ, i₁ ⊆ i₂ ∧
      pr = ZFSet.pair i₁ i₂ ∧ g = idFunc (ZFSet.prod B.P (C.pool i₁)))
    (ZFSet.prod δ δ)
    (powersetIn M.carrier (ZFSet.prod (ZFSet.prod B.P C.reservoir) (ZFSet.prod B.P C.reservoir)))
  emb_fn_mem := by
    have _ := I.mem; have _ := B.P_mem; have _ := C.reservoir_mem
    have hRm := prod_mem B.P_mem C.reservoir_mem
    have hmem_id {A z : ZFSet.{u}} : z ∈ idFunc A ↔ ∃ x ∈ A, z = ZFSet.pair x x := by
      rw [idFunc, ZFSet.mem_sep]
      exact ⟨fun h ↦ h.2, fun ⟨x, hx, hz⟩ ↦ ⟨hz ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, hz⟩⟩
    have hdef_id : Definable2 M.carrier fun k g ↦
        ∀ z ∈ M.carrier, z ∈ g ↔ ∃ x ∈ ZFSet.prod B.P (C.pool k), z = ZFSet.pair x x := by
      have h1 : Definable2 M.carrier fun k g ↦
          ∀ z ∈ M.carrier, z ∈ g ↔
            ∃ a ∈ B.P, ∃ p ∈ C.pool k, z = ZFSet.pair (ZFSet.pair a p) (ZFSet.pair a p) := by
        zfdef [C.pool_def, C.pool_internal]
      exact h1.of_iff fun _ _ ↦ forall₂_congr fun _ _ ↦ iff_congr Iff.rfl
        ⟨fun ⟨a, ha, p, hp, hz⟩ ↦ ⟨ZFSet.pair a p, ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩, hz⟩,
         fun ⟨_, hx, hz⟩ ↦ let ⟨a, ha, p, hp, hx'⟩ := ZFSet.mem_prod.mp hx
           ⟨a, ha, p, hp, hx' ▸ hz⟩⟩
    have hdef_id_eq : Definable2 M.carrier fun k g ↦
        k ∈ δ ∧ g = idFunc (ZFSet.prod B.P (C.pool k)) := by
      refine (hdef_id.and (by zfdef : Definable2 M.carrier fun k _ ↦ k ∈ δ)).of_iff fun ρ hρ ↦ ?_
      change _ ↔ ρ 0 ∈ δ ∧ ρ 1 = idFunc (ZFSet.prod B.P (C.pool (ρ 0)))
      rw [and_comm]
      refine and_congr_right fun hk ↦ ?_
      have hPm := prod_mem B.P_mem (C.pool_mem (TransitiveModel.trans I.mem hk))
      have hidm := idFunc_mem hPm
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [hall z hz, hmem_id]
        · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hz (TransitiveModel.trans hidm h1)).elim⟩
      · intro he z _; rw [he, hmem_id]
    have hdef_emb : Definable2 M.carrier fun pr g ↦
        ∃ i₁ ∈ δ, ∃ i₂ ∈ δ, i₁ ⊆ i₂ ∧ pr = ZFSet.pair i₁ i₂ ∧
          (i₁ ∈ δ ∧ g = idFunc (ZFSet.prod B.P (C.pool i₁))) := by
      zfdef [hdef_id_eq]
    have hdef_emb' : Definable2 M.carrier fun pr g ↦
        ∃ i₁ ∈ δ, ∃ i₂ ∈ δ, i₁ ⊆ i₂ ∧ pr = ZFSet.pair i₁ i₂ ∧
          g = idFunc (ZFSet.prod B.P (C.pool i₁)) :=
      hdef_emb.of_iff fun _ _ ↦
        exists_congr fun _ ↦ and_congr_right fun hi ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h ↦ h.2, fun h ↦ ⟨hi, h⟩⟩
    exact pairSep_mem hdef_emb' (prod_mem I.mem I.mem) (powersetIn_mem (prod_mem hRm hRm))
  emb_fn_func := ⟨fun z hz ↦ by
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
      exact ⟨a, b, rfl⟩,
    fun _ _ _ h₁ h₂ ↦ by
      obtain ⟨i₁, -, j₁, -, -, he₁, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨i₂, -, j₂, -, -, he₂, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he₁.symm.trans he₂)
      rfl⟩
  stage := fun k hk ↦ (I.stage k hk).poset
  apply_P := fun k hk ↦ by
    have hf : IsFunction (ZFSet.pairSep (fun k P ↦ P = ZFSet.prod B.P (C.pool k)) δ
        (powersetIn M.carrier (ZFSet.prod B.P C.reservoir))) :=
      ⟨fun z hz ↦ by
          obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          exact ⟨a, b, rfl⟩,
        fun _ _ _ h1 h2 ↦
          (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
    have hRm := prod_mem B.P_mem C.reservoir_mem
    exact apply_eq_of_mem hf (Filling.pair_mem_pairSep.mpr ⟨hk,
      (mem_powersetIn hRm).mpr
        ⟨prod_mem B.P_mem (C.pool_mem (TransitiveModel.trans I.mem hk)), fun z hz ↦ by
          obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hp).1⟩⟩, rfl⟩)
  apply_le := fun k hk ↦ by
    have hf : IsFunction (ZFSet.pairSep (fun k rel ↦
        rel = ZFSet.pairSep (fun x y ↦
          ∃ a ∈ B.P, ∃ p ∈ C.pool k, ∃ b ∈ B.P, ∃ q ∈ C.pool k,
            x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
          (ZFSet.prod B.P (C.pool k)) (ZFSet.prod B.P (C.pool k)))
        δ (powersetIn M.carrier
          (ZFSet.prod (ZFSet.prod B.P C.reservoir) (ZFSet.prod B.P C.reservoir)))) :=
      ⟨fun z hz ↦ by
          obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          exact ⟨a, b, rfl⟩,
        fun _ _ _ h1 h2 ↦
          (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
    have hRm := prod_mem B.P_mem C.reservoir_mem
    exact apply_eq_of_mem hf (Filling.pair_mem_pairSep.mpr ⟨hk,
      (mem_powersetIn (prod_mem hRm hRm)).mpr
        ⟨(I.stage k hk).poset.le_mem, fun _ hz ↦ by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
          obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
          exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hp).1⟩,
             ZFSet.pair_mem_prod.mpr ⟨hb, (ZFSet.mem_sep.mp hq).1⟩⟩⟩, rfl⟩)
  apply_one := fun k hk ↦ by
    have hf : ZFSet.IsFunc δ {I.poset.one} (ZFSet.pairSep (fun _ o ↦ o = I.poset.one) δ
        {I.poset.one}) :=
      ⟨Filling.pairSep_subset, fun x hx ↦
        ⟨I.poset.one, Filling.pair_mem_pairSep.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hf)
      (Filling.pair_mem_pairSep.mpr ⟨hk, ZFSet.mem_singleton.mpr rfl, rfl⟩)
  emb := fun i₁ hi₁ i₂ hi₂ hij ↦ (I.stage i₂ hi₂).inclusion (I.stage i₁ hi₁) hij
  apply_emb := fun i₁ hi₁ i₂ hi₂ hij ↦ by
    have hf : IsFunction (ZFSet.pairSep (fun pr g ↦ ∃ i₁ ∈ δ, ∃ i₂ ∈ δ, i₁ ⊆ i₂ ∧
        pr = ZFSet.pair i₁ i₂ ∧ g = idFunc (ZFSet.prod B.P (C.pool i₁)))
        (ZFSet.prod δ δ)
        (powersetIn M.carrier
          (ZFSet.prod (ZFSet.prod B.P C.reservoir) (ZFSet.prod B.P C.reservoir)))) :=
      ⟨fun z hz ↦ by
          obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          exact ⟨a, b, rfl⟩,
        fun _ _ _ h₁ h₂ ↦ by
          obtain ⟨a₁, -, b₁, -, -, he₁, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
          obtain ⟨a₂, -, b₂, -, -, he₂, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he₁.symm.trans he₂)
          rfl⟩
    have hRm := prod_mem B.P_mem C.reservoir_mem
    exact apply_eq_of_mem hf (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi₁, hi₂⟩,
        (mem_powersetIn (prod_mem hRm hRm)).mpr
          ⟨idFunc_mem (prod_mem B.P_mem (C.pool_mem (TransitiveModel.trans I.mem hi₁))),
           fun z hz ↦ by
            change z ∈ idFunc (ZFSet.prod B.P (C.pool i₁)) at hz
            obtain ⟨_, x, hx, rfl⟩ := ZFSet.mem_sep.mp hz
            obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
            have hm := ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hp).1⟩
            exact ZFSet.pair_mem_prod.mpr ⟨hm, hm⟩⟩,
        i₁, hi₁, i₂, hi₂, hij, rfl, rfl⟩)
  emb_dom := fun i₁ hi₁ i₂ hi₂ hij ↦ by
    have hRm := prod_mem B.P_mem C.reservoir_mem
    exact mem_dom.mpr ⟨idFunc (ZFSet.prod B.P (C.pool i₁)),
      Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hi₁, hi₂⟩,
          (mem_powersetIn (prod_mem hRm hRm)).mpr
            ⟨idFunc_mem (prod_mem B.P_mem (C.pool_mem (TransitiveModel.trans I.mem hi₁))),
             fun _ hz ↦ by
              obtain ⟨_, x, hx, rfl⟩ := ZFSet.mem_sep.mp hz
              obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
              have hm := ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hp).1⟩
              exact ZFSet.pair_mem_prod.mpr ⟨hm, hm⟩⟩,
          i₁, hi₁, i₂, hi₂, hij, rfl, rfl⟩⟩
  emb_refl := fun _ _ _ hp ↦ CapturePatterns.System.eval_id hp
  emb_trans := fun i₁ hi₁ i₂ hi₂ _ _ hij _ x hx ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    have hxj : ZFSet.pair a p ∈ ZFSet.prod B.P (C.pool i₂) :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hp).mono hij)⟩
    change apply (idFunc (ZFSet.prod B.P (C.pool i₂)))
        (apply (idFunc (ZFSet.prod B.P (C.pool i₁))) (ZFSet.pair a p)) =
      apply (idFunc (ZFSet.prod B.P (C.pool i₁))) (ZFSet.pair a p)
    rw [CapturePatterns.System.eval_id (A := ZFSet.prod B.P (C.pool i₁)) hx,
      CapturePatterns.System.eval_id (A := ZFSet.prod B.P (C.pool i₂)) hxj]

/-- Canonical image of an `I.poset`-filter inside `(I.directSystem h0).poset`. -/
def toDS (I : PairIter C B f δ) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { z ∈ (I.directSystem h0).poset.P |
    ∃ k ∈ δ, ∃ x ∈ G, x ∈ ZFSet.prod B.P (C.pool k) ∧ z = ZFSet.pair k x }

/-- Ordering on `(I.directSystem h0).poset` matches `I.poset.Le`. -/
theorem directSystem_le_iff (I : PairIter C B f δ) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    {i₁ i₂ x y : ZFSet.{u}} (hi₁ : i₁ ∈ δ) (hi₂ : i₂ ∈ δ)
    (hx : x ∈ ZFSet.prod B.P (C.pool i₁)) (hy : y ∈ ZFSet.prod B.P (C.pool i₂)) :
    (I.directSystem h0).poset.Le (ZFSet.pair i₁ x) (ZFSet.pair i₂ y) ↔
      I.poset.Le x y := by
  let S := I.directSystem h0
  rw [S.poset_le]
  constructor
  · rintro ⟨_, _, j₁, hj₁, x₁, hx₁, j₂, hj₂, y₁, hy₁, he₁, he₂, k, hk, h₁k, h₂k, hle⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    change (I.stage k hk).poset.Le
      (apply (idFunc (ZFSet.prod B.P (C.pool i₁))) x)
      (apply (idFunc (ZFSet.prod B.P (C.pool i₂))) y) at hle
    rw [CapturePatterns.System.eval_id hx, CapturePatterns.System.eval_id hy] at hle
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨_, _, _, _, hab, hpq⟩ := (I.stage k hk).le_iff.mp hle
    exact I.le_iff.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hp).mono (I.ord.isTransitive i₁ hi₁)),
      hb, mem_pool.mpr ((mem_pool.mp hq).mono (I.ord.isTransitive i₂ hi₂)), hab, hpq⟩
  · intro hle
    obtain ⟨k, hk, h₁k, h₂k⟩ := S.ord_max hi₁ hi₂
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨_, _, _, _, hab, hpq⟩ := I.le_iff.mp hle
    have hxk : ZFSet.pair a p ∈ ZFSet.prod B.P (C.pool k) :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hp).mono h₁k)⟩
    have hyk : ZFSet.pair b q ∈ ZFSet.prod B.P (C.pool k) :=
      ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hq).mono h₂k)⟩
    refine ⟨S.mem_carrier.mpr ⟨i₁, hi₁, _, hx, rfl⟩,
      S.mem_carrier.mpr ⟨i₂, hi₂, _, hy, rfl⟩,
      i₁, hi₁, _, hx, i₂, hi₂, _, hy, rfl, rfl, k, hk, h₁k, h₂k, ?_⟩
    change (I.stage k hk).poset.Le
      (apply (idFunc (ZFSet.prod B.P (C.pool i₁))) (ZFSet.pair a p))
      (apply (idFunc (ZFSet.prod B.P (C.pool i₂))) (ZFSet.pair b q))
    rw [CapturePatterns.System.eval_id hx, CapturePatterns.System.eval_id hy]
    exact (I.stage k hk).le_iff.mpr
      ⟨ha, (ZFSet.pair_mem_prod.mp hxk).2, hb, (ZFSet.pair_mem_prod.mp hyk).2, hab, hpq⟩

/-- Every `I.poset`-generic filter `G` at `δ = aleph2In M.carrier` induces a
generic filter `G' = I.toDS h0 G` for `(I.directSystem h0).poset` with
identical generic extension and matching stage generics! -/
theorem directSystem_generic_eq (I : PairIter C B f δ)
    (hδ : δ = aleph2In M.carrier) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) :
    let S := I.directSystem h0
    let G' := I.toDS h0 G
    ∃ hG' : IsGeneric S.poset G',
      (M.extend S.poset hG').carrier = (M.extend I.poset hG).carrier ∧
      ∀ γ (hγ : γ ∈ δ),
        S.stageFilter γ hγ G' = { x ∈ ZFSet.prod B.P (C.pool γ) | x ∈ G } := by
  intro S G'
  have hG'_filt : IsFilter S.poset G' := by
    refine ⟨fun _ h ↦ h.1, ?_, ?_, ?_⟩
    · exact ⟨S.mem_carrier.mpr ⟨∅, h0, I.poset.one, (I.stage ∅ h0).poset.one_mem_P, rfl⟩,
        ∅, h0, I.poset.one, hG.one_mem, (I.stage ∅ h0).poset.one_mem_P, rfl⟩
    · intro x y hx hyS hxy
      obtain ⟨_, k₁, hk₁, p, hpG, hpP, rfl⟩ := hx
      obtain ⟨k₂, hk₂, q, hqP, rfl⟩ := S.mem_carrier.mp hyS
      have hle := (I.directSystem_le_iff h0 hk₁ hk₂ hpP hqP).mp hxy
      obtain ⟨b, hb, q₀, hq₀, rfl⟩ := ZFSet.mem_prod.mp hqP
      exact ⟨hyS, k₂, hk₂, ZFSet.pair b q₀,
        hG.upward hpG (ZFSet.pair_mem_prod.mpr
          ⟨hb, mem_pool.mpr ((mem_pool.mp hq₀).mono (I.ord.isTransitive k₂ hk₂))⟩) hle,
        hqP, rfl⟩
    · intro x y hx hy
      obtain ⟨_, k₁, hk₁, p, hpG, hpP, rfl⟩ := hx
      obtain ⟨_, k₂, hk₂, q, hqG, hqP, rfl⟩ := hy
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      obtain ⟨k, hk, hrk⟩ := I.support_bounded_omega2 hδ (hG.subset hrG)
      exact ⟨ZFSet.pair k r,
        ⟨S.mem_carrier.mpr ⟨k, hk, r, hrk, rfl⟩, k, hk, r, hrG, hrk, rfl⟩,
        (I.directSystem_le_iff h0 hk hk₁ hrk hpP).mpr hrp,
        (I.directSystem_le_iff h0 hk hk₂ hrk hqP).mpr hrq⟩
  have hG'_gen : IsGeneric S.poset G' := by
    refine ⟨hG'_filt, fun D hDm hDd ↦ ?_⟩
    let D₀ := ZFSet.sep (fun x ↦ ∃ k ∈ δ, x ∈ ZFSet.prod B.P (C.pool k) ∧
      ZFSet.pair k x ∈ D) I.poset.P
    have hD₀m : D₀ ∈ M.carrier := by
      have _ := I.mem; have _ := B.P_mem; have _ := C.reservoir_mem
      have hd_in : Definable2 M.carrier fun k x ↦ x ∈ ZFSet.prod B.P (C.pool k) :=
        (by zfdef [C.pool_def, C.pool_internal] :
          Definable2 M.carrier fun k x ↦ ∃ a ∈ B.P, ∃ p ∈ C.pool k, x = ZFSet.pair a p).of_iff
          fun _ _ ↦ ZFSet.mem_prod.symm
      exact sep_mem_of_definable (by zfdef [hd_in]) I.poset.P_mem
    have hD₀d : I.poset.IsDense D₀ := fun x hx ↦ by
      obtain ⟨k, hk, hxk⟩ := I.support_bounded_omega2 hδ hx
      obtain ⟨z, hzD, hzx⟩ := hDd (ZFSet.pair k x) (S.mem_carrier.mpr ⟨k, hk, x, hxk, rfl⟩)
      obtain ⟨k', hk', y, hyk, rfl⟩ := S.mem_carrier.mp hzx.mem_left
      have hyx := (I.directSystem_le_iff h0 hk' hk hyk hxk).mp hzx
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hyx.mem_left, k', hk', hyk, hzD⟩, hyx⟩
    obtain ⟨x, hxG, hxD₀⟩ := hG.meets_dense D₀ hD₀m hD₀d
    obtain ⟨_, k, hk, hxk, hkxD⟩ := ZFSet.mem_sep.mp hxD₀
    exact ⟨ZFSet.pair k x, ⟨S.mem_carrier.mpr ⟨k, hk, x, hxk, rfl⟩,
      k, hk, x, hxG, hxk, rfl⟩, hkxD⟩
  have hstage : ∀ γ (hγ : γ ∈ δ),
      S.stageFilter γ hγ G' = { x ∈ ZFSet.prod B.P (C.pool γ) | x ∈ G } := by
    intro γ hγ; ext x
    constructor
    · intro hx
      have hxP : x ∈ ZFSet.prod B.P (C.pool γ) := hx.1
      rw [S.mem_stageFilter_iff γ hγ hG'_gen hxP] at hx
      obtain ⟨_, _, _, q, hqG, _, heq⟩ := hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hxP, hqG⟩
    · rintro ⟨hxP, hxG⟩
      rw [S.mem_stageFilter_iff γ hγ hG'_gen hxP]
      exact ⟨S.mem_carrier.mpr ⟨γ, hγ, x, hxP, rfl⟩, γ, hγ, x, hxG, hxP, rfl⟩
  have hsub1 : (M.extend S.poset hG'_gen).carrier ⊆ (M.extend I.poset hG).carrier := by
    let W := (M.extend I.poset hG).carrier
    have hG_set : genericSet I.poset G ∈ W :=
      genericSet_mem_genericExtension I.poset hG.toIsFilter
    have hWm_S : S.poset.P ∈ W := subset_genericExtension I.poset hG.one_mem S.poset.P_mem
    have hWm_δ : δ ∈ W := subset_genericExtension I.poset hG.one_mem I.mem
    have hWm_B : B.P ∈ W := subset_genericExtension I.poset hG.one_mem B.P_mem
    have hWm_R : C.reservoir ∈ W := subset_genericExtension I.poset hG.one_mem C.reservoir_mem
    have hG'_in : genericSet S.poset G' ∈ W := by
      have h_eq : genericSet S.poset G' = ZFSet.sep
          (fun z ↦ ∃ k ∈ δ, ∃ a ∈ B.P, ∃ p ∈ C.reservoir,
            ZFSet.pair a p ∈ genericSet I.poset G ∧ dom p ⊆ k ∧
            z = ZFSet.pair k (ZFSet.pair a p)) S.poset.P := by
        ext z; rw [mem_genericSet hG'_gen.subset, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
        constructor
        · rintro ⟨x, hxG, hxk, rfl⟩
          obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hxk
          exact ⟨a, ha, p, (ZFSet.mem_sep.mp hp).1, (mem_genericSet hG.subset).mpr hxG,
            (ZFSet.mem_sep.mp hp).2, rfl⟩
        · rintro ⟨a, ha, p, hres, hapG, hdom, rfl⟩
          exact ⟨ZFSet.pair a p, (mem_genericSet hG.subset).mp hapG,
            ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hres, hdom⟩⟩, rfl⟩
      rw [h_eq]
      have hdom_sub : Definable2 W fun p k ↦ ∀ x ∈ W, (∃ y ∈ W, ZFSet.pair x y ∈ p) → x ∈ k := by
        zfdef
      have hdef : Definable1 W fun z ↦
          ∃ k ∈ δ, ∃ a ∈ B.P, ∃ p ∈ C.reservoir,
            ZFSet.pair a p ∈ genericSet I.poset G ∧
            (∀ x ∈ W, (∃ y ∈ W, ZFSet.pair x y ∈ p) → x ∈ k) ∧
            z = ZFSet.pair k (ZFSet.pair a p) := by
        zfdef [hdom_sub]
      refine sep_mem_of_definable (hdef.of_iff fun ρ _ ↦
        exists_congr fun k ↦ and_congr_right fun _ ↦
        exists_congr fun a ↦ and_congr_right fun _ ↦
        exists_congr fun p ↦ and_congr_right fun hp ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_) hWm_S
      have hpm : p ∈ W := TransitiveModel.trans hWm_R hp
      constructor
      · intro hall x hx
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        have hxm := TransitiveModel.trans (TransitiveModel.trans hpm hy)
          (ZFSet.mem_pair.mpr (.inl rfl))
        exact hall x (TransitiveModel.trans hxm (ZFSet.mem_singleton.mpr rfl))
          ⟨y, TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hpm hy)
            (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), hy⟩
      · intro hsub x _ ⟨y, _, hy⟩
        exact hsub (mem_dom.mpr ⟨y, hy⟩)
    rintro x ⟨τ, hτM, _, rfl⟩
    exact val_mem_of_transitiveModel hG'_in (fun p ↦ mem_genericSet hG'_gen.subset)
      (subset_genericExtension I.poset hG.one_mem hτM)
  have hsub2 : (M.extend I.poset hG).carrier ⊆ (M.extend S.poset hG'_gen).carrier := by
    let W := (M.extend S.poset hG'_gen).carrier
    have hWm_δ : δ ∈ W := subset_genericExtension S.poset hG'_gen.one_mem I.mem
    have hWm_I : I.poset.P ∈ W := subset_genericExtension S.poset hG'_gen.one_mem I.poset.P_mem
    have hWm_G' : genericSet S.poset G' ∈ W :=
      genericSet_mem_genericExtension S.poset hG'_gen.toIsFilter
    have hG_in : genericSet I.poset G ∈ W := by
      have h_eq : genericSet I.poset G = ZFSet.sep
          (fun x ↦ ∃ k ∈ δ, ZFSet.pair k x ∈ genericSet S.poset G') I.poset.P := by
        ext x; rw [mem_genericSet hG.subset, ZFSet.mem_sep]
        constructor
        · intro hx
          obtain ⟨k, hk, hxk⟩ := I.support_bounded_omega2 hδ (hG.subset hx)
          exact ⟨hG.subset hx, k, hk, (mem_genericSet hG'_gen.subset).mpr
            ⟨S.mem_carrier.mpr ⟨k, hk, x, hxk, rfl⟩, k, hk, x, hx, hxk, rfl⟩⟩
        · rintro ⟨_, k, hk, hmem⟩
          obtain ⟨_, _, _, q, hqG, _, heq⟩ := (mem_genericSet hG'_gen.subset).mp hmem
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          exact hqG
      rw [h_eq]
      have hpair : Definable3 W fun k x z ↦ z = ZFSet.pair k x := by zfdef
      have hdef' : Definable1 W fun x ↦
          ∃ k ∈ δ, ∃ z ∈ genericSet S.poset G', z = ZFSet.pair k x := by
        zfdef [hpair]
      exact sep_mem_of_definable (hdef'.of_iff fun _ _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, hz, he⟩ ↦ he ▸ hz, fun hm ↦ ⟨_, hm, rfl⟩⟩) hWm_I
    rintro x ⟨τ, hτM, _, rfl⟩
    exact val_mem_of_transitiveModel hG_in (fun p ↦ mem_genericSet hG.subset)
      (subset_genericExtension S.poset hG'_gen.one_mem hτM)
  exact ⟨hG'_gen, Set.Subset.antisymm hsub1 hsub2, hstage⟩

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
