/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanLimits

/-!
# Lifting `CaptureIteration.IsFamily` across extra-vertex towers

We lift any `CaptureIteration.IsFamily V U₀` whose node ultrafilters
`fanAt U₀ t` are `Capture.Trace.Measurable S (tests V X S)` to an internal
graph of lifted ultrafilters `familyLift W x (pairOfUltraFam V X U₀ n) n`
in any extension `W ⊇ V`:

1. `pairOfUltraFam V X U₀ n`: internal function on `finSeqs ω` assigning
   `pairOfUltraC V X (fanAt U₀ t) n` to each `t ∈ finSeqs ω`.
2. `familyLift W x pairsFam n`: internal function on `finSeqs ω` assigning
   `liftUltraOfPairs W x (apply pairsFam t) n` to each `t ∈ finSeqs ω`.
3. `familyLift_isFamily`: `IsFamily W (familyLift W x (pairOfUltraFam V X U₀ n) n)`.
4. `familyLift_extends`: coherence with `U₀` at `n = 0`.
5. `familyLift_ext_iff`: coherence between arities `n` and `n + k`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration Capture.Trace

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S U₀ x : ZFSet.{u}} {n k : ℕ}

/-! ### 1. Node-indexed `pairOfUltraC` table -/

/-- Local helper: `codeBase (zfNat n) ∈ V`. -/
private theorem cbMem_fl (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

/-- Internal `V`-function on `finSeqs ω` sending each `t` to
`pairOfUltraC V X (fanAt U₀ t) n`. -/
def pairOfUltraFam (V : Set ZFSet.{u}) [TransitiveModel V] (X U₀ : ZFSet.{u}) (n : ℕ) :
    ZFSet.{u} :=
  let cb := powersetIn V (codeBase (zfNat n))
  let domP := ZFSet.prod (funsIn V ZFSet.omega.{u} cb) cb
  ZFSet.pairSep (fun t P ↦ P = pairOfUltraC V X (fanAt U₀ t) n)
    (finSeqs ZFSet.omega.{u}) (powersetIn V domP)

/-- `pairOfUltraFam V X U₀ n` evaluates to `pairOfUltraC V X (fanAt U₀ t) n`
at every `t ∈ finSeqs ω`. -/
theorem pairOfUltraFam_func (hX : X ∈ V) (hU₀ : U₀ ∈ V) (n : ℕ) :
    ZFSet.IsFunc (finSeqs ZFSet.omega.{u})
      (powersetIn V (ZFSet.prod (funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))
        (powersetIn V (codeBase (zfNat n)))))
      (pairOfUltraFam V X U₀ n) := by
  let cb := powersetIn V (codeBase (zfNat n))
  let domP := ZFSet.prod (funsIn V ZFSet.omega.{u} cb) cb
  have hcbm : cb ∈ V := powersetIn_mem (cbMem_fl V n)
  have hdomPm : domP ∈ V := prod_mem (funsIn_mem omega_mem hcbm) hcbm
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  refine ⟨Filling.pairSep_subset, fun t ht ↦ ?_⟩
  have htm : t ∈ V := TransitiveModel.trans hfm ht
  exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨ht,
    (mem_powersetIn hdomPm).mpr
      ⟨pairOfUltraC_mem hX (fanAt_mem hU₀ htm) n, by unfold pairOfUltraC; exact ZFSet.sep_subset⟩,
    rfl⟩,
    fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩

