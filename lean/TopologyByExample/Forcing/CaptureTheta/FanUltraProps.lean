/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanLiftUltra
public import TopologyByExample.Forcing.CaptureTheta.DetCodeSubst

/-!
# Ultrafilter and coherence properties via Cantor-space deterministic codes

We prove the clean Cantor-domain reduction connecting `CaptureFrame.Base`,
`borel_phi_mem`, `DetCodeOps`, `DetCodeSubst.hasEval_cantor_lift`, and
`GuideLift.CodedUltraLift`:

1. `borel_eq_inter_cantor`: for `X ⊆ cantorRealsIn V`, every
   `B ∈ borel V X l` is `A ∩ tuples V X l` for some
   `A ∈ borel V (cantorRealsIn V) l`.
2. `exists_cantor_code_of_borel`: every `B ∈ borel V X (zfNat n)` (for
   `0 < n`) has a deterministic code `C ∈ V` evaluating on `cantorRealsIn V`
   to `A` with `A ∩ tuples V X (zfNat n) = B` (via `exists_code_of_borel`).
3. `evalCodeOn_eq_of_agree_on_X`: if `C₁, C₂ ∈ V` evaluate on
   `cantorRealsIn V` to sets agreeing on `tuples V X (zfNat n)`, and
   non-positive codes in `V` miss `x`, then
   `evalCodeOn W n C₁ x ↔ evalCodeOn W n C₂ x`.
4. `pairOfUltraC`, `pairOfUltraC_mem`, `liftUltraOfPairs_isUltra`,
   `liftUltraOfPairs_extends`, `liftUltraOfPairs_ext`: full ultrafilter,
   extension, and coherence theorems across all arities `n ≤ n + k`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame Capture.Trace

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S U₀ C C₁ C₂ A A₁ A₂ B x z : ZFSet.{u}} {n k : ℕ}

/-- Local abbreviation: `codeBase (zfNat n) ∈ V`. -/
private theorem cbMem (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    codeBase.{u} (zfNat n) ∈ V :=
  codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))

/-! ### 1. Restricting Cantor-space Borel sets to `X` -/

/-- `tuples V X l ⊆ tuples V (cantorRealsIn V) l` when `X ⊆ cantorRealsIn V`. -/
theorem tuples_sub_cantor (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V) (l : ZFSet.{u})
    (hl : l ∈ ZFSet.omega.{u}) :
    tuples V X l ⊆ tuples V (cantorRealsIn V) l := fun t ht ↦ by
  have htf := (mem_tuples hX hl).mp ht
  exact (mem_tuples cantorRealsIn_mem hl).mpr
    ⟨fun w hw ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hw)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hXsub hb⟩,
      htf.2⟩

/-- When `X ∈ V` and `X ⊆ cantorRealsIn V`, every Borel subset of
`tuples V X l` is the trace `A ∩ tuples V X l` of a Borel subset
`A ∈ borel V (cantorRealsIn V) l`. -/
theorem borel_eq_inter_cantor (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u})
    (hB : B ∈ borel V X l) :
    ∃ A ∈ borel V (cantorRealsIn V) l, A ∩ tuples V X l = B := by
  have hlv : l ∈ V := TransitiveModel.trans omega_mem hl
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hTx : tuples V X l ∈ V := tuples_mem _ hX _ hlv
  have hTc : tuples V (cantorRealsIn V) l ∈ V := tuples_mem _ hcr _ hlv
  have hBc : borel V (cantorRealsIn V) l ∈ V := borel_mem _ hcr _ hlv
  have hTx_sub : tuples V X l ⊆ tuples V (cantorRealsIn V) l := fun t ht ↦ by
    have htf := (mem_tuples hX hl).mp ht
    exact (mem_tuples hcr hl).mpr
      ⟨fun w hw ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hw)
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hXsub hb⟩,
        htf.2⟩
  let Good := ZFSet.sep (fun D ↦ ∃ A ∈ borel V (cantorRealsIn V) l, A ∩ tuples V X l = D)
    (borel V X l)
  have hGm : Good ∈ V := sep_mem_of_definable
    (by
      have h : Definable1 V fun D ↦ ∃ A ∈ borel V (cantorRealsIn V) l,
          ∀ t ∈ V, t ∈ D ↔ t ∈ A ∧ t ∈ tuples V X l := by zfdef
      refine h.of_iff fun ρ hρ ↦ exists_congr fun A ↦ and_congr_right fun hAb ↦
        ⟨fun hall ↦ ZFSet.ext fun t ↦ ?_, fun he t _ ↦ ?_⟩
      · by_cases ht : t ∈ V
        · exact (hall t ht).trans (by rw [ZFSet.mem_inter]) |>.symm
        · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h').2)).elim,
            fun h' ↦ (ht (TransitiveModel.trans (hρ 0) h')).elim⟩
      · rw [← he, ZFSet.mem_inter]) (borel_mem _ hX _ hlv)
  have hcyl : cylinders V X l ⊆ Good := by
    intro D hD
    obtain ⟨hDm, hDsub, i, hi, j, hj, b, hb, hiff⟩ := (mem_cylinders hX hlv).mp hD
    let A := cylSet V (cantorRealsIn V) l i j b
    have hAb : A ∈ borel V (cantorRealsIn V) l :=
      cylinder_borel hcr hlv (cylSet_mem_cylinders hcr hlv hi hj hb)
    have heq : A ∩ tuples V X l = D := ZFSet.ext fun t ↦ by
      rw [ZFSet.mem_inter]
      change (t ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = b)
        (tuples V (cantorRealsIn V) l) ∧ t ∈ tuples V X l) ↔ t ∈ D
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨⟨_, he⟩, ht⟩; exact (hiff t ht).mpr he
      · intro ht; exact ⟨⟨hTx_sub (hDsub ht), (hiff t (hDsub ht)).mp ht⟩, hDsub ht⟩
    exact ZFSet.mem_sep.mpr ⟨cylinder_borel hX hlv hD, A, hAb, heq⟩
  have hcl : SigmaClosed V (tuples V X l) Good := by
    refine ⟨fun _ hD ↦ borel_sub hX hlv (ZFSet.mem_sep.mp hD).1, ?_, ?_⟩
    · intro D hD
      obtain ⟨hDb, A, hAb, hAe⟩ := ZFSet.mem_sep.mp hD
      refine ZFSet.mem_sep.mpr
        ⟨(borel_closed hX hlv).compl D hDb,
         CaptureTraces.neg (tuples V (cantorRealsIn V) l) A,
         (borel_closed hcr hlv).compl A hAb, ?_⟩
      ext t; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
      rw [← hAe, ZFSet.mem_inter]
      exact ⟨fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, fun ⟨ha, _⟩ ↦ hn ha⟩,
        fun ⟨ht, hn⟩ ↦ ⟨⟨hTx_sub ht, fun ha ↦ hn ⟨ha, ht⟩⟩, ht⟩⟩
    · intro Fam hFm hFsub hFcnt
      have hrel : Definable2 V fun D A ↦ A ∩ tuples V X l = D := by
        have h : Definable2 V fun D A ↦ ∀ t ∈ V, t ∈ D ↔ t ∈ A ∧ t ∈ tuples V X l := by zfdef
        refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun t ↦ ?_, fun he t _ ↦ ?_⟩
        · by_cases ht : t ∈ V
          · exact (hall t ht).trans (by rw [ZFSet.mem_inter]) |>.symm
          · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h').2)).elim,
              fun h' ↦ (ht (TransitiveModel.trans (hρ 0) h')).elim⟩
        · rw [← he, ZFSet.mem_inter]
      obtain ⟨f, hfm, hff, hfeq⟩ := exists_selector_of_definable hFm hBc hrel
        fun D hD ↦ (ZFSet.mem_sep.mp (hFsub hD)).2
      have hAm : ran f ∈ V := ran_mem hfm
      have hAsub : ran f ⊆ borel V (cantorRealsIn V) l := fun A hA ↦ by
        obtain ⟨D, hD⟩ := mem_ran.mp hA
        exact (ZFSet.pair_mem_prod.mp (hff.1 hD)).2
      have hAcnt : IsCountableIn V (ran f) := countable_range hFm hFcnt hfm hff
      have hUb : ZFSet.sUnion (ran f) ∈ borel V (cantorRealsIn V) l :=
        (borel_closed hcr hlv).join (ran f) hAm hAsub hAcnt
      have hUbX : ZFSet.sUnion Fam ∈ borel V X l :=
        (borel_closed hX hlv).join Fam hFm (fun _ h ↦ (ZFSet.mem_sep.mp (hFsub h)).1) hFcnt
      refine ZFSet.mem_sep.mpr ⟨hUbX, ZFSet.sUnion (ran f), hUb, ?_⟩
      ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨⟨A, hA, htA⟩, htX⟩
        obtain ⟨D, hD⟩ := mem_ran.mp hA
        have hDF : D ∈ Fam := (ZFSet.pair_mem_prod.mp (hD |> hff.1)).1
        have hAe : A = apply f D := (apply_eq_of_mem (isFunction_of_isFunc hff) hD).symm
        refine ⟨D, hDF, ?_⟩
        rw [← hfeq D hDF, ZFSet.mem_inter]
        exact ⟨hAe ▸ htA, htX⟩
      · rintro ⟨D, hDF, htD⟩
        rw [← hfeq D hDF, ZFSet.mem_inter] at htD
        exact ⟨⟨apply f D, mem_ran.mpr ⟨D, graph hff hDF⟩, htD.1⟩, htD.2⟩
  exact (ZFSet.mem_sep.mp (borel_le hX hlv hGm hcl hcyl hB)).2

/-- Every `B ∈ borel V X (zfNat n)` (for `0 < n`, `X ⊆ cantorRealsIn V`) is
the trace on `tuples V X (zfNat n)` of a deterministic Borel code `C ∈ V`
evaluating on `cantorRealsIn V`. -/
theorem exists_cantor_code_of_borel (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hn : 0 < n) (hB : B ∈ borel V X (zfNat n)) :
    ∃ C ∈ V, ∃ A ∈ borel V (cantorRealsIn V) (zfNat n),
      HasEval V (cantorRealsIn V) (zfNat n) C A ∧ A ∩ tuples V X (zfNat n) = B := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have h0n : (∅ : ZFSet.{u}) ∈ zfNat n := by
    change zfNat.{u} 0 ∈ zfNat.{u} n; exact zfNat_mem_iff.mpr hn
  obtain ⟨A, hAb, hAe⟩ := borel_eq_inter_cantor hX hXsub hnw hB
  have hreal : ∀ t ∈ tuples V (cantorRealsIn V) (zfNat n),
      apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
    have htf := (mem_tuples cantorRealsIn_mem hnw).mp ht
    have h0f := (mem_cantorRealsIn.mp (apply_mem_codomain htf h0n)).2
    have h0w : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
    have hm : apply (apply t ∅) ∅ ∈ zfNat.{u} 2 := apply_mem_codomain h0f h0w
    exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hm
  obtain ⟨C, hCm, hEv⟩ := exists_code_of_borel cantorRealsIn_mem hnw h0n hreal hAb
  exact ⟨C, hCm, A, hAb, hEv, hAe⟩

/-! ### 2. Tracing a Cantor-space evaluation to `X` and code equivalence -/

