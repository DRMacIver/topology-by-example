/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DetCodeRect

/-!
# Tree-rectangle codes and first-block substitution for deterministic Borel codes

We prove the two remaining deterministic Borel-code constructors needed by
`ReadTupleTower`:

1. `hasEval_cantor_lift`: lifts `HasEval V (cantorRealsIn V) (zfNat m) C A`
   to `∃ A' ∈ W, HasEval W (cantorRealsIn W) (zfNat m) C A'` in every
   transitive extension `W ⊇ V`.
2. `prefixCode`, `coordBodyCode`, `rectCode`, `evalCodeOn_rectCode`:
   given any injection `e : rndBinSeqs → ω` in `V` and any `0 < n`, builds
   an explicit deterministic code `rectCode V e n p ∈ V` evaluating on
   `(2^ω)^n` in ANY transitive extension `W ⊇ V` to
   `{ z | ∀ i < n, InTreeBody (apply z i) (apply p i) }`.
3. `exists_substFirstCode`: given a deterministic code `C ∈ V` of arity
   `l + n` (`0 < n`) and a fixed Cantor tuple `z_l ∈ (2^ω)^l` in `V`, builds
   a deterministic code `C' ∈ V` of arity `n` (via in-place leaf replacement
   on leaf-free nodes with rank shifted by `bump2`) whose `evalCodeOn` in ANY
   transitive extension `W ⊇ V` equals
   `evalCodeOn W (l + n) C (concatTuple l n z_l v)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {C z z_l : ZFSet.{u}} {n l m : ℕ}

/-! ### 0. Tiny helpers -/

private theorem dtag_ne01 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem dtag_ne02 {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem dtag_ne12 {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem pair_lr_mem' {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem pairSep_func_app {D R : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (huniq : ∀ a ∈ D, ∀ b₁ ∈ R, ∀ b₂ ∈ R, P a b₁ → P a b₂ → b₁ = b₂)
    (_htot : ∀ a ∈ D, ∃ b ∈ R, P a b) :
    IsFunction (ZFSet.pairSep P D R) ∧
      ∀ a ∈ D, ∀ b ∈ R, P a b → apply (ZFSet.pairSep P D R) a = b := by
  have hfn : IsFunction (ZFSet.pairSep P D R) :=
    ⟨fun w hw ↦ by obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hw; exact ⟨_, _, rfl⟩,
     fun a b₁ b₂ h1 h2 ↦
      let ⟨ha, hb1, hp1⟩ := Filling.pair_mem_pairSep.mp h1
      let ⟨_, hb2, hp2⟩ := Filling.pair_mem_pairSep.mp h2
      huniq a ha b₁ hb1 b₂ hb2 hp1 hp2⟩
  exact ⟨hfn, fun a ha b hb hp ↦
    apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨ha, hb, hp⟩)⟩

private theorem codeBase_mem' (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    codeBase.{u} (zfNat n) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n)
  have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
  have hd : Definable1 V fun y ↦
      ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
  have hlbl := union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  exact prod_mem (finSeqs_mem_of_mem omega_mem) hlbl

/-- Lifting `HasEval` on Cantor space across any inclusion of transitive models `V ⊆ W`. -/
theorem hasEval_cantor_lift {A : ZFSet.{u}} (hVW : V ⊆ W) (hC : C ∈ V)
    (hev : HasEval V (cantorRealsIn V) (zfNat m) C A) :
    ∃ A' ∈ W, HasEval W (cantorRealsIn W) (zfNat m) C A' := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, -⟩ := hev
  obtain ⟨E', hE'm, hce', hdom⟩ := isCodeEval_cantor_lift hVW hdet hC hEm hαm hrm hce
  exact ⟨apply E' ∅, apply_mem hE'm (empty_mem W),
    hCsub, hdet, E', hE'm, α, hVW hαm, r, hVW hrm, hce', hdom.symm ▸ hd0, rfl⟩

/-! ### 1. `prefixCode`, `coordBodyCode`, and `rectCode` -/

private theorem empty_mem_finSeqs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

private theorem mem_shiftRel' {k R w : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hdom : ∀ s y, ZFSet.pair s y ∈ R → s ∈ finSeqs ZFSet.omega.{u}) :
    w ∈ shiftRel k R ↔ ∃ s y, ZFSet.pair s y ∈ R ∧ w = ZFSet.pair (consSeq k s) y := by
  constructor
  · intro hw
    obtain ⟨_, _, _, _, rfl, s, _, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨s, _, hsy, rfl⟩
  · rintro ⟨s, y, hsy, rfl⟩
    exact (mem_shiftTable hk).mpr
      ⟨consSeq_mem_finSeqs (hdom s y hsy) hk, mem_ran.mpr ⟨s, hsy⟩,
        s, hdom s y hsy, rfl, hsy⟩

private theorem def_eq_negCode_of_sub :
    Definable2 V fun C E ↦ C ⊆ codeBase (zfNat n) ∧ E = negCode C := by
  have h0w := zfNat_mem_omega.{u} 0
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem h0w
  have hCBm := codeBase_mem' V n
  have h : Definable2 V fun C E ↦ C ⊆ codeBase (zfNat n) ∧
      ∀ w ∈ V, w ∈ E ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ t ∈ V, ∃ y ∈ V, ZFSet.pair t y ∈ C ∧ w = ZFSet.pair (consSeq (zfNat 0) t) y := by
    zfdef [CaptureBorelStep.def_consSeq,
      fun a ha b hb ↦ CaptureBorelStep.consSeq_mem (V := V) ha hb]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  have hdom : ∀ t y, ZFSet.pair t y ∈ ρ 0 → t ∈ finSeqs ZFSet.omega.{u} := fun _ _ ht ↦
    (ZFSet.pair_mem_prod.mp (hsub ht)).1
  refine ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_, fun he w _ ↦ ?_⟩
  · by_cases hw : w ∈ V
    · refine (hall w hw).trans ?_
      rw [negCode, ZFSet.mem_insert_iff, mem_shiftRel' h0w hdom]
      exact or_congr_right ⟨fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩,
        fun ⟨t, y, ht, hw⟩ ↦
          let ⟨hl, hr⟩ := pair_lr_mem' (TransitiveModel.trans (hρ 0) ht)
          ⟨t, hl, y, hr, ht, hw⟩⟩
    · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
        fun h1 ↦ (hw (TransitiveModel.trans (negCode_mem (hρ 0)) h1)).elim⟩
  · rw [show ρ 1 = negCode (ρ 0) from he, negCode, ZFSet.mem_insert_iff, mem_shiftRel' h0w hdom]
    exact or_congr_right ⟨fun ⟨t, y, ht, hw⟩ ↦
        let ⟨hl, hr⟩ := pair_lr_mem' (TransitiveModel.trans (hρ 0) ht)
        ⟨t, hl, y, hr, ht, hw⟩,
      fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩⟩

private theorem def_eq_unionCode (n : ℕ) :
    Definable2 V fun F E ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ E = unionCode n F := by
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hCBm := codeBase_mem' V n
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hlm : codeLabel (zfNat.{u} n) ∈ V := by
    have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n)
    have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
    have hd : Definable1 V fun y ↦
        ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
    exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  have h : Definable2 V fun F E ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      ∀ w ∈ V, w ∈ E ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        w ∈ codeBase (zfNat n) ∧ ∃ k ∈ ZFSet.omega.{u},
          ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
            ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq k t) y := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq,
      fun a ha b hb ↦ CaptureBorelStep.consSeq_mem (V := V) ha hb]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_,
    fun he w _ ↦ ?_⟩
  · by_cases hw : w ∈ V
    · exact (hall w hw).trans (by rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep])
    · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
        fun h1 ↦ (hw (TransitiveModel.trans (unionCode_mem n (hρ 0)) h1)).elim⟩
  · rw [show ρ 1 = unionCode n (ρ 0) from he, unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]

private theorem def_eq_interCode (n : ℕ) :
    Definable2 V fun F E ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ E = interCode V n F := by
  have hCBm := codeBase_mem' V n
  have hPBm := powersetIn_mem hCBm
  have hneg_d := def_eq_negCode_of_sub (V := V) (n := n)
  have hun_d := def_eq_unionCode (V := V) n
  have hd : Definable2 V fun F E ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      ∃ G ∈ V,
        (∀ w ∈ G, ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ powersetIn V (codeBase (zfNat n)),
          w = ZFSet.pair k C ∧ ∃ D ∈ V, D = apply F k ∧ D ⊆ codeBase (zfNat n) ∧ C = negCode D) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∃ C ∈ powersetIn V (codeBase (zfNat n)),
          ZFSet.pair k C ∈ G ∧ ∃ D ∈ V, D = apply F k ∧ D ⊆ codeBase (zfNat n) ∧ C = negCode D) ∧
        ∃ U ∈ V,
          ((∀ k ∈ ZFSet.omega.{u}, apply G k ⊆ codeBase (zfNat n)) ∧ U = unionCode n G) ∧
          (U ⊆ codeBase (zfNat n) ∧ E = negCode U) := by
    zfdef [def_app (V := V), app_mem (V := V), hneg_d, hun_d]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  have hdom : ∀ k ∈ ZFSet.omega.{u}, ∀ s y,
      ZFSet.pair s y ∈ apply (ρ 0) k → s ∈ finSeqs ZFSet.omega.{u} := fun k hk _ _ h ↦
    (ZFSet.pair_mem_prod.mp (hsub k hk h)).1
  have hneg_sub : ∀ k ∈ ZFSet.omega.{u}, negCode (apply (ρ 0) k) ⊆ codeBase (zfNat n) := by
    intro k hk w hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨t, y, ht, rfl⟩ := (mem_shiftRel' (zfNat_mem_omega 0) (hdom k hk)).mp hsh
      obtain ⟨t', htf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk ht)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf (zfNat_mem_omega 0), hy'⟩
  let G₀ := ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply (ρ 0) k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hG₀_sub : ∀ k ∈ ZFSet.omega.{u}, apply G₀ k ⊆ codeBase (zfNat n) := by
    intro k hk
    have hFn := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
      (P := fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply (ρ 0) k))
      (fun _ _ _ _ _ _ h1 h2 ↦ h1.2.trans h2.2.symm)
      (fun k' hk' ↦ ⟨negCode (apply (ρ 0) k'),
        (mem_powersetIn hCBm).mpr
          ⟨negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk')), hneg_sub k' hk'⟩,
        hk', rfl⟩)
    rw [hFn.2 k hk _ ((mem_powersetIn hCBm).mpr
      ⟨negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk)), hneg_sub k hk⟩)
      ⟨hk, rfl⟩]
    exact hneg_sub k hk
  constructor
  · rintro ⟨G, _, hG1, hG2, U, _, ⟨_, rfl⟩, _, he⟩
    have hGG₀ : G = G₀ := ZFSet.ext fun w ↦ by
      rw [ZFSet.mem_pairSep]; constructor
      · intro hw
        obtain ⟨k, hk, C, hC, rfl, _, _, rfl, _, rfl⟩ := hG1 w hw
        exact ⟨k, hk, negCode (apply (ρ 0) k), hC, rfl, hk, rfl⟩
      · rintro ⟨k, hk, C, _, rfl, _, rfl⟩
        obtain ⟨C', _, hpair, _, _, rfl, _, rfl⟩ := hG2 k hk
        exact hpair
    rw [he, hGG₀]; rfl
  · intro he
    have hG₀m : G₀ ∈ V := pairSep_mem (by
      have hρ0m : ρ 0 ∈ V := hρ 0
      have h : Definable2 V fun k C ↦ k ∈ ZFSet.omega.{u} ∧
          ∃ D ∈ V, D = apply (ρ 0) k ∧ D ⊆ codeBase (zfNat n) ∧ C = negCode D := by
        zfdef [def_app (V := V), app_mem (V := V), hneg_d]
      exact h.of_iff fun ρ' _ ↦ and_congr_right fun hk ↦
        ⟨fun ⟨_, _, rfl, _, hc⟩ ↦ hc,
         fun hc ↦ ⟨_, apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk), rfl, hsub _ hk, hc⟩⟩)
      omega_mem hPBm
    have hu_sub : unionCode n G₀ ⊆ codeBase (zfNat n) := by
      intro w hw
      rcases (mem_unionCode hG₀_sub).mp hw with rfl | ⟨k, hk, t, y, hty, rfl⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
      · obtain ⟨t', ht', y', hy', hp⟩ := ZFSet.mem_prod.mp (hG₀_sub k hk hty)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht' hk, hy'⟩
    refine ⟨G₀, hG₀m, fun w hw ↦ ?_, fun k hk ↦ ?_,
      unionCode n G₀, unionCode_mem n hG₀m, ⟨hG₀_sub, rfl⟩, hu_sub, he⟩
    · obtain ⟨k, hk, C, hC, rfl, _, rfl⟩ := ZFSet.mem_pairSep.mp hw
      exact ⟨k, hk, negCode (apply (ρ 0) k), hC, rfl,
        apply (ρ 0) k, apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk), rfl, hsub k hk, rfl⟩
    · have hCP : negCode (apply (ρ 0) k) ∈ powersetIn V (codeBase (zfNat n)) :=
        (mem_powersetIn hCBm).mpr
          ⟨negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk)), hneg_sub k hk⟩
      exact ⟨_, hCP, Filling.pair_mem_pairSep.mpr ⟨hk, hCP, hk, rfl⟩,
        _, apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk), rfl, hsub k hk, rfl⟩

/-- Deterministic code of arity `n` (`0 < n`) recognizing `{ z | s ⊆ apply z i }`
for a finite binary sequence `s ∈ rndBinSeqs` and `i < n`. -/
def prefixCode (V : Set ZFSet.{u}) [TransitiveModel V] (n i : ℕ) (s : ZFSet.{u}) : ZFSet.{u} :=
  interCode V n (ZFSet.pairSep
    (fun k C ↦
      (k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
        C = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
      (k ∉ dom s ∧ C = topCode V n))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))

private theorem prefixCode_table_mem_sub {i : ℕ} {s : ZFSet.{u}} (hn : 0 < n) (hi : i < n)
    (hs : s ∈ rndBinSeqs.{u}) :
    let F := ZFSet.pairSep
      (fun k C ↦
        (k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
          C = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
        (k ∉ dom s ∧ C = topCode V n))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    F ∈ V ∧ (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      (∀ k ∈ ZFSet.omega.{u},
        (k ∈ dom s → ∃ km bm : ℕ, k = zfNat km ∧ apply s k = zfNat bm ∧
          apply F k = cylCode i km bm) ∧
        (k ∉ dom s → apply F k = topCode V n)) := by
  intro F
  have hsm : s ∈ V := TransitiveModel.trans rndBinSeqs_mem hs
  have hdm : dom s ∈ V := dom_mem hsm
  have hCB := codeBase_mem' V n
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  obtain ⟨r, hr, hsf⟩ := mem_finSeqs.mp hs
  have hdef : Definable2 V fun k C ↦
      (k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
        C = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
      (k ∉ dom s ∧ C = topCode V n) := by
    have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have him : zfNat.{u} i ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega i)
    have hsng : Definable3 V fun C k b ↦
        C = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))} := by
      have h : Definable3 V fun C k b ↦ ∀ w ∈ V,
          w ∈ C ↔ w = ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b))) :=
        by zfdef
      exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ by
          by_cases hw : w ∈ V
          · exact (hall w hw).trans ZFSet.mem_singleton.symm
          · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ 0) h')).elim,
              fun h' ↦ (hw (ZFSet.mem_singleton.mp h' ▸
                pair_mem (empty_mem V)
                  (pair_mem h2m (pair_mem him (pair_mem (hρ 1) (hρ 2)))))).elim⟩,
        fun he w _ ↦ by rw [he]; exact ZFSet.mem_singleton⟩
    zfdef [def_app (V := V), app_mem (V := V), hsng]
  have hFm : F ∈ V := pairSep_mem hdef omega_mem (powersetIn_mem hCB)
  have hFn := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
    (P := fun k C ↦
      (k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
        C = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
      (k ∉ dom s ∧ C = topCode V n))
    (fun _ _ _ _ _ _ h1 h2 ↦ by
      rcases h1 with ⟨h, _, _, e1, rfl⟩ | ⟨h, rfl⟩ <;>
      rcases h2 with ⟨h', _, _, e2, rfl⟩ | ⟨h', rfl⟩
      · rw [← e1, e2]
      · exact (h' h).elim
      · exact (h h').elim
      · rfl)
    (fun k hk ↦ by
      by_cases hd : k ∈ dom s
      · obtain ⟨km, rfl⟩ := mem_omega_iff.mp hk
        have hb2 := apply_mem_codomain hsf (dom_eq_of_isFunc hsf ▸ hd)
        obtain ⟨bm, _, hbeq⟩ := mem_zfNat_nat_iff.mp hb2
        refine ⟨cylCode i km bm,
          (mem_powersetIn hCB).mpr ⟨cylCode_mem i km bm,
            (hasEval_cylCode (V := V) cantorRealsIn_mem hi km bm).1⟩,
          .inl ⟨hd, zfNat bm, hbeq ▸ hb2, hbeq, rfl⟩⟩
      · exact ⟨topCode V n, (mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩, .inr ⟨hd, rfl⟩⟩)
  have hspec : ∀ k ∈ ZFSet.omega.{u},
      (k ∈ dom s → ∃ km bm : ℕ, k = zfNat km ∧ apply s k = zfNat bm ∧
        apply F k = cylCode i km bm) ∧
      (k ∉ dom s → apply F k = topCode V n) := fun k hk ↦ by
    refine ⟨fun hd ↦ ?_, fun hnd ↦ hFn.2 k hk (topCode V n)
      ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hnd, rfl⟩)⟩
    obtain ⟨km, rfl⟩ := mem_omega_iff.mp hk
    have hb2 := apply_mem_codomain hsf (dom_eq_of_isFunc hsf ▸ hd)
    obtain ⟨bm, _, hbeq⟩ := mem_zfNat_nat_iff.mp hb2
    exact ⟨km, bm, rfl, hbeq, hFn.2 (zfNat km) hk (cylCode i km bm)
      ((mem_powersetIn hCB).mpr ⟨cylCode_mem i km bm,
        (hasEval_cylCode (V := V) cantorRealsIn_mem hi km bm).1⟩)
      (.inl ⟨hd, zfNat bm, hbeq ▸ hb2, hbeq, rfl⟩)⟩
  refine ⟨hFm, fun k hk ↦ ?_, hspec⟩
  by_cases hd : k ∈ dom s
  · obtain ⟨km, bm, _, _, he⟩ := (hspec k hk).1 hd
    rw [he]; exact (hasEval_cylCode (V := V) cantorRealsIn_mem hi km bm).1
  · rw [(hspec k hk).2 hd]; exact htop_s

/-- `prefixCode V n i s` evaluates in EVERY `W ⊇ V` to `{ z ∈ (2^ω)^n | s ⊆ apply z i }`. -/
theorem hasEval_prefixCode_of_sub {i : ℕ} {s : ZFSet.{u}}
    (hVW : V ⊆ W) (hn : 0 < n) (hi : i < n) (hs : s ∈ rndBinSeqs.{u}) :
    HasEval W (cantorRealsIn W) (zfNat n) (prefixCode V n i s)
      (ZFSet.sep (fun z ↦ s ⊆ apply z (zfNat i)) (tuples W (cantorRealsIn W) (zfNat n))) := by
  obtain ⟨r, hr, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨hFm, hsubF, hspec⟩ := prefixCode_table_mem_sub (V := V) hn hi hs
  classical
  let A (k : ZFSet.{u}) : ZFSet.{u} :=
    if k ∈ dom s then cylSet W (cantorRealsIn W) (zfNat n) (zfNat i) k (apply s k)
    else tuples W (cantorRealsIn W) (zfNat n)
  have hevF : ∀ k ∈ ZFSet.omega.{u},
      HasEval W (cantorRealsIn W) (zfNat n)
        (apply (ZFSet.pairSep
          (fun k C ↦
            (k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
              C = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
            (k ∉ dom s ∧ C = topCode V n))
          ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))) k) (A k) := fun k hk ↦ by
    by_cases hd : k ∈ dom s
    · obtain ⟨km, bm, rfl, hbeq, he⟩ := (hspec k hk).1 hd
      rw [he]; dsimp only [A]; rw [ite_eq_left hd, hbeq]
      exact hasEval_cylCode cantorRealsIn_mem hi km bm
    · rw [(hspec k hk).2 hd]; dsimp only [A]; rw [ite_eq_right hd]
      exact hasEval_topCode_of_sub hVW hn
  have hres := hasEval_interCode_of_sub hVW hFm hsubF hevF
  have heq : ZFSet.sep (fun z ↦ ∀ k ∈ ZFSet.omega.{u}, z ∈ A k)
      (tuples W (cantorRealsIn W) (zfNat n)) =
      ZFSet.sep (fun z ↦ s ⊆ apply z (zfNat i)) (tuples W (cantorRealsIn W) (zfNat n)) := by
    ext z; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz
    have hxi := (mem_cantorRealsIn.mp (apply_mem_codomain hzf (zfNat_mem_iff.mpr hi))).2
    constructor
    · intro hall w hw
      obtain ⟨k, hk, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hw)
      have hkd : k ∈ dom s := dom_eq_of_isFunc hsf ▸ hk
      have hkw : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive r hr hk
      have hA := hall k hkw
      dsimp only [A] at hA; rw [ite_eq_left hkd] at hA
      have hye : y = apply s k := (apply_eq_of_mem (isFunction_of_isFunc hsf) hw).symm
      rw [hye, ← (ZFSet.mem_sep.mp hA).2]
      exact graph hxi hkw
    · intro hsub k hkw
      dsimp only [A]
      by_cases hkd : k ∈ dom s
      · rw [ite_eq_left hkd]
        exact ZFSet.mem_sep.mpr ⟨hz,
          apply_eq_of_mem (isFunction_of_isFunc hxi)
            (hsub (pair_apply_mem (isFunction_of_isFunc hsf) hkd))⟩
      · rw [ite_eq_right hkd]; exact hz
  rwa [heq] at hres

/-- `prefixCode V n i s` belongs to `V` and is a subset of `codeBase (zfNat n)`. -/
theorem prefixCode_mem_sub {i : ℕ} {s : ZFSet.{u}} (hn : 0 < n) (hi : i < n)
    (hs : s ∈ rndBinSeqs.{u}) :
    prefixCode V n i s ∈ V ∧ prefixCode V n i s ⊆ codeBase (zfNat n) := by
  obtain ⟨hFm, hsubF, _⟩ := prefixCode_table_mem_sub (V := V) hn hi hs
  exact ⟨interCode_mem n hFm (fun k hk _ _ h ↦ (ZFSet.pair_mem_prod.mp (hsubF k hk h)).1),
    (hasEval_prefixCode_of_sub (V := V) (W := V) (fun _ h ↦ h) hn hi hs).1⟩

/-- Definability of `C = prefixCode V n i s` for `s ∈ rndBinSeqs`. -/
private theorem def_eq_prefixCode {i : ℕ} (hn : 0 < n) (hi : i < n) :
    Definable2 V fun s C ↦ s ∈ rndBinSeqs.{u} ∧ C = prefixCode V n i s := by
  have hCB := codeBase_mem' V n
  have hPB := powersetIn_mem hCB
  have htop_m : topCode V n ∈ V := topCode_mem n
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have him : zfNat.{u} i ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega i)
  have hind := def_eq_interCode (V := V) n
  have hsng : Definable3 V fun D k b ↦
      D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))} := by
    have h : Definable3 V fun D k b ↦ ∀ w ∈ V,
        w ∈ D ↔
          w = ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b))) := by
      zfdef
    exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ by
        by_cases hw : w ∈ V
        · exact (hall w hw).trans ZFSet.mem_singleton.symm
        · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ 0) h')).elim,
            fun h' ↦ (hw (ZFSet.mem_singleton.mp h' ▸
              pair_mem (empty_mem V) (pair_mem h2m (pair_mem him (pair_mem (hρ 1) (hρ 2)))))).elim⟩,
      fun he w _ ↦ by rw [he]; exact ZFSet.mem_singleton⟩
  have h : Definable2 V fun s C ↦ s ∈ rndBinSeqs.{u} ∧
      ∃ F ∈ V,
        (∀ w ∈ F, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          w = ZFSet.pair k D ∧
          ((k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
            D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
           (k ∉ dom s ∧ D = topCode V n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          ZFSet.pair k D ∈ F ∧
          ((k ∈ dom s ∧ ∃ b ∈ zfNat.{u} 2, apply s k = b ∧
            D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
           (k ∉ dom s ∧ D = topCode V n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
        C = interCode V n F := by
    have hdom_d : Definable2 V fun k s ↦ k ∈ dom s :=
      (by zfdef : Definable2 V fun k s ↦ ∃ y ∈ V, ZFSet.pair k y ∈ s).of_iff fun ρ hρ ↦ by
        dsimp only; rw [mem_dom]; exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩,
          fun ⟨y, hy⟩ ↦ ⟨y, (pair_lr_mem' (TransitiveModel.trans (hρ 1) hy)).2, hy⟩⟩
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have h2m' : zfNat.{u} 2 ∈ V := h2m
    have hrm : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
    zfdef [def_app (V := V), app_mem (V := V), hdom_d, hind, hsng]
  refine h.of_iff fun ρ _ ↦ and_congr_right fun hs ↦ ?_
  obtain ⟨hFm, hsubF, _⟩ := prefixCode_table_mem_sub (V := V) hn hi hs
  constructor
  · rintro ⟨F, _, hF1, hF2, _, he⟩
    have hFeq : F = ZFSet.pairSep
        (fun k D ↦
          (k ∈ dom (ρ 0) ∧ ∃ b ∈ zfNat.{u} 2, apply (ρ 0) k = b ∧
            D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
          (k ∉ dom (ρ 0) ∧ D = topCode V n))
        ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) := ZFSet.ext fun w ↦ by
      rw [ZFSet.mem_pairSep]; constructor
      · intro hw; obtain ⟨k, hk, D, hD, rfl, hP⟩ := hF1 w hw; exact ⟨k, hk, D, hD, rfl, hP⟩
      · rintro ⟨k, hk, D, _, rfl, hP⟩
        obtain ⟨D', _, hp, hP'⟩ := hF2 k hk
        have hDD' : D = D' := by
          rcases hP with ⟨hd, _, _, e1, rfl⟩ | ⟨hnd, rfl⟩ <;>
          rcases hP' with ⟨hd', _, _, e2, rfl⟩ | ⟨hnd', rfl⟩
          · rw [← e1, e2]
          · exact (hnd' hd).elim
          · exact (hnd hd').elim
          · rfl
        rwa [hDD']
    rw [he, hFeq]; rfl
  · intro he
    rw [he]
    refine ⟨_, hFm, fun w hw ↦ ?_, fun k hk ↦ ?_, hsubF, rfl⟩
    · obtain ⟨k, hk, D, hD, rfl, hP⟩ := ZFSet.mem_pairSep.mp hw
      exact ⟨k, hk, D, hD, rfl, hP⟩
    · obtain ⟨r, _, hsf⟩ := mem_finSeqs.mp hs
      by_cases hd : k ∈ dom (ρ 0)
      · obtain ⟨km, rfl⟩ := mem_omega_iff.mp hk
        have hb2 := apply_mem_codomain hsf (dom_eq_of_isFunc hsf ▸ hd)
        obtain ⟨bm, _, hbeq⟩ := mem_zfNat_nat_iff.mp hb2
        have hDP : cylCode i km bm ∈ powersetIn V (codeBase (zfNat n)) :=
          (mem_powersetIn hCB).mpr ⟨cylCode_mem i km bm,
            (hasEval_cylCode (V := V) cantorRealsIn_mem hi km bm).1⟩
        exact ⟨_, hDP, Filling.pair_mem_pairSep.mpr
          ⟨hk, hDP, .inl ⟨hd, zfNat bm, hbeq ▸ hb2, hbeq, rfl⟩⟩,
          .inl ⟨hd, zfNat bm, hbeq ▸ hb2, hbeq, rfl⟩⟩
      · have hDP : topCode V n ∈ powersetIn V (codeBase (zfNat n)) :=
          (mem_powersetIn hCB).mpr ⟨topCode_mem n, (hasEval_topCode cantorRealsIn_mem hn).1⟩
        exact ⟨_, hDP, Filling.pair_mem_pairSep.mpr ⟨hk, hDP, .inr ⟨hd, rfl⟩⟩, .inr ⟨hd, rfl⟩⟩

/-- Deterministic code of arity `n` (`0 < n`) recognizing `InTreeBody (apply z i) T`
given an injection `e : rndBinSeqs → ω` in `V`. -/
def coordBodyCode (V : Set ZFSet.{u}) [TransitiveModel V]
    (e : ZFSet.{u}) (n i : ℕ) (T : ZFSet.{u}) : ZFSet.{u} :=
  interCode V n (ZFSet.pairSep
    (fun k C ↦ (∃ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∈ e ∧ C = negCode (prefixCode V n i s)) ∨
      ((∀ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∉ e) ∧ C = topCode V n))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))

/-- `coordBodyCode V e n i T` evaluates in EVERY `W ⊇ V` to
`{ z ∈ (2^ω)^n | InTreeBody (apply z i) T }`. -/
theorem hasEval_coordBodyCode_of_sub {e T : ZFSet.{u}} {i : ℕ}
    (hVW : V ⊆ W) (hn : 0 < n) (hi : i < n)
    (heV : e ∈ V) (he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e)
    (hTV : T ∈ V) :
    HasEval W (cantorRealsIn W) (zfNat n) (coordBodyCode V e n i T)
      (ZFSet.sep (fun z ↦ InTreeBody (apply z (zfNat i)) T)
        (tuples W (cantorRealsIn W) (zfNat n))) := by
  let Bad := rndBinSeqs.{u} \ T
  have hBadV : Bad ∈ V := sdiff_mem rndBinSeqs_mem hTV
  have hCB := codeBase_mem' V n
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  have hpref_ms : ∀ s ∈ Bad, prefixCode V n i s ∈ V ∧ prefixCode V n i s ⊆ codeBase (zfNat n) :=
    fun s hs ↦ prefixCode_mem_sub (V := V) hn hi (ZFSet.mem_sdiff.mp hs).1
  have hneg_pref_sub : ∀ s ∈ Bad, negCode (prefixCode V n i s) ⊆ codeBase (zfNat n) :=
    fun s hs ↦ (hasEval_negCode cantorRealsIn_mem
      (hasEval_prefixCode_of_sub (fun _ h ↦ h) hn hi (ZFSet.mem_sdiff.mp hs).1)).1
  have hdef : Definable2 V fun k C ↦
      (∃ s ∈ Bad, ZFSet.pair s k ∈ e ∧ C = negCode (prefixCode V n i s)) ∨
      ((∀ s ∈ Bad, ZFSet.pair s k ∉ e) ∧ C = topCode V n) := by
    have hpref_d := def_eq_prefixCode (V := V) hn hi
    have hneg_d := def_eq_negCode_of_sub (V := V) (n := n)
    have h : Definable2 V fun k C ↦
        (∃ s ∈ Bad, ZFSet.pair s k ∈ e ∧ ∃ P ∈ V,
          (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i s) ∧
          (P ⊆ codeBase (zfNat n) ∧ C = negCode P)) ∨
        ((∀ s ∈ Bad, ZFSet.pair s k ∉ e) ∧ C = topCode V n) := by
      zfdef [hpref_d, hneg_d]
    exact h.of_iff fun ρ _ ↦ or_congr
      (exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, ⟨_, rfl⟩, ⟨_, hC⟩⟩ ↦ hC,
         fun hC ↦ ⟨_, (hpref_ms s hs).1, ⟨(ZFSet.mem_sdiff.mp hs).1, rfl⟩,
           ⟨(hpref_ms s hs).2, hC⟩⟩⟩)
      Iff.rfl
  let P : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
    (∃ s ∈ Bad, ZFSet.pair s k ∈ e ∧ C = negCode (prefixCode V n i s)) ∨
    ((∀ s ∈ Bad, ZFSet.pair s k ∉ e) ∧ C = topCode V n)
  let F := ZFSet.pairSep P ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm : F ∈ V := pairSep_mem hdef omega_mem (powersetIn_mem hCB)
  have hFn := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
    (P := P)
    (fun k _ _ _ _ _ h1 h2 ↦ by
      rcases h1 with ⟨s₁, hs₁, he₁, rfl⟩ | ⟨hno₁, rfl⟩ <;>
      rcases h2 with ⟨s₂, hs₂, he₂, rfl⟩ | ⟨hno₂, rfl⟩
      · have hkw := (ZFSet.pair_mem_prod.mp (he_inj.1.1 he₁)).2
        have hs : s₁ = s₂ := he_inj.2 s₁ (ZFSet.mem_sdiff.mp hs₁).1
          s₂ (ZFSet.mem_sdiff.mp hs₂).1 k hkw he₁ he₂
        rw [hs]
      · exact (hno₂ s₁ hs₁ he₁).elim
      · exact (hno₁ s₂ hs₂ he₂).elim
      · rfl)
    (fun k hk ↦ by
      by_cases hex : ∃ s ∈ Bad, ZFSet.pair s k ∈ e
      · obtain ⟨s, hs, hsk⟩ := hex
        exact ⟨negCode (prefixCode V n i s),
          (mem_powersetIn hCB).mpr ⟨negCode_mem (hpref_ms s hs).1, hneg_pref_sub s hs⟩,
          .inl ⟨s, hs, hsk, rfl⟩⟩
      · push Not at hex
        exact ⟨topCode V n, (mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩, .inr ⟨hex, rfl⟩⟩)
  classical
  let A (k : ZFSet.{u}) : ZFSet.{u} :=
    if h : ∃ s ∈ Bad, ZFSet.pair s k ∈ e then
      tuples W (cantorRealsIn W) (zfNat n) \
        ZFSet.sep (fun z ↦ Classical.choose h ⊆ apply z (zfNat i))
          (tuples W (cantorRealsIn W) (zfNat n))
    else tuples W (cantorRealsIn W) (zfNat n)
  have hsubF : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    by_cases hex : ∃ s ∈ Bad, ZFSet.pair s k ∈ e
    · obtain ⟨s, hs, hsk⟩ := hex
      rw [hFn.2 k hk _
        ((mem_powersetIn hCB).mpr ⟨negCode_mem (hpref_ms s hs).1, hneg_pref_sub s hs⟩)
        (.inl ⟨s, hs, hsk, rfl⟩)]
      exact hneg_pref_sub s hs
    · push Not at hex
      rw [hFn.2 k hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hex, rfl⟩)]
      exact htop_s
  have hevF : ∀ k ∈ ZFSet.omega.{u},
      HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k) := fun k hk ↦ by
    by_cases hex : ∃ s ∈ Bad, ZFSet.pair s k ∈ e
    · have hs := (Classical.choose_spec hex).1
      have hsk := (Classical.choose_spec hex).2
      rw [hFn.2 k hk _
        ((mem_powersetIn hCB).mpr ⟨negCode_mem (hpref_ms _ hs).1, hneg_pref_sub _ hs⟩)
        (.inl ⟨_, hs, hsk, rfl⟩)]
      dsimp only [A]; rw [dite_eq_left hex]
      exact hasEval_negCode cantorRealsIn_mem
        (hasEval_prefixCode_of_sub hVW hn hi (ZFSet.mem_sdiff.mp hs).1)
    · push Not at hex
      rw [hFn.2 k hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hex, rfl⟩)]
      dsimp only [A]; rw [dite_eq_right (by push Not; exact hex)]
      exact hasEval_topCode_of_sub hVW hn
  have hres := hasEval_interCode_of_sub hVW hFm hsubF hevF
  have heq : ZFSet.sep (fun z ↦ ∀ k ∈ ZFSet.omega.{u}, z ∈ A k)
      (tuples W (cantorRealsIn W) (zfNat n)) =
      ZFSet.sep (fun z ↦ InTreeBody (apply z (zfNat i)) T)
        (tuples W (cantorRealsIn W) (zfNat n)) := by
    ext z; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    constructor
    · intro hall s hs hsub
      by_contra hnot
      have hsB : s ∈ Bad := ZFSet.mem_sdiff.mpr ⟨hs, hnot⟩
      obtain ⟨k, hsk, -⟩ := he_inj.1.2 s hs
      have hkw : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he_inj.1.1 hsk)).2
      have hex : ∃ s' ∈ Bad, ZFSet.pair s' k ∈ e := ⟨s, hsB, hsk⟩
      have hch : Classical.choose hex = s :=
        he_inj.2 _ (ZFSet.mem_sdiff.mp (Classical.choose_spec hex).1).1 s hs k hkw
          (Classical.choose_spec hex).2 hsk
      have hA := hall k hkw
      dsimp only [A] at hA; rw [dite_eq_left hex, hch, ZFSet.mem_sdiff, ZFSet.mem_sep] at hA
      exact hA.2 ⟨hz, hsub⟩
    · intro hbody k _
      dsimp only [A]
      by_cases hex : ∃ s ∈ Bad, ZFSet.pair s k ∈ e
      · rw [dite_eq_left hex, ZFSet.mem_sdiff, ZFSet.mem_sep]
        refine ⟨hz, fun ⟨_, hsub⟩ ↦ ?_⟩
        have hsB := (Classical.choose_spec hex).1
        exact (ZFSet.mem_sdiff.mp hsB).2 (hbody _ (ZFSet.mem_sdiff.mp hsB).1 hsub)
      · rw [dite_eq_right hex]; exact hz
  rwa [heq] at hres

/-- Deterministic code of arity `n` (`0 < n`) recognizing the closed rectangle
`{ z ∈ (2^ω)^n | ∀ i < n, InTreeBody (apply z i) (apply p i) }` in every
transitive extension `W ⊇ V`. -/
def rectCode (V : Set ZFSet.{u}) [TransitiveModel V]
    (e : ZFSet.{u}) (n : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  interCode V n (ZFSet.pairSep
    (fun k C ↦
      (∃ i : Fin n, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) ∨
      (k ∉ zfNat n ∧ C = topCode V n))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))

/-- `rectCode V e n p` evaluates in EVERY `W ⊇ V` to
`{ z ∈ (2^ω)^n | ∀ i < n, InTreeBody (apply z i) (apply p i) }`. -/
theorem hasEval_rectCode_of_sub {e p : ZFSet.{u}}
    (hVW : V ⊆ W) (hn : 0 < n)
    (heV : e ∈ V) (he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e)
    (hpV : p ∈ V) :
    HasEval W (cantorRealsIn W) (zfNat n) (rectCode V e n p)
      (ZFSet.sep (fun z ↦ ∀ i ∈ zfNat n, InTreeBody (apply z i) (apply p i))
        (tuples W (cantorRealsIn W) (zfNat n))) := by
  have hCB := codeBase_mem' V n
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  have hcb_ms : ∀ (i : Fin n),
      coordBodyCode V e n i.val (apply p (zfNat i.val)) ∈ V ∧
      coordBodyCode V e n i.val (apply p (zfNat i.val)) ⊆ codeBase (zfNat n) := by
    intro i
    have hTm : apply p (zfNat i.val) ∈ V :=
      apply_mem hpV (TransitiveModel.trans omega_mem (zfNat_mem_omega i.val))
    have hev :=
      hasEval_coordBodyCode_of_sub (V := V) (W := V) (fun _ h ↦ h) hn i.isLt heV he_inj hTm
    refine ⟨?_, hev.1⟩
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _⟩ := hev
    have hBadV : rndBinSeqs.{u} \ apply p (zfNat i.val) ∈ V := sdiff_mem rndBinSeqs_mem hTm
    have hdef : Definable2 V fun k C ↦
        (∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e ∧
          C = negCode (prefixCode V n i.val s)) ∨
        ((∀ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∉ e) ∧
          C = topCode V n) := by
      have hpref_d := def_eq_prefixCode (V := V) hn i.isLt
      have hneg_d := def_eq_negCode_of_sub (V := V) (n := n)
      have h : Definable2 V fun k C ↦
          (∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e ∧ ∃ P ∈ V,
            (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i.val s) ∧
            (P ⊆ codeBase (zfNat n) ∧ C = negCode P)) ∨
          ((∀ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∉ e) ∧
            C = topCode V n) := by zfdef [hpref_d, hneg_d]
      exact h.of_iff fun _ _ ↦ or_congr
        (exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, ⟨_, rfl⟩, ⟨_, hC⟩⟩ ↦ hC,
           fun hC ↦ ⟨_, (prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1).1,
             ⟨(ZFSet.mem_sdiff.mp hs).1, rfl⟩,
             ⟨(prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1).2, hC⟩⟩⟩)
        Iff.rfl
    have hFm := pairSep_mem hdef omega_mem (powersetIn_mem hCB)
    let P₀ : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
      (∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e ∧
        C = negCode (prefixCode V n i.val s)) ∨
      ((∀ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∉ e) ∧
        C = topCode V n)
    have hFn₀ := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
      (P := P₀)
      (fun k _ _ _ _ _ h1 h2 ↦ by
        rcases h1 with ⟨s₁, hs₁, e₁, rfl⟩ | ⟨n₁, rfl⟩ <;>
        rcases h2 with ⟨s₂, hs₂, e₂, rfl⟩ | ⟨n₂, rfl⟩
        · have hkw := (ZFSet.pair_mem_prod.mp (he_inj.1.1 e₁)).2
          rw [he_inj.2 s₁ (ZFSet.mem_sdiff.mp hs₁).1 s₂ (ZFSet.mem_sdiff.mp hs₂).1 k hkw e₁ e₂]
        · exact (n₂ s₁ hs₁ e₁).elim
        · exact (n₁ s₂ hs₂ e₂).elim
        · rfl)
      (fun k _ ↦ by
        by_cases hex : ∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e
        · obtain ⟨s, hs, hsk⟩ := hex
          have hpm := prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1
          have hns : negCode (prefixCode V n i.val s) ⊆ codeBase (zfNat n) :=
            (hasEval_negCode cantorRealsIn_mem
              (hasEval_prefixCode_of_sub (fun _ h ↦ h) hn i.isLt (ZFSet.mem_sdiff.mp hs).1)).1
          exact ⟨_, (mem_powersetIn hCB).mpr ⟨negCode_mem hpm.1, hns⟩, .inl ⟨s, hs, hsk, rfl⟩⟩
        · push Not at hex
          exact ⟨topCode V n, (mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩, .inr ⟨hex, rfl⟩⟩)
    refine interCode_mem n hFm fun k hk _ _ hw ↦ ?_
    by_cases hex : ∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e
    · obtain ⟨s, hs, hsk⟩ := hex
      have hpm := prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1
      have hns : negCode (prefixCode V n i.val s) ⊆ codeBase (zfNat n) :=
        (hasEval_negCode cantorRealsIn_mem
          (hasEval_prefixCode_of_sub (fun _ h ↦ h) hn i.isLt (ZFSet.mem_sdiff.mp hs).1)).1
      have heq := hFn₀.2 k hk _ ((mem_powersetIn hCB).mpr ⟨negCode_mem hpm.1, hns⟩)
        (.inl ⟨s, hs, hsk, rfl⟩)
      exact (ZFSet.pair_mem_prod.mp (hns (heq ▸ hw))).1
    · push Not at hex
      have heq := hFn₀.2 k hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hex, rfl⟩)
      exact (ZFSet.pair_mem_prod.mp (htop_s (heq ▸ hw))).1
  have hdef_rect : Definable2 V fun k C ↦
      (∃ i : Fin n, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) ∨
      (k ∉ zfNat n ∧ C = topCode V n) := by
    have hfin : ∀ (m : ℕ), (∀ i : Fin m, i.val < n) →
        Definable2 V fun k C ↦ ∃ i : Fin m, k = zfNat i.val ∧
          C = coordBodyCode V e n i.val (apply p k) := by
      intro m
      induction m with
      | zero =>
        intro _
        exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff fun _ _ ↦
          ⟨False.elim, fun ⟨i, _⟩ ↦ Fin.elim0 i⟩
      | succ m ih =>
        intro hm
        have hprev := ih (fun i ↦ hm i.castSucc)
        have hm_lt : m < n := hm ⟨m, Nat.lt_succ_self m⟩
        have hcm := (hcb_ms ⟨m, hm_lt⟩).1
        have hkm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
        have h : Definable2 V fun k C ↦
            (k = zfNat m ∧ C = coordBodyCode V e n m (apply p (zfNat m))) ∨
            (∃ i : Fin m, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) := by
          zfdef [hprev]
        exact h.of_iff fun _ _ ↦ by
          constructor
          · rintro (⟨h1, h2⟩ | ⟨i, h1, h2⟩)
            · exact ⟨⟨m, Nat.lt_succ_self m⟩, h1, by rw [← h1] at h2; exact h2⟩
            · exact ⟨i.castSucc, h1, h2⟩
          · rintro ⟨i, h1, h2⟩
            by_cases hi : i.val = m
            · left; refine ⟨by rwa [hi] at h1, by rw [h1, hi] at h2; exact h2⟩
            · right; exact ⟨⟨i.val, by omega⟩, h1, h2⟩
    have hfin_n := hfin n (fun i ↦ i.isLt)
    have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
    zfdef [hfin_n]
  let P : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
    (∃ i : Fin n, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) ∨
    (k ∉ zfNat n ∧ C = topCode V n)
  let F := ZFSet.pairSep P ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm : F ∈ V := pairSep_mem hdef_rect omega_mem (powersetIn_mem hCB)
  have hFn := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
    (P := P)
    (fun _ _ _ _ _ _ h1 h2 ↦ by
      rcases h1 with ⟨i₁, rfl, rfl⟩ | ⟨hn₁, rfl⟩ <;>
      rcases h2 with ⟨i₂, he, rfl⟩ | ⟨hn₂, rfl⟩
      · have : i₁ = i₂ := Fin.ext (zfNat_injective he)
        subst this; rfl
      · exact (hn₂ (zfNat_mem_iff.mpr i₁.isLt)).elim
      · exact (hn₁ (he ▸ zfNat_mem_iff.mpr i₂.isLt)).elim
      · rfl)
    (fun k _ ↦ by
      by_cases hkn : k ∈ zfNat n
      · obtain ⟨i, rfl⟩ := index_cases hkn
        exact ⟨_, (mem_powersetIn hCB).mpr (hcb_ms i), .inl ⟨i, rfl, rfl⟩⟩
      · exact ⟨topCode V n, (mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩, .inr ⟨hkn, rfl⟩⟩)
  classical
  let A (k : ZFSet.{u}) : ZFSet.{u} :=
    if k ∈ zfNat n then
      ZFSet.sep (fun z ↦ InTreeBody (apply z k) (apply p k))
        (tuples W (cantorRealsIn W) (zfNat n))
    else tuples W (cantorRealsIn W) (zfNat n)
  have hsubF : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    by_cases hkn : k ∈ zfNat n
    · obtain ⟨i, rfl⟩ := index_cases hkn
      rw [hFn.2 _ hk _ ((mem_powersetIn hCB).mpr (hcb_ms i)) (.inl ⟨i, rfl, rfl⟩)]
      exact (hcb_ms i).2
    · rw [hFn.2 _ hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hkn, rfl⟩)]
      exact htop_s
  have hevF : ∀ k ∈ ZFSet.omega.{u},
      HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k) := fun k hk ↦ by
    by_cases hkn : k ∈ zfNat n
    · obtain ⟨i, rfl⟩ := index_cases hkn
      rw [hFn.2 _ hk _ ((mem_powersetIn hCB).mpr (hcb_ms i)) (.inl ⟨i, rfl, rfl⟩)]
      dsimp only [A]; rw [ite_eq_left (zfNat_mem_iff.mpr i.isLt)]
      exact hasEval_coordBodyCode_of_sub hVW hn i.isLt heV he_inj
        (apply_mem hpV (TransitiveModel.trans omega_mem (zfNat_mem_omega i.val)))
    · rw [hFn.2 _ hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hkn, rfl⟩)]
      dsimp only [A]; rw [ite_eq_right hkn]
      exact hasEval_topCode_of_sub hVW hn
  have hres := hasEval_interCode_of_sub hVW hFm hsubF hevF
  have heq : ZFSet.sep (fun z ↦ ∀ k ∈ ZFSet.omega.{u}, z ∈ A k)
      (tuples W (cantorRealsIn W) (zfNat n)) =
      ZFSet.sep (fun z ↦ ∀ i ∈ zfNat n, InTreeBody (apply z i) (apply p i))
        (tuples W (cantorRealsIn W) (zfNat n)) := by
    ext z; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ⟨fun hall i hi ↦ ?_, fun hall k _ ↦ ?_⟩
    · have hw : i ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi
      have hA := hall i hw; dsimp only [A] at hA; rw [ite_eq_left hi] at hA
      exact (ZFSet.mem_sep.mp hA).2
    · dsimp only [A]
      by_cases hkn : k ∈ zfNat n
      · rw [ite_eq_left hkn]; exact ZFSet.mem_sep.mpr ⟨hz, hall k hkn⟩
      · rw [ite_eq_right hkn]; exact hz
  rwa [heq] at hres

/-- `rectCode V e n p` belongs to `V` and evaluates via `evalCodeOn` in every
transitive extension `W ⊇ V` to `∀ i ∈ zfNat n, InTreeBody (apply z i) (apply p i)`. -/
theorem evalCodeOn_rectCode {e p : ZFSet.{u}}
    (hVW : V ⊆ W) (hn : 0 < n)
    (heV : e ∈ V) (he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e)
    (hpV : p ∈ V) (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (rectCode V e n p) z ↔
      ∀ i ∈ zfNat n, InTreeBody (apply z i) (apply p i) := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_rectCode_of_sub hVW hn heV he_inj hpV),
    ZFSet.mem_sep, and_iff_right hz]

/-- `rectCode V e n p` belongs to `V` and is a subset of `codeBase (zfNat n)`. -/
theorem rectCode_mem_sub {e p : ZFSet.{u}} (hn : 0 < n)
    (heV : e ∈ V) (he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e)
    (hpV : p ∈ V) :
    rectCode V e n p ∈ V ∧ rectCode V e n p ⊆ codeBase (zfNat n) := by
  have hev := hasEval_rectCode_of_sub (V := V) (W := V) (fun _ h ↦ h) hn heV he_inj hpV
  have hCB := codeBase_mem' V n
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  have hcb_ms : ∀ (i : Fin n),
      coordBodyCode V e n i.val (apply p (zfNat i.val)) ∈ V ∧
      coordBodyCode V e n i.val (apply p (zfNat i.val)) ⊆ codeBase (zfNat n) := by
    intro i
    have hTm : apply p (zfNat i.val) ∈ V :=
      apply_mem hpV (TransitiveModel.trans omega_mem (zfNat_mem_omega i.val))
    have hevi :=
      hasEval_coordBodyCode_of_sub (V := V) (W := V) (fun _ h ↦ h) hn i.isLt heV he_inj hTm
    refine ⟨?_, hevi.1⟩
    have hBadV : rndBinSeqs.{u} \ apply p (zfNat i.val) ∈ V := sdiff_mem rndBinSeqs_mem hTm
    have hdef : Definable2 V fun k C ↦
        (∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e ∧
          C = negCode (prefixCode V n i.val s)) ∨
        ((∀ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∉ e) ∧
          C = topCode V n) := by
      have hpref_d := def_eq_prefixCode (V := V) hn i.isLt
      have hneg_d := def_eq_negCode_of_sub (V := V) (n := n)
      have h : Definable2 V fun k C ↦
          (∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e ∧ ∃ P ∈ V,
            (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i.val s) ∧
            (P ⊆ codeBase (zfNat n) ∧ C = negCode P)) ∨
          ((∀ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∉ e) ∧
            C = topCode V n) := by zfdef [hpref_d, hneg_d]
      exact h.of_iff fun _ _ ↦ or_congr
        (exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, ⟨_, rfl⟩, ⟨_, hC⟩⟩ ↦ hC,
           fun hC ↦ ⟨_, (prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1).1,
             ⟨(ZFSet.mem_sdiff.mp hs).1, rfl⟩,
             ⟨(prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1).2, hC⟩⟩⟩)
        Iff.rfl
    have hFm := pairSep_mem hdef omega_mem (powersetIn_mem hCB)
    let P₀ : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
      (∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e ∧
        C = negCode (prefixCode V n i.val s)) ∨
      ((∀ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∉ e) ∧
        C = topCode V n)
    have hFn₀ := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
      (P := P₀)
      (fun k _ _ _ _ _ h1 h2 ↦ by
        rcases h1 with ⟨s₁, hs₁, e₁, rfl⟩ | ⟨n₁, rfl⟩ <;>
        rcases h2 with ⟨s₂, hs₂, e₂, rfl⟩ | ⟨n₂, rfl⟩
        · have hkw := (ZFSet.pair_mem_prod.mp (he_inj.1.1 e₁)).2
          rw [he_inj.2 s₁ (ZFSet.mem_sdiff.mp hs₁).1 s₂ (ZFSet.mem_sdiff.mp hs₂).1 k hkw e₁ e₂]
        · exact (n₂ s₁ hs₁ e₁).elim
        · exact (n₁ s₂ hs₂ e₂).elim
        · rfl)
      (fun k _ ↦ by
        by_cases hex : ∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e
        · obtain ⟨s, hs, hsk⟩ := hex
          have hpm := prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1
          have hns : negCode (prefixCode V n i.val s) ⊆ codeBase (zfNat n) :=
            (hasEval_negCode cantorRealsIn_mem
              (hasEval_prefixCode_of_sub (fun _ h ↦ h) hn i.isLt (ZFSet.mem_sdiff.mp hs).1)).1
          exact ⟨_, (mem_powersetIn hCB).mpr ⟨negCode_mem hpm.1, hns⟩, .inl ⟨s, hs, hsk, rfl⟩⟩
        · push Not at hex
          exact ⟨topCode V n, (mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩, .inr ⟨hex, rfl⟩⟩)
    refine interCode_mem n hFm fun k hk _ _ hw ↦ ?_
    by_cases hex : ∃ s ∈ rndBinSeqs.{u} \ apply p (zfNat i.val), ZFSet.pair s k ∈ e
    · obtain ⟨s, hs, hsk⟩ := hex
      have hpm := prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1
      have hns : negCode (prefixCode V n i.val s) ⊆ codeBase (zfNat n) :=
        (hasEval_negCode cantorRealsIn_mem
          (hasEval_prefixCode_of_sub (fun _ h ↦ h) hn i.isLt (ZFSet.mem_sdiff.mp hs).1)).1
      have heq := hFn₀.2 k hk _ ((mem_powersetIn hCB).mpr ⟨negCode_mem hpm.1, hns⟩)
        (.inl ⟨s, hs, hsk, rfl⟩)
      exact (ZFSet.pair_mem_prod.mp (hns (heq ▸ hw))).1
    · push Not at hex
      have heq := hFn₀.2 k hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hex, rfl⟩)
      exact (ZFSet.pair_mem_prod.mp (htop_s (heq ▸ hw))).1
  have hdef_rect : Definable2 V fun k C ↦
      (∃ i : Fin n, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) ∨
      (k ∉ zfNat n ∧ C = topCode V n) := by
    have hfin : ∀ (m : ℕ), (∀ i : Fin m, i.val < n) →
        Definable2 V fun k C ↦ ∃ i : Fin m, k = zfNat i.val ∧
          C = coordBodyCode V e n i.val (apply p k) := by
      intro m
      induction m with
      | zero =>
        intro _
        exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff fun _ _ ↦
          ⟨False.elim, fun ⟨i, _⟩ ↦ Fin.elim0 i⟩
      | succ m ih =>
        intro hm
        have hprev := ih (fun i ↦ hm i.castSucc)
        have hcm := (hcb_ms ⟨m, hm ⟨m, Nat.lt_succ_self m⟩⟩).1
        have hkm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
        have h : Definable2 V fun k C ↦
            (k = zfNat m ∧ C = coordBodyCode V e n m (apply p (zfNat m))) ∨
            (∃ i : Fin m, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) := by
          zfdef [hprev]
        exact h.of_iff fun _ _ ↦ by
          constructor
          · rintro (⟨h1, h2⟩ | ⟨i, h1, h2⟩)
            · exact ⟨⟨m, Nat.lt_succ_self m⟩, h1, by rw [← h1] at h2; exact h2⟩
            · exact ⟨i.castSucc, h1, h2⟩
          · rintro ⟨i, h1, h2⟩
            by_cases hi : i.val = m
            · left; refine ⟨by rwa [hi] at h1, by rw [h1, hi] at h2; exact h2⟩
            · right; exact ⟨⟨i.val, by omega⟩, h1, h2⟩
    have hfin_n := hfin n (fun i ↦ i.isLt)
    have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
    zfdef [hfin_n]
  let P : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
    (∃ i : Fin n, k = zfNat i.val ∧ C = coordBodyCode V e n i.val (apply p k)) ∨
    (k ∉ zfNat n ∧ C = topCode V n)
  let F := ZFSet.pairSep P ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm : F ∈ V := pairSep_mem hdef_rect omega_mem (powersetIn_mem hCB)
  have hFn := pairSep_func_app (D := ZFSet.omega.{u}) (R := powersetIn V (codeBase (zfNat n)))
    (P := P)
    (fun _ _ _ _ _ _ h1 h2 ↦ by
      rcases h1 with ⟨i₁, rfl, rfl⟩ | ⟨hn₁, rfl⟩ <;>
      rcases h2 with ⟨i₂, he, rfl⟩ | ⟨hn₂, rfl⟩
      · have : i₁ = i₂ := Fin.ext (zfNat_injective he)
        subst this; rfl
      · exact (hn₂ (zfNat_mem_iff.mpr i₁.isLt)).elim
      · exact (hn₁ (he ▸ zfNat_mem_iff.mpr i₂.isLt)).elim
      · rfl)
    (fun k _ ↦ by
      by_cases hkn : k ∈ zfNat n
      · obtain ⟨i, rfl⟩ := index_cases hkn
        exact ⟨_, (mem_powersetIn hCB).mpr (hcb_ms i), .inl ⟨i, rfl, rfl⟩⟩
      · exact ⟨topCode V n, (mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩, .inr ⟨hkn, rfl⟩⟩)
  refine ⟨interCode_mem n hFm fun k hk _ _ hw ↦ ?_, hev.1⟩
  by_cases hkn : k ∈ zfNat n
  · obtain ⟨i, rfl⟩ := index_cases hkn
    rw [hFn.2 _ hk _ ((mem_powersetIn hCB).mpr (hcb_ms i)) (.inl ⟨i, rfl, rfl⟩)] at hw
    exact (ZFSet.pair_mem_prod.mp ((hcb_ms i).2 hw)).1
  · rw [hFn.2 _ hk _ ((mem_powersetIn hCB).mpr ⟨htop_m, htop_s⟩) (.inr ⟨hkn, rfl⟩)] at hw
    exact (ZFSet.pair_mem_prod.mp (htop_s hw)).1

end TopologyByExample.Forcing.CaptureTheta

