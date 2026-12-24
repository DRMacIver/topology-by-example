/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanStepBuild
public import TopologyByExample.Forcing.CaptureTheta.NiceName

/-!
# Name helpers and two-step generic assembly for `FanStepFull`

Small, self-contained helpers supporting `fan_hcode_pos`, `fan_hquot`, and
`ReadTableTower.fan_step_of_ultra`:
1. `dropFirstCantorName`: a `Q`-name evaluating to `dropFirst l n (val H τ)`
   whenever `val H τ ∈ tuples M[H] (cantorRealsIn M[H]) (zfNat (l + n))`.
2. `twoStepNiceName`: reduce any nice `fanProdPoset P U_name`-name
   `τ ∈ niceSubNames FP S` (for ground `S ∈ M.carrier`) along a `P`-generic `G`
   to a nice `familySystem (val G U_name)`-name in `M[G]` evaluating to `val H τ`
   for every generic `H` with `fanFst P H = G`.
3. `fanPair`: assemble a `fanProdPoset P U_name`-generic `H` from a
   `P`-generic `G` and an `F_G.poset`-generic `K` over `M[G]`, with
   `fanFst P H = G` and `fanSnd P U_name H = K`.
4. `exists_positive_stem_below`: find a stem `s₁ ∈ S₀` extending the stem of
   `S₀ ∈ K₀` such that `Value F (At E) s₁` is positive in `M₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureFan CaptureEvents
open CaptureIteration

variable {M : CTM.{u}}

/-! ### Local helpers (stem monotonicity & `nicePool` definability) -/

/-- In any `CaptureFan.System W`, shrinking a Laver tree can only lengthen
its stem. -/
theorem stem_mono_of_sub_pub {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {T₁ T₂ s₁ s₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (hst₁ : F.Stem T₁ s₁) (hst₂ : F.Stem T₂ s₂) (hsub : T₁ ⊆ T₂) :
    s₂ ⊆ s₁ := by
  rcases hst₂.2.1 s₁ (hsub hst₁.1) with h12 | h21
  · obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp hs₁
    obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp hs₂
    obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
    by_cases hme : m₁ = m₂
    · subst hme
      have heq : s₁ = s₂ := ZFSet.ext fun z ↦ ⟨fun hz ↦ h12 hz, fun hz ↦ by
        obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 hz)
        obtain ⟨b', hb'⟩ := hf₁.2 a ha
        have hbb := (apply_eq_of_mem (finSeqs_isFunction hs₂) (h12 hb'.1)).symm.trans
          (apply_eq_of_mem (finSeqs_isFunction hs₂) hz)
        exact hbb ▸ hb'.1⟩
      exact heq ▸ fun _ h ↦ h
    · have hlt : m₁ < m₂ := by
        by_contra hge
        have hm₂_mem : zfNat.{u} m₂ ∈ zfNat m₁ :=
          CaptureVertices.index_mem ⟨m₂, by omega⟩
        obtain ⟨y, hy⟩ := hf₁.2 (zfNat m₂) hm₂_mem
        have hd : zfNat.{u} m₂ ∈ dom s₂ := mem_dom.mpr ⟨y, h12 hy.1⟩
        rw [dom_eq_of_isFunc hf₂] at hd
        exact ZFSet.mem_irrefl _ hd
      have hdom_s₁ : dom s₁ = zfNat m₁ := dom_eq_of_isFunc hf₁
      have hdom_s₂ : dom s₂ = zfNat m₂ := dom_eq_of_isFunc hf₂
      have hm₁_mem : zfNat.{u} m₁ ∈ zfNat m₂ := CaptureVertices.index_mem ⟨m₁, hlt⟩
      obtain ⟨k₀, hk₀_mem⟩ := hf₂.2 (zfNat m₁) hm₁_mem
      have hk₀_w : k₀ ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hf₂.1 hk₀_mem.1)).2
      obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hk₀_w
      have hgt := hst₁.2.2 s₁ hst₁.1 (fun _ h ↦ h)
      obtain ⟨k, hkw, hk_gt, hsn⟩ := (F.ultra _ hs₁).unbounded _ hgt
        (zfNat (kn + 1)) (zfNat_mem_omega (kn + 1))
      have hsnT : snoc s₁ k ∈ T₁ := (ZFSet.mem_sep.mp hsn).2
      have hk_eq_s₂ : k = zfNat kn := by
        have hpair_k : ZFSet.pair (zfNat m₁) k ∈ snoc s₁ k := by
          rw [← hdom_s₁]; exact ZFSet.mem_insert _ _
        rcases hst₂.2.1 (snoc s₁ k) (hsub hsnT) with ha | hb
        · have h1 := apply_eq_of_mem (finSeqs_isFunction hs₂) (ha hpair_k)
          have h2 := apply_eq_of_mem (finSeqs_isFunction hs₂) hk₀_mem.1
          exact h1.symm.trans h2
        · rcases mem_snoc.mp (hb hk₀_mem.1) with he | hs₁m
          · exact (ZFSet.pair_inj.mp he).2.symm
          · have hd : zfNat.{u} m₁ ∈ dom s₁ := mem_dom.mpr ⟨_, hs₁m⟩
            rw [hdom_s₁] at hd; exact (ZFSet.mem_irrefl _ hd).elim
      rw [hk_eq_s₂] at hk_gt
      have hlt_kn : kn + 1 < kn := zfNat_mem_iff.mp hk_gt
      omega
  · exact h21

/-- Definability of `τ ∈ nicePool P ∧ T = val G τ` in any model `V` containing
`M.carrier` and `genericSet P G`. -/
theorem def_val_nicePool_in_pub {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    {V : Set ZFSet.{u}} [TransitiveModel V]
    (hG : IsGeneric P G) (hMV : M.carrier ⊆ V)
    (hGm : genericSet P G ∈ V) :
    Definable2 V fun τ T ↦ τ ∈ nicePool P ∧ T = val G τ := by
  have hTV := TransitiveModel.trans (M := V)
  have hNV := TransitiveModel.nonempty (M := V)
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := hMV (finSeqs_mem_of_mem omega_mem)
  have hnp : nicePool P ∈ V := hMV (nicePool_mem P)
  have ho : P.one ∈ V := hMV P.one_mem
  have hchk := definable2_check (M := V) ho
  have h : Definable2 V fun τ T ↦ τ ∈ nicePool P ∧ ∀ t ∈ V,
      t ∈ T ↔ t ∈ finSeqs ZFSet.omega.{u} ∧
        ∃ p ∈ genericSet P G, ∃ x ∈ V, x = check P.one t ∧ ZFSet.pair x p ∈ τ := by
    zfdef [hchk]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hτ ↦ ?_
  have hvm : val G (ρ 0) ∈ V := by
    have hval_sub : val G (ρ 0) ⊆ finSeqs ZFSet.omega.{u} := val_nicePool_sub hG hτ
    have hdef : Definable1 V fun t ↦
        ∃ p ∈ genericSet P G, ∃ x ∈ V, x = check P.one t ∧ ZFSet.pair x p ∈ ρ 0 :=
      (DefinablePred.bex_const hTV hGm (DefinablePred.ex
        (((hchk.reindex (fun | 0 => 2 | _ => 0))).and
          (Delta0Pred.pair_mem_const hTV hNV (hρ 0) 0 1).toDefinable))).of_iff fun _ _ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have heq : val G (ρ 0) = ZFSet.sep (fun t ↦
        ∃ p ∈ genericSet P G, ∃ x ∈ V, x = check P.one t ∧ ZFSet.pair x p ∈ ρ 0)
        (finSeqs ZFSet.omega.{u}) := ZFSet.ext fun t ↦ by
      rw [mem_val_nicePool hG hτ, ZFSet.mem_sep]
      refine and_congr_right fun ht ↦ exists_congr fun p ↦ ?_
      rw [mem_genericSet hG.subset]
      constructor
      · rintro ⟨hpG, hpair⟩
        exact ⟨hpG, check P.one t,
          hMV (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
            (finSeqs_mem_of_mem omega_mem) ht)), rfl, hpair⟩
      · rintro ⟨hpG, _, _, rfl, hpair⟩; exact ⟨hpG, hpair⟩
    rw [heq]; exact sep_mem_of_definable (M := V) hdef hfm
  constructor
  · intro hall
    refine ZFSet.ext fun t ↦ ?_
    by_cases htV : t ∈ V
    · refine (hall t htV).trans ?_
      rw [mem_val_nicePool hG hτ]
      refine and_congr_right fun ht ↦ exists_congr fun p ↦ ?_
      rw [mem_genericSet hG.subset]
      constructor
      · rintro ⟨hpG, _, _, rfl, hpair⟩; exact ⟨hpG, hpair⟩
      · rintro ⟨hpG, hpair⟩
        exact ⟨hpG, check P.one t,
          hMV (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
            (finSeqs_mem_of_mem omega_mem) ht)), rfl, hpair⟩
    · exact ⟨fun h1 ↦ (htV (hTV (hρ 1) h1)).elim,
        fun h1 ↦ (htV (hTV hvm h1)).elim⟩
  · intro he t _
    rw [show ρ 1 = val G (ρ 0) from he, mem_val_nicePool hG hτ]
    refine and_congr_right fun ht ↦ exists_congr fun p ↦ ?_
    rw [mem_genericSet hG.subset]
    constructor
    · rintro ⟨hpG, hpair⟩
      exact ⟨hpG, check P.one t,
        hMV (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
          (finSeqs_mem_of_mem omega_mem) ht)), rfl, hpair⟩
    · rintro ⟨hpG, _, _, rfl, hpair⟩; exact ⟨hpG, hpair⟩

/-- Public copy of `exists_niceName_of_sub`: every subset of `finSeqs ω` in
`M[G]` has a nice name in `nicePool P`. -/
private theorem exists_niceName_of_sub_pub {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {T : ZFSet.{u}}
    (hTm : T ∈ (M.extend P hG).carrier) (hTsub : T ⊆ finSeqs ZFSet.omega.{u}) :
    ∃ σ ∈ nicePool P, val G σ = T := by
  obtain ⟨σ₀, hσ₀m, hσ₀n, hσ₀eq⟩ := hTm
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  let σ := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
    z = ZFSet.pair (check P.one t) q ∧ ForcesMem P q (check P.one t) σ₀)
    (ZFSet.prod (checkSeqs P.one) P.P)
  have hσ_mem : σ ∈ nicePool P := by
    have hcm := checkSeqs_mem P.one_mem
    have hPm := P.P_mem
    have hfm_c := definable3_forcesMem P
    have hchk := definable2_check (M := M.carrier) P.one_mem
    have hdef : Definable1 M.carrier fun z ↦
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P, ∃ x ∈ checkSeqs P.one,
          x = check P.one t ∧ z = ZFSet.pair x q ∧ ForcesMem P q x σ₀ := by
      zfdef [hfm_c, hchk]
    have heq : σ = ZFSet.sep (fun z ↦
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P, ∃ x ∈ checkSeqs P.one,
          x = check P.one t ∧ z = ZFSet.pair x q ∧ ForcesMem P q x σ₀)
        (ZFSet.prod (checkSeqs P.one) P.P) := by
      ext z; simp only [σ, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦
          ⟨fun ⟨hz, hf⟩ ↦
              ⟨check P.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hz, hf⟩,
            fun ⟨_, _, rfl, hz, hf⟩ ↦ ⟨hz, hf⟩⟩
    exact (mem_powersetIn (prod_mem hcm hPm)).mpr
      ⟨by rw [heq]; exact sep_mem_of_definable hdef (prod_mem hcm hPm), ZFSet.sep_subset⟩
  refine ⟨σ, hσ_mem, ?_⟩
  rw [← hσ₀eq]; ext t
  rw [mem_val_nicePool hG hσ_mem]
  constructor
  · rintro ⟨ht, q, hqG, hpair⟩
    obtain ⟨-, t', _, q', _, hpeq, hf⟩ := ZFSet.mem_sep.mp hpair
    obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp hpeq
    have hte : t = t' := by
      have h1 := val_check hG.one_mem t; have h2 := val_check hG.one_mem t'
      rw [hce] at h1; exact h1.symm.trans h2
    subst hte
    have ht' := (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hfm ht)) hσ₀m
      (isName_check P.one_mem_P t) hσ₀n).mpr ⟨q, hqG, hf⟩
    rwa [val_check hG.one_mem] at ht'
  · intro ht_in
    have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := hTsub (hσ₀eq ▸ ht_in)
    have htm : t ∈ M.carrier := TransitiveModel.trans hfm ht_seq
    obtain ⟨q, hqG, hf⟩ := (truth_mem hG (check_mem P.one_mem htm) hσ₀m
      (isName_check P.one_mem_P t) hσ₀n).mp (by rwa [val_check hG.one_mem])
    exact ⟨ht_seq, q, hqG, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht_seq, rfl⟩, hG.subset hqG⟩,
        t, ht_seq, q, hG.subset hqG, rfl, hf⟩⟩

private theorem mem_zfFinSeq_iff {n : ℕ} (f : Fin n → ZFSet.{u}) {z : ZFSet.{u}} :
    z ∈ zfFinSeq n f ↔ ∃ i : Fin n, z = ZFSet.pair (zfNat i.val) (f i) := by
  induction n with
  | zero => simp [zfFinSeq]
  | succ r ihr =>
    simp only [zfFinSeq, ZFSet.mem_insert_iff, ihr]
    constructor
    · rintro (rfl | ⟨i, rfl⟩)
      · exact ⟨Fin.last r, rfl⟩
      · exact ⟨i.castSucc, rfl⟩
    · rintro ⟨i, rfl⟩
      refine Fin.lastCases ?_ ?_ i
      · exact .inl rfl
      · intro j; exact .inr ⟨j, rfl⟩

/-! ### 1. `dropFirstCantorName` -/

/-- A `Q`-name evaluating to `dropFirst l n (val H τ)` in every `Q`-generic
`H` where `val H τ ∈ tuples M[H] (cantorRealsIn M[H]) (zfNat (l + n))`. -/
def dropFirstCantorName (Q : ForcingPoset M.carrier) (l n : ℕ) (τ : ZFSet.{u}) : ZFSet.{u} :=
  let S := ZFSet.prod ZFSet.omega.{u} (zfNat 2)
  let coord (j : ℕ) : ZFSet.{u} :=
    ZFSet.sep (fun w ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat 2, ∃ p ∈ Q.P,
      ∃ c ∈ M.carrier, c = check Q.one (ZFSet.pair a b) ∧
      w = ZFSet.pair c p ∧
      ∃ μ ∈ niceSubNames Q S,
        ∃ e ∈ M.carrier, e = opairName Q.one (check Q.one (zfNat j)) μ ∧
        ForcesMem Q p e τ ∧ ForcesMem Q p c μ)
      (ZFSet.prod (ZFSet.range fun x : S ↦ check Q.one x.val) Q.P)
  ZFSet.range fun i : Fin n ↦
    ZFSet.pair (opairName Q.one (check Q.one (zfNat i.val)) (coord (l + i.val))) Q.one

/-- `dropFirstCantorName` is a `Q`-name in `M.carrier` evaluating to
`dropFirst l n (val H τ)` on every `Cantor` tuple. -/
theorem dropFirstCantorName_spec (Q : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτ : Name Q τ)
    (l n : ℕ) :
    Name Q (dropFirstCantorName Q l n τ) ∧
    ∀ H, ∀ hH : IsGeneric Q H,
      val H τ ∈ tuples (M.extend Q hH).carrier
        (cantorRealsIn (M.extend Q hH).carrier) (zfNat (l + n)) →
      val H (dropFirstCantorName Q l n τ) = dropFirst l n (val H τ) := by
  let S := ZFSet.prod ZFSet.omega.{u} (zfNat 2)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2m : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have hSm : S ∈ M.carrier := prod_mem hω h2m
  have hNSm : niceSubNames Q S ∈ M.carrier := niceSubNames_mem Q hSm
  have hCIm : ZFSet.range (fun x : S ↦ check Q.one x.val) ∈ M.carrier := checkImg_mem Q hSm
  let coord (j : ℕ) : ZFSet.{u} :=
    ZFSet.sep (fun w ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat 2, ∃ p ∈ Q.P,
      ∃ c ∈ M.carrier, c = check Q.one (ZFSet.pair a b) ∧
      w = ZFSet.pair c p ∧
      ∃ μ ∈ niceSubNames Q S,
        ∃ e ∈ M.carrier, e = opairName Q.one (check Q.one (zfNat j)) μ ∧
        ForcesMem Q p e τ ∧ ForcesMem Q p c μ)
      (ZFSet.prod (ZFSet.range fun x : S ↦ check Q.one x.val) Q.P)
  have hcoord_name : ∀ j, Name Q (coord j) := fun j ↦ by
    have hjm : zfNat.{u} j ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega j)
    have hcj : check Q.one (zfNat j) ∈ M.carrier := check_mem Q.one_mem hjm
    have hdef : Definable1 M.carrier fun w ↦
        ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat 2, ∃ p ∈ Q.P,
          ∃ c ∈ M.carrier, c = check Q.one (ZFSet.pair a b) ∧
          w = ZFSet.pair c p ∧
          ∃ μ ∈ niceSubNames Q S,
            ∃ e ∈ M.carrier, e = opairName Q.one (check Q.one (zfNat j)) μ ∧
            ForcesMem Q p e τ ∧ ForcesMem Q p c μ := by
      have _ := hτ.mem; have _ := Q.one_mem; have _ := Q.P_mem
      have hchk : Definable2 M.carrier fun x y ↦ y = check Q.one x := definable2_check Q.one_mem
      have hop : Definable2 M.carrier fun μ e ↦
          e = opairName Q.one (check Q.one (zfNat j)) μ :=
        (((definable3_opairName Q.one_mem).reindex fun | 0 => 0 | 1 => 1 | _ => 2).spec
          hcj).of_iff fun _ _ ↦ Iff.rfl
      have hcp : Definable3 M.carrier fun a b c ↦ c = check Q.one (ZFSet.pair a b) :=
        ((DefinablePred.ex ((Delta0Pred.isPair TransitiveModel.trans
          TransitiveModel.nonempty 1 2 0).toDefinable.and
          (hchk.reindex fun | 0 => 0 | _ => 3))).of_iff fun ρ hρ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
            exact ⟨fun ⟨_, _, he, hc⟩ ↦ hc.trans (by rw [he]),
              fun hc ↦ ⟨ZFSet.pair (ρ 0) (ρ 1), pair_mem (hρ 0) (hρ 1), rfl, hc⟩⟩)
      zfdef [hcp, hop, definable3_forcesMem Q]
    refine ⟨sep_mem_of_definable hdef (prod_mem hCIm Q.P_mem), isName_iff.mpr fun w hw ↦ ?_⟩
    obtain ⟨_, a, ha, b, hb, p, hp, c, _, rfl, rfl, -⟩ := ZFSet.mem_sep.mp hw
    exact ⟨_, p, rfl, hp, isName_check Q.one_mem_P _⟩
  have hfin : ∀ k : ℕ, k ≤ n →
      (ZFSet.range fun i : Fin k ↦
        ZFSet.pair (opairName Q.one (check Q.one (zfNat i.val)) (coord (l + i.val))) Q.one) ∈
        M.carrier := fun k hk ↦ by
    induction k with
    | zero =>
      have : (ZFSet.range fun i : Fin 0 ↦
          ZFSet.pair (opairName Q.one (check Q.one (zfNat i.val)) (coord (l + i.val))) Q.one) =
          ∅ := by
        ext z; rw [ZFSet.mem_range]
        exact ⟨fun ⟨i, _⟩ ↦ i.elim0, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
      rw [this]; exact empty_mem M.carrier
    | succ r ihr =>
      have hrm : zfNat.{u} r ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega r)
      have he_r := pair_mem
        (opairName_mem Q.one_mem (check_mem Q.one_mem hrm) (hcoord_name (l + r)).mem) Q.one_mem
      have hstep : (ZFSet.range fun i : Fin (r + 1) ↦
          ZFSet.pair (opairName Q.one (check Q.one (zfNat i.val)) (coord (l + i.val))) Q.one) =
          insert (ZFSet.pair (opairName Q.one (check Q.one (zfNat r)) (coord (l + r))) Q.one)
            (ZFSet.range fun i : Fin r ↦
              ZFSet.pair (opairName Q.one (check Q.one (zfNat i.val)) (coord (l + i.val)))
                Q.one) := by
        ext z; simp only [ZFSet.mem_range, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨i, rfl⟩
          rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt) with hlt | heq
          · exact .inr ⟨⟨i.val, hlt⟩, rfl⟩
          · exact .inl (by simp [heq])
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨⟨r, Nat.lt_succ_self r⟩, rfl⟩
          · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl⟩
      rw [hstep]; exact insert_mem he_r (ihr (Nat.le_of_succ_le hk))
  refine ⟨⟨hfin n le_rfl, isName_iff.mpr fun w hw ↦ by
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hw
      exact ⟨_, Q.one, rfl, Q.one_mem_P, isName_opairName Q.one_mem_P
        (isName_check Q.one_mem_P (zfNat i.val)) (hcoord_name (l + i.val)).isName⟩⟩,
    fun H hH htup ↦ ?_⟩
  have hval_coord : ∀ i : Fin n,
      val H (coord (l + i.val)) = apply (val H τ) (zfNat (l + i.val)) := by
    intro i
    have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp htup
    have hidx : zfNat.{u} (l + i.val) ∈ zfNat (l + n) := zfNat_mem_iff.mpr (by omega)
    have hrf := (mem_cantorRealsIn.mp (apply_mem_codomain htf hidx)).2
    have hrm : apply (val H τ) (zfNat (l + i.val)) ∈
        powersetIn (M.extend Q hH).carrier S := by
      exact (@mem_powersetIn (M.extend Q hH).carrier _ _ _
        (subset_genericExtension Q hH.one_mem hSm)).mpr
        ⟨(mem_cantorRealsIn.mp (apply_mem_codomain htf hidx)).1, hrf.1⟩
    have hjm : zfNat.{u} (l + i.val) ∈ M.carrier :=
      TransitiveModel.trans hω (zfNat_mem_omega (l + i.val))
    have hcj := check_mem Q.one_mem hjm
    have hcjN := isName_check Q.one_mem_P (zfNat (l + i.val))
    ext z; rw [mem_val]
    constructor
    · rintro ⟨w, p, hwp, hpH, rfl⟩
      obtain ⟨_, a, ha, b, hb, p', _, c, _, rfl, he, μ, hμ, e, _, rfl, hf1, hf2⟩ :=
        ZFSet.mem_sep.mp hwp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hμm, hμN⟩ := isName_of_mem_niceSubNames hSm hμ
      have hpair : ZFSet.pair (zfNat (l + i.val)) (val H μ) ∈ val H τ := by
        have := (truth_mem hH (opairName_mem Q.one_mem hcj hμm) hτ.mem
          (isName_opairName Q.one_mem_P hcjN hμN) hτ.isName).mpr ⟨p, hpH, hf1⟩
        rwa [val_opairName hH.one_mem, val_check hH.one_mem] at this
      have habm := pair_mem (TransitiveModel.trans hω ha) (TransitiveModel.trans h2m hb)
      have hmem : ZFSet.pair a b ∈ val H μ := by
        have := (truth_mem hH (check_mem Q.one_mem habm) hμm
          (isName_check Q.one_mem_P _) hμN).mpr ⟨p, hpH, hf2⟩
        rwa [val_check hH.one_mem] at this
      rw [val_check hH.one_mem]
      rwa [apply_eq_of_mem (isFunction_of_isFunc htf) hpair]
    · intro hz
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
      obtain ⟨μ, hμ, hμv⟩ := exists_niceSubName hH hSm hrm
      obtain ⟨hμm, hμN⟩ := isName_of_mem_niceSubNames hSm hμ
      have hpair : ZFSet.pair (zfNat (l + i.val)) (val H μ) ∈ val H τ := by
        rw [hμv]
        exact pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hidx)
      obtain ⟨p₁, hp₁H, hf1⟩ := (truth_mem hH (opairName_mem Q.one_mem hcj hμm) hτ.mem
        (isName_opairName Q.one_mem_P hcjN hμN) hτ.isName).mp
        (by rwa [val_opairName hH.one_mem, val_check hH.one_mem])
      have habm := pair_mem (TransitiveModel.trans hω ha) (TransitiveModel.trans h2m hb)
      obtain ⟨p₂, hp₂H, hf2⟩ := (truth_mem hH (check_mem Q.one_mem habm) hμm
        (isName_check Q.one_mem_P _) hμN).mp
        (by rw [val_check hH.one_mem, hμv]; exact hz)
      obtain ⟨p, hpH, hp₁, hp₂⟩ := hH.directed hp₁H hp₂H
      refine ⟨check Q.one (ZFSet.pair a b), p, ?_, hpH, val_check hH.one_mem _⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_range.mpr
              ⟨⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩, rfl⟩,
           hH.subset hpH⟩,
        a, ha, b, hb, p, hH.subset hpH, check Q.one (ZFSet.pair a b),
        check_mem Q.one_mem habm, rfl, rfl, μ, hμ,
        opairName Q.one (check Q.one (zfNat (l + i.val))) μ,
        opairName_mem Q.one_mem hcj hμm, rfl,
        hf1.mono hp₁, hf2.mono hp₂⟩
  ext z; rw [mem_val, dropFirst, mem_zfFinSeq_iff]
  constructor
  · rintro ⟨w, p, hwp, -, rfl⟩
    obtain ⟨i, he⟩ := ZFSet.mem_range.mp hwp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨i, by rw [val_opairName hH.one_mem, val_check hH.one_mem, hval_coord i]⟩
  · rintro ⟨i, rfl⟩
    exact ⟨_, Q.one, ZFSet.mem_range.mpr ⟨i, rfl⟩, hH.one_mem,
      by rw [val_opairName hH.one_mem, val_check hH.one_mem, hval_coord i]⟩

/-! ### 2. `twoStepNiceName`: reducing a nice `FP`-name to an `F_G`-name -/

/-- Reduce a nice `fanProdPoset P U_name`-name `τ ∈ niceSubNames FP S` along
a `P`-generic `G` to a nice `familySystem (val G U_name)`-name in `M[G]`
evaluating identically to `val H τ` along every generic `H` with `fanFst P H = G`. -/
theorem twoStepNiceName_spec (P : ForcingPoset M.carrier) {U_name S : ZFSet.{u}}
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hSm : S ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : τ ∈ niceSubNames (fanProdPoset P U_name hUn hfam) S) :
    let FP := fanProdPoset P U_name hUn hfam
    let F := familySystem (hUn.value hG) (hfam G hG)
    ∃ μ ∈ niceSubNames F.poset S,
      ∀ H, ∀ hH : IsGeneric FP H, fanFst P H = G →
        val (fanSnd P U_name hUn hfam H hH) μ = val H τ := by
  intro FP F
  let W := (M.extend P hG).carrier
  have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hGm : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
  have hfm : finSeqs ZFSet.omega.{u} ∈ W := hMW (finSeqs_mem_of_mem omega_mem)
  have hnp : nicePool P ∈ W := hMW (nicePool_mem P)
  have hτm : τ ∈ W := hMW (isName_of_mem_niceSubNames hSm hτ).1
  have hSW : S ∈ W := hMW hSm
  have hCIm : ZFSet.range (fun x : S ↦ check F.poset.one x.val) ∈ W := checkImg_mem F.poset hSW
  have hdv := def_val_nicePool_in_pub hG hMW hGm
  have hchkF := definable2_check (M := W) F.poset.one_mem
  have hchkFP := definable2_check (M := W) (hMW FP.one_mem)
  let μ : ZFSet.{u} := ZFSet.sep (fun w ↦
    ∃ x ∈ S, ∃ p ∈ genericSet P G, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ σ ∈ nicePool P,
      ∃ T ∈ F.poset.P, (σ ∈ nicePool P ∧ T = val G σ) ∧
        ∃ cx ∈ W, cx = check FP.one x ∧
        ∃ cy ∈ W, cy = check F.poset.one x ∧
        ZFSet.pair cx (ZFSet.pair p (ZFSet.pair s σ)) ∈ τ ∧
        w = ZFSet.pair cy T)
    (ZFSet.prod (ZFSet.range fun x : S ↦ check F.poset.one x.val) F.poset.P)
  have hμm : μ ∈ W := by
    have hFPo := hMW FP.one_mem
    have hFo := F.poset.one_mem
    have hFPm := F.poset.P_mem
    have hdef : Definable1 W fun w ↦
        ∃ x ∈ S, ∃ p ∈ genericSet P G,
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ σ ∈ nicePool P,
          ∃ T ∈ F.poset.P, (σ ∈ nicePool P ∧ T = val G σ) ∧
            ∃ cx ∈ W, cx = check FP.one x ∧
            ∃ cy ∈ W, cy = check F.poset.one x ∧
            ZFSet.pair cx (ZFSet.pair p (ZFSet.pair s σ)) ∈ τ ∧
            w = ZFSet.pair cy T := by
      zfdef [hchkF, hchkFP, hdv]
    exact sep_mem_of_definable hdef (prod_mem hCIm hFPm)
  have hμ_sub : μ ⊆ ZFSet.prod (ZFSet.range fun x : S ↦ check F.poset.one x.val) F.poset.P :=
    fun _ h ↦ (ZFSet.mem_sep.mp h).1
  have hμ_mem : μ ∈ niceSubNames F.poset S :=
    (mem_powersetIn (prod_mem hCIm F.poset.P_mem)).mpr ⟨hμm, hμ_sub⟩
  refine ⟨μ, hμ_mem, fun H hH hfst ↦ ?_⟩
  subst hfst
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨cy, T, hwT, hTK, rfl⟩
    obtain ⟨_, x, hx, p, hpG', s, hs, σ, hσ, T', _, ⟨-, rfl⟩,
      cx, _, rfl, cy', _, rfl, hmemτ, he⟩ := ZFSet.mem_sep.mp hwT
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hpG : p ∈ fanFst P H := (mem_genericSet hG.subset).mp hpG'
    obtain ⟨_, _, hpeq, hcP, _⟩ := isName_iff.mp (isName_of_mem_niceSubNames hSm hτ).2 _ hmemτ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨p', hp', s', hs', σ', hσ', hec, hfc⟩ := mem_fanCarrier.mp hcP
    obtain ⟨rfl, hec'⟩ := ZFSet.pair_inj.mp hec
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hec'
    have hstσ : F.Stem (val (fanFst P H) σ) s := (fanCond_of_forced (hUn := hUn) (hs := hs)
      (hτ := hσ) hfc hG hpG).2.2
    obtain ⟨-, q, hqG, t, ht, ρ, hρ, hcH, hsub⟩ := hTK
    have hstρ : F.Stem (val (fanFst P H) ρ) t := by
      obtain ⟨q', _, t', _, ρ', _, heq', hfρ⟩ := mem_fanCarrier.mp (hH.subset hcH)
      obtain ⟨rfl, heq''⟩ := ZFSet.pair_inj.mp heq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq''
      exact (fanCond_of_forced (hUn := hUn) (hs := ht) (hτ := hρ) hfρ hG hqG).2.2
    have hstem_le : s ⊆ t := stem_mono_of_sub_pub ht hs hstρ hstσ hsub
    have heN : Name P (check P.one ∅) :=
      ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
    obtain ⟨r₀, hr₀G, hfr₀⟩ :=
      (fanSubReq.truth (name_of_mem_nicePool hρ) (name_of_mem_nicePool hσ) heN heN hG).mp hsub
    obtain ⟨r₁, hr₁G, hr₁p, hr₁q⟩ := hG.directed hpG hqG
    obtain ⟨r, hrG, hrr₁, hrr₀⟩ := hG.directed hr₁G hr₀G
    obtain ⟨hrP, s'', _, σ'', _, hc_r⟩ := hrG
    obtain ⟨d, hdH, hdl1, hdl2⟩ := hH.directed hc_r hcH
    obtain ⟨r_d, hrd, sd, hsd, τd, hτd, rfl, _⟩ := mem_fanCarrier.mp (hH.subset hdH)
    obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, hde1, hde1', hr_dr, -, -⟩ :=
      fanProd_le_iff.mp hdl1
    obtain ⟨rfl, hd1⟩ := ZFSet.pair_inj.mp hde1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd1
    obtain ⟨rfl, hd1'⟩ := ZFSet.pair_inj.mp hde1'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd1'
    obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, hde2, hde2', -, hst2', hsub2'⟩ :=
      fanProd_le_iff.mp hdl2
    obtain ⟨rfl, hd2⟩ := ZFSet.pair_inj.mp hde2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd2
    obtain ⟨rfl, hd2'⟩ := ZFSet.pair_inj.mp hde2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd2'
    have hle_d : FP.Le (ZFSet.pair r_d (ZFSet.pair sd τd)) (ZFSet.pair p (ZFSet.pair s σ)) :=
      fanProd_le_iff.mpr ⟨hH.subset hdH, hcP, r_d, hrd, sd, hsd, τd, hτd,
        p, hp', s, hs, σ, hσ, rfl, rfl,
        hr_dr.trans (hrr₁.trans hr₁p),
        fun _ hz ↦ hst2' (hstem_le hz),
        (forced_fanSub_iff (hq := hrd) (hσ := hτd) (hτ := hσ)).mpr fun G' hG' hrdG' ↦
          ((forced_fanSub_iff (hq := hrd) (hσ := hτd) (hτ := hρ)).mp hsub2' G' hG' hrdG').trans
            ((fanSubReq.truth (name_of_mem_nicePool hρ) (name_of_mem_nicePool hσ) heN heN hG').mpr
              ⟨r₀, hG'.upward hrdG' (hG.subset hr₀G) (hr_dr.trans hrr₀), hfr₀⟩)⟩
    have hc_in_H : ZFSet.pair p (ZFSet.pair s σ) ∈ H := hH.upward hdH hcP hle_d
    refine ⟨check FP.one x, ZFSet.pair p (ZFSet.pair s σ), hmemτ, hc_in_H, ?_⟩
    rw [val_check (fanProd_snd_generic hH).one_mem, val_check hH.one_mem]
  · rintro ⟨cx, c, hmemτ, hcH, rfl⟩
    have hτs : τ ⊆ ZFSet.prod (ZFSet.range fun x : S ↦ check FP.one x.val) FP.P :=
      ((mem_powersetIn (prod_mem (checkImg_mem FP hSm) FP.P_mem)).mp hτ).2
    obtain ⟨cx', hcx', _, _, hecx⟩ := ZFSet.mem_prod.mp (hτs hmemτ)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hecx
    obtain ⟨⟨x, hx⟩, rfl⟩ := ZFSet.mem_range.mp hcx'
    obtain ⟨p, hp, s, hs, σ, hσ, rfl, hfc⟩ := mem_fanCarrier.mp (hH.subset hcH)
    have hpG : p ∈ fanFst P H := ⟨hp, s, hs, σ, hσ, hcH⟩
    have hTσ : val (fanFst P H) σ ∈ F.poset.P :=
      (fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hσ) hfc hG hpG).2.1
    have hTK : val (fanFst P H) σ ∈ fanSnd P U_name hUn hfam H hH :=
      ⟨hTσ, p, hpG, s, hs, σ, hσ, hcH, fun _ h ↦ h⟩
    refine ⟨check F.poset.one x, val (fanFst P H) σ, ?_, hTK, ?_⟩
    · refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_range.mpr ⟨⟨x, hx⟩, rfl⟩, hTσ⟩,
        x, hx, p, (mem_genericSet hG.subset).mpr hpG, s, hs, σ, hσ, val (fanFst P H) σ, hTσ,
        ⟨hσ, rfl⟩, check FP.one x,
        hMW (check_mem FP.one_mem (TransitiveModel.trans hSm hx)), rfl,
        check F.poset.one x, check_mem F.poset.one_mem (hMW (TransitiveModel.trans hSm hx)), rfl,
        hmemτ, rfl⟩
    · rw [val_check hH.one_mem, val_check (fanProd_snd_generic hH).one_mem]

/-! ### 3. `fanPair`: assembling a `fanProdPoset`-generic from `(G, K)` -/

/-- Assemble a `fanProdPoset P U_name`-generic filter from a `P`-generic `G`
and an `F_G.poset`-generic `K` over `M[G]`. -/
def fanPair (P : ForcingPoset M.carrier) (U_name : ZFSet.{u})
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (G K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { c | c ∈ (fanProdPoset P U_name hUn hfam).P ∧
      ∃ p ∈ G, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
        c = ZFSet.pair p (ZFSet.pair s τ) ∧
        val G τ ∈ K ∧
        s ∈ val G τ ∧
        (∀ t ∈ val G τ, t ⊆ s ∨ s ⊆ t) ∧
        ∀ t ∈ val G τ, s ⊆ t → CreatureQSet.lab (val G τ) t ∈ fanAt (val G U_name) t }

set_option linter.longDeclaration false in
/-- `fanPair P U_name hUn hfam G K` is generic for `fanProdPoset P U_name hUn hfam`
over `M`, with `fanFst = G` and `fanSnd = K`. -/
theorem fanPair_spec (P : ForcingPoset M.carrier) {U_name : ZFSet.{u}}
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (familySystem (hUn.value hG) (hfam G hG)).poset K) :
    let FP := fanProdPoset P U_name hUn hfam
    ∃ hH : IsGeneric FP (fanPair P U_name hUn hfam G K),
      fanFst P (fanPair P U_name hUn hfam G K) = G ∧
      fanSnd P U_name hUn hfam (fanPair P U_name hUn hfam G K) hH = K := by
  intro FP
  let F := familySystem (hUn.value hG) (hfam G hG)
  let H := fanPair P U_name hUn hfam G K
  have heN : Name P (check P.one ∅) :=
    ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
  have hfilt : IsFilter FP H := by
    refine ⟨fun _ h ↦ h.1, ?_, ?_, ?_⟩
    · refine ⟨FP.one_mem_P, P.one, hG.one_mem, ∅, empty_mem_finSeqs_omega,
        fullTreeName P, fullTreeName_mem P, rfl,
        by rw [val_fullTreeName hG]; exact hK.one_mem,
        by rw [val_fullTreeName hG]; exact F.stem_full.1,
        by rw [val_fullTreeName hG]; exact F.stem_full.2.1,
        by rw [val_fullTreeName hG]; exact F.stem_full.2.2⟩
    · rintro c₁ c₂
        ⟨hc₁P, p₁, hp₁G, s₁, hs₁, τ₁, hτ₁, rfl, hT₁K, hst₁_1, hst₁_2, hst₁_3⟩
        hc₂P hle
      obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _,
        he₁, he₂, hp₂₁, hs₂₁, hfsub⟩ :=
        fanProd_le_iff.mp hle
      obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      obtain ⟨p₂, hp₂, s₂, hs₂, τ₂, hτ₂, rfl, hfc₂⟩ := mem_fanCarrier.mp hc₂P
      obtain ⟨rfl, h2'⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
      have hp₂G : p₂ ∈ G := hG.upward hp₁G hp₂ hp₂₁
      have hsub : val G τ₁ ⊆ val G τ₂ :=
        (forced_fanSub_iff (hq := hG.subset hp₁G) (hσ := hτ₁) (hτ := hτ₂)).mp
          hfsub G hG hp₁G
      obtain ⟨_, hT₂P, hst₂⟩ := fanCond_of_forced (hUn := hUn) (hs := hs₂) (hτ := hτ₂)
        hfc₂ hG hp₂G
      exact ⟨hc₂P, p₂, hp₂G, s₂, hs₂, τ₂, hτ₂, rfl,
        hK.upward hT₁K hT₂P (F.le_iff.mpr ⟨hK.subset hT₁K, hT₂P, hsub⟩),
        hst₂.1, hst₂.2.1, hst₂.2.2⟩
    · rintro c₁ c₂
        ⟨hc₁P, p₁, hp₁G, s₁, hs₁, τ₁, hτ₁, rfl, hT₁K, hst₁_1, hst₁_2, hst₁_3⟩
        ⟨hc₂P, p₂, hp₂G, s₂, hs₂, τ₂, hτ₂, rfl, hT₂K, hst₂_1, hst₂_2, hst₂_3⟩
      obtain ⟨T, hTK, hTle₁, hTle₂⟩ := hK.directed hT₁K hT₂K
      have hTP := hK.subset hTK
      obtain ⟨hT_mem, t, ht_stem⟩ := F.mem_poset.mp hTP
      have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := hT_mem.2.1 ht_stem.1
      have hs₁_sub_t : s₁ ⊆ t :=
        stem_mono_of_sub_pub ht_seq hs₁ ht_stem ⟨hst₁_1, hst₁_2, hst₁_3⟩
          (F.le_iff.mp hTle₁).2.2
      have hs₂_sub_t : s₂ ⊆ t :=
        stem_mono_of_sub_pub ht_seq hs₂ ht_stem ⟨hst₂_1, hst₂_2, hst₂_3⟩
          (F.le_iff.mp hTle₂).2.2
      obtain ⟨σ, hσ, hval_σ⟩ := exists_niceName_of_sub_pub hG hT_mem.1 hT_mem.2.1
      have hσ_N := name_of_mem_nicePool hσ
      have htN : Name P (check P.one t) :=
        ⟨check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
          (finSeqs_mem_of_mem omega_mem) ht_seq), isName_check P.one_mem_P t⟩
      obtain ⟨r₁, hr₁G, hf₁⟩ := (fanCondReq.truth hUn htN heN hσ_N hG).mp (by
        rw [val_check hG.one_mem t, val_check hG.one_mem ∅, hval_σ]
        exact (fanCondReq_iff (hUn.value hG) (hval_σ ▸ hT_mem.1)).mpr
          ⟨hfam G hG, hTP, ht_stem⟩)
      obtain ⟨r₂, hr₂G, hf₂⟩ :=
        (fanSubReq.truth hσ_N (name_of_mem_nicePool hτ₁) heN heN hG).mp
        (by rw [hval_σ]; exact (F.le_iff.mp hTle₁).2.2)
      obtain ⟨r₃, hr₃G, hf₃⟩ :=
        (fanSubReq.truth hσ_N (name_of_mem_nicePool hτ₂) heN heN hG).mp
        (by rw [hval_σ]; exact (F.le_iff.mp hTle₂).2.2)
      obtain ⟨pa, hpaG, hpa₁, hpa₂⟩ := hG.directed hp₁G hp₂G
      obtain ⟨pb, hpbG, hpb₁, hpb₂⟩ := hG.directed hr₁G hr₂G
      obtain ⟨pc, hpcG, hpc₃, hpcb⟩ := hG.directed hr₃G hpbG
      obtain ⟨r, hrG, hrc, hra⟩ := hG.directed hpcG hpaG
      have hrP := hG.subset hrG
      have hfc_r := (fanCondReq.forced_iff hUn htN heN hσ_N hrP).mpr fun G' hG' hrG' ↦
        (fanCondReq.truth hUn htN heN hσ_N hG').mpr
          ⟨r₁, hG'.upward hrG' (hG.subset hr₁G) ((hrc.trans hpcb).trans hpb₁), hf₁⟩
      have hfs₁ := (forced_fanSub_iff (hq := hrP) (hσ := hσ) (hτ := hτ₁)).mpr
        fun G' hG' hrG' ↦
        (fanSubReq.truth hσ_N (name_of_mem_nicePool hτ₁) heN heN hG').mpr
          ⟨r₂, hG'.upward hrG' (hG.subset hr₂G) ((hrc.trans hpcb).trans hpb₂), hf₂⟩
      have hfs₂ := (forced_fanSub_iff (hq := hrP) (hσ := hσ) (hτ := hτ₂)).mpr
        fun G' hG' hrG' ↦
        (fanSubReq.truth hσ_N (name_of_mem_nicePool hτ₂) heN heN hG').mpr
          ⟨r₃, hG'.upward hrG' (hG.subset hr₃G) (hrc.trans hpc₃), hf₃⟩
      have hrm : ZFSet.pair r (ZFSet.pair t σ) ∈ FP.P :=
        mem_fanCarrier.mpr ⟨r, hrP, t, ht_seq, σ, hσ, rfl, hfc_r⟩
      refine ⟨ZFSet.pair r (ZFSet.pair t σ),
        ⟨hrm, r, hrG, t, ht_seq, σ, hσ, rfl, hval_σ.symm ▸ hTK,
          hval_σ.symm ▸ ht_stem.1, hval_σ.symm ▸ ht_stem.2.1, hval_σ.symm ▸ ht_stem.2.2⟩,
        fanProd_le_iff.mpr ⟨hrm, hc₁P, r, hrP, t, ht_seq, σ, hσ, p₁, hG.subset hp₁G,
          s₁, hs₁, τ₁, hτ₁, rfl, rfl, hra.trans hpa₁, hs₁_sub_t, hfs₁⟩,
        fanProd_le_iff.mpr ⟨hrm, hc₂P, r, hrP, t, ht_seq, σ, hσ, p₂, hG.subset hp₂G,
          s₂, hs₂, τ₂, hτ₂, rfl, rfl, hra.trans hpa₂, hs₂_sub_t, hfs₂⟩⟩
  have hH : IsGeneric FP H := by
    refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
    let W := (M.extend P hG).carrier
    have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
    have hGm : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
    have hfm : finSeqs ZFSet.omega.{u} ∈ W := hMW (finSeqs_mem_of_mem omega_mem)
    have hnp : nicePool P ∈ W := hMW (nicePool_mem P)
    have hdv := def_val_nicePool_in_pub hG hMW hGm
    let D_K : ZFSet.{u} := ZFSet.sep (fun T ↦
      ∃ p ∈ genericSet P G, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
        ZFSet.pair p (ZFSet.pair s τ) ∈ D ∧
        ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P ∧
        (τ ∈ nicePool P ∧ T = val G τ)) F.poset.P
    have hDKm : D_K ∈ W := by
      have hDW := hMW hDm
      have hFPW := hMW FP.P_mem
      exact sep_mem_of_definable (by zfdef [hdv]) F.poset.P_mem
    have hDKd : F.poset.IsDense D_K := fun T hTP ↦ by
      obtain ⟨hT_mem, s, hs_stem⟩ := F.mem_poset.mp hTP
      have hs_seq : s ∈ finSeqs ZFSet.omega.{u} := hT_mem.2.1 hs_stem.1
      obtain ⟨τ, hτ, hval_τ⟩ := exists_niceName_of_sub_pub hG hT_mem.1 hT_mem.2.1
      have hτ_N := name_of_mem_nicePool hτ
      have hsN : Name P (check P.one s) :=
        ⟨check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
          (finSeqs_mem_of_mem omega_mem) hs_seq), isName_check P.one_mem_P s⟩
      obtain ⟨r, hrG, hfr⟩ := (fanCondReq.truth hUn hsN heN hτ_N hG).mp (by
        rw [val_check hG.one_mem s, val_check hG.one_mem ∅, hval_τ]
        exact (fanCondReq_iff (hUn.value hG) (hval_τ ▸ hT_mem.1)).mpr ⟨hfam G hG, hTP, hs_stem⟩)
      let E_D : ZFSet.{u} := ZFSet.sep (fun q ↦
        ¬ P.Compat q r ∨ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ σ ∈ nicePool P,
          ZFSet.pair q (ZFSet.pair t σ) ∈ D ∧
          ZFSet.pair q (ZFSet.pair t σ) ∈ FP.P ∧
          s ⊆ t ∧
          fanSubReq.Forced M.carrier P.P P.le q σ τ (check P.one ∅) (check P.one ∅)) P.P
      have hEDm : E_D ∈ M.carrier := by
        have hPm := P.P_mem; have hlm := P.le_mem; have hFPm := FP.P_mem
        have hrm := TransitiveModel.trans hPm (hG.subset hrG)
        have hfm' : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
        have hnp' := nicePool_mem P
        have hsm' := TransitiveModel.trans hfm' hs_seq
        have hτm' := hτ_N.mem
        have hcm := check_mem P.one_mem (empty_mem M.carrier)
        have hfs : Definable3 M.carrier fun q σ τ' ↦
            fanSubReq.Forced M.carrier P.P P.le q σ τ' (check P.one ∅) (check P.one ∅) :=
          fanSubReq.forced_term (V := M.carrier)
            (P := fun _ ↦ P.P) (l := fun _ ↦ P.le) (p := fun ρ ↦ ρ 0)
            (a := fun ρ ↦ ρ 1) (b := fun ρ ↦ ρ 2)
            (c := fun _ ↦ check P.one ∅) (d := fun _ ↦ check P.one ∅)
            (.const hPm) (.const hlm) (.var 0) (.var 1) (.var 2) (.const hcm) (.const hcm)
        have hcompat_def : Definable1 M.carrier fun q ↦ P.Compat q r := by
          have h : Definable1 M.carrier fun q ↦ ∃ u ∈ P.P, P.Le u q ∧ P.Le u r := by
            zfdef [CapturePatterns.le_def P]
          exact h
        exact sep_mem_of_definable (by zfdef [hcompat_def, CapturePatterns.le_def P, hfs]) hPm
      have hEDd : P.IsDense E_D := fun q hq ↦ by
        by_cases hc : P.Compat q r
        · obtain ⟨u, hu, huq, hur⟩ := hc
          have hfc_u := (fanCondReq.forced_iff hUn hsN heN hτ_N hu).mpr fun G' hG' huG' ↦
            (fanCondReq.truth hUn hsN heN hτ_N hG').mpr
              ⟨r, hG'.upward huG' (hG.subset hrG) hur, hfr⟩
          have huP : ZFSet.pair u (ZFSet.pair s τ) ∈ FP.P :=
            mem_fanCarrier.mpr ⟨u, hu, s, hs_seq, τ, hτ, rfl, hfc_u⟩
          obtain ⟨d, hdD, hdu⟩ := hDd _ huP
          have hdP := (fanProd_le_iff.mp hdu).1
          obtain ⟨q', hq', t, ht, σ, hσ, rfl, _⟩ := mem_fanCarrier.mp hdP
          obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he1, he2, hq'u, hst, hfsub⟩ :=
            fanProd_le_iff.mp hdu
          obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp he1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
          obtain ⟨rfl, h2'⟩ := ZFSet.pair_inj.mp he2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
          exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', .inr ⟨t, ht, σ, hσ, hdD, hdP, hst, hfsub⟩⟩,
            hq'u.trans huq⟩
        · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hc⟩, P.le_refl q hq⟩
      obtain ⟨q', hq'G, hq'E⟩ := hG.meets_dense E_D hEDm hEDd
      rcases (ZFSet.mem_sep.mp hq'E).2 with hnc | ⟨t, ht, σ, hσ, hdD, hdP, _, hfsub⟩
      · obtain ⟨u, huG, huq', hur⟩ := hG.directed hq'G hrG
        exact (hnc ⟨u, hG.subset huG, huq', hur⟩).elim
      · obtain ⟨q'', _, t', _, σ', _, heq', hfc'⟩ := mem_fanCarrier.mp hdP
        obtain ⟨rfl, heq''⟩ := ZFSet.pair_inj.mp heq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq''
        have hT'P := (fanCond_of_forced (hUn := hUn) (hs := ht) (hτ := hσ) hfc' hG hq'G).2.1
        have hsub : val G σ ⊆ T := by
          rw [← hval_τ]
          exact (forced_fanSub_iff (hq := hG.subset hq'G) (hσ := hσ) (hτ := hτ)).mp
            hfsub G hG hq'G
        exact ⟨val G σ, ZFSet.mem_sep.mpr ⟨hT'P, q', (mem_genericSet hG.subset).mpr hq'G,
          t, ht, σ, hσ, hdD, hdP, hσ, rfl⟩, F.le_iff.mpr ⟨hT'P, hTP, hsub⟩⟩
    obtain ⟨T', hT'K, hT'D⟩ := hK.meets_dense D_K hDKm hDKd
    obtain ⟨_, p, hpG', s, hs, τ, hτ, hcD, hcP, _, rfl⟩ := ZFSet.mem_sep.mp hT'D
    have hpG := (mem_genericSet hG.subset).mp hpG'
    obtain ⟨p', _, s', _, τ', _, hec, hfc⟩ := mem_fanCarrier.mp hcP
    obtain ⟨rfl, hec'⟩ := ZFSet.pair_inj.mp hec
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hec'
    have hst := (fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hfc hG hpG).2.2
    exact ⟨ZFSet.pair p (ZFSet.pair s τ),
      ⟨hcP, p, hpG, s, hs, τ, hτ, rfl, hT'K, hst.1, hst.2.1, hst.2.2⟩, hcD⟩
  have hfst : fanFst P H = G := by
    ext p; constructor
    · rintro ⟨_, s, _, τ, _, _, p', hp'G, _, _, _, _, he, -⟩
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he; exact hp'G
    · intro hpG
      refine ⟨hG.subset hpG, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
        ⟨mem_fanCarrier.mpr ⟨p, hG.subset hpG, ∅, empty_mem_finSeqs_omega,
            fullTreeName P, fullTreeName_mem P, rfl,
            forced_fanCond (hUn := hUn) (hp := hG.subset hpG) (hs := empty_mem_finSeqs_omega)
              (hτ := fullTreeName_mem P) fun G' hG' _ ↦
                ⟨hfam G' hG', by rw [val_fullTreeName hG']; exact
                  (familySystem (hUn.value hG') (hfam G' hG')).poset.one_mem_P,
                 by rw [val_fullTreeName hG']; exact
                  (familySystem (hUn.value hG') (hfam G' hG')).stem_full⟩⟩,
          p, hpG, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P, rfl,
          by rw [val_fullTreeName hG]; exact hK.one_mem,
          by rw [val_fullTreeName hG]; exact F.stem_full.1,
          by rw [val_fullTreeName hG]; exact F.stem_full.2.1,
          by rw [val_fullTreeName hG]; exact F.stem_full.2.2⟩⟩
  refine ⟨hH, hfst, ?_⟩
  have hsnd_eq : ∀ G' : Set ZFSet.{u}, G' = G →
      ∀ (hG' : IsGeneric P G'),
        (∀ T, (T ∈ (familySystem (hUn.value hG') (hfam G' hG')).poset.P ∧
          ∃ p ∈ G', ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
            ZFSet.pair p (ZFSet.pair s τ) ∈ H ∧ val G' τ ⊆ T) ↔ T ∈ K) := by
    intro G' hG'eq hG'; subst hG'eq
    intro T; constructor
    · rintro ⟨hTP, p, hp, s, hs, τ, hτ, ⟨_, p', _, s', _, τ', _, he, hTK, -⟩, hsub⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact hK.upward hTK hTP (F.le_iff.mpr ⟨hK.subset hTK, hTP, hsub⟩)
    · intro hTK
      have hTP := hK.subset hTK
      obtain ⟨hT_mem, s, hs_stem⟩ := F.mem_poset.mp hTP
      have hs_seq : s ∈ finSeqs ZFSet.omega.{u} := hT_mem.2.1 hs_stem.1
      obtain ⟨τ, hτ, hval_τ⟩ := exists_niceName_of_sub_pub hG' hT_mem.1 hT_mem.2.1
      have hτ_N := name_of_mem_nicePool hτ
      have hsN : Name P (check P.one s) :=
        ⟨check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
          (finSeqs_mem_of_mem omega_mem) hs_seq), isName_check P.one_mem_P s⟩
      obtain ⟨r, hrG, hfr⟩ := (fanCondReq.truth hUn hsN heN hτ_N hG').mp (by
        rw [val_check hG'.one_mem s, val_check hG'.one_mem ∅, hval_τ]
        exact (fanCondReq_iff (hUn.value hG') (hval_τ ▸ hT_mem.1)).mpr
          ⟨hfam G' hG', hTP, hs_stem⟩)
      have hfc_r := (fanCondReq.forced_iff hUn hsN heN hτ_N (hG'.subset hrG)).mpr
        fun G'' hG'' hrG'' ↦ (fanCondReq.truth hUn hsN heN hτ_N hG'').mpr
          ⟨r, hG''.upward hrG'' (hG'.subset hrG) (P.le_refl r (hG'.subset hrG)), hfr⟩
      exact ⟨hTP, r, hrG, s, hs_seq, τ, hτ,
        ⟨mem_fanCarrier.mpr ⟨r, hG'.subset hrG, s, hs_seq, τ, hτ, rfl, hfc_r⟩,
          r, hrG, s, hs_seq, τ, hτ, rfl, hval_τ.symm ▸ hTK,
          hval_τ.symm ▸ hs_stem.1, hval_τ.symm ▸ hs_stem.2.1, hval_τ.symm ▸ hs_stem.2.2⟩,
        hval_τ.subset⟩
  exact Set.ext (hsnd_eq (fanFst P H) hfst (fanProd_fst_generic hH))

/-! ### 4. `exists_positive_stem_below` -/

/-- If `S₀ ∈ K₀` has stem `s₀` and `eval (tuples M₀ X k) E K₀` is positive in
`M₀[K₀]`, then there is a node `s₁ ∈ S₀` extending `s₀` such that
`Value F (At E) s₁` is positive in `M₀`. -/
theorem exists_positive_stem_below {M₀ : CTM.{u}}
    {F : CaptureFan.System M₀.carrier} {K₀ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F.poset K₀) {X E S₀ s₀ : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ M₀.carrier) (hE : CaptureEvents.Borel F.poset X (zfNat k) E)
    (hlim : CaptureRank.Limits F X (zfNat k)) (hccc : TraceCCC M₀.carrier X)
    (hS₀K : S₀ ∈ K₀) (hstem₀ : F.Stem S₀ s₀)
    (hpos : Positive (M₀.extend F.poset hK₀).carrier X (zfNat k)
      (eval (tuples M₀.carrier X (zfNat k)) E K₀)) :
    ∃ s₁ ∈ S₀, s₀ ⊆ s₁ ∧
      Positive M₀.carrier X (zfNat k)
        (ZFSet.sep (CaptureRank.Value F (At E) s₁) (tuples M₀.carrier X (zfNat k))) := by
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hS₀P := hK₀.subset hS₀K
  have hS₀m : S₀ ∈ M₀.carrier := TransitiveModel.trans F.poset.P_mem hS₀P
  have hs₀_seq : s₀ ∈ finSeqs ZFSet.omega.{u} := (F.mem_poset.mp hS₀P).1.2.1 hstem₀.1
  have hs₀m : s₀ ∈ M₀.carrier :=
    TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs₀_seq
  let B (s : ZFSet.{u}) : ZFSet.{u} :=
    open Classical in
    if s ∈ S₀ ∧ s₀ ⊆ s then
      ZFSet.sep (CaptureRank.Value F (At E) s) (tuples M₀.carrier X (zfNat k))
    else ∅
  have hB_borel : ∀ s ∈ finSeqs ZFSet.omega.{u}, B s ∈ borel M₀.carrier X (zfNat k) := by
    intro s hs; dsimp only [B]; split
    · exact CaptureRank.successor hX hkw hccc hlim hE hs
    · exact (borel_closed hX (TransitiveModel.trans omega_mem hkw)).empty
  have hB_def : Definable2 M₀.carrier fun s C ↦ s ∈ finSeqs ZFSet.omega.{u} ∧ C = B s := by
    have hfm : finSeqs ZFSet.omega.{u} ∈ M₀.carrier := finSeqs_mem_of_mem omega_mem
    have htm := tuples_mem _ hX _ (TransitiveModel.trans omega_mem hkw)
    have hEm := hE.mem
    have hPm := F.poset.P_mem
    have hdef_val : Definable2 M₀.carrier fun s t ↦ CaptureRank.Value F (At E) s t := by
      have h : Definable2 M₀.carrier fun s t ↦
          ∃ p ∈ F.poset.P, F.Stem p s ∧ CaptureEvents.Forces F.poset E p t := by
        zfdef [F.definable_stem, def_forces F.poset]
      exact h.of_iff fun _ _ ↦ CaptureRank.value_iff.symm
    have h : Definable2 M₀.carrier fun s C ↦
        s ∈ finSeqs ZFSet.omega.{u} ∧
          ((s ∈ S₀ ∧ s₀ ⊆ s ∧ ∀ t ∈ M₀.carrier,
              t ∈ C ↔ t ∈ tuples M₀.carrier X (zfNat k) ∧
                CaptureRank.Value F (At E) s t) ∨
           (¬ (s ∈ S₀ ∧ s₀ ⊆ s) ∧ C = ∅)) := by
      have _ := empty_mem M₀.carrier
      zfdef [hdef_val]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ by
      by_cases hcond : ρ 0 ∈ S₀ ∧ s₀ ⊆ ρ 0
      · have hBeq : B (ρ 0) =
            ZFSet.sep (CaptureRank.Value F (At E) (ρ 0)) (tuples M₀.carrier X (zfNat k)) :=
          by dsimp only [B]; simp [hcond]
        constructor
        · rintro (⟨-, -, hall⟩ | ⟨hnc, _⟩)
          · rw [hBeq]; exact ZFSet.ext fun t ↦ by
              by_cases ht : t ∈ M₀.carrier
              · exact (hall t ht).trans ZFSet.mem_sep.symm
              · exact ⟨fun h' ↦ (ht (TransitiveModel.trans (hρ 1) h')).elim,
                  fun h' ↦ (ht (TransitiveModel.trans htm (ZFSet.mem_sep.mp h').1)).elim⟩
          · exact (hnc hcond).elim
        · intro he; exact .inl ⟨hcond.1, hcond.2, fun t _ ↦ by
            rw [he, hBeq, ZFSet.mem_sep]⟩
      · have hBeq : B (ρ 0) = ∅ := by dsimp only [B]; simp [hcond]
        rw [hBeq]
        exact ⟨fun hh ↦ hh.elim (fun ⟨h1, h2, _⟩ ↦ (hcond ⟨h1, h2⟩).elim) And.right,
          fun he ↦ .inr ⟨hcond, he⟩⟩
  have hcov : ∀ t ∈ tuples (M₀.extend F.poset hK₀).carrier X (zfNat k),
      t ∈ eval (tuples M₀.carrier X (zfNat k)) E K₀ →
      ∃ s ∈ finSeqs ZFSet.omega.{u}, t ∈ B s := by
    intro t _ hm
    obtain ⟨htM, p, hpK, hat⟩ := ZFSet.mem_sep.mp hm
    obtain ⟨q, hqK, hqp, hqS₀⟩ := hK₀.directed hpK hS₀K
    obtain ⟨hq_mem, s₁, hs₁⟩ := F.mem_poset.mp (hK₀.subset hqK)
    have hs₁_seq : s₁ ∈ finSeqs ZFSet.omega.{u} := hq_mem.2.1 hs₁.1
    have hsub_q : q ⊆ S₀ := (F.le_iff.mp hqS₀).2.2
    have hs₁_in_S₀ : s₁ ∈ S₀ := hsub_q hs₁.1
    have hs₀_sub : s₀ ⊆ s₁ := stem_mono_of_sub_pub hs₁_seq hs₀_seq hs₁ hstem₀ hsub_q
    refine ⟨s₁, hs₁_seq, ?_⟩
    dsimp only [B]; simp only [hs₁_in_S₀, hs₀_sub, and_self, ite_true]
    exact ZFSet.mem_sep.mpr ⟨htM, CaptureRank.value_iff.mpr ⟨q, hK₀.subset hqK, hs₁,
      hE.toCode.forces (hE.toCode.down hqp hat)⟩⟩
  obtain ⟨s₁, _, hpos₁⟩ := fan_pos_of_stem_cover F hK₀ hX hkw hpos hB_def hB_borel hcov
  have hcond : s₁ ∈ S₀ ∧ s₀ ⊆ s₁ := by
    by_contra hnc
    have hBeq : B s₁ = ∅ := by dsimp only [B]; simp [hnc]
    rw [hBeq] at hpos₁
    obtain ⟨_, _, _, _, hm⟩ := hpos₁ ∅ (empty_mem M₀.carrier) (ZFSet.empty_subset _)
      isCountableIn_empty
    exact ZFSet.notMem_empty _ hm
  have hBeq : B s₁ =
      ZFSet.sep (CaptureRank.Value F (At E) s₁) (tuples M₀.carrier X (zfNat k)) :=
    by dsimp only [B]; simp [hcond]
  rw [hBeq] at hpos₁
  exact ⟨s₁, hcond.1, hcond.2, hpos₁⟩

end TopologyByExample.Forcing.CaptureTheta