/-- Tracing a Cantor-space `HasEval` onto a subset `X ⊆ cantorRealsIn V`
simply intersects every evaluation node with `tuples V X (zfNat n)`. -/
theorem hasEval_trace (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (he : HasEval V (cantorRealsIn V) (zfNat n) C A) :
    HasEval V X (zfNat n) C (A ∩ tuples V X (zfNat n)) := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
  have hTx : tuples V X (zfNat n) ∈ V := tuples_mem _ hX _ hnv
  have hTx_sub : tuples V X (zfNat n) ⊆ tuples V (cantorRealsIn V) (zfNat n) := fun t ht ↦ by
    have htf := (mem_tuples hX hnw).mp ht
    exact (mem_tuples cantorRealsIn_mem hnw).mpr
      ⟨fun w hw ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hw)
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hXsub hb⟩,
        htf.2⟩
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hroot, hval⟩ := he
  have hdomE : dom E ∈ V := dom_mem hEm
  have hrel : Definable2 V fun s B ↦ B = apply E s ∩ tuples V X (zfNat n) := by
    have h : Definable2 V fun s B ↦ ∀ z ∈ V,
        z ∈ B ↔ z ∈ apply E s ∧ z ∈ tuples V X (zfNat n) := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun z ↦ ?_, fun he z _ ↦ ?_⟩
    · by_cases hz : z ∈ V
      · exact (hall z hz).trans (by rw [ZFSet.mem_inter])
      · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 1) h')).elim,
          fun h' ↦ (hz (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h').2)).elim⟩
    · rw [he, ZFSet.mem_inter]
  obtain ⟨E', hE'm, hE'f, hE'eq⟩ := exists_selector_of_definable hdomE (powersetIn_mem hTx) hrel
    fun s hs ↦ by
      have hsm : apply E s ∈ V := apply_mem hEm (TransitiveModel.trans hdomE hs)
      exact ⟨apply E s ∩ tuples V X (zfNat n),
        (mem_powersetIn hTx).mpr ⟨inter_mem hsm hTx, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, rfl⟩
  have hdom_eq : dom E' = dom E := dom_eq_of_isFunc hE'f
  refine ⟨hCsub, hdet, E', hE'm, α, hαm, r, hrm,
    ⟨hce.ord, isFunction_of_isFunc hE'f, hce.rFun, hce.dom_eq.trans hdom_eq.symm,
      fun s hs ↦ by rw [hdom_eq] at hs; exact hce.rank_mem s hs,
      fun s hs ↦ ?_⟩,
    hdom_eq.symm ▸ hroot, by rw [hE'eq ∅ hroot, hval]⟩
  rw [hdom_eq] at hs
  rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hC, hEs⟩ |
      ⟨hC, hsn, hr, hEs⟩ | ⟨hC, hsn, hEs⟩
  · refine .inl ⟨i, hi, j, hj, b, hb, hC, ?_⟩
    rw [hE'eq s hs, hEs]
    ext t; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
    exact ⟨fun ⟨⟨_, h⟩, ht⟩ ↦ ⟨ht, h⟩, fun ⟨ht, h⟩ ↦ ⟨⟨hTx_sub ht, h⟩, ht⟩⟩
  · refine .inr (.inl ⟨hC, by rwa [hdom_eq], hr, ?_⟩)
    rw [hE'eq s hs, hEs]
    ext t; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
    rw [hE'eq _ hsn, ZFSet.mem_inter]
    exact ⟨fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, fun ⟨h, _⟩ ↦ hn h⟩,
      fun ⟨ht, hn⟩ ↦ ⟨⟨hTx_sub ht, fun h ↦ hn ⟨h, ht⟩⟩, ht⟩⟩
  · refine .inr (.inr ⟨hC, by rwa [hdom_eq], ?_⟩)
    rw [hE'eq s hs, hEs]
    ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
    constructor
    · rintro ⟨⟨_, m, hm, htm⟩, ht⟩
      exact ⟨ht, m, hm, (hE'eq _ (hsn m hm).1).symm ▸ ZFSet.mem_inter.mpr ⟨htm, ht⟩⟩
    · rintro ⟨ht, m, hm, htm⟩
      rw [hE'eq _ (hsn m hm).1, ZFSet.mem_inter] at htm
      exact ⟨⟨hTx_sub ht, m, hm, htm.1⟩, ht⟩

/-- `pairInterCode V n C₁ C₂ ∈ V`. -/
private theorem pairInterCode_mem {C₁ C₂ : ZFSet.{u}} (h1 : C₁ ∈ V) (h2 : C₂ ∈ V) :
    pairInterCode V n C₁ C₂ ∈ V := by
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ := negCode_mem h1
  have _ := negCode_mem h2
  exact negCode_mem (unionCode_mem n
    (pairSep_mem (by zfdef) omega_mem (powersetIn_mem (cbMem V n))))

/-- `pairInterCode` is independent of the ambient model `V ⊆ W` once
`C₁, C₂ ∈ V` are valid subsets of `codeBase (zfNat n)`. -/
private theorem pairInterCode_eq_of_sub (hVW : V ⊆ W) {C₁ C₂ : ZFSet.{u}}
    (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (hs1 : negCode C₁ ⊆ codeBase (zfNat n))
    (hs2 : negCode C₂ ⊆ codeBase (zfNat n)) :
    pairInterCode V n C₁ C₂ = pairInterCode W n C₁ C₂ := by
  unfold pairInterCode pairUnionCode; congr 1; congr 1
  ext z; simp only [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, rfl, hr⟩
    exact ⟨a, ha, b, (mem_powersetIn (cbMem W n)).mpr
      ⟨hVW ((mem_powersetIn (cbMem V n)).mp hb).1,
       ((mem_powersetIn (cbMem V n)).mp hb).2⟩, rfl, hr⟩
  · rintro ⟨a, ha, b, _, rfl, hr⟩
    rcases hr with ⟨h0, rfl⟩ | ⟨hne, rfl⟩
    · exact ⟨a, ha, _, (mem_powersetIn (cbMem V n)).mpr ⟨negCode_mem h1, hs1⟩,
        rfl, Or.inl ⟨h0, rfl⟩⟩
    · exact ⟨a, ha, _, (mem_powersetIn (cbMem V n)).mpr ⟨negCode_mem h2, hs2⟩,
        rfl, Or.inr ⟨hne, rfl⟩⟩

/-- If `C₁, C₂ ∈ V` evaluate on `cantorRealsIn V` to sets `A₁, A₂` whose traces
on `tuples V X (zfNat n)` agree, and every non-positive code in `V` misses `x`,
then `evalCodeOn W n C₁ x ↔ evalCodeOn W n C₂ x`. -/
theorem evalCodeOn_eq_of_agree_on_X (hVW : V ⊆ W) (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hC₁m : C₁ ∈ V) (hC₂m : C₂ ∈ V)
    (he₁ : HasEval V (cantorRealsIn V) (zfNat n) C₁ A₁)
    (he₂ : HasEval V (cantorRealsIn V) (zfNat n) C₂ A₂)
    (hagree : ∀ y ∈ tuples V X (zfNat n), y ∈ A₁ ↔ y ∈ A₂)
    (hnonpos : ∀ C D, C ∈ V → HasEval V X (zfNat n) C D →
      ¬ Positive V X (zfNat n) D → ¬ evalCodeOn W n C x)
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n C₁ x ↔ evalCodeOn W n C₂ x := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hdir : ∀ {P₁ P₂ B₁ B₂ : ZFSet.{u}}, P₁ ∈ V → P₂ ∈ V →
      HasEval V (cantorRealsIn V) (zfNat n) P₁ B₁ →
      HasEval V (cantorRealsIn V) (zfNat n) P₂ B₂ →
      (∀ y ∈ tuples V X (zfNat n), y ∈ B₁ → y ∈ B₂) →
      evalCodeOn W n P₁ x → evalCodeOn W n P₂ x := by
    intro P₁ P₂ B₁ B₂ hP₁m hP₂m hE₁ hE₂ hsub hx₁
    by_contra hx₂
    let Cdiff := pairInterCode V n P₁ (negCode P₂)
    have hCd_m : Cdiff ∈ V := pairInterCode_mem hP₁m (negCode_mem hP₂m)
    have hEd_c := hasEval_pairInterCode hcr hP₁m (negCode_mem hP₂m) hE₁ (hasEval_negCode hcr hE₂)
    have hEd_X := hasEval_trace hX hXsub hEd_c
    have hnot_pos : ¬ Positive V X (zfNat n)
        ((B₁ ∩ CaptureTraces.neg (tuples V (cantorRealsIn V) (zfNat n)) B₂) ∩
          tuples V X (zfNat n)) := by
      intro hpos
      obtain ⟨t, _, _, _, hmem⟩ := hpos ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      obtain ⟨h12, htX⟩ := ZFSet.mem_inter.mp hmem
      obtain ⟨ht1, ht2⟩ := ZFSet.mem_inter.mp h12
      exact (CaptureTraces.mem_neg.mp ht2).2 (hsub t htX ht1)
    obtain ⟨B₁W, hB₁Wm, hE₁W⟩ := hasEval_cantor_lift hVW hP₁m hE₁
    obtain ⟨B₂W, hB₂Wm, hE₂W⟩ := hasEval_cantor_lift hVW hP₂m hE₂
    have hEV_neg : HasEval W (cantorRealsIn W) (zfNat n) (negCode P₂)
        (CaptureTraces.neg (tuples W (cantorRealsIn W) (zfNat n)) B₂W) :=
      hasEval_negCode cantorRealsIn_mem hE₂W
    have hCd_eq : pairInterCode V n P₁ (negCode P₂) = pairInterCode W n P₁ (negCode P₂) :=
      pairInterCode_eq_of_sub hVW hP₁m (negCode_mem hP₂m)
        (hasEval_negCode hcr hE₁).1 (hasEval_negCode hcr (hasEval_negCode hcr hE₂)).1
    have hx1_in : x ∈ B₁W := by
      obtain ⟨B₁', _, hE₁', hmem⟩ := hx₁
      rwa [HasEval.unique hE₁' hE₁W] at hmem
    have hx2_out : x ∉ B₂W := fun h ↦ hx₂ ⟨B₂W, hB₂Wm, hE₂W, h⟩
    have hev_diff : evalCodeOn W n Cdiff x := by
      change evalCodeOn W n (pairInterCode V n P₁ (negCode P₂)) x
      rw [hCd_eq]
      exact (evalCodeOn_pairInterCode (hVW hP₁m) (hVW (negCode_mem hP₂m)) hE₁W hEV_neg).mpr
        ⟨⟨B₁W, hB₁Wm, hE₁W, hx1_in⟩,
         ⟨_, sdiff_mem (tuples_mem _ cantorRealsIn_mem _
            (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hB₂Wm,
          hEV_neg, CaptureTraces.mem_neg.mpr ⟨hx, hx2_out⟩⟩⟩
    exact hnonpos Cdiff _ hCd_m hEd_X hnot_pos hev_diff
  exact ⟨hdir hC₁m hC₂m he₁ he₂ (fun y hy h ↦ (hagree y hy).mp h),
    hdir hC₂m hC₁m he₂ he₁ (fun y hy h ↦ (hagree y hy).mpr h)⟩

/-! ### 3. Cantor-code pairs and lifted ultrafilter properties -/

/-- The `V`-internal set of pairs `(C, C_phi)` where `C : ω → codes n` and
`C_phi : codes n` evaluate on `cantorRealsIn V` so that `C_phi` decides the
`U₀`-limit of `C` on `tuples V X (zfNat n)`. -/
def pairOfUltraC (V : Set ZFSet.{u}) [TransitiveModel V] (X U₀ : ZFSet.{u}) (n : ℕ) :
    ZFSet.{u} :=
  let cb := powersetIn V (codeBase (zfNat n))
  ZFSet.sep (fun pr ↦
    (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
      HasEval V (cantorRealsIn V) (zfNat n) (apply (unpack pr).1 m) B) ∧
    ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (unpack pr).2 Bp ∧
      ∀ y ∈ tuples V X (zfNat n),
        y ∈ Bp ↔ ZFSet.sep (fun m ↦ evalCodeOn V n (apply (unpack pr).1 m) y)
          ZFSet.omega.{u} ∈ U₀)
    (ZFSet.prod (funsIn V ZFSet.omega.{u} cb) cb)

/-- `pairOfUltraC V X U₀ n ∈ V`. -/
theorem pairOfUltraC_mem (hX : X ∈ V) (hU₀ : U₀ ∈ V) (n : ℕ) :
    pairOfUltraC V X U₀ n ∈ V := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem (codeBase_mem hnv)
  have hfm : funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) ∈ V :=
    funsIn_mem omega_mem hcbm
  have hTm : tuples V X (zfNat n) ∈ V := tuples_mem _ hX _ hnv
  have hdef_ev : Definable2 V fun C y ↦ evalCodeOn V n C y := by
    unfold evalCodeOn; zfdef [def_hasEval hcr hnv]
  have hpair_mem {p : ZFSet.{u}} (hp : p ∈ V) :
      (∃ a ∈ V, ∃ b ∈ V, p = ZFSet.pair a b) → (unpack p).1 ∈ V ∧ (unpack p).2 ∈ V := by
    rintro ⟨a, ha, b, hb, rfl⟩; rw [unpack_pair]; exact ⟨ha, hb⟩
  have hdef : Definable1 V fun pr ↦
      ∃ C ∈ V, ∃ Cp ∈ V, pr = ZFSet.pair C Cp ∧
        (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply C m) B) ∧
        ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cp Bp ∧
          ∀ y ∈ tuples V X (zfNat n),
            y ∈ Bp ↔ ∃ s ∈ U₀, ∀ m ∈ V,
              m ∈ s ↔ m ∈ ZFSet.omega.{u} ∧ evalCodeOn V n (apply C m) y := by
    zfdef [def_hasEval hcr hnv, hdef_ev, def_app, app_mem]
  have heq : pairOfUltraC V X U₀ n = ZFSet.sep (fun pr ↦
      ∃ C ∈ V, ∃ Cp ∈ V, pr = ZFSet.pair C Cp ∧
        (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply C m) B) ∧
        ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cp Bp ∧
          ∀ y ∈ tuples V X (zfNat n),
            y ∈ Bp ↔ ∃ s ∈ U₀, ∀ m ∈ V,
              m ∈ s ↔ m ∈ ZFSet.omega.{u} ∧ evalCodeOn V n (apply C m) y)
      (ZFSet.prod (funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))
        (powersetIn V (codeBase (zfNat n)))) := by
    ext pr; simp only [pairOfUltraC, ZFSet.mem_sep]
    refine and_congr_right fun hpr ↦ ?_
    obtain ⟨C, hCp, Cp, hCpp, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hCm : C ∈ V := TransitiveModel.trans hfm hCp
    have hCpm : Cp ∈ V := TransitiveModel.trans hcbm hCpp
    rw [unpack_pair]
    constructor
    · rintro ⟨h1, Bp, hBpm, hBp, hiff⟩
      refine ⟨C, hCm, Cp, hCpm, rfl, h1, Bp, hBpm, hBp, fun y hy ↦ (hiff y hy).trans ?_⟩
      constructor
      · intro hU
        exact ⟨_, hU, fun m _ ↦ ZFSet.mem_sep⟩
      · rintro ⟨s, hsU, hall⟩
        have hse : s = ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} :=
          ZFSet.ext fun m ↦ by
            by_cases hm : m ∈ V
            · exact (hall m hm).trans (by rw [ZFSet.mem_sep])
            · exact ⟨fun h' ↦ (hm (TransitiveModel.trans (TransitiveModel.trans hU₀ hsU) h')).elim,
                fun h' ↦ (hm (TransitiveModel.trans omega_mem (ZFSet.mem_sep.mp h').1)).elim⟩
        exact hse ▸ hsU
    · rintro ⟨C', _, Cp', _, he, h1, Bp, hBpm, hBp, hiff⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨h1, Bp, hBpm, hBp, fun y hy ↦ (hiff y hy).trans ?_⟩
      constructor
      · rintro ⟨s, hsU, hall⟩
        have hse : s = ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} :=
          ZFSet.ext fun m ↦ by
            by_cases hm : m ∈ V
            · exact (hall m hm).trans (by rw [ZFSet.mem_sep])
            · exact ⟨fun h' ↦ (hm (TransitiveModel.trans (TransitiveModel.trans hU₀ hsU) h')).elim,
                fun h' ↦ (hm (TransitiveModel.trans omega_mem (ZFSet.mem_sep.mp h').1)).elim⟩
        exact hse ▸ hsU
      · intro hU; exact ⟨_, hU, fun m _ ↦ ZFSet.mem_sep⟩
  rw [heq]
  exact sep_mem_of_definable hdef (prod_mem hfm hcbm)

