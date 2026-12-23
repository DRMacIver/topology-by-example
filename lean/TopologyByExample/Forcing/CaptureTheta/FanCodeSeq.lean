/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadCode

/-!
# Lifting extension Borel sequences to ground Cantor codes

We prove `exists_cantor_code_seq_of_read_table`: given a ccc forcing poset
`P : ForcingPoset M.carrier`, a reading table `f_read ∈ W₀`
(`M.carrier ⊆ W₀ ⊆ M[G]`) reading `P.P` at `z_n ∈ (2^ω)^n` (`0 < n`), and
any internal sequence `R ∈ funsIn M[G] ω (borel M[G] X (zfNat k))`, there is
an internal sequence
`C_seq ∈ funsIn W₀ ω (powersetIn W₀ (codeBase (zfNat (n + k))))` of
deterministic Cantor codes evaluating in `W₀` such that for all `m ∈ ω` and
`y ∈ tuples M[G] X (zfNat k)`:
`y ∈ apply R m ↔ evalCodeOn M[G] (n + k) (apply C_seq m) (concatTuple n k z_n y)`.

For `k = 0`, this reduces immediately to `exists_borel_cov_of_read_table` on
`{ m ∈ ω | ∅ ∈ apply R m }`. For `k > 0`, we pick deterministic Borel codes
and well-founded rank functions in `M[G]`, build ground maximal-antichain
tables for their flattened `P`-names in `M.carrier`, and assemble `C_seq` by
transfinite recursion along `aleph1In M.carrier` in `W₀` using `bigUnionCode`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X C f_read z_n R : ZFSet.{u}} {n k : ℕ}

/-! ### 1. Helpers -/

private theorem cbMem_cs (V : Set ZFSet.{u}) [TransitiveModel V] (l : ℕ) :
    codeBase.{u} (zfNat l) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l))