/-- Evaluation of `pairOfUltraFam` at any `t ∈ finSeqs ω`. -/
theorem apply_pairOfUltraFam (hX : X ∈ V) (hU₀ : U₀ ∈ V) (n : ℕ)
    {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    apply (pairOfUltraFam V X U₀ n) t = pairOfUltraC V X (fanAt U₀ t) n :=
  apply_eq_of_mem (isFunction_of_isFunc (pairOfUltraFam_func hX hU₀ n))
    (Filling.pair_mem_pairSep.mpr ⟨ht,
      (mem_powersetIn (prod_mem (funsIn_mem omega_mem (powersetIn_mem (cbMem_fl V n)))
        (powersetIn_mem (cbMem_fl V n)))).mpr
        ⟨pairOfUltraC_mem hX
            (fanAt_mem hU₀ (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht)) n,
         by unfold pairOfUltraC; exact ZFSet.sep_subset⟩, rfl⟩)

private theorem def_fst_snd_fl (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V (fun pr a ↦ a = (unpack pr).1) ∧
    Definable2 V (fun pr b ↦ b = (unpack pr).2) := by
  have hpair_lr : ∀ {a b : ZFSet.{u}}, ZFSet.pair a b ∈ V → a ∈ V ∧ b ∈ V := fun hp ↦
    ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
        unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
     TransitiveModel.trans (TransitiveModel.trans hp (by
        unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
  have h1 : Definable2 V fun pr a ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ a = x) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ a = ∅) := by zfdef
  have h2 : Definable2 V fun pr b ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ b = y) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ b = ∅) := by zfdef
  refine ⟨h1.of_iff fun ρ hρ ↦ ?_, h2.of_iff fun ρ hρ ↦ ?_⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := hpair_lr (he ▸ hρ 0)
      exact ⟨fun h ↦ h.elim
          (fun ⟨_, _, _, _, he', ha⟩ ↦ ha.trans (ZFSet.pair_inj.mp (he'.symm.trans he)).1)
          (fun ⟨hn, _⟩ ↦ (hn ⟨_, hx, _, hy, he⟩).elim),
        fun h ↦ .inl ⟨_, hx, _, hy, he, h⟩⟩
    · have hf : (unpack (ρ 0)).1 = ∅ := congrArg Prod.fst hnp
      dsimp only; rw [hf]
      exact ⟨fun h ↦ h.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
            have hp := congrArg Prod.fst (unpack_pair x y)
            rw [← he, hf] at hp; exact ha.trans hp.symm) And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.fst (unpack_pair x y)
            rw [← he, hf] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := hpair_lr (he ▸ hρ 0)
      exact ⟨fun h ↦ h.elim
          (fun ⟨_, _, _, _, he', ha⟩ ↦ ha.trans (ZFSet.pair_inj.mp (he'.symm.trans he)).2)
          (fun ⟨hn, _⟩ ↦ (hn ⟨_, hx, _, hy, he⟩).elim),
        fun h ↦ .inl ⟨_, hx, _, hy, he, h⟩⟩
    · have hs : (unpack (ρ 0)).2 = ∅ := congrArg Prod.snd hnp
      dsimp only; rw [hs]
      exact ⟨fun h ↦ h.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
            have hp := congrArg Prod.snd (unpack_pair x y)
            rw [← he, hs] at hp; exact ha.trans hp.symm) And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.snd (unpack_pair x y)
            rw [← he, hs] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩

private theorem unpack_lr_fl {p : ZFSet.{u}} (hp : p ∈ V) :
    (unpack p).1 ∈ V ∧ (unpack p).2 ∈ V := by
  have hpair_lr : ∀ {a b : ZFSet.{u}}, ZFSet.pair a b ∈ V → a ∈ V ∧ b ∈ V := fun h ↦
    ⟨TransitiveModel.trans (TransitiveModel.trans h (by
        unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
     TransitiveModel.trans (TransitiveModel.trans h (by
        unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
  rcases unpack_cases p with he | h
  · exact hpair_lr (he ▸ hp)
  · rw [congrArg Prod.fst h, congrArg Prod.snd h]; exact ⟨empty_mem V, empty_mem V⟩

/-- `pairOfUltraFam V X U₀ n ∈ V`. -/
theorem pairOfUltraFam_mem (hX : X ∈ V) (hU₀ : U₀ ∈ V) (n : ℕ) :
    pairOfUltraFam V X U₀ n ∈ V := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem hnw
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem (cbMem_fl V n)
  have hfm : funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) ∈ V :=
    funsIn_mem omega_mem hcbm
  have hdomP : ZFSet.prod (funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))
      (powersetIn V (codeBase (zfNat n))) ∈ V := prod_mem hfm hcbm
  have hfst := (def_fst_snd_fl V).1
  have hsnd := (def_fst_snd_fl V).2
  have hdef_ev : Definable2 V fun C y ↦ evalCodeOn V n C y := by
    unfold evalCodeOn; zfdef [def_hasEval hcr hnv]
  have hdef_fa : Definable2 V fun t U ↦ U = fanAt U₀ t := by
    have h : Definable2 V fun t U ↦
        (ZFSet.omega.{u} ∈ U₀ ∧ U = U₀) ∨ (ZFSet.omega.{u} ∉ U₀ ∧ U = apply U₀ t) := by
      zfdef [def_app, app_mem]
    exact h.of_iff fun _ _ ↦ by by_cases hw : ZFSet.omega.{u} ∈ U₀ <;> simp [fanAt, hw]
  have hdef_mem : Definable2 V fun t pr ↦
      (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
        HasEval V (cantorRealsIn V) (zfNat n) (apply (unpack pr).1 m) B) ∧
      ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (unpack pr).2 Bp ∧
        ∀ y ∈ tuples V X (zfNat n), y ∈ Bp ↔
          ZFSet.sep (fun m ↦ evalCodeOn V n (apply (unpack pr).1 m) y) ZFSet.omega.{u} ∈
            fanAt U₀ t := by
    have hsep : Definable3 V fun t pr y ↦
        ∃ U ∈ V, U = fanAt U₀ t ∧ ∃ s ∈ U, ∀ m ∈ V,
          m ∈ s ↔ m ∈ ZFSet.omega.{u} ∧ ∃ C ∈ V, C = (unpack pr).1 ∧
            evalCodeOn V n (apply C m) y := by
      have _ := omega_mem (M := V)
      zfdef [hdef_fa, hfst, hdef_ev, def_app, app_mem]
    have h1 : Definable2 V fun _ pr ↦ ∀ m ∈ ZFSet.omega.{u},
        ∃ C ∈ V, C = (unpack pr).1 ∧ ∃ B ∈ V,
          HasEval V (cantorRealsIn V) (zfNat n) (apply C m) B := by
      zfdef [def_hasEval hcr hnv, def_app, app_mem, hfst]
    have _ := tuples_mem _ hX _ hnv
    have h2 : Definable2 V fun t pr ↦ ∃ Cp ∈ V, Cp = (unpack pr).2 ∧
        ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cp Bp ∧
          ∀ y ∈ tuples V X (zfNat n), y ∈ Bp ↔
            ∃ U ∈ V, U = fanAt U₀ t ∧ ∃ s ∈ U, ∀ m ∈ V,
              m ∈ s ↔ m ∈ ZFSet.omega.{u} ∧ ∃ C ∈ V, C = (unpack pr).1 ∧
                evalCodeOn V n (apply C m) y := by
      zfdef [def_hasEval hcr hnv, hsnd, hsep]
    exact (h1.and h2).of_iff fun ρ hρ ↦ and_congr
      (forall₂_congr fun _ _ ↦
        ⟨fun ⟨_, _, hC, hB⟩ ↦ hC ▸ hB, fun hB ↦ ⟨_, (unpack_lr_fl (hρ 1)).1, rfl, hB⟩⟩)
      ⟨fun ⟨_, _, hCp, Bp, hBpm, hBp, hall⟩ ↦ ⟨Bp, hBpm, hCp ▸ hBp, fun y hy ↦
        (hall y hy).trans ⟨fun ⟨_, _, hU, s, hsU, hms⟩ ↦ by
          have hUm := fanAt_mem hU₀ (hρ 0)
          have heq : s = ZFSet.sep (fun m ↦ evalCodeOn V n (apply (unpack (ρ 1)).1 m) y)
              ZFSet.omega.{u} := ZFSet.ext fun m ↦ by
            by_cases hm : m ∈ V
            · exact (hms m hm).trans (by
                rw [ZFSet.mem_sep]
                exact and_congr_right fun _ ↦
                  ⟨fun ⟨_, _, hC, h⟩ ↦ hC ▸ h, fun h ↦ ⟨_, (unpack_lr_fl (hρ 1)).1, rfl, h⟩⟩)
            · exact ⟨fun h' ↦ (hm (TransitiveModel.trans
                  (TransitiveModel.trans (hU ▸ hUm) hsU) h')).elim,
                fun h' ↦ (hm (TransitiveModel.trans (M := V)
                  omega_mem (ZFSet.mem_sep.mp h').1)).elim⟩
          exact hU ▸ heq ▸ hsU,
        fun hmem ↦ ⟨fanAt U₀ (ρ 0), fanAt_mem hU₀ (hρ 0), rfl, _, hmem, fun m _ ↦ by
          rw [ZFSet.mem_sep]
          exact and_congr_right fun _ ↦
            ⟨fun h ↦ ⟨_, (unpack_lr_fl (hρ 1)).1, rfl, h⟩, fun ⟨_, _, hC, h⟩ ↦ hC ▸ h⟩⟩⟩⟩,
       fun ⟨Bp, hBpm, hBp, hall⟩ ↦ ⟨_, (unpack_lr_fl (hρ 1)).2, rfl, Bp, hBpm, hBp, fun y hy ↦
        (hall y hy).trans ⟨fun hmem ↦ ⟨fanAt U₀ (ρ 0), fanAt_mem hU₀ (hρ 0), rfl, _, hmem,
          fun m _ ↦ by
            rw [ZFSet.mem_sep]
            exact and_congr_right fun _ ↦
              ⟨fun h ↦ ⟨_, (unpack_lr_fl (hρ 1)).1, rfl, h⟩, fun ⟨_, _, hC, h⟩ ↦ hC ▸ h⟩⟩,
        fun ⟨_, _, hU, s, hsU, hms⟩ ↦ by
          have hUm := fanAt_mem hU₀ (hρ 0)
          have heq : s = ZFSet.sep (fun m ↦ evalCodeOn V n (apply (unpack (ρ 1)).1 m) y)
              ZFSet.omega.{u} := ZFSet.ext fun m ↦ by
            by_cases hm : m ∈ V
            · exact (hms m hm).trans (by
                rw [ZFSet.mem_sep]
                exact and_congr_right fun _ ↦
                  ⟨fun ⟨_, _, hC, h⟩ ↦ hC ▸ h, fun h ↦ ⟨_, (unpack_lr_fl (hρ 1)).1, rfl, h⟩⟩)
            · exact ⟨fun h' ↦ (hm (TransitiveModel.trans
                  (TransitiveModel.trans (hU ▸ hUm) hsU) h')).elim,
                fun h' ↦ (hm (TransitiveModel.trans (M := V)
                  omega_mem (ZFSet.mem_sep.mp h').1)).elim⟩
          exact hU ▸ heq ▸ hsU⟩⟩⟩
  have hdef : Definable2 V fun t P ↦ ∀ pr ∈ V, pr ∈ P ↔
      pr ∈ ZFSet.prod (funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))
        (powersetIn V (codeBase (zfNat n))) ∧
      ((∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
          HasEval V (cantorRealsIn V) (zfNat n) (apply (unpack pr).1 m) B) ∧
        ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (unpack pr).2 Bp ∧
          ∀ y ∈ tuples V X (zfNat n), y ∈ Bp ↔
            ZFSet.sep (fun m ↦ evalCodeOn V n (apply (unpack pr).1 m) y) ZFSet.omega.{u} ∈
              fanAt U₀ t) := by
    have _ := omega_mem (M := V)
    zfdef [hdef_mem]
  have hdef_eq : Definable2 V fun t P ↦ P = pairOfUltraC V X (fanAt U₀ t) n := by
    refine hdef.of_iff fun ρ hρ ↦ ?_
    change (∀ pr ∈ V, pr ∈ ρ 1 ↔ _) ↔ ρ 1 = pairOfUltraC V X (fanAt U₀ (ρ 0)) n
    exact ⟨fun hall ↦ ZFSet.ext fun pr ↦ by
        by_cases hpr : pr ∈ V
        · exact (hall pr hpr).trans (by unfold pairOfUltraC; rw [ZFSet.mem_sep])
        · exact ⟨fun h1 ↦ (hpr (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hpr (TransitiveModel.trans hdomP
              (by unfold pairOfUltraC at h1; exact ZFSet.sep_subset h1))).elim⟩,
      fun he pr _ ↦ by rw [he]; unfold pairOfUltraC; rw [ZFSet.mem_sep]⟩
  exact pairSep_mem hdef_eq (finSeqs_mem_of_mem omega_mem) (powersetIn_mem hdomP)

/-! ### 2. Lifted ultrafilter family `familyLift` -/

/-- Internal `W`-graph on `finSeqs ω` mapping each `t` to
`liftUltraOfPairs W x (apply pairsFam t) n`. -/
def familyLift (W : Set ZFSet.{u}) [TransitiveModel W] (x pairsFam : ZFSet.{u}) (n : ℕ) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun t U ↦ U = liftUltraOfPairs W x (apply pairsFam t) n)
    (finSeqs ZFSet.omega.{u}) (powersetIn W (powersetIn W ZFSet.omega.{u}))

/-- `familyLift W x pairsFam n` is a function on `finSeqs ω`. -/
theorem familyLift_func {pairsFam : ZFSet.{u}} (hxm : x ∈ W) (hpairs : pairsFam ∈ W) (n : ℕ) :
    ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (powersetIn W (powersetIn W ZFSet.omega.{u}))
      (familyLift W x pairsFam n) := by
  have hfm : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hpp : powersetIn W ZFSet.omega.{u} ∈ W := powersetIn_mem omega_mem
  refine ⟨Filling.pairSep_subset, fun t ht ↦ ?_⟩
  have hap : apply pairsFam t ∈ W := apply_mem hpairs (TransitiveModel.trans hfm ht)
  have hUm : liftUltraOfPairs W x (apply pairsFam t) n ∈
      powersetIn W (powersetIn W ZFSet.omega.{u}) :=
    (mem_powersetIn hpp).mpr ⟨liftUltraOfPairs_mem hxm hap n, ZFSet.sep_subset⟩
  exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨ht, hUm, rfl⟩,
    fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩

/-- `fanAt (familyLift W x pairsFam n) t = liftUltraOfPairs W x (apply pairsFam t) n`. -/
theorem fanAt_familyLift {pairsFam : ZFSet.{u}} (hxm : x ∈ W) (hpairs : pairsFam ∈ W) (n : ℕ)
    {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    fanAt (familyLift W x pairsFam n) t = liftUltraOfPairs W x (apply pairsFam t) n := by
  have hf := familyLift_func hxm hpairs n
  rw [fanAt_graph (isFunction_of_isFunc hf)]
  exact apply_eq_of_mem (isFunction_of_isFunc hf)
    (Filling.pair_mem_pairSep.mpr ⟨ht,
      (mem_powersetIn (powersetIn_mem omega_mem)).mpr
        ⟨liftUltraOfPairs_mem hxm
          (apply_mem hpairs (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht)) n,
         ZFSet.sep_subset⟩, rfl⟩)

/-- `familyLift W x pairsFam n ∈ W`. -/
theorem familyLift_mem {pairsFam : ZFSet.{u}} (hxm : x ∈ W) (hpairs : pairsFam ∈ W) (n : ℕ) :
    familyLift W x pairsFam n ∈ W := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hfst := (def_fst_snd_fl W).1
  have hsnd := (def_fst_snd_fl W).2
  have hdef_ev : Definable2 W fun C y ↦ evalCodeOn W n C y := by
    unfold evalCodeOn; zfdef [def_hasEval hcr hnv]
  have hdef_p : Definable2 W fun t A ↦ ∃ pr ∈ apply pairsFam t,
      ∃ C ∈ W, C = (unpack pr).1 ∧ ∃ Cp ∈ W, Cp = (unpack pr).2 ∧
        (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔ evalCodeOn W n (apply C m) x) ∧
        evalCodeOn W n Cp x := by
    zfdef [def_app, app_mem, hfst, hsnd, hdef_ev]
  have hdef : Definable2 W fun t U ↦ ∀ A ∈ W, A ∈ U ↔
      A ∈ powersetIn W ZFSet.omega.{u} ∧
      ∃ pr ∈ apply pairsFam t,
        ∃ C ∈ W, C = (unpack pr).1 ∧ ∃ Cp ∈ W, Cp = (unpack pr).2 ∧
          (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔ evalCodeOn W n (apply C m) x) ∧
          evalCodeOn W n Cp x := by
    have _ := powersetIn_mem (M := W) omega_mem
    zfdef [hdef_p]
  have hpp := powersetIn_mem (M := W) omega_mem
  have hdef_eq : Definable2 W fun t U ↦ U = liftUltraOfPairs W x (apply pairsFam t) n := by
    refine hdef.of_iff fun ρ hρ ↦ ?_
    have hap : apply pairsFam (ρ 0) ∈ W := apply_mem hpairs (hρ 0)
    change (∀ A ∈ W, A ∈ ρ 1 ↔ _) ↔ ρ 1 = liftUltraOfPairs W x (apply pairsFam (ρ 0)) n
    exact ⟨fun hall ↦ ZFSet.ext fun A ↦ by
        by_cases hA : A ∈ W
        · exact (hall A hA).trans (by
            unfold liftUltraOfPairs; rw [ZFSet.mem_sep]
            exact and_congr_right fun _ ↦ exists_congr fun pr ↦ and_congr_right fun hpr ↦
              ⟨fun ⟨_, _, hC, _, _, hCp, hr⟩ ↦ hC ▸ hCp ▸ hr,
               fun hr ↦ ⟨_, (unpack_lr_fl (TransitiveModel.trans hap hpr)).1, rfl,
                 _, (unpack_lr_fl (TransitiveModel.trans hap hpr)).2, rfl, hr⟩⟩)
        · exact ⟨fun h1 ↦ (hA (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hA (TransitiveModel.trans (liftUltraOfPairs_mem hxm hap n) h1)).elim⟩,
      fun he A _ ↦ by
        rw [he]; unfold liftUltraOfPairs; rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun pr ↦ and_congr_right fun hpr ↦
          ⟨fun hr ↦ ⟨_, (unpack_lr_fl (TransitiveModel.trans hap hpr)).1, rfl,
              _, (unpack_lr_fl (TransitiveModel.trans hap hpr)).2, rfl, hr⟩,
           fun ⟨_, _, hC, _, _, hCp, hr⟩ ↦ hC ▸ hCp ▸ hr⟩⟩
  exact pairSep_mem hdef_eq (finSeqs_mem_of_mem omega_mem) (powersetIn_mem hpp)

/-- `familyLift` produces a valid `CaptureIteration.IsFamily W`. -/
theorem familyLift_isFamily (hVW : V ⊆ W) (hBase : CaptureFrame.Base V X S)
    (hXsub : X ⊆ cantorRealsIn V) (hsec : Sections V X)
    (hU₀m : U₀ ∈ V) (hU₀ : IsFamily V U₀)
    (hMeas : ∀ t ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests V X S) (fanAt U₀ t))
    (hn : 0 < n) (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hnonpos : ∀ C D, C ∈ V → HasEval V X (zfNat n) C D →
      ¬ Positive V X (zfNat n) D → ¬ evalCodeOn W n C x)
    (hcov : ∀ A ∈ powersetIn W ZFSet.omega.{u},
      ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ V, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C B ∧
            B ∩ tuples V X (zfNat n) = apply R m ∧ evalCodeOn W n C x) :
    IsFamily W (familyLift W x (pairOfUltraFam V X U₀ n) n) := by
  have hxm : x ∈ W := TransitiveModel.trans
    (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))) hx
  have hpm : pairOfUltraFam V X U₀ n ∈ W := hVW (pairOfUltraFam_mem hBase.mem_X hU₀m n)
  intro t ht
  rw [fanAt_familyLift hxm hpm n ht,
    apply_pairOfUltraFam hBase.mem_X hU₀m n ht]
  exact liftUltraOfPairs_isUltra hVW hBase hXsub hsec
    (fanAt_mem hU₀m (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht))
    (hU₀ t ht) (hMeas t ht) hn hx hnonpos hcov

/-- `familyLift` extends `U₀` on `powersetIn V ω` at every node `t ∈ finSeqs ω`. -/
theorem familyLift_extends (hVW : V ⊆ W) (hBase : CaptureFrame.Base V X S)
    (hXsub : X ⊆ cantorRealsIn V) (hsec : Sections V X)
    (hU₀m : U₀ ∈ V) (hU₀ : IsFamily V U₀)
    (hMeas : ∀ t ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests V X S) (fanAt U₀ t))
    (hn : 0 < n) (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hnonpos : ∀ C D, C ∈ V → HasEval V X (zfNat n) C D →
      ¬ Positive V X (zfNat n) D → ¬ evalCodeOn W n C x)
    (hcov : ∀ A ∈ powersetIn W ZFSet.omega.{u},
      ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ V, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C B ∧
            B ∩ tuples V X (zfNat n) = apply R m ∧ evalCodeOn W n C x)
    {t A : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hA : A ∈ powersetIn V ZFSet.omega.{u}) :
    A ∈ fanAt (familyLift W x (pairOfUltraFam V X U₀ n) n) t ↔ A ∈ fanAt U₀ t := by
  have hxm : x ∈ W := TransitiveModel.trans
    (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))) hx
  have hpm : pairOfUltraFam V X U₀ n ∈ W := hVW (pairOfUltraFam_mem hBase.mem_X hU₀m n)
  rw [fanAt_familyLift hxm hpm n ht,
    apply_pairOfUltraFam hBase.mem_X hU₀m n ht]
  exact liftUltraOfPairs_extends hVW hBase hXsub hsec
    (fanAt_mem hU₀m (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht))
    (hU₀ t ht) (hMeas t ht) hn hx hnonpos hcov hA