/-- Lifting a `pairOfUltraC` witness from arity `n` to arity `n + k` leaves
the code pair literally unchanged (via `hasEval_pad`). -/
theorem pairOfUltraC_pad (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V) (hn : 0 < n) {pr : ZFSet.{u}}
    (hpr : pr ∈ pairOfUltraC V X U₀ n) (k : ℕ) :
    pr ∈ pairOfUltraC V X U₀ (n + k) := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hmkw : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + k)
  have hsub_n : zfNat.{u} n ⊆ zfNat.{u} (n + k) := zfNat_subset_iff.mpr (Nat.le_add_right n k)
  have hcb_sub : codeBase.{u} (zfNat n) ⊆ codeBase.{u} (zfNat (n + k)) := codeBase_mono hsub_n
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hTnk : tuples V (cantorRealsIn V) (zfNat (n + k)) ∈ V :=
    tuples_mem _ hcr _ (TransitiveModel.trans omega_mem hmkw)
  have hdef_dl : ∀ A ∈ V, ZFSet.sep (fun u ↦ dropLast n u ∈ A)
      (tuples V (cantorRealsIn V) (zfNat (n + k))) ∈ V := fun A hAm ↦ by
    have h1 : Definable2 V fun p q ↦ q = dropLast n p := by
      have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
      have h : Definable2 V fun p q ↦ ∀ z ∈ V, z ∈ q ↔ z ∈ p ∧
          ∃ a ∈ zfNat n, ∃ b ∈ V, z = ZFSet.pair a b := by zfdef
      refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun z ↦ ?_, fun he z _ ↦ ?_⟩
      · by_cases hz : z ∈ V
        · refine (hall z hz).trans ?_
          rw [dropLast, mem_restrict]
          exact and_congr_right fun hz0 ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
            ⟨fun ⟨b, _, hze⟩ ↦ ⟨b, hze⟩, fun ⟨b, hze⟩ ↦ by
              have hxy : ({a, b} : ZFSet.{u}) ∈ V := TransitiveModel.trans
                (hze ▸ TransitiveModel.trans (hρ 0) hz0)
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              exact ⟨b, TransitiveModel.trans hxy
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hze⟩⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 1) h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (hρ 0) (mem_restrict.mp h').1)).elim⟩
      · rw [he, dropLast, mem_restrict]
        exact and_congr_right fun hz0 ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
          ⟨fun ⟨b, hze⟩ ↦ by
            have hxy : ({a, b} : ZFSet.{u}) ∈ V := TransitiveModel.trans
              (hze ▸ TransitiveModel.trans (hρ 0) hz0)
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            exact ⟨b, TransitiveModel.trans hxy
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hze⟩,
           fun ⟨b, _, hze⟩ ↦ ⟨b, hze⟩⟩
    have hdm : ∀ u ∈ V, dropLast n u ∈ V := fun u hu ↦ by
      have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
      have hd : Definable1 V fun w ↦ ∃ a ∈ zfNat n, ∃ b ∈ V, w = ZFSet.pair a b := by zfdef
      have heq : dropLast n u = ZFSet.sep
          (fun w ↦ ∃ a ∈ zfNat n, ∃ b ∈ V, w = ZFSet.pair a b) u := ZFSet.ext fun w ↦ by
        rw [dropLast, mem_restrict, ZFSet.mem_sep]
        exact and_congr_right fun hw ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
          ⟨fun ⟨b, hwe⟩ ↦ by
            have hxy : ({a, b} : ZFSet.{u}) ∈ V := TransitiveModel.trans
              (hwe ▸ TransitiveModel.trans hu hw)
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            exact ⟨b, TransitiveModel.trans hxy
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hwe⟩,
           fun ⟨b, _, hwe⟩ ↦ ⟨b, hwe⟩⟩
      rw [heq]; exact sep_mem_of_definable hd hu
    have h : Definable1 V fun u ↦ ∃ w ∈ V, w = dropLast n u ∧ w ∈ A := by zfdef [h1]
    exact sep_mem_of_definable (h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hw, hm⟩ ↦ hw ▸ hm, fun hm ↦ ⟨_, hdm _ (hρ 0), rfl, hm⟩⟩) hTnk
  obtain ⟨hprod, hev_m, Bp, hBpm, hBp, hiff⟩ := ZFSet.mem_sep.mp (by
    unfold pairOfUltraC at hpr; exact hpr)
  obtain ⟨C, hCm, Cp, hCpm, rfl⟩ := ZFSet.mem_prod.mp hprod
  rw [unpack_pair] at hev_m hBp hiff
  have hcb_m : powersetIn V (codeBase (zfNat n)) ∈ V :=
    powersetIn_mem (cbMem V n)
  have hcb_m' : powersetIn V (codeBase (zfNat (n + k))) ∈ V :=
    powersetIn_mem (cbMem V (n + k))
  have hCf := (mem_funsIn omega_mem hcb_m).mp hCm
  have hC_m' : C ∈ funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat (n + k)))) :=
    (mem_funsIn omega_mem hcb_m').mpr ⟨hCf.1,
      ⟨fun w hw ↦ by
          obtain ⟨m, hm, D, hD, rfl⟩ := ZFSet.mem_prod.mp (hCf.2.1 hw)
          obtain ⟨hDm, hDs⟩ := (mem_powersetIn (cbMem V n)).mp hD
          exact ZFSet.pair_mem_prod.mpr
            ⟨hm, (mem_powersetIn (cbMem V (n + k))).mpr ⟨hDm, hDs.trans hcb_sub⟩⟩,
        hCf.2.2⟩⟩
  have hCp_m' : Cp ∈ powersetIn V (codeBase (zfNat (n + k))) := by
    obtain ⟨hm, hs⟩ := (mem_powersetIn (cbMem V n)).mp hCpm
    exact (mem_powersetIn (cbMem V (n + k))).mpr ⟨hm, hs.trans hcb_sub⟩
  unfold pairOfUltraC
  refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hC_m', hCp_m'⟩, ?_, ?_⟩
  · rw [unpack_pair]; intro m hm
    obtain ⟨B, hBm, hB⟩ := hev_m m hm
    exact ⟨_, hdef_dl B hBm, hasEval_pad hcr hn hB k⟩
  · rw [unpack_pair]
    refine ⟨_, hdef_dl Bp hBpm, hasEval_pad hcr hn hBp k, fun y hy ↦ ?_⟩
    have hdy : dropLast n y ∈ tuples V X (zfNat n) := dropLast_mem_tuples hX hy
    rw [ZFSet.mem_sep, and_iff_right (tuples_sub_cantor hX hXsub _ hmkw hy), hiff _ hdy]
    have hset_eq : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) (dropLast n y)) ZFSet.omega.{u} =
        ZFSet.sep (fun m ↦ evalCodeOn V (n + k) (apply C m) y) ZFSet.omega.{u} := by
      ext m; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hm ↦ ?_
      have hy_c : y ∈ tuples V (cantorRealsIn V) (zfNat (n + k)) := by
        have hy_f := (mem_tuples hX hmkw).mp hy
        exact (mem_tuples hcr hmkw).mpr
          ⟨fun w hw ↦ by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hy_f.1 hw)
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hXsub hb⟩,
            hy_f.2⟩
      exact (evalCodeOn_pad hn hy_c (hev_m m hm)).symm
    have h1 := congrArg (· ∈ U₀) hset_eq
    exact Iff.of_eq h1