private theorem pair_lr_cs {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem def_isFunc_dom {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V) :
    Definable1 V fun f ↦ ZFSet.IsFunc A B f := by
  have h : Definable1 V fun f ↦
      (∀ z ∈ f, ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b) ∧
      (∀ a ∈ A, ∃ b ∈ B, ZFSet.pair a b ∈ f ∧ ∀ b' ∈ B, ZFSet.pair a b' ∈ f → b' = b) := by
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
    fun a ha ↦ by
      obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
        exact hu b' hb'' hb'⟩⟩,
    fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
    fun a ha ↦ by
      obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩

theorem pairInterCode_mem_cs {C₁ C₂ : ZFSet.{u}} (l : ℕ) (h1 : C₁ ∈ V) (h2 : C₂ ∈ V) :
    pairInterCode V l C₁ C₂ ∈ V := by
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have _ := negCode_mem h1
  have _ := negCode_mem h2
  exact negCode_mem (unionCode_mem l
    (pairSep_mem (by zfdef) omega_mem (powersetIn_mem (cbMem_cs V l))))

theorem pairInterCode_eq_of_sub_cs (hVW : V ⊆ W) {C₁ C₂ : ZFSet.{u}}
    (l : ℕ) (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (hs1 : negCode C₁ ⊆ codeBase (zfNat l))
    (hs2 : negCode C₂ ⊆ codeBase (zfNat l)) :
    pairInterCode V l C₁ C₂ = pairInterCode W l C₁ C₂ := by
  have hcbV : codeBase.{u} (zfNat l) ∈ V := cbMem_cs V l
  have hcbW : codeBase.{u} (zfNat l) ∈ W := cbMem_cs W l
  unfold pairInterCode pairUnionCode; congr 1; congr 1
  ext w; simp only [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, rfl, hr⟩
    exact ⟨a, ha, b, (mem_powersetIn hcbW).mpr
      ⟨hVW ((mem_powersetIn hcbV).mp hb).1, ((mem_powersetIn hcbV).mp hb).2⟩, rfl, hr⟩
  · rintro ⟨a, ha, b, _, rfl, hr⟩
    rcases hr with ⟨h0, rfl⟩ | ⟨hne, rfl⟩
    · exact ⟨a, ha, _, (mem_powersetIn hcbV).mpr ⟨negCode_mem h1, hs1⟩, rfl, .inl ⟨h0, rfl⟩⟩
    · exact ⟨a, ha, _, (mem_powersetIn hcbV).mpr ⟨negCode_mem h2, hs2⟩, rfl, .inr ⟨hne, rfl⟩⟩

theorem evalCodeOn_pairInterCode_sub (hVW : V ⊆ W) {C₁ C₂ A₁ A₂ z : ZFSet.{u}}
    (l : ℕ) (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (he₁ : HasEval V (cantorRealsIn V) (zfNat l) C₁ A₁)
    (he₂ : HasEval V (cantorRealsIn V) (zfNat l) C₂ A₂) :
    evalCodeOn W l (pairInterCode V l C₁ C₂) z ↔
      evalCodeOn W l C₁ z ∧ evalCodeOn W l C₂ z := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  rw [pairInterCode_eq_of_sub_cs hVW l h1 h2
    (hasEval_negCode hcr he₁).1 (hasEval_negCode hcr he₂).1]
  obtain ⟨B₁, -, hB₁⟩ := hasEval_cantor_lift hVW h1 he₁
  obtain ⟨B₂, -, hB₂⟩ := hasEval_cantor_lift hVW h2 he₂
  exact evalCodeOn_pairInterCode (hVW h1) (hVW h2) hB₁ hB₂

theorem hasEval_pairInterCode_cs {C₁ C₂ A₁ A₂ : ZFSet.{u}} (l : ℕ)
    (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (he₁ : HasEval V (cantorRealsIn V) (zfNat l) C₁ A₁)
    (he₂ : HasEval V (cantorRealsIn V) (zfNat l) C₂ A₂) :
    ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat l) (pairInterCode V l C₁ C₂) B := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hA₁m : A₁ ∈ V := by
    obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he₁
    rw [← hA]; exact apply_mem hEm (empty_mem V)
  have hA₂m : A₂ ∈ V := by
    obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he₂
    rw [← hA]; exact apply_mem hEm (empty_mem V)
  exact ⟨A₁ ∩ A₂, inter_mem hA₁m hA₂m, hasEval_pairInterCode hcr h1 h2 he₁ he₂⟩

/-! ### 2. Definability of `negCode` and `pairInterCode` -/

set_option linter.longDeclaration false in
/-- Helper: definability of `D = negCode C` for `C ⊆ codeBase (zfNat l)`. -/
theorem def_negCode_sub (l : ℕ) :
    Definable2 V fun C D ↦ C ⊆ codeBase (zfNat l) ∧ D = negCode C := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
  have hfm_s : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hclm : codeLabel (zfNat.{u} l) ∈ V := by
    have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
    have hd : Definable1 V fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
    exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  have hcs_m : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := V) ha hb
  have _ := cbMem_cs V l
  have _ := empty_mem V
  have h : Definable2 V fun C D ↦ C ⊆ codeBase (zfNat l) ∧
      ∀ w ∈ V, w ∈ D ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat l),
          ZFSet.pair s y ∈ C ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := by
    zfdef [CaptureBorelStep.def_consSeq, hcs_m]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  have hdom : ∀ s y, ZFSet.pair s y ∈ ρ 0 → s ∈ finSeqs ZFSet.omega.{u} := fun _ _ h' ↦
    (ZFSet.pair_mem_prod.mp (hsub h')).1
  have hmem_neg : ∀ w, w ∈ negCode (ρ 0) ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat l),
        ZFSet.pair s y ∈ ρ 0 ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := fun w ↦ by
    unfold negCode
    rw [ZFSet.mem_insert_iff]
    refine or_congr_right ?_
    constructor
    · intro hw
      obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
      have hy := (ZFSet.pair_mem_prod.mp (hsub hsy)).2
      exact ⟨s, hs, _, hy, hsy, rfl⟩
    · rintro ⟨s, hs, y, _, hsy, rfl⟩
      exact (mem_shiftTable (zfNat_mem_omega 0)).mpr
        ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), mem_ran.mpr ⟨s, hsy⟩, s, hs, rfl, hsy⟩
  constructor
  · intro hall; exact ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (hmem_neg w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans (negCode_mem (hρ 0)) h1)).elim⟩
  · intro he w _; rw [he]; exact hmem_neg w

/-- Definability of `C₁ ⊆ codeBase l ∧ C₂ ⊆ codeBase l ∧ D = pairInterCode V l C₁ C₂`. -/
theorem def_pairInterCode_sub (l : ℕ) :
    Definable3 V fun C₁ C₂ D ↦
      C₁ ⊆ codeBase (zfNat l) ∧ C₂ ⊆ codeBase (zfNat l) ∧ D = pairInterCode V l C₁ C₂ := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
  have hfm_s : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hcbm : codeBase.{u} (zfNat l) ∈ V := cbMem_cs V l
  have hclm : codeLabel (zfNat.{u} l) ∈ V := by
    have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
    have hd : Definable1 V fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
    exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  have hcs_m : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := V) ha hb
  have _ := empty_mem V
  have _ := omega_mem (M := V)
  have hneg_sub : ∀ {C : ZFSet.{u}}, C ⊆ codeBase (zfNat l) → negCode C ⊆ codeBase (zfNat l) := by
    intro C hsub w hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
         ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
      exact ZFSet.pair_mem_prod.mpr
        ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), (ZFSet.pair_mem_prod.mp (hsub hsy)).2⟩
  have hdef_pu : Definable3 V fun N₁ N₂ U ↦
      ∀ w ∈ V, w ∈ U ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((k = zfNat 0 ∧ ZFSet.pair t y ∈ N₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair t y ∈ N₂)) ∧
            w = ZFSet.pair (consSeq k t) y) := by
    zfdef [CaptureBorelStep.def_consSeq, hcs_m]
  have hdef_neg := def_negCode_sub (V := V) l
  have h : Definable3 V fun C₁ C₂ D ↦
      ∃ N₁ ∈ V, (C₁ ⊆ codeBase (zfNat l) ∧ N₁ = negCode C₁) ∧
      ∃ N₂ ∈ V, (C₂ ⊆ codeBase (zfNat l) ∧ N₂ = negCode C₂) ∧
      ∃ U ∈ V, (∀ w ∈ V, w ∈ U ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((k = zfNat 0 ∧ ZFSet.pair t y ∈ N₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair t y ∈ N₂)) ∧
            w = ZFSet.pair (consSeq k t) y)) ∧
      (U ⊆ codeBase (zfNat l) ∧ D = negCode U) := by
    zfdef [hdef_neg, hdef_pu]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hpair_eq : ∀ {N₁ N₂ : ZFSet.{u}}, N₁ ∈ V → N₂ ∈ V →
      N₁ ⊆ codeBase (zfNat l) → N₂ ⊆ codeBase (zfNat l) →
      ∀ w, w ∈ pairUnionCode V l N₁ N₂ ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((k = zfNat 0 ∧ ZFSet.pair t y ∈ N₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair t y ∈ N₂)) ∧
            w = ZFSet.pair (consSeq k t) y) := by
    intro N₁ N₂ hN₁m hN₂m hN₁s hN₂s w
    let F := ZFSet.pairSep (fun k D ↦ (k = zfNat 0 ∧ D = N₁) ∨ (k ≠ zfNat 0 ∧ D = N₂))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat l)))
    have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat l))) F :=
      ⟨Filling.pairSep_subset, fun k hk ↦ by
        by_cases hk0 : k = zfNat 0
        · exact ⟨N₁, Filling.pair_mem_pairSep.mpr
            ⟨hk, (mem_powersetIn hcbm).mpr ⟨hN₁m, hN₁s⟩, .inl ⟨hk0, rfl⟩⟩,
            fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2.elim And.right
              fun ⟨hn, _⟩ ↦ (hn hk0).elim⟩
        · exact ⟨N₂, Filling.pair_mem_pairSep.mpr
            ⟨hk, (mem_powersetIn hcbm).mpr ⟨hN₂m, hN₂s⟩, .inr ⟨hk0, rfl⟩⟩,
            fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2.elim
              (fun ⟨h0, _⟩ ↦ (hk0 h0).elim) And.right⟩⟩
    have happ : ∀ k ∈ ZFSet.omega.{u},
        (k = zfNat 0 → apply F k = N₁) ∧ (k ≠ zfNat 0 → apply F k = N₂) := fun k hk ↦
      ⟨fun hk0 ↦ apply_eq_of_mem (isFunction_of_isFunc hFf)
          (Filling.pair_mem_pairSep.mpr
            ⟨hk, (mem_powersetIn hcbm).mpr ⟨hN₁m, hN₁s⟩, .inl ⟨hk0, rfl⟩⟩),
       fun hk0 ↦ apply_eq_of_mem (isFunction_of_isFunc hFf)
          (Filling.pair_mem_pairSep.mpr
            ⟨hk, (mem_powersetIn hcbm).mpr ⟨hN₂m, hN₂s⟩, .inr ⟨hk0, rfl⟩⟩)⟩
    unfold pairUnionCode unionCode
    rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
    exact or_congr_right (and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun t ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ and_congr_right fun _ ↦
            and_congr_left fun _ ↦ by
              by_cases hk0 : k = zfNat 0
              · rw [(happ k hk).1 hk0]; simp [hk0]
              · rw [(happ k hk).2 hk0]; simp [hk0])
  constructor
  · rintro ⟨N₁, hN₁m, ⟨hs₁, hN₁e⟩, N₂, hN₂m, ⟨hs₂, hN₂e⟩, U, hUm, hall, _, hDe⟩
    rw [hN₁e] at hN₁m hall
    rw [hN₂e] at hN₂m hall
    have hUeq : U = pairUnionCode V l (negCode (ρ 0)) (negCode (ρ 1)) := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (hpair_eq hN₁m hN₂m (hneg_sub hs₁) (hneg_sub hs₂) w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans hUm h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans
            (unionCode_mem l (pairSep_mem (by zfdef) omega_mem (powersetIn_mem hcbm))) h1)).elim⟩
    exact ⟨hs₁, hs₂, by unfold pairInterCode; rw [hDe, hUeq]⟩
  · rintro ⟨hs₁, hs₂, hDe⟩
    have hN₁m := negCode_mem (hρ 0)
    have hN₂m := negCode_mem (hρ 1)
    have hUm : pairUnionCode V l (negCode (ρ 0)) (negCode (ρ 1)) ∈ V :=
      unionCode_mem l (pairSep_mem (by zfdef) omega_mem (powersetIn_mem hcbm))
    exact ⟨negCode (ρ 0), hN₁m, ⟨hs₁, rfl⟩, negCode (ρ 1), hN₂m, ⟨hs₂, rfl⟩,
      pairUnionCode V l (negCode (ρ 0)) (negCode (ρ 1)), hUm,
      fun w _ ↦ hpair_eq hN₁m hN₂m (hneg_sub hs₁) (hneg_sub hs₂) w,
      unionCode_sub_base l _, hDe⟩

end TopologyByExample.Forcing.CaptureTheta