/-- Exact coherence (`iff`) of `familyLift` across arities `n ≤ n + k` at every node. -/
theorem familyLift_ext_iff {W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W₂] {x₁ x₂ : ZFSet.{u}}
    (hVW₁ : V ⊆ W₁) (hW₁W₂ : W₁ ⊆ W₂) (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hU₀m : U₀ ∈ V) (hn : 0 < n)
    (hx₁ : x₁ ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n))
    (hx₂ : x₂ ∈ tuples W₂ (cantorRealsIn W₂) (zfNat (n + k)))
    (hdrop : dropLast n x₂ = x₁)
    (hF₁ : IsFamily W₁ (familyLift W₁ x₁ (pairOfUltraFam V X U₀ n) n))
    (hF₂ : IsFamily W₂ (familyLift W₂ x₂ (pairOfUltraFam V X U₀ (n + k)) (n + k)))
    {t A : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hA : A ∈ powersetIn W₁ ZFSet.omega.{u}) :
    A ∈ fanAt (familyLift W₁ x₁ (pairOfUltraFam V X U₀ n) n) t ↔
      A ∈ fanAt (familyLift W₂ x₂ (pairOfUltraFam V X U₀ (n + k)) (n + k)) t := by
  have hx₁m : x₁ ∈ W₁ := TransitiveModel.trans
    (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega n))) hx₁
  have hx₂m : x₂ ∈ W₂ := TransitiveModel.trans
    (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans (M := W₂) omega_mem (zfNat_mem_omega (n + k)))) hx₂
  have hp₁ : pairOfUltraFam V X U₀ n ∈ W₁ := hVW₁ (pairOfUltraFam_mem hX hU₀m n)
  have hp₂ : pairOfUltraFam V X U₀ (n + k) ∈ W₂ :=
    hW₁W₂ (hVW₁ (pairOfUltraFam_mem hX hU₀m (n + k)))
  have h1 := fanAt_familyLift hx₁m hp₁ n ht
  have h2 := fanAt_familyLift hx₂m hp₂ (n + k) ht
  have hU₁ : Narrow.IsUltra W₁ (liftUltraOfPairs W₁ x₁ (pairOfUltraC V X (fanAt U₀ t) n) n) := by
    have := hF₁ t ht; rwa [h1, apply_pairOfUltraFam hX hU₀m n ht] at this
  have hU₂ : Narrow.IsUltra W₂
      (liftUltraOfPairs W₂ x₂ (pairOfUltraC V X (fanAt U₀ t) (n + k)) (n + k)) := by
    have := hF₂ t ht; rwa [h2, apply_pairOfUltraFam hX hU₀m (n + k) ht] at this
  rw [h1, h2, apply_pairOfUltraFam hX hU₀m n ht, apply_pairOfUltraFam hX hU₀m (n + k) ht]
  exact liftUltraOfPairs_ext_iff hVW₁ hW₁W₂ hX hXsub hn hx₁ hx₂ hdrop hU₁ hU₂ hA

end TopologyByExample.Forcing.CaptureTheta