/-- Helper: `liftUltraOfPairs` is upward-stable across arity extensions
`n → n + k` whenever `W₁ ⊆ W₂` and `dropLast n x₂ = x₁`. -/
theorem liftUltraOfPairs_sub_pad {W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W₂] {x₁ x₂ : ZFSet.{u}}
    (hVW₁ : V ⊆ W₁) (hW₁W₂ : W₁ ⊆ W₂) (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hn : 0 < n) (hx₁ : x₁ ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n))
    (hx₂ : x₂ ∈ tuples W₂ (cantorRealsIn W₂) (zfNat (n + k)))
    (hdrop : dropLast n x₂ = x₁)
    {A : ZFSet.{u}} (hA : A ∈ liftUltraOfPairs W₁ x₁ (pairOfUltraC V X U₀ n) n) :
    A ∈ liftUltraOfPairs W₂ x₂ (pairOfUltraC V X U₀ (n + k)) (n + k) := by
  obtain ⟨hAp, pr, hpr, hrep, hxCp⟩ := ZFSet.mem_sep.mp hA
  obtain ⟨hAm, hAsub⟩ := (mem_powersetIn omega_mem).mp hAp
  have hpr' := pairOfUltraC_pad hX hXsub hn hpr k
  obtain ⟨hprod, hev_m, Bp, hBpm, hBp, -⟩ := ZFSet.mem_sep.mp (by
    unfold pairOfUltraC at hpr; exact hpr)
  obtain ⟨C, hCm, Cp, hCpm, rfl⟩ := ZFSet.mem_prod.mp hprod
  rw [unpack_pair] at hev_m hBp hrep hxCp
  have hcb_m : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem (cbMem V n)
  have hCf := (mem_funsIn omega_mem hcb_m).mp hCm
  have hEV_abs : ∀ {D B : ZFSet.{u}}, D ∈ V →
      HasEval V (cantorRealsIn V) (zfNat n) D B →
      (evalCodeOn W₁ n D x₁ ↔ evalCodeOn W₂ (n + k) D x₂) := fun hDm hDB ↦ by
    have h1 := hasEval_cantor_lift hVW₁ hDm hDB
    have h2 := hasEval_cantor_lift (hVW₁.trans hW₁W₂) hDm hDB
    have ha := evalCodeOn_abs hW₁W₂ hx₁ h1 h2
    have hp := evalCodeOn_pad hn hx₂ h2
    rw [hdrop] at hp
    exact ha.trans hp.symm
  unfold liftUltraOfPairs
  refine ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn omega_mem).mpr ⟨hW₁W₂ hAm, hAsub⟩, ZFSet.pair C Cp, hpr', ?_, ?_⟩
  · intro m hm
    rw [unpack_pair]
    have hDm : apply C m ∈ V :=
      TransitiveModel.trans (powersetIn_mem (cbMem V n)) (apply_mem_codomain hCf.2 hm)
    obtain ⟨B, -, hB⟩ := hev_m m hm
    exact (hrep m hm).trans (hEV_abs hDm hB)
  · rw [unpack_pair]
    exact (hEV_abs (TransitiveModel.trans (powersetIn_mem (cbMem V n)) hCpm) hBp).mp hxCp

/-- Helper: `evalCodeOn` monotonicity under non-positivity: if `C₁, C₂ ∈ V`
evaluate on `cantorRealsIn V` to `A₁, A₂` with `A₁ ∩ T_X ⊆ A₂ ∩ T_X`, then
`evalCodeOn W n C₁ x → evalCodeOn W n C₂ x`. -/
theorem evalCodeOn_mono_on_X (hVW : V ⊆ W) (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hC₁m : C₁ ∈ V) (hC₂m : C₂ ∈ V)
    (he₁ : HasEval V (cantorRealsIn V) (zfNat n) C₁ A₁)
    (he₂ : HasEval V (cantorRealsIn V) (zfNat n) C₂ A₂)
    (hsub : ∀ y ∈ tuples V X (zfNat n), y ∈ A₁ → y ∈ A₂)
    (hnonpos : ∀ C D, C ∈ V → HasEval V X (zfNat n) C D →
      ¬ Positive V X (zfNat n) D → ¬ evalCodeOn W n C x)
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hx₁ : evalCodeOn W n C₁ x) :
    evalCodeOn W n C₂ x := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  by_contra hx₂
  let Cdiff := pairInterCode V n C₁ (negCode C₂)
  have hCd_m : Cdiff ∈ V := pairInterCode_mem hC₁m (negCode_mem hC₂m)
  have hEd_c := hasEval_pairInterCode hcr hC₁m (negCode_mem hC₂m) he₁ (hasEval_negCode hcr he₂)
  have hEd_X := hasEval_trace hX hXsub hEd_c
  have hnot_pos : ¬ Positive V X (zfNat n)
      ((A₁ ∩ CaptureTraces.neg (tuples V (cantorRealsIn V) (zfNat n)) A₂) ∩
        tuples V X (zfNat n)) := by
    intro hpos
    obtain ⟨t, _, _, _, hmem⟩ := hpos ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    obtain ⟨h12, htX⟩ := ZFSet.mem_inter.mp hmem
    obtain ⟨ht1, ht2⟩ := ZFSet.mem_inter.mp h12
    exact (CaptureTraces.mem_neg.mp ht2).2 (hsub t htX ht1)
  obtain ⟨B₁W, hB₁Wm, hE₁W⟩ := hasEval_cantor_lift hVW hC₁m he₁
  obtain ⟨B₂W, hB₂Wm, hE₂W⟩ := hasEval_cantor_lift hVW hC₂m he₂
  have hEV_neg : HasEval W (cantorRealsIn W) (zfNat n) (negCode C₂)
      (CaptureTraces.neg (tuples W (cantorRealsIn W) (zfNat n)) B₂W) :=
    hasEval_negCode cantorRealsIn_mem hE₂W
  have hCd_eq : pairInterCode V n C₁ (negCode C₂) = pairInterCode W n C₁ (negCode C₂) :=
    pairInterCode_eq_of_sub hVW hC₁m (negCode_mem hC₂m)
      (hasEval_negCode hcr he₁).1 (hasEval_negCode hcr (hasEval_negCode hcr he₂)).1
  have hx1_in : x ∈ B₁W := by
    obtain ⟨B₁', _, hE₁', hmem⟩ := hx₁
    rwa [HasEval.unique hE₁' hE₁W] at hmem
  have hx2_out : x ∉ B₂W := fun h ↦ hx₂ ⟨B₂W, hB₂Wm, hE₂W, h⟩
  have hev_diff : evalCodeOn W n Cdiff x := by
    change evalCodeOn W n (pairInterCode V n C₁ (negCode C₂)) x
    rw [hCd_eq]
    exact (evalCodeOn_pairInterCode (hVW hC₁m) (hVW (negCode_mem hC₂m)) hE₁W hEV_neg).mpr
      ⟨⟨B₁W, hB₁Wm, hE₁W, hx1_in⟩,
       ⟨_, sdiff_mem (tuples_mem _ cantorRealsIn_mem _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hB₂Wm,
        hEV_neg, CaptureTraces.mem_neg.mpr ⟨hx, hx2_out⟩⟩⟩
  exact hnonpos Cdiff _ hCd_m hEd_X hnot_pos hev_diff

/-- Helper: constant `V`-internal code sequence `m ↦ topCode V n` if `m ∈ A`
else `emptyCode V n`. -/
private theorem exists_const_code_seq (hn : 0 < n)
    {A : ZFSet.{u}} (hA : A ∈ powersetIn V ZFSet.omega.{u}) :
    ∃ C ∈ funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))),
      ∀ m ∈ ZFSet.omega.{u},
        (m ∈ A → apply C m = topCode V n) ∧ (m ∉ A → apply C m = emptyCode V n) := by
  obtain ⟨hAm, _⟩ := (mem_powersetIn omega_mem).mp hA
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcb_V : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem (cbMem V n)
  have _ := topCode_mem (V := V) n
  have _ := emptyCode_mem (V := V) n
  have hrel : Definable2 V fun m D ↦ (m ∈ A ∧ D = topCode V n) ∨ (m ∉ A ∧ D = emptyCode V n) := by
    zfdef
  obtain ⟨C, hCm, hCf, hCeq⟩ := exists_selector_of_definable omega_mem hcb_V hrel
    fun m _ ↦ by
      by_cases hm : m ∈ A
      · exact ⟨topCode V n, (mem_powersetIn (cbMem V n)).mpr
          ⟨topCode_mem n, (hasEval_topCode hcr hn).1⟩, .inl ⟨hm, rfl⟩⟩
      · exact ⟨emptyCode V n, (mem_powersetIn (cbMem V n)).mpr
          ⟨emptyCode_mem n, (hasEval_emptyCode hcr hn).1⟩, .inr ⟨hm, rfl⟩⟩
  exact ⟨C, (mem_funsIn omega_mem hcb_V).mpr ⟨hCm, hCf⟩, fun m hm ↦
    ⟨fun h ↦ (hCeq m hm).elim And.right (fun h' ↦ (h'.1 h).elim),
     fun h ↦ (hCeq m hm).elim (fun h' ↦ (h h'.1).elim) And.right⟩⟩

set_option linter.longDeclaration false in
/-- `liftUltraOfPairs` is a nonprincipal ultrafilter on `ω` in `W`. -/
theorem liftUltraOfPairs_isUltra (hVW : V ⊆ W) (hBase : CaptureFrame.Base V X S)
    (hXsub : X ⊆ cantorRealsIn V)
    (hsec : Sections V X) (_hU₀m : U₀ ∈ V) (hU₀ : Narrow.IsUltra V U₀)
    (hMeas : Measurable S (tests V X S) U₀) (hn : 0 < n)
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hnonpos : ∀ C D, C ∈ V → HasEval V X (zfNat n) C D →
      ¬ Positive V X (zfNat n) D → ¬ evalCodeOn W n C x)
    (hcov : ∀ A ∈ powersetIn W ZFSet.omega.{u},
      ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ V, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C B ∧
            B ∩ tuples V X (zfNat n) = apply R m ∧ evalCodeOn W n C x) :
    Narrow.IsUltra W (liftUltraOfPairs W x (pairOfUltraC V X U₀ n) n) := by
  have hX : X ∈ V := hBase.mem_X
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcb_m : codeBase.{u} (zfNat n) ∈ V := cbMem V n
  have hcb_V : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcb_m
  have hBm : borel V X (zfNat n) ∈ V := borel_mem _ hX _ hnv
  have hTcV : tuples V (cantorRealsIn V) (zfNat n) ∈ V := tuples_mem _ hcr _ hnv
  have hTcW : tuples W (cantorRealsIn W) (zfNat n) ∈ W := tuples_mem _ cantorRealsIn_mem _ (hVW hnv)
  have htop_evW : evalCodeOn W n (topCode V n) x := by
    obtain ⟨B, hBm', hB⟩ := hasEval_cantor_lift hVW (topCode_mem n) (hasEval_topCode hcr hn)
    have hnot : ¬ Positive V X (zfNat n) ∅ := fun h ↦ by
      obtain ⟨_, _, _, _, hm⟩ := h ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      exact ZFSet.notMem_empty _ hm
    have hneg_ev : ¬ evalCodeOn W n (negCode (topCode V n)) x := fun hn' ↦ by
      have hne := hasEval_negCode hcr (hasEval_topCode hcr hn)
      have ht := hasEval_trace hX hXsub hne
      have hemp : (tuples V (cantorRealsIn V) (zfNat n) \
          tuples V (cantorRealsIn V) (zfNat n)) ∩ tuples V X (zfNat n) = ∅ := by
        ext y; simp
      rw [hemp] at ht
      exact hnonpos _ _ (negCode_mem (topCode_mem n)) ht hnot hn'
    by_contra hno
    exact hneg_ev ((evalCodeOn_negCode hB hx).mpr hno)
  have hemp_not_evW : ¬ evalCodeOn W n (emptyCode V n) x := fun he ↦ by
    have hnot : ¬ Positive V X (zfNat n) ∅ := fun h ↦ by
      obtain ⟨_, _, _, _, hm⟩ := h ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      exact ZFSet.notMem_empty _ hm
    have ht := hasEval_trace hX hXsub (hasEval_emptyCode hcr hn)
    have hemp : (∅ : ZFSet.{u}) ∩ tuples V X (zfNat n) = ∅ := by ext y; simp
    rw [hemp] at ht
    exact hnonpos _ _ (emptyCode_mem n) ht hnot he
  refine ⟨?_, ZFSet.sep_subset, ?_, ?_, ?_⟩
  · -- top: `ω ∈ U_n`
    have hωV : ZFSet.omega.{u} ∈ powersetIn V ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩
    have hωW : ZFSet.omega.{u} ∈ powersetIn W ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩
    obtain ⟨C, hCm, hCeq⟩ := exists_const_code_seq hn hωV
    refine ZFSet.mem_sep.mpr ⟨hωW, ZFSet.pair C (topCode V n), ?_, ?_, ?_⟩
    · unfold pairOfUltraC
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hCm, (mem_powersetIn hcb_m).mpr ⟨topCode_mem n, (hasEval_topCode hcr hn).1⟩⟩, ?_, ?_⟩
      · rw [unpack_pair]; intro m hm; rw [(hCeq m hm).1 hm]; exact ⟨_, hTcV, hasEval_topCode hcr hn⟩
      · rw [unpack_pair]; refine ⟨_, hTcV, hasEval_topCode hcr hn, fun y hy ↦ ?_⟩
        refine iff_of_true (tuples_sub_cantor hX hXsub (zfNat n) hnw hy) ?_
        have hse : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} =
            ZFSet.omega.{u} := by
          ext m; simp only [ZFSet.mem_sep]
          refine ⟨And.left, fun hm ↦ ⟨hm, ?_⟩⟩
          rw [(hCeq m hm).1 hm]
          exact ⟨_, hTcV, hasEval_topCode hcr hn, tuples_sub_cantor hX hXsub (zfNat n) hnw hy⟩
        rw [hse]; exact hU₀.top
    · intro m hm; rw [unpack_pair, (hCeq m hm).1 hm]; exact iff_of_true hm htop_evW
    · rw [unpack_pair]; exact htop_evW
  · -- unbounded
    intro A hA l hl
    obtain ⟨_, pr, hpr, hrep, hxCp⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨hprod, hev_m, Bp, -, hBp, hiff⟩ :=
      ZFSet.mem_sep.mp (by unfold pairOfUltraC at hpr; exact hpr)
    obtain ⟨C, hCm, Cp, hCpm, rfl⟩ := ZFSet.mem_prod.mp hprod
    rw [unpack_pair] at hev_m hBp hiff hrep hxCp
    have hCf := (mem_funsIn omega_mem hcb_V).mp hCm
    have hrel : Definable2 V fun m D ↦
        (l ∈ m ∧ D = apply C m) ∨ (l ∉ m ∧ D = emptyCode V n) := by
      have _ : emptyCode V n ∈ V := emptyCode_mem (V := V) n
      have _ : l ∈ V := TransitiveModel.trans (M := V) omega_mem hl
      have _ : C ∈ V := hCf.1
      zfdef [def_app, app_mem]
    obtain ⟨C', hC'm, hC'f, hC'eq⟩ := exists_selector_of_definable omega_mem hcb_V hrel
      fun m hm ↦ by
        by_cases hlm : l ∈ m
        · exact ⟨apply C m, apply_mem_codomain hCf.2 hm, .inl ⟨hlm, rfl⟩⟩
        · exact ⟨emptyCode V n, (mem_powersetIn hcb_m).mpr
            ⟨emptyCode_mem n, (hasEval_emptyCode hcr hn).1⟩, .inr ⟨hlm, rfl⟩⟩
    have hC'_sub : ∀ m ∈ ZFSet.omega.{u}, apply C' m ⊆ codeBase (zfNat n) := fun m hm ↦
      ((mem_powersetIn hcb_m).mp (apply_mem_codomain hC'f hm)).2
    have hC'_ev : ∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
        HasEval V (cantorRealsIn V) (zfNat n) (apply C' m) B := fun m hm ↦ by
      by_cases hlm : l ∈ m
      · rw [(hC'eq m hm).elim And.right (fun h ↦ (h.1 hlm).elim)]; exact hev_m m hm
      · rw [(hC'eq m hm).elim (fun h ↦ (hlm h.1).elim) And.right]
        exact ⟨∅, empty_mem V, hasEval_emptyCode hcr hn⟩
    classical
    let Aof (m : ZFSet.{u}) : ZFSet.{u} :=
      if hm : m ∈ ZFSet.omega.{u} then Classical.choose (hC'_ev m hm) else ∅
    have hAof : ∀ m ∈ ZFSet.omega.{u}, HasEval V (cantorRealsIn V) (zfNat n) (apply C' m) (Aof m) :=
      fun m hm ↦ by dsimp [Aof]; rw [dite_eq_left hm]; exact (Classical.choose_spec (hC'_ev m hm)).2
    have huV := hasEval_unionCode hcr hC'm hC'_sub hAof
    have hxU : evalCodeOn W n (unionCode n C') x := by
      refine evalCodeOn_mono_on_X hVW hX hXsub (TransitiveModel.trans hcb_V hCpm)
        (unionCode_mem n hC'm) hBp huV (fun y hy hyBp ↦ ?_) hnonpos hx hxCp
      obtain ⟨m, hmω, hlm, hym⟩ := hU₀.unbounded _ ((hiff y hy).mp hyBp) l hl
      have hy_ev : evalCodeOn V n (apply C m) y := (ZFSet.mem_sep.mp hym).2
      refine ZFSet.mem_sep.mpr ⟨tuples_sub_cantor hX hXsub (zfNat n) hnw hy, m, hmω, ?_⟩
      have hce : apply C' m = apply C m := (hC'eq m hmω).elim And.right (fun h ↦ (h.1 hlm).elim)
      obtain ⟨E', -, hE', hyE'⟩ := hy_ev
      exact (HasEval.unique hE' (hce ▸ hAof m hmω)) ▸ hyE'
    have hAW_ev : ∀ m ∈ ZFSet.omega.{u},
        ∃ A' ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply C' m) A' := fun m hm ↦
      hasEval_cantor_lift hVW (TransitiveModel.trans hcb_V (apply_mem_codomain hC'f hm)) (hAof m hm)
    obtain ⟨m, hmω, hxm⟩ := (evalCodeOn_unionCode (hVW hC'm) hC'_sub
      (A := fun m ↦ if hm : m ∈ ZFSet.omega.{u} then Classical.choose (hAW_ev m hm) else ∅)
      (fun m hm ↦ by rw [dite_eq_left hm]; exact (Classical.choose_spec (hAW_ev m hm)).2) hx).mp hxU
    by_cases hlm : l ∈ m
    · rw [(hC'eq m hmω).elim And.right (fun h ↦ (h.1 hlm).elim)] at hxm
      exact ⟨m, hmω, hlm, (hrep m hmω).mpr hxm⟩
    · rw [(hC'eq m hmω).elim (fun h ↦ (hlm h.1).elim) And.right] at hxm
      exact (hemp_not_evW hxm).elim
  · -- inter
    intro A₁ hA₁ A₂ hA₂
    obtain ⟨hAp₁, pr₁, hpr₁, hrep₁, hx₁⟩ := ZFSet.mem_sep.mp hA₁
    obtain ⟨hAp₂, pr₂, hpr₂, hrep₂, hx₂⟩ := ZFSet.mem_sep.mp hA₂
    obtain ⟨hp₁, he₁, Bp₁, hBp₁m, hBp₁, hiff₁⟩ :=
      ZFSet.mem_sep.mp (by unfold pairOfUltraC at hpr₁; exact hpr₁)
    obtain ⟨hp₂, he₂, Bp₂, hBp₂m, hBp₂, hiff₂⟩ :=
      ZFSet.mem_sep.mp (by unfold pairOfUltraC at hpr₂; exact hpr₂)
    obtain ⟨C₁, hC₁m, Cp₁, hCp₁m, rfl⟩ := ZFSet.mem_prod.mp hp₁
    obtain ⟨C₂, hC₂m, Cp₂, hCp₂m, rfl⟩ := ZFSet.mem_prod.mp hp₂
    rw [unpack_pair] at he₁ hBp₁ hiff₁ hrep₁ hx₁ he₂ hBp₂ hiff₂ hrep₂ hx₂
    have hCf₁ := (mem_funsIn omega_mem hcb_V).mp hC₁m
    have hCf₂ := (mem_funsIn omega_mem hcb_V).mp hC₂m
    have hrel_pi : Definable2 V fun m D ↦
        ∃ B₁ ∈ V, ∃ B₂ ∈ V,
          HasEval V (cantorRealsIn V) (zfNat n) (apply C₁ m) B₁ ∧
          HasEval V (cantorRealsIn V) (zfNat n) (apply C₂ m) B₂ ∧
          HasEval V (cantorRealsIn V) (zfNat n) D (B₁ ∩ B₂) := by
      have h : Definable2 V fun m D ↦
          ∃ B₁ ∈ V, ∃ B₂ ∈ V, ∃ B ∈ V,
            (∀ y ∈ V, y ∈ B ↔ y ∈ B₁ ∧ y ∈ B₂) ∧
            HasEval V (cantorRealsIn V) (zfNat n) (apply C₁ m) B₁ ∧
            HasEval V (cantorRealsIn V) (zfNat n) (apply C₂ m) B₂ ∧
            HasEval V (cantorRealsIn V) (zfNat n) D B := by
        have hdef_ev := def_hasEval (V := V) hcr hnv
        have _ : C₁ ∈ V := hCf₁.1
        have _ : C₂ ∈ V := hCf₂.1
        have h1 : Definable2 V fun m B₁ ↦
            HasEval V (cantorRealsIn V) (zfNat n) (apply C₁ m) B₁ := by
          have : Definable2 V fun m B₁ ↦ ∃ D ∈ V, D = apply C₁ m ∧
              HasEval V (cantorRealsIn V) (zfNat n) D B₁ := by zfdef [hdef_ev, def_app, app_mem]
          exact this.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, hD, hE⟩ ↦ by dsimp only; rwa [← hD],
            fun hE ↦ ⟨_, apply_mem hCf₁.1 (hρ 0), rfl, hE⟩⟩
        have h2 : Definable2 V fun m B₂ ↦
            HasEval V (cantorRealsIn V) (zfNat n) (apply C₂ m) B₂ := by
          have : Definable2 V fun m B₂ ↦ ∃ D ∈ V, D = apply C₂ m ∧
              HasEval V (cantorRealsIn V) (zfNat n) D B₂ := by zfdef [hdef_ev, def_app, app_mem]
          exact this.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, hD, hE⟩ ↦ by dsimp only; rwa [← hD],
            fun hE ↦ ⟨_, apply_mem hCf₂.1 (hρ 0), rfl, hE⟩⟩
        zfdef [h1, h2, hdef_ev]
      refine h.of_iff fun _ _ ↦ exists_congr fun B₁ ↦ and_congr_right fun hB₁m ↦
        exists_congr fun B₂ ↦ and_congr_right fun hB₂m ↦
          ⟨fun ⟨B, hBm, hall, h1, h2, h3⟩ ↦ ⟨h1, h2, by
            have heq : B = B₁ ∩ B₂ := ZFSet.ext fun y ↦ by
              by_cases hy : y ∈ V
              · exact (hall y hy).trans (by rw [ZFSet.mem_inter])
              · exact ⟨fun h' ↦ (hy (TransitiveModel.trans hBm h')).elim,
                  fun h' ↦ (hy (TransitiveModel.trans hB₁m (ZFSet.mem_inter.mp h').1)).elim⟩
            exact heq ▸ h3⟩,
           fun ⟨h1, h2, h3⟩ ↦ ⟨B₁ ∩ B₂, inter_mem hB₁m hB₂m,
            fun y _ ↦ ZFSet.mem_inter, h1, h2, h3⟩⟩
    obtain ⟨C', hC'm, hC'f, hC'eq⟩ := exists_selector_of_definable omega_mem hcb_V hrel_pi
      fun m hm ↦ by
        have hm₁ := TransitiveModel.trans hcb_V (apply_mem_codomain hCf₁.2 hm)
        have hm₂ := TransitiveModel.trans hcb_V (apply_mem_codomain hCf₂.2 hm)
        obtain ⟨B₁, hB₁m, hB₁⟩ := he₁ m hm
        obtain ⟨B₂, hB₂m, hB₂⟩ := he₂ m hm
        exact ⟨pairInterCode V n (apply C₁ m) (apply C₂ m), (mem_powersetIn hcb_m).mpr
          ⟨pairInterCode_mem hm₁ hm₂, (hasEval_pairInterCode hcr hm₁ hm₂ hB₁ hB₂).1⟩,
          B₁, hB₁m, B₂, hB₂m, hB₁, hB₂, hasEval_pairInterCode hcr hm₁ hm₂ hB₁ hB₂⟩
    have hC'_ev_iff : ∀ m ∈ ZFSet.omega.{u},
        evalCodeOn W n (apply C' m) x ↔
          evalCodeOn W n (apply C₁ m) x ∧ evalCodeOn W n (apply C₂ m) x := fun m hm ↦ by
      obtain ⟨B₁, -, B₂, -, hB₁, hB₂, hB'⟩ := hC'eq m hm
      have hm₁ := TransitiveModel.trans hcb_V (apply_mem_codomain hCf₁.2 hm)
      have hm₂ := TransitiveModel.trans hcb_V (apply_mem_codomain hCf₂.2 hm)
      have hm' := TransitiveModel.trans hcb_V (apply_mem_codomain hC'f hm)
      have hpi_ev := hasEval_pairInterCode hcr hm₁ hm₂ hB₁ hB₂
      obtain ⟨B₁W, -, hB₁W⟩ := hasEval_cantor_lift hVW hm₁ hB₁
      obtain ⟨B₂W, -, hB₂W⟩ := hasEval_cantor_lift hVW hm₂ hB₂
      have heq_V := evalCodeOn_eq_of_agree_on_X hVW hX hXsub hm'
        (pairInterCode_mem hm₁ hm₂) hB' hpi_ev (fun _ _ ↦ Iff.rfl) hnonpos hx
      rw [heq_V, pairInterCode_eq_of_sub hVW hm₁ hm₂
        (hasEval_negCode hcr hB₁).1 (hasEval_negCode hcr hB₂).1]
      exact evalCodeOn_pairInterCode (hVW hm₁) (hVW hm₂) hB₁W hB₂W
    have hC'_evV_iff : ∀ m ∈ ZFSet.omega.{u}, ∀ y ∈ tuples V X (zfNat n),
        evalCodeOn V n (apply C' m) y ↔
          evalCodeOn V n (apply C₁ m) y ∧ evalCodeOn V n (apply C₂ m) y := fun m hm y _ ↦ by
      obtain ⟨B₁, hB₁m, B₂, hB₂m, hB₁, hB₂, hB'⟩ := hC'eq m hm
      constructor
      · rintro ⟨E, -, hE, hyE⟩
        rw [HasEval.unique hE hB', ZFSet.mem_inter] at hyE
        exact ⟨⟨B₁, hB₁m, hB₁, hyE.1⟩, ⟨B₂, hB₂m, hB₂, hyE.2⟩⟩
      · rintro ⟨⟨E₁, -, hE₁, hy₁⟩, ⟨E₂, -, hE₂, hy₂⟩⟩
        rw [HasEval.unique hE₁ hB₁] at hy₁
        rw [HasEval.unique hE₂ hB₂] at hy₂
        exact ⟨B₁ ∩ B₂, inter_mem hB₁m hB₂m, hB', ZFSet.mem_inter.mpr ⟨hy₁, hy₂⟩⟩
    let Cp' := pairInterCode V n Cp₁ Cp₂
    have hCp₁V := TransitiveModel.trans hcb_V hCp₁m
    have hCp₂V := TransitiveModel.trans hcb_V hCp₂m
    have hCp'_ev := hasEval_pairInterCode hcr hCp₁V hCp₂V hBp₁ hBp₂
    have hCp'_V : Cp' ∈ V := pairInterCode_mem (n := n) hCp₁V hCp₂V
    have hABp : A₁ ∩ A₂ ∈ powersetIn W ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr
        ⟨inter_mem ((mem_powersetIn omega_mem).mp hAp₁).1 ((mem_powersetIn omega_mem).mp hAp₂).1,
         fun _ h ↦ ((mem_powersetIn omega_mem).mp hAp₁).2 (ZFSet.mem_inter.mp h).1⟩
    refine ZFSet.mem_sep.mpr ⟨hABp, ZFSet.pair C' Cp', ?_, ?_, ?_⟩
    · unfold pairOfUltraC
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨(mem_funsIn omega_mem hcb_V).mpr ⟨hC'm, hC'f⟩,
         (mem_powersetIn hcb_m).mpr ⟨hCp'_V, hCp'_ev.1⟩⟩, ?_, ?_⟩
      · rw [unpack_pair]; intro m hm
        obtain ⟨B₁, hB₁m, B₂, hB₂m, -, -, hB'⟩ := hC'eq m hm
        exact ⟨B₁ ∩ B₂, inter_mem hB₁m hB₂m, hB'⟩
      · rw [unpack_pair]; refine ⟨Bp₁ ∩ Bp₂, inter_mem hBp₁m hBp₂m, hCp'_ev, fun y hy ↦ ?_⟩
        rw [ZFSet.mem_inter, hiff₁ y hy, hiff₂ y hy]
        have hse : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C' m) y) ZFSet.omega.{u} =
            ZFSet.sep (fun m ↦ evalCodeOn V n (apply C₁ m) y) ZFSet.omega.{u} ∩
            ZFSet.sep (fun m ↦ evalCodeOn V n (apply C₂ m) y) ZFSet.omega.{u} := by
          ext m; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
          exact ⟨fun ⟨hm, h⟩ ↦ let ⟨h1, h2⟩ := (hC'_evV_iff m hm y hy).mp h
              ⟨⟨hm, h1⟩, ⟨hm, h2⟩⟩,
            fun ⟨⟨hm, h1⟩, ⟨_, h2⟩⟩ ↦ ⟨hm, (hC'_evV_iff m hm y hy).mpr ⟨h1, h2⟩⟩⟩
        rw [hse]
        exact ⟨fun ⟨h1, h2⟩ ↦ hU₀.inter _ h1 _ h2, fun hi ↦ by
          have _ : C₁ ∈ V := hCf₁.1
          have _ : C₂ ∈ V := hCf₂.1
          have _ : y ∈ V := TransitiveModel.trans (tuples_mem _ hX _ hnv) hy
          have hp1 : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C₁ m) y) ZFSet.omega.{u} ∈
              powersetIn V ZFSet.omega.{u} :=
            (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable
              (by unfold evalCodeOn; zfdef [def_hasEval hcr hnv, def_app, app_mem]) omega_mem,
              ZFSet.sep_subset⟩
          have hp2 : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C₂ m) y) ZFSet.omega.{u} ∈
              powersetIn V ZFSet.omega.{u} :=
            (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable
              (by unfold evalCodeOn; zfdef [def_hasEval hcr hnv, def_app, app_mem]) omega_mem,
              ZFSet.sep_subset⟩
          exact ⟨(hU₀.ultra _ hp1).resolve_right fun hc ↦ by
              obtain ⟨m, _, -, hm⟩ := hU₀.unbounded _ (hU₀.inter _ hi _ hc) ∅ ZFSet.omega_zero
              exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hm).2).2
                (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hm).1).1,
            (hU₀.ultra _ hp2).resolve_right fun hc ↦ by
              obtain ⟨m, _, -, hm⟩ := hU₀.unbounded _ (hU₀.inter _ hi _ hc) ∅ ZFSet.omega_zero
              exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hm).2).2
                (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hm).1).2⟩⟩
    · intro m hm; rw [unpack_pair, ZFSet.mem_inter, hrep₁ m hm, hrep₂ m hm, hC'_ev_iff m hm]
    · rw [unpack_pair]
      obtain ⟨B₁W, -, hB₁W⟩ := hasEval_cantor_lift hVW hCp₁V hBp₁
      obtain ⟨B₂W, -, hB₂W⟩ := hasEval_cantor_lift hVW hCp₂V hBp₂
      rw [show Cp' = pairInterCode W n Cp₁ Cp₂ from
        pairInterCode_eq_of_sub hVW hCp₁V hCp₂V (hasEval_negCode hcr hBp₁).1
          (hasEval_negCode hcr hBp₂).1]
      exact (evalCodeOn_pairInterCode (hVW hCp₁V) (hVW hCp₂V) hB₁W hB₂W).mpr ⟨hx₁, hx₂⟩
  · -- ultra
    intro A hAp
    obtain ⟨R, hR, hRiff⟩ := hcov A hAp
    obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBm).mp hR
    have hTx := tuples_mem _ hX _ hnv
    have hrel : Definable2 V fun m D ↦
        ∃ E ∈ borel V (cantorRealsIn V) (zfNat n),
          HasEval V (cantorRealsIn V) (zfNat n) D E ∧
          E ∩ tuples V X (zfNat n) = apply R m := by
      have h : Definable2 V fun m D ↦
          ∃ E ∈ borel V (cantorRealsIn V) (zfNat n),
            HasEval V (cantorRealsIn V) (zfNat n) D E ∧
            ∀ y ∈ V, y ∈ apply R m ↔ y ∈ E ∧ y ∈ tuples V X (zfNat n) := by
        have _ := borel_mem _ hcr _ hnv
        zfdef [def_hasEval hcr hnv, def_app, app_mem]
      refine h.of_iff fun ρ hρ ↦ exists_congr fun E ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
      · by_cases hy : y ∈ V
        · rw [ZFSet.mem_inter]; exact (hall y hy).symm
        · exact ⟨fun h' ↦ (hy (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h').2)).elim,
            fun h' ↦ (hy (TransitiveModel.trans (apply_mem hRm (hρ 0)) h')).elim⟩
      · rw [← he, ZFSet.mem_inter]
    obtain ⟨C, hCm, hCf, hCeq⟩ := exists_selector_of_definable omega_mem hcb_V hrel
      fun m hm ↦ by
        obtain ⟨D, hDm, E, hEb, hDE, hEe⟩ :=
          exists_cantor_code_of_borel hX hXsub hn (apply_mem_codomain hRf hm)
        exact ⟨D, (mem_powersetIn hcb_m).mpr ⟨hDm, hDE.1⟩, E, hEb, hDE, hEe⟩
    have hC_in : C ∈ funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) :=
      (mem_funsIn omega_mem hcb_V).mpr ⟨hCm, hCf⟩
    have hphi_b := borel_phi_mem hBase hsec hU₀ hMeas n hR
    obtain ⟨Cp, hCpm, Bp, hBpb, hCpBp, hBpe⟩ := exists_cantor_code_of_borel hX hXsub hn hphi_b
    have hrep_C : ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔ evalCodeOn W n (apply C m) x := fun m hm ↦ by
      rw [hRiff m hm]
      obtain ⟨E, hEb, hDE, hEe⟩ := hCeq m hm
      have hDm := TransitiveModel.trans hcb_V (apply_mem_codomain hCf hm)
      have hEm := TransitiveModel.trans (borel_mem _ hcr _ hnv) hEb
      constructor
      · rintro ⟨D, hD, B, _, hDB, hBe, hxD⟩
        exact (evalCodeOn_eq_of_agree_on_X hVW hX hXsub hD hDm hDB hDE
          (fun y hy ↦ by
            have h1 := congrArg (y ∈ ·) hBe
            have h2 := congrArg (y ∈ ·) hEe
            rw [ZFSet.mem_inter, and_iff_left hy] at h1 h2
            exact Iff.of_eq (h1.trans h2.symm))
          hnonpos hx).mp hxD
      · intro hxC
        exact ⟨apply C m, hDm, E, hEm, hDE, hEe, hxC⟩
    have hpr_mem : ZFSet.pair C Cp ∈ pairOfUltraC V X U₀ n := by
      unfold pairOfUltraC
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hC_in, (mem_powersetIn hcb_m).mpr ⟨hCpm, hCpBp.1⟩⟩, ?_, ?_⟩
      · rw [unpack_pair]; intro m hm
        obtain ⟨E, hEb, hDE, -⟩ := hCeq m hm
        exact ⟨E, TransitiveModel.trans (borel_mem _ hcr _ hnv) hEb, hDE⟩
      · rw [unpack_pair]
        refine ⟨Bp, TransitiveModel.trans (borel_mem _ hcr _ hnv) hBpb, hCpBp, fun y hy ↦ ?_⟩
        have h1 := congrArg (y ∈ ·) hBpe
        rw [ZFSet.mem_inter, and_iff_left hy] at h1
        rw [Iff.of_eq h1, ZFSet.mem_sep, and_iff_right hy]
        have hse : ZFSet.sep (fun m ↦ y ∈ apply R m) ZFSet.omega.{u} =
            ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} := by
          ext m; simp only [ZFSet.mem_sep]
          refine and_congr_right fun hm ↦ ?_
          obtain ⟨E, hEb, hDE, hEe⟩ := hCeq m hm
          have hEm := TransitiveModel.trans (borel_mem _ hcr _ hnv) hEb
          have h2 := congrArg (y ∈ ·) hEe
          rw [ZFSet.mem_inter, and_iff_left hy] at h2
          exact ⟨fun hyR ↦ ⟨E, hEm, hDE, (Iff.of_eq h2).mpr hyR⟩,
            fun ⟨E', _, hDE', hyE'⟩ ↦ (Iff.of_eq h2).mp (HasEval.unique hDE' hDE ▸ hyE')⟩
        rw [hse]
    obtain ⟨BpW, -, hBpW⟩ := hasEval_cantor_lift hVW hCpm hCpBp
    by_cases hxp : evalCodeOn W n Cp x
    · exact .inl (ZFSet.mem_sep.mpr ⟨hAp, ZFSet.pair C Cp, hpr_mem,
        by simpa only [unpack_pair] using hrep_C,
        by simpa only [unpack_pair] using hxp⟩)
    · right
      have hneg_x : evalCodeOn W n (negCode Cp) x :=
        (evalCodeOn_negCode hBpW hx).mpr hxp
      have hCp_W : ZFSet.omega.{u} \ A ∈ powersetIn W ZFSet.omega.{u} :=
        (mem_powersetIn omega_mem).mpr ⟨sdiff_mem omega_mem ((mem_powersetIn omega_mem).mp hAp).1,
          fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
      have hrel_neg : Definable2 V fun m D ↦
          ∃ E ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply C m) E ∧
            HasEval V (cantorRealsIn V) (zfNat n) D (tuples V (cantorRealsIn V) (zfNat n) \ E) := by
        have h : Definable2 V fun m D ↦
            ∃ E ∈ V, ∃ E' ∈ V,
              (∀ y ∈ V, y ∈ E' ↔ y ∈ tuples V (cantorRealsIn V) (zfNat n) ∧ y ∉ E) ∧
              HasEval V (cantorRealsIn V) (zfNat n) (apply C m) E ∧
              HasEval V (cantorRealsIn V) (zfNat n) D E' := by
          zfdef [def_hasEval hcr hnv, def_app, app_mem]
        refine h.of_iff fun _ _ ↦ exists_congr fun E ↦ and_congr_right fun _ ↦
          ⟨fun ⟨E', hE'm, hall, h1, h2⟩ ↦ ⟨h1, by
            have heq : E' = tuples V (cantorRealsIn V) (zfNat n) \ E := ZFSet.ext fun y ↦ by
              by_cases hy : y ∈ V
              · exact (hall y hy).trans (by rw [ZFSet.mem_sdiff])
              · exact ⟨fun h' ↦ (hy (TransitiveModel.trans hE'm h')).elim,
                  fun h' ↦ (hy (TransitiveModel.trans hTcV (ZFSet.mem_sdiff.mp h').1)).elim⟩
            exact heq ▸ h2⟩,
           fun ⟨h1, h2⟩ ↦ ⟨_, sdiff_mem hTcV (by assumption), fun y _ ↦ ZFSet.mem_sdiff, h1, h2⟩⟩
      obtain ⟨Cn, hCnm, hCnf, hCneq⟩ := exists_selector_of_definable omega_mem hcb_V hrel_neg
        fun m hm ↦ by
          obtain ⟨E, hEb, hDE, -⟩ := hCeq m hm
          have hEm := TransitiveModel.trans (borel_mem _ hcr _ hnv) hEb
          exact ⟨negCode (apply C m), (mem_powersetIn hcb_m).mpr
            ⟨negCode_mem (TransitiveModel.trans hcb_V (apply_mem_codomain hCf hm)),
             (hasEval_negCode hcr hDE).1⟩, E, hEm, hDE, hasEval_negCode hcr hDE⟩
      have hCn_evV : ∀ m ∈ ZFSet.omega.{u}, ∀ y ∈ tuples V X (zfNat n),
          evalCodeOn V n (apply Cn m) y ↔ ¬ evalCodeOn V n (apply C m) y := fun m hm y hy ↦ by
        obtain ⟨E, hEm, hDE, hDn⟩ := hCneq m hm
        have hyc := tuples_sub_cantor hX hXsub (zfNat n) hnw hy
        constructor
        · rintro ⟨E', -, hE', hyE'⟩ ⟨E₂, -, hE₂, hyE₂⟩
          rw [HasEval.unique hE' hDn, ZFSet.mem_sdiff] at hyE'
          exact hyE'.2 (HasEval.unique hE₂ hDE ▸ hyE₂)
        · intro hn'
          exact ⟨_, sdiff_mem hTcV hEm, hDn, ZFSet.mem_sdiff.mpr
            ⟨hyc, fun h ↦ hn' ⟨E, hEm, hDE, h⟩⟩⟩
      have hCn_evW : ∀ m ∈ ZFSet.omega.{u},
          evalCodeOn W n (apply Cn m) x ↔ ¬ evalCodeOn W n (apply C m) x := fun m hm ↦ by
        obtain ⟨E, -, hDE, hDn⟩ := hCneq m hm
        have hDm := TransitiveModel.trans hcb_V (apply_mem_codomain hCf hm)
        have hDnm := TransitiveModel.trans hcb_V (apply_mem_codomain hCnf hm)
        obtain ⟨EW, -, hEW⟩ := hasEval_cantor_lift hVW hDm hDE
        have heq_V := evalCodeOn_eq_of_agree_on_X hVW hX hXsub hDnm (negCode_mem hDm)
          hDn (hasEval_negCode hcr hDE) (fun _ _ ↦ Iff.rfl) hnonpos hx
        rw [heq_V]; exact evalCodeOn_negCode hEW hx
      refine ZFSet.mem_sep.mpr ⟨hCp_W, ZFSet.pair Cn (negCode Cp), ?_, ?_, by
        simpa only [unpack_pair] using hneg_x⟩
      · unfold pairOfUltraC
        refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(mem_funsIn omega_mem hcb_V).mpr ⟨hCnm, hCnf⟩,
           (mem_powersetIn hcb_m).mpr ⟨negCode_mem hCpm, (hasEval_negCode hcr hCpBp).1⟩⟩, ?_, ?_⟩
        · rw [unpack_pair]; intro m hm
          obtain ⟨E, hEm, -, hDn⟩ := hCneq m hm
          exact ⟨_, sdiff_mem hTcV hEm, hDn⟩
        · rw [unpack_pair]
          refine ⟨_, sdiff_mem hTcV (TransitiveModel.trans (borel_mem _ hcr _ hnv) hBpb),
            hasEval_negCode hcr hCpBp, fun y hy ↦ ?_⟩
          have hyc := tuples_sub_cantor hX hXsub (zfNat n) hnw hy
          rw [ZFSet.mem_sdiff, and_iff_right hyc]
          have hse_c : ZFSet.sep (fun m ↦ evalCodeOn V n (apply Cn m) y) ZFSet.omega.{u} =
              ZFSet.omega.{u} \
                ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} := by
            ext m; simp only [ZFSet.mem_sep, ZFSet.mem_sdiff]
            exact ⟨fun ⟨hm, h⟩ ↦ ⟨hm, fun ⟨_, hc⟩ ↦ (hCn_evV m hm y hy).mp h hc⟩,
              fun ⟨hm, hn'⟩ ↦ ⟨hm, (hCn_evV m hm y hy).mpr (fun hc ↦ hn' ⟨hm, hc⟩)⟩⟩
          rw [hse_c]
          have hp_s : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} ∈
              powersetIn V ZFSet.omega.{u} :=
            (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable
              (by
                have _ := TransitiveModel.trans (tuples_mem _ hX _ hnv) hy
                unfold evalCodeOn; zfdef [def_hasEval hcr hnv, def_app, app_mem]) omega_mem,
              ZFSet.sep_subset⟩
          have hphi_iff : y ∈ Bp ↔
              ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} ∈ U₀ := by
            have hmem := (ZFSet.mem_sep.mp (by unfold pairOfUltraC at hpr_mem; exact hpr_mem)).2
            obtain ⟨Bp', -, hBp', hi'⟩ := hmem.2
            rw [unpack_pair] at hBp' hi'
            rw [HasEval.unique hCpBp hBp']; exact hi' y hy
          rw [hphi_iff]
          exact ⟨fun hn' ↦ (hU₀.ultra _ hp_s).resolve_left hn', fun hc h1' ↦ by
            obtain ⟨m, _, -, hm⟩ := hU₀.unbounded _ (hU₀.inter _ h1' _ hc) ∅ ZFSet.omega_zero
            exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hm).2).2 (ZFSet.mem_inter.mp hm).1⟩
      · intro m hm; rw [unpack_pair, ZFSet.mem_sdiff, and_iff_right hm, hrep_C m hm, hCn_evW m hm]

/-- `liftUltraOfPairs` extends `U₀` on every `A ∈ powersetIn V ω`. -/
theorem liftUltraOfPairs_extends (hVW : V ⊆ W) (hBase : CaptureFrame.Base V X S)
    (hXsub : X ⊆ cantorRealsIn V)
    (hsec : Sections V X) (hU₀m : U₀ ∈ V) (hU₀ : Narrow.IsUltra V U₀)
    (hMeas : Measurable S (tests V X S) U₀) (hn : 0 < n)
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hnonpos : ∀ C D, C ∈ V → HasEval V X (zfNat n) C D →
      ¬ Positive V X (zfNat n) D → ¬ evalCodeOn W n C x)
    (hcov : ∀ A ∈ powersetIn W ZFSet.omega.{u},
      ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ V, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C B ∧
            B ∩ tuples V X (zfNat n) = apply R m ∧ evalCodeOn W n C x)
    {A : ZFSet.{u}} (hA : A ∈ powersetIn V ZFSet.omega.{u}) :
    A ∈ liftUltraOfPairs W x (pairOfUltraC V X U₀ n) n ↔ A ∈ U₀ := by
  have hX : X ∈ V := hBase.mem_X
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcb_m : codeBase.{u} (zfNat n) ∈ V := cbMem V n
  have hTcV : tuples V (cantorRealsIn V) (zfNat n) ∈ V := tuples_mem _ hcr _ hnv
  obtain ⟨hAm, hAsub⟩ := (mem_powersetIn omega_mem).mp hA
  have hAW : A ∈ powersetIn W ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨hVW hAm, hAsub⟩
  have hnot_empty : ¬ Positive V X (zfNat n) ∅ := fun h ↦ by
    obtain ⟨_, _, _, _, hm⟩ := h ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    exact ZFSet.notMem_empty _ hm
  have htop_evW : evalCodeOn W n (topCode V n) x := by
    obtain ⟨B, -, hB⟩ := hasEval_cantor_lift hVW (topCode_mem n) (hasEval_topCode hcr hn)
    have hneg_ev : ¬ evalCodeOn W n (negCode (topCode V n)) x := fun hn' ↦ by
      have ht := hasEval_trace hX hXsub (hasEval_negCode hcr (hasEval_topCode hcr hn))
      have hemp : (tuples V (cantorRealsIn V) (zfNat n) \
          tuples V (cantorRealsIn V) (zfNat n)) ∩ tuples V X (zfNat n) = ∅ := by
        ext y; simp
      rw [hemp] at ht
      exact hnonpos _ _ (negCode_mem (topCode_mem n)) ht hnot_empty hn'
    by_contra hno
    exact hneg_ev ((evalCodeOn_negCode hB hx).mpr hno)
  have hemp_not_evW : ¬ evalCodeOn W n (emptyCode V n) x := fun he ↦ by
    have ht := hasEval_trace hX hXsub (hasEval_emptyCode hcr hn)
    have hemp : (∅ : ZFSet.{u}) ∩ tuples V X (zfNat n) = ∅ := by ext y; simp
    rw [hemp] at ht
    exact hnonpos _ _ (emptyCode_mem n) ht hnot_empty he
  have hsub : ∀ {B : ZFSet.{u}}, B ∈ powersetIn V ZFSet.omega.{u} → B ∈ U₀ →
      B ∈ liftUltraOfPairs W x (pairOfUltraC V X U₀ n) n := by
    intro B hB hBU
    obtain ⟨hBm, hBsub⟩ := (mem_powersetIn omega_mem).mp hB
    obtain ⟨C, hCm, hCeq⟩ := exists_const_code_seq hn hB
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hVW hBm, hBsub⟩,
      ZFSet.pair C (topCode V n), ?_, ?_, by simpa only [unpack_pair] using htop_evW⟩
    · unfold pairOfUltraC
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hCm, (mem_powersetIn hcb_m).mpr ⟨topCode_mem n, (hasEval_topCode hcr hn).1⟩⟩, ?_, ?_⟩
      · rw [unpack_pair]; intro m hm
        by_cases hmb : m ∈ B
        · rw [(hCeq m hm).1 hmb]; exact ⟨_, hTcV, hasEval_topCode hcr hn⟩
        · rw [(hCeq m hm).2 hmb]; exact ⟨∅, empty_mem V, hasEval_emptyCode hcr hn⟩
      · rw [unpack_pair]; refine ⟨_, hTcV, hasEval_topCode hcr hn, fun y hy ↦ ?_⟩
        refine iff_of_true (tuples_sub_cantor hX hXsub (zfNat n) hnw hy) ?_
        have hse : ZFSet.sep (fun m ↦ evalCodeOn V n (apply C m) y) ZFSet.omega.{u} = B := by
          ext m; simp only [ZFSet.mem_sep]; constructor
          · rintro ⟨hm, hev⟩
            by_contra hmb
            rw [(hCeq m hm).2 hmb] at hev
            obtain ⟨E, -, hE, hyE⟩ := hev
            exact ZFSet.notMem_empty y (HasEval.unique hE (hasEval_emptyCode hcr hn) ▸ hyE)
          · intro hmb
            have hm := hBsub hmb
            rw [(hCeq m hm).1 hmb]
            exact ⟨hm, _, hTcV, hasEval_topCode hcr hn,
              tuples_sub_cantor hX hXsub (zfNat n) hnw hy⟩
        rw [hse]; exact hBU
    · intro m hm; rw [unpack_pair]
      by_cases hmb : m ∈ B
      · rw [(hCeq m hm).1 hmb]; exact iff_of_true hmb htop_evW
      · rw [(hCeq m hm).2 hmb]; exact iff_of_false hmb hemp_not_evW
  refine ⟨fun hA1 ↦ ?_, hsub hA⟩
  by_contra hno
  have hCp : ZFSet.omega.{u} \ A ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨sdiff_mem omega_mem hAm, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  have hC1 := hsub hCp ((hU₀.ultra A hA).resolve_left hno)
  have hU₁ := liftUltraOfPairs_isUltra hVW hBase hXsub hsec hU₀m hU₀ hMeas hn hx hnonpos hcov
  obtain ⟨m, _, -, hm⟩ := hU₁.unbounded _ (hU₁.inter A hA1 _ hC1) ∅ ZFSet.omega_zero
  exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hm).2).2 (ZFSet.mem_inter.mp hm).1

/-- Exact coherence (`iff`) of `liftUltraOfPairs` across arities `n ≤ n + k`. -/
theorem liftUltraOfPairs_ext_iff {W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W₂] {x₁ x₂ : ZFSet.{u}}
    (hVW₁ : V ⊆ W₁) (hW₁W₂ : W₁ ⊆ W₂) (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hn : 0 < n) (hx₁ : x₁ ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n))
    (hx₂ : x₂ ∈ tuples W₂ (cantorRealsIn W₂) (zfNat (n + k)))
    (hdrop : dropLast n x₂ = x₁)
    (hU₁ : Narrow.IsUltra W₁ (liftUltraOfPairs W₁ x₁ (pairOfUltraC V X U₀ n) n))
    (hU₂ : Narrow.IsUltra W₂ (liftUltraOfPairs W₂ x₂ (pairOfUltraC V X U₀ (n + k)) (n + k)))
    {A : ZFSet.{u}} (hA : A ∈ powersetIn W₁ ZFSet.omega.{u}) :
    A ∈ liftUltraOfPairs W₁ x₁ (pairOfUltraC V X U₀ n) n ↔
      A ∈ liftUltraOfPairs W₂ x₂ (pairOfUltraC V X U₀ (n + k)) (n + k) := by
  refine ⟨liftUltraOfPairs_sub_pad hVW₁ hW₁W₂ hX hXsub hn hx₁ hx₂ hdrop, fun h2 ↦ ?_⟩
  by_contra h1
  obtain ⟨hAm, _⟩ := (mem_powersetIn omega_mem).mp hA
  have hCp : ZFSet.omega.{u} \ A ∈ powersetIn W₁ ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨sdiff_mem omega_mem hAm, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  have hC1 : ZFSet.omega.{u} \ A ∈ liftUltraOfPairs W₁ x₁ (pairOfUltraC V X U₀ n) n :=
    (hU₁.ultra A hA).resolve_left h1
  have hC2 : ZFSet.omega.{u} \ A ∈ liftUltraOfPairs W₂ x₂ (pairOfUltraC V X U₀ (n + k)) (n + k) :=
    liftUltraOfPairs_sub_pad hVW₁ hW₁W₂ hX hXsub hn hx₁ hx₂ hdrop hC1
  obtain ⟨m, _, -, hm⟩ := hU₂.unbounded _ (hU₂.inter A h2 _ hC2) ∅ ZFSet.omega_zero
  exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hm).2).2 (ZFSet.mem_inter.mp hm).1

end TopologyByExample.Forcing.CaptureTheta
