/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitCodes
public import TopologyByExample.Forcing.CaptureWideModels.LimitCutProofs

/-!
# Limit-stage reading table for countable-support `PairIter`

We assemble a uniform internal condition-reading table `f_read ∈ W₀` on
`I.poset.P` at any limit ordinal `δ` from:
- a reading table `f_base` on the base poset `B.P`, and
- a single-coordinate reading table `f_coord` on restrictions
  `ZFSet.pair a (restrict u (insert j j))` (`a ∈ B.P`, `u ∈ C.pool δ`,
  `j ∈ dom u`),

by packing the countably many codes for each condition `ZFSet.pair a u`
into a single `interCode W₀ n F` via `PairIter.mem_generic_iff_cuts` and
`DetCodeRect.evalCodeOn_interCode_of_sub`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureTheta CaptureBorelStep CaptureVertices CaptureTraces

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {δ f : ZFSet.{u}}

/-! ### 1. Helpers for `codeBase` and `interCode` definability -/

private theorem pair_lr_mem_lrt {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans h (ZFSet.mem_insert _ _))
      (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans h (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem codeBase_mem_lrt (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    codeBase.{u} (zfNat n) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n))

private theorem mem_shiftRel_lrt {k R w : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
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

private theorem mem_negCode_sub_lrt {n : ℕ} {R : ZFSet.{u}}
    (hR : R ⊆ codeBase (zfNat n)) : negCode R ⊆ codeBase (zfNat n) := by
  intro w hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr
      ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨s, y, hsy, rfl⟩ := (mem_shiftRel_lrt (zfNat_mem_omega 0)
      (fun s y h ↦ (ZFSet.pair_mem_prod.mp (hR h)).1)).mp hsh
    obtain ⟨s', hsf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hR hsy)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hsf (zfNat_mem_omega 0), hy'⟩

private theorem def_eq_negCode_lrt (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    Definable2 V fun R D ↦ R ⊆ codeBase (zfNat n) ∧ D = negCode R := by
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : codeBase.{u} (zfNat n) ∈ V := codeBase_mem_lrt V n
  have h1 : Definable2 V fun R D ↦ R ⊆ codeBase (zfNat n) ∧
      ∀ w ∈ V, w ∈ D ↔
        w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ s ∈ V, ∃ y ∈ V, ZFSet.pair s y ∈ R ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := by
    zfdef [def_consSeq, fun a ha b hb ↦ consSeq_mem (V := V) ha hb]
  exact h1.of_iff fun ρ hρ ↦ and_congr_right fun hR ↦ by
    have hdm : ∀ s y, ZFSet.pair s y ∈ ρ 0 → s ∈ finSeqs ZFSet.omega.{u} :=
      fun _ _ h ↦ (ZFSet.pair_mem_prod.mp (hR h)).1
    have hneg_m : negCode (ρ 0) ∈ V := negCode_mem (hρ 0)
    constructor
    · intro hall; refine ZFSet.ext fun w ↦ ?_
      by_cases hw : w ∈ V
      · refine (hall w hw).trans ?_
        rw [negCode, ZFSet.mem_insert_iff, mem_shiftRel_lrt (zfNat_mem_omega 0) hdm]
        exact or_congr_right ⟨fun ⟨s, _, y, _, hs, hw⟩ ↦ ⟨s, y, hs, hw⟩,
          fun ⟨s, y, hs, hw⟩ ↦
            let ⟨hl, hr⟩ := pair_lr_mem_lrt (TransitiveModel.trans (hρ 0) hs)
            ⟨s, hl, y, hr, hs, hw⟩⟩
      · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hw (TransitiveModel.trans hneg_m h)).elim⟩
    · intro he w _; rw [he, negCode, ZFSet.mem_insert_iff, mem_shiftRel_lrt (zfNat_mem_omega 0) hdm]
      exact or_congr_right ⟨fun ⟨s, y, hs, hw⟩ ↦
          let ⟨hl, hr⟩ := pair_lr_mem_lrt (TransitiveModel.trans (hρ 0) hs)
          ⟨s, hl, y, hr, hs, hw⟩,
        fun ⟨s, _, y, _, hs, hw⟩ ↦ ⟨s, y, hs, hw⟩⟩

/-- First-order definability of `C = interCode V n F` inside `V`. -/
theorem def_eq_interCode_lrt (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    Definable2 V fun F C ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ C = interCode V n F := by
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hcb : codeBase.{u} (zfNat n) ∈ V := codeBase_mem_lrt V n
  have hneg_d := def_eq_negCode_lrt V n
  have h1 : Definable2 V fun F C ↦
      (∀ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, R = apply F k ∧ R ⊆ codeBase (zfNat n)) ∧
      ∀ w ∈ V, w ∈ C ↔
        w = ZFSet.pair ∅ (zfNat 0) ∨
        w = ZFSet.pair (consSeq (zfNat 0) ∅) (zfNat 1) ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, R = apply F k ∧
          ∃ D ∈ V, (R ⊆ codeBase (zfNat n) ∧ D = negCode R)
          ∧ ∃ s ∈ V, ∃ y ∈ V, ZFSet.pair s y ∈ D ∧
            w = ZFSet.pair (consSeq (zfNat 0) (consSeq k s)) y := by
    zfdef [def_app, app_mem, hneg_d, def_consSeq, fun a ha b hb ↦ consSeq_mem (V := V) ha hb]
  exact h1.of_iff fun ρ hρ ↦ by
    have hsub_iff : (∀ k ∈ ZFSet.omega.{u},
        ∃ R ∈ V, R = apply (ρ 0) k ∧ R ⊆ codeBase (zfNat n)) ↔
        (∀ k ∈ ZFSet.omega.{u}, apply (ρ 0) k ⊆ codeBase (zfNat n)) :=
      ⟨fun h k hk ↦ let ⟨_, _, he, hs⟩ := h k hk; he ▸ hs,
       fun h k hk ↦ ⟨apply (ρ 0) k, apply_mem (hρ 0) (TransitiveModel.trans hω hk), rfl, h k hk⟩⟩
    dsimp only; rw [hsub_iff]
    refine and_congr_right fun hsub ↦ ?_
    have hG_def : Definable2 V fun k D ↦
        ∃ R ∈ V, R = apply (ρ 0) k ∧ (R ⊆ codeBase (zfNat n) ∧ D = negCode R) := by
      have _ := hρ 0
      zfdef [def_app, app_mem, hneg_d]
    let G := ZFSet.pairSep
      (fun k D ↦ ∃ R ∈ V, R = apply (ρ 0) k ∧ (R ⊆ codeBase (zfNat n) ∧ D = negCode R))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    have hGm : G ∈ V := pairSep_mem hG_def hω (powersetIn_mem hcb)
    have hGf : IsFunction G := ⟨fun z hz ↦ by
        obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
      fun _ _ _ h1 h2 ↦ by
        obtain ⟨_, _, rfl, _, h1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
        obtain ⟨_, _, rfl, _, h2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
        exact h1.trans h2.symm⟩
    have hGapp : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} → apply G k = negCode (apply (ρ 0) k) :=
      fun hk ↦ apply_eq_of_mem hGf (Filling.pair_mem_pairSep.mpr
        ⟨hk, (mem_powersetIn hcb).mpr
          ⟨negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans hω hk)),
            mem_negCode_sub_lrt (hsub _ hk)⟩,
          apply (ρ 0) _, apply_mem (hρ 0) (TransitiveModel.trans hω hk), rfl, hsub _ hk, rfl⟩)
    have hic_eq : interCode V n (ρ 0) = negCode (unionCode n G) := by
      unfold interCode
      congr 1; congr 1
      ext z; simp only [ZFSet.mem_pairSep, G]
      refine exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun D ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      constructor
      · rintro ⟨_, hD⟩
        exact ⟨apply (ρ 0) k, apply_mem (hρ 0) (TransitiveModel.trans hω hk), rfl, hsub k hk, hD⟩
      · rintro ⟨_, _, rfl, _, hD⟩; exact ⟨hk, hD⟩
    have hcm : interCode V n (ρ 0) ∈ V := hic_eq ▸ negCode_mem (unionCode_mem n hGm)
    have hu_dom : ∀ s y, ZFSet.pair s y ∈ unionCode n G → s ∈ finSeqs ZFSet.omega.{u} := by
      intro s y hsy
      rcases ZFSet.mem_insert_iff.mp hsy with he | hu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
        exact mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
      · obtain ⟨_, k, hk, t, ht, y', _, _, he⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
        exact consSeq_mem_finSeqs ht hk
    have hmem_ic : ∀ w : ZFSet.{u}, w ∈ interCode V n (ρ 0) ↔
        w = ZFSet.pair ∅ (zfNat 0) ∨
        w = ZFSet.pair (consSeq (zfNat 0) ∅) (zfNat 1) ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ s y, ZFSet.pair s y ∈ negCode (apply (ρ 0) k) ∧
          w = ZFSet.pair (consSeq (zfNat 0) (consSeq k s)) y := by
      intro w
      rw [hic_eq, negCode, ZFSet.mem_insert_iff, mem_shiftRel_lrt (zfNat_mem_omega 0) hu_dom]
      refine or_congr_right ?_
      constructor
      · rintro ⟨s, y, hsy, rfl⟩
        rcases ZFSet.mem_insert_iff.mp hsy with he | hsU
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact .inl rfl
        · obtain ⟨_, k, hk, s', _, y', _, hs', he⟩ := ZFSet.mem_sep.mp hsU
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact .inr ⟨k, hk, s', y, hGapp hk ▸ hs', rfl⟩
      · rintro (he | ⟨k, hk, s', y', hs', he⟩)
        · exact ⟨∅, zfNat 1, ZFSet.mem_insert _ _, he⟩
        · have hDsub : negCode (apply (ρ 0) k) ⊆ codeBase (zfNat n) :=
            mem_negCode_sub_lrt (hsub k hk)
          obtain ⟨hsf, hyl⟩ := ZFSet.pair_mem_prod.mp (hDsub hs')
          exact ⟨consSeq k s', y', ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hsf hk, hyl⟩,
              k, hk, s', hsf, y', hyl, hGapp hk ▸ hs', rfl⟩), he⟩
    constructor
    · intro hall; refine ZFSet.ext fun w ↦ ?_
      by_cases hw : w ∈ V
      · refine (hall w hw).trans ?_
        rw [hmem_ic]
        refine or_congr_right (or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦ ?_))
        constructor
        · rintro ⟨_, _, rfl, D, _, ⟨_, rfl⟩, s, _, y, _, hs, rfl⟩; exact ⟨s, y, hs, rfl⟩
        · rintro ⟨s, y, hs, rfl⟩
          have hDm := negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans hω hk))
          obtain ⟨hl, hr⟩ := pair_lr_mem_lrt (TransitiveModel.trans hDm hs)
          exact ⟨apply (ρ 0) k, apply_mem (hρ 0) (TransitiveModel.trans hω hk), rfl,
            negCode (apply (ρ 0) k), hDm, ⟨hsub k hk, rfl⟩, s, hl, y, hr, hs, rfl⟩
      · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hw (TransitiveModel.trans hcm h)).elim⟩
    · intro he w _; rw [he, hmem_ic]
      refine or_congr_right (or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦ ?_))
      constructor
      · rintro ⟨s, y, hs, rfl⟩
        have hDm := negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans hω hk))
        obtain ⟨hl, hr⟩ := pair_lr_mem_lrt (TransitiveModel.trans hDm hs)
        exact ⟨apply (ρ 0) k, apply_mem (hρ 0) (TransitiveModel.trans hω hk), rfl,
          negCode (apply (ρ 0) k), hDm, ⟨hsub k hk, rfl⟩, s, hl, y, hr, hs, rfl⟩
      · rintro ⟨_, _, rfl, D, _, ⟨_, rfl⟩, s, _, y, _, hs, rfl⟩; exact ⟨s, y, hs, rfl⟩

/-! ### 2. Limit-stage uniform reading table for `PairIter` -/

private theorem one_add_zfNat_inj {m₁ m₂ : ℕ} (h : zfNat.{u} (m₁ + 1) = zfNat (m₂ + 1)) :
    m₁ = m₂ := by
  have := zfNat_injective h; omega

private theorem zero_ne_succ_zfNat (m : ℕ) : zfNat.{u} 0 ≠ zfNat (m + 1) := by
  intro h; have := zfNat_injective h; omega

set_option linter.longDeclaration false in
/-- Internal core for `exists_limit_read_table` parameterized by the
cut-membership equivalence. -/
private theorem PairIter.exists_limit_read_table_core {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (I : PairIter C B f δ) {n : ℕ} (hn : 0 < n) (hMW₀ : M.carrier ⊆ W₀)
    {f_base f_coord : ZFSet.{u}}
    (hfb_m : f_base ∈ W₀)
    (hfb_f : ZFSet.IsFunc B.P (powersetIn W₀ (codeBase (zfNat n))) f_base)
    (hfb_ev : ∀ a ∈ B.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_base a) A)
    (hfc_m : f_coord ∈ W₀)
    (hfc_f : ZFSet.IsFunc I.poset.P (powersetIn W₀ (codeBase (zfNat n))) f_coord)
    (hfc_ev : ∀ q ∈ I.poset.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_coord q) A)
    (hcuts : ∀ {G : Set ZFSet.{u}}, IsGeneric I.poset G →
      ∀ {a u : ZFSet.{u}}, a ∈ B.P → u ∈ C.pool δ →
        (ZFSet.pair a u ∈ G ↔
          ZFSet.pair a ∅ ∈ G ∧ ∀ j ∈ dom u, ZFSet.pair a (restrict u (insert j j)) ∈ G)) :
    ∃ f_read ∈ W₀,
      ZFSet.IsFunc I.poset.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ I.poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      ∀ G, ∀ hG : IsGeneric I.poset G,
        W₀ ⊆ (M.extend I.poset hG).carrier →
        ∀ z ∈ tuples (M.extend I.poset hG).carrier
          (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n),
        (∀ a ∈ B.P, ZFSet.pair a ∅ ∈ G ↔
          evalCodeOn (M.extend I.poset hG).carrier n (apply f_base a) z) →
        (∀ a ∈ B.P, ∀ u ∈ C.pool δ, ∀ j ∈ dom u,
          ZFSet.pair a (restrict u (insert j j)) ∈ G ↔
            evalCodeOn (M.extend I.poset hG).carrier n
              (apply f_coord (ZFSet.pair a (restrict u (insert j j)))) z) →
        ∀ q ∈ I.poset.P,
          q ∈ G ↔ evalCodeOn (M.extend I.poset hG).carrier n (apply f_read q) z := by
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hcb : codeBase.{u} (zfNat n) ∈ W₀ := codeBase_mem_lrt W₀ n
  have hpcb : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have htop_m : topCode W₀ n ∈ W₀ := topCode_mem n
  have htop_ev : HasEval W₀ (cantorRealsIn W₀) (zfNat n) (topCode W₀ n)
      (tuples W₀ (cantorRealsIn W₀) (zfNat n)) := hasEval_topCode cantorRealsIn_mem hn
  have htop_p : topCode W₀ n ∈ powersetIn W₀ (codeBase (zfNat n)) :=
    (mem_powersetIn hcb).mpr ⟨htop_m, htop_ev.1⟩
  have hBP : B.P ∈ W₀ := hMW₀ B.P_mem
  have hPδ : C.pool δ ∈ W₀ := hMW₀ (C.pool_mem I.mem)
  have hic_d := def_eq_interCode_lrt W₀ n
  let IsPack (a u F : ZFSet.{u}) : Prop :=
    ∃ e ∈ W₀, IsInjection (dom u) ZFSet.omega.{u} e ∧
      ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) F ∧
      apply F (zfNat 0) = apply f_base a ∧
      ∀ k ∈ ZFSet.omega.{u}, k ≠ zfNat 0 →
        ((∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e) →
          ∀ j ∈ dom u, ∀ m ∈ ZFSet.omega.{u}, k = insert m m → ZFSet.pair j m ∈ e →
            apply F k = apply f_coord (ZFSet.pair a (restrict u (insert j j)))) ∧
        ((¬ ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e) →
          apply F k = topCode W₀ n)
  have hdef_pack : Definable3 W₀ fun a u F ↦ IsPack a u F := by
    have _ := hfb_m; have _ := hfc_m; have _ := htop_m; have _ := hpcb
    unfold IsPack IsInjection
    zfdef [def_app, app_mem]
  have hdef_rel : Definable2 W₀ fun q D ↦
      ∃ a ∈ B.P, ∃ u ∈ C.pool δ, q = ZFSet.pair a u ∧
        ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))),
          IsPack a u F ∧
          ((∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ D = interCode W₀ n F) := by
    have _ := powersetIn_mem (prod_mem hω hpcb)
    zfdef [hdef_pack, hic_d]
  have hbuild_pack : ∀ a ∈ B.P, ∀ u ∈ C.pool δ,
      ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))),
        IsPack a u F ∧ ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := by
    intro a ha u hu
    have huv := mem_pool.mp hu
    obtain ⟨e, heM, he_inj⟩ := huv.countable
    have heW : e ∈ W₀ := hMW₀ heM
    have hum : u ∈ W₀ := hMW₀ huv.mem
    have ham : a ∈ W₀ := hMW₀ (TransitiveModel.trans B.P_mem ha)
    let P_F : ZFSet.{u} → ZFSet.{u} → Prop := fun k D ↦
      (k = zfNat 0 ∧ D = apply f_base a) ∨
      (k ≠ zfNat 0 ∧ ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e ∧
        D = apply f_coord (ZFSet.pair a (restrict u (insert j j)))) ∨
      (k ≠ zfNat 0 ∧ (¬ ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e) ∧
        D = topCode W₀ n)
    have hPF_d : Definable2 W₀ P_F := by
      unfold P_F; zfdef [def_app, app_mem]
    let F := ZFSet.pairSep P_F ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
    have hFm : F ∈ W₀ := pairSep_mem hPF_d hω hpcb
    have hres_p : ∀ j ∈ dom u, ZFSet.pair a (restrict u (insert j j)) ∈ I.poset.P := by
      intro j hj
      have hjδ := huv.bound hj
      have hrv : C.Valid δ (restrict u (insert j j)) :=
        (huv.cut (insert_mem (TransitiveModel.trans I.mem hjδ)
          (TransitiveModel.trans I.mem hjδ))).mono fun k hk ↦
            (ZFSet.mem_insert_iff.mp hk).elim (fun h ↦ h ▸ hjδ)
              (fun h ↦ I.ord.isTransitive j hjδ h)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hrv⟩
    have hsucc_inj : ∀ m₁ m₂ : ZFSet.{u}, m₁ ∈ ZFSet.omega.{u} → m₂ ∈ ZFSet.omega.{u} →
        insert m₁ m₁ = insert m₂ m₂ → m₁ = m₂ := by
      intro m₁ m₂ hm₁ hm₂ he
      obtain ⟨r₁, rfl⟩ := mem_omega_iff.mp hm₁
      obtain ⟨r₂, rfl⟩ := mem_omega_iff.mp hm₂
      have := zfNat_injective (show zfNat (r₁ + 1) = zfNat (r₂ + 1) from he)
      exact congrArg zfNat (by omega)
    have hPF_uniq : ∀ k D₁ D₂, P_F k D₁ → P_F k D₂ → D₁ = D₂ := by
      intro k D₁ D₂ h1 h2
      rcases h1 with ⟨rfl, rfl⟩ | ⟨hk1, j₁, hj₁, m₁, hm₁, rfl, hjm₁, rfl⟩ | ⟨hk1, hn1, rfl⟩ <;>
      rcases h2 with ⟨hk2, rfl⟩ | ⟨hk2, j₂, hj₂, m₂, hm₂, heq2, hjm₂, rfl⟩ | ⟨hk2, hn2, rfl⟩
      · rfl
      · exact (hk2 rfl).elim
      · exact (hk2 rfl).elim
      · exact (hk1 hk2).elim
      · have hme := hsucc_inj m₁ m₂ hm₁ hm₂ heq2
        subst hme
        have hje := he_inj.2 j₁ hj₁ j₂ hj₂ m₁ hm₁ hjm₁ hjm₂
        subst hje; rfl
      · exact (hn2 ⟨j₁, hj₁, m₁, hm₁, rfl, hjm₁⟩).elim
      · exact (hk1 hk2).elim
      · exact (hn1 ⟨j₂, hj₂, m₂, hm₂, heq2, hjm₂⟩).elim
      · rfl
    have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) F := by
      refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
      by_cases hk0 : k = zfNat 0
      · exact ⟨apply f_base a, Filling.pair_mem_pairSep.mpr
          ⟨hk, apply_mem_codomain hfb_f ha, .inl ⟨hk0, rfl⟩⟩,
          fun D hD ↦ hPF_uniq k D _ (Filling.pair_mem_pairSep.mp hD).2.2 (.inl ⟨hk0, rfl⟩)⟩
      · by_cases hex : ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e
        · obtain ⟨j, hj, m, hm, rfl, hjm⟩ := hex
          have hDp := apply_mem_codomain hfc_f (hres_p j hj)
          exact ⟨apply f_coord (ZFSet.pair a (restrict u (insert j j))),
            Filling.pair_mem_pairSep.mpr ⟨hk, hDp, .inr (.inl ⟨hk0, j, hj, m, hm, rfl, hjm, rfl⟩)⟩,
            fun D hD ↦ hPF_uniq _ D _ (Filling.pair_mem_pairSep.mp hD).2.2
              (.inr (.inl ⟨hk0, j, hj, m, hm, rfl, hjm, rfl⟩))⟩
        · exact ⟨topCode W₀ n, Filling.pair_mem_pairSep.mpr
            ⟨hk, htop_p, .inr (.inr ⟨hk0, hex, rfl⟩)⟩,
            fun D hD ↦ hPF_uniq k D _ (Filling.pair_mem_pairSep.mp hD).2.2
              (.inr (.inr ⟨hk0, hex, rfl⟩))⟩
    have hF0 : apply F (zfNat 0) = apply f_base a :=
      apply_eq_of_mem (isFunction_of_isFunc hFf) (Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega 0, apply_mem_codomain hfb_f ha, .inl ⟨rfl, rfl⟩⟩)
    have hF_hit : ∀ k ∈ ZFSet.omega.{u}, k ≠ zfNat 0 →
        ∀ j ∈ dom u, ∀ m ∈ ZFSet.omega.{u}, k = insert m m → ZFSet.pair j m ∈ e →
        apply F k = apply f_coord (ZFSet.pair a (restrict u (insert j j))) :=
      fun k hk hk0 j hj m hm he hjm ↦ apply_eq_of_mem (isFunction_of_isFunc hFf)
        (Filling.pair_mem_pairSep.mpr ⟨hk, apply_mem_codomain hfc_f (hres_p j hj),
          .inr (.inl ⟨hk0, j, hj, m, hm, he, hjm, rfl⟩)⟩)
    have hF_miss : ∀ k ∈ ZFSet.omega.{u}, k ≠ zfNat 0 →
        (¬ ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e) →
        apply F k = topCode W₀ n :=
      fun k hk hk0 hno ↦ apply_eq_of_mem (isFunction_of_isFunc hFf)
        (Filling.pair_mem_pairSep.mpr ⟨hk, htop_p, .inr (.inr ⟨hk0, hno, rfl⟩)⟩)
    refine ⟨F, (mem_powersetIn (prod_mem hω hpcb)).mpr ⟨hFm, hFf.1⟩,
      ⟨e, heW, he_inj, hFf, hF0,
        fun k hk hk0 ↦ ⟨fun _ j hj m hm he hjm ↦ hF_hit k hk hk0 j hj m hm he hjm,
          hF_miss k hk hk0⟩⟩,
      fun k hk ↦ ((mem_powersetIn hcb).mp (apply_mem_codomain hFf hk)).2⟩
  obtain ⟨f_read, hf_m, hf_f, hf_spec⟩ :=
    exists_selector_of_definable (hMW₀ I.poset.P_mem) hpcb hdef_rel fun q hq ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨F, hFp, hpack, hsub⟩ := hbuild_pack a ha u hu
      have hFm := ((mem_powersetIn (prod_mem hω hpcb)).mp hFp).1
      have hic_m : interCode W₀ n F ∈ W₀ := interCode_mem n hFm fun k hk _ _ hw ↦
        (ZFSet.pair_mem_prod.mp (hsub k hk hw)).1
      have hic_sub : interCode W₀ n F ⊆ codeBase (zfNat n) := mem_negCode_sub_lrt <| by
        intro w hw
        rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
        · exact ZFSet.pair_mem_prod.mpr
            ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
              ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
              ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
        · obtain ⟨_, k, hk, t, ht, y', hy', _, rfl⟩ := ZFSet.mem_sep.mp hsh
          exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht hk, hy'⟩
      exact ⟨interCode W₀ n F, (mem_powersetIn hcb).mpr ⟨hic_m, hic_sub⟩,
        a, ha, u, hu, rfl, F, hFp, hpack, hsub, rfl⟩
  have hpack_ev : ∀ {a u F}, a ∈ B.P → u ∈ C.pool δ → IsPack a u F →
      ∀ k ∈ ZFSet.omega.{u},
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F k) A := by
    intro a u F ha hu ⟨e, _, _, _, hF0, hFrest⟩ k hk
    by_cases hk0 : k = zfNat 0
    · rw [hk0, hF0]; exact hfb_ev a ha
    · by_cases hex : ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e
      · obtain ⟨j, hj, m, hm, he, hjm⟩ := hex
        rw [(hFrest k hk hk0).1 ⟨j, hj, m, hm, he, hjm⟩ j hj m hm he hjm]
        have huv := mem_pool.mp hu
        have hjδ := huv.bound hj
        have hrv : C.Valid δ (restrict u (insert j j)) :=
          (huv.cut (insert_mem (TransitiveModel.trans I.mem hjδ)
            (TransitiveModel.trans I.mem hjδ))).mono fun x hx ↦
              (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hjδ)
                (fun h ↦ I.ord.isTransitive j hjδ h)
        exact hfc_ev _ (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hrv⟩)
      · rw [(hFrest k hk hk0).2 hex]; exact ⟨_, htop_ev.2.2.choose_spec |> fun _ ↦
          tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans hω (zfNat_mem_omega n)), htop_ev⟩
  refine ⟨f_read, hf_m, hf_f, fun q hq ↦ ?_, fun G hG hW₀W z hz hbase hcoord q hq ↦ ?_⟩
  · classical
    obtain ⟨a, ha, u, hu, rfl, F, hFp, hpack, hsub, hCeq⟩ := hf_spec q hq
    rw [hCeq]
    have hFm := ((mem_powersetIn (prod_mem hω hpcb)).mp hFp).1
    let A : ZFSet.{u} → ZFSet.{u} := fun k ↦
      if hk : k ∈ ZFSet.omega.{u} then (hpack_ev ha hu hpack k hk).choose else ∅
    have hev := hasEval_interCode_of_sub (fun _ h ↦ h) hFm hsub (A := A) fun k hk ↦ by
      dsimp only [A]; rw [dite_eq_left hk]; exact (hpack_ev ha hu hpack k hk).choose_spec.2
    have hEm : ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (interCode W₀ n F) B := by
      have ⟨_, _, E, hEm, _, _, _, _, _, _, hAeq⟩ := hev
      exact ⟨_, hAeq ▸ apply_mem hEm (empty_mem W₀), hev⟩
    exact hEm
  · classical
    obtain ⟨a, ha, u, hu, rfl, F, hFp, hpack, hsub, hCeq⟩ := hf_spec q hq
    have hpack' := hpack
    obtain ⟨e, _, he_inj, _, hF0, hFrest⟩ := hpack
    rw [hCeq]
    have hFm := ((mem_powersetIn (prod_mem hω hpcb)).mp hFp).1
    have hlift_ev : ∀ k ∈ ZFSet.omega.{u},
        ∃ AW ∈ (M.extend I.poset hG).carrier,
          HasEval (M.extend I.poset hG).carrier
            (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n) (apply F k) AW := fun k hk ↦
      hasEval_cantor_lift hW₀W (apply_mem hFm (TransitiveModel.trans hω hk))
        (hpack_ev ha hu hpack' k hk).choose_spec.2
    let AW : ZFSet.{u} → ZFSet.{u} := fun k ↦
      if hk : k ∈ ZFSet.omega.{u} then (hlift_ev k hk).choose else ∅
    rw [evalCodeOn_interCode_of_sub hW₀W hFm hsub (A := AW) (fun k hk ↦ by
        dsimp only [AW]; rw [dite_eq_left hk]; exact (hlift_ev k hk).choose_spec.2) hz]
    rw [hcuts hG ha hu]
    constructor
    · rintro ⟨haG, hcuts⟩ k hk
      by_cases hk0 : k = zfNat 0
      · rw [hk0, hF0]; exact (hbase a ha).mp haG
      · by_cases hex : ∃ j ∈ dom u, ∃ m ∈ ZFSet.omega.{u}, k = insert m m ∧ ZFSet.pair j m ∈ e
        · obtain ⟨j, hj, m, hm, he, hjm⟩ := hex
          rw [(hFrest k hk hk0).1 ⟨j, hj, m, hm, he, hjm⟩ j hj m hm he hjm]
          exact (hcoord a ha u hu j hj).mp (hcuts j hj)
        · rw [(hFrest k hk hk0).2 hex]
          have htop_W := hasEval_cantor_lift hW₀W htop_m htop_ev
          have htop_full : HasEval (M.extend I.poset hG).carrier
              (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n) (topCode W₀ n)
              (tuples (M.extend I.poset hG).carrier
                (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n)) := by
            have hev_eq := htop_ev
            obtain ⟨hsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hval⟩ := hev_eq
            have htop_def : ∀ {V₁ : Set ZFSet.{u}} [TransitiveModel V₁],
                topCode V₁ n = negCode (emptyCode V₁ n) := fun {_} _ ↦ rfl
            rw [htop_def]
            have h1 := hasEval_negCode
              (V := (M.extend I.poset hG).carrier)
              (X := cantorRealsIn (M.extend I.poset hG).carrier) cantorRealsIn_mem
              (hasEval_emptyCode (V := (M.extend I.poset hG).carrier)
                (X := cantorRealsIn (M.extend I.poset hG).carrier) cantorRealsIn_mem hn)
            have heq_e : emptyCode W₀ n = emptyCode (M.extend I.poset hG).carrier n := by
              have hcb_w : codeBase.{u} (zfNat n) ∈ (M.extend I.poset hG).carrier :=
                codeBase_mem_lrt _ n
              have hc_s : ∀ (b : ℕ),
                  cylCode 0 0 b ⊆ codeBase (zfNat n) := fun b w hw ↦ by
                rw [cylCode, ZFSet.mem_singleton] at hw; subst hw
                refine ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
                  ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
                  ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hn,
                        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0,
                          zfNat_mem_omega b⟩⟩⟩,
                     zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0,
                     zfNat b, zfNat_mem_omega b, rfl⟩))⟩
              have hc_m : ∀ (b : ℕ), cylCode 0 0 b ∈ W₀ := fun b ↦
                singleton_mem (pair_mem (empty_mem W₀) (pair_mem
                  (TransitiveModel.trans hω (zfNat_mem_omega 2))
                  (pair_mem h0m (pair_mem h0m
                    (TransitiveModel.trans hω (zfNat_mem_omega b))))))
              unfold emptyCode pairInterCode pairUnionCode
              refine congrArg (fun u ↦ negCode (unionCode n u)) (ZFSet.ext fun w ↦ ?_)
              simp only [ZFSet.mem_pairSep]
              refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun C ↦ ?_
              constructor
              · rintro ⟨hCp, heq, hcond⟩
                obtain ⟨hCm, hCs⟩ := (mem_powersetIn hcb).mp hCp
                exact ⟨(mem_powersetIn hcb_w).mpr ⟨hW₀W hCm, hCs⟩, heq, hcond⟩
              · rintro ⟨hCp, heq, hcond⟩
                refine ⟨(mem_powersetIn hcb).mpr ?_, heq, hcond⟩
                rcases hcond with ⟨_, rfl⟩ | ⟨_, rfl⟩
                · exact ⟨negCode_mem (hc_m 0), mem_negCode_sub_lrt (hc_s 0)⟩
                · exact ⟨negCode_mem (hc_m 1), mem_negCode_sub_lrt (hc_s 1)⟩
            have heq_s : tuples (M.extend I.poset hG).carrier
                (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n) \ ∅ =
                tuples (M.extend I.poset hG).carrier
                (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n) := by
              ext x; simp
            rw [heq_s] at h1
            exact heq_e ▸ h1
          exact (evalCodeOn_iff_of_hasEval htop_full).mpr hz
    · intro hall
      refine ⟨(hbase a ha).mpr (by
          have h0 := hall (zfNat 0) (zfNat_mem_omega 0)
          rwa [hF0] at h0), fun j hj ↦ ?_⟩
      obtain ⟨m, hm, _⟩ := he_inj.1.2 j hj
      have hmω : m ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he_inj.1.1 hm)).2
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp hmω
      have hkω : insert (zfNat r) (zfNat r) ∈ ZFSet.omega.{u} := zfNat_mem_omega (r + 1)
      have hk0 : insert (zfNat r) (zfNat r) ≠ zfNat.{u} 0 := by
        intro h; have := zfNat_injective (show zfNat (r + 1) = zfNat 0 from h); omega
      have hval := hall (insert (zfNat r) (zfNat r)) hkω
      rw [(hFrest _ hkω hk0).1 ⟨j, hj, zfNat r, hmω, rfl, hm⟩ j hj (zfNat r) hmω rfl hm] at hval
      exact (hcoord a ha u hu j hj).mpr hval

/-- Unconditional cut-membership characterization for `PairIter`: a condition
`(a, u) ∈ I.poset.P` belongs to a generic `G` iff `(a, ∅) ∈ G` and every
coordinate cut `(a, restrict u (insert j j))` (`j ∈ dom u`) belongs to `G`. -/
theorem PairIter.mem_generic_iff_cuts_uncond (I : PairIter C B f δ)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) {a u : ZFSet.{u}}
    (ha : a ∈ B.P) (hu : u ∈ C.pool δ) :
    ZFSet.pair a u ∈ G ↔
      ZFSet.pair a ∅ ∈ G ∧ ∀ j ∈ dom u, ZFSet.pair a (restrict u (insert j j)) ∈ G := by
  have huv := mem_pool.mp hu
  constructor
  · intro hpG
    refine ⟨hG.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (C.empty_valid δ)⟩)
      (I.le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (C.empty_valid δ), B.le_refl a ha,
        I.extends_of_subset ha huv (C.empty_valid δ) (ZFSet.empty_subset _)⟩),
      fun j hj ↦ ?_⟩
    have hjδ := huv.bound hj
    have hrv : C.Valid δ (restrict u (insert j j)) :=
      (huv.cut (insert_mem (TransitiveModel.trans I.mem hjδ)
        (TransitiveModel.trans I.mem hjδ))).mono fun k hk ↦
          (ZFSet.mem_insert_iff.mp hk).elim (fun h ↦ h ▸ hjδ)
            (fun h ↦ I.ord.isTransitive j hjδ h)
    exact hG.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hrv⟩)
      (I.le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr hrv, B.le_refl a ha,
        I.extends_of_subset ha huv hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩)
  · rintro ⟨h0, hcuts⟩
    refine I.mem_generic_of_coord_tests hG ha hu h0 fun k hk hpk ↦ ?_
    by_cases hkd : k ∈ dom u
    · exact hcuts k hkd
    · have heq : restrict u (insert k k) = restrict u k := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hz, l, hl, y, he⟩ ↦ ?_, fun ⟨hz, l, hl, y, he⟩ ↦
          ⟨hz, l, ZFSet.mem_insert_of_mem _ hl, y, he⟩⟩
        rcases ZFSet.mem_insert_iff.mp hl with rfl | hlk
        · exact (hkd (mem_dom.mpr ⟨y, he ▸ hz⟩)).elim
        · exact ⟨hz, l, hlk, y, he⟩
      rwa [heq]

set_option linter.longDeclaration false in
/-- Build a uniform internal reading table `f_read ∈ W₀` on `I.poset.P` from
a base reading table `f_base` on `B.P` and a single-coordinate reading table
`f_coord` on restrictions `ZFSet.pair a (restrict u (insert j j))`. -/
theorem PairIter.exists_limit_read_table {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (I : PairIter C B f δ) {n : ℕ} (hn : 0 < n) (hMW₀ : M.carrier ⊆ W₀)
    {f_base f_coord : ZFSet.{u}}
    (hfb_m : f_base ∈ W₀)
    (hfb_f : ZFSet.IsFunc B.P (powersetIn W₀ (codeBase (zfNat n))) f_base)
    (hfb_ev : ∀ a ∈ B.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_base a) A)
    (hfc_m : f_coord ∈ W₀)
    (hfc_f : ZFSet.IsFunc I.poset.P (powersetIn W₀ (codeBase (zfNat n))) f_coord)
    (hfc_ev : ∀ q ∈ I.poset.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_coord q) A)
    (hagree_pair : ∀ a ∈ B.P, ∀ u ∈ C.pool δ, ∀ k ∈ dom u,
      ∀ {b v}, b ∈ B.P → v ∈ C.pool δ →
      I.poset.Compat (ZFSet.pair b v) (ZFSet.pair a (restrict u (insert k k))) →
      ∀ x y, ZFSet.pair k x ∈ guide v C.indices →
        ZFSet.pair k y ∈ guide u C.indices → x = y) :
    ∃ f_read ∈ W₀,
      ZFSet.IsFunc I.poset.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ I.poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      ∀ G, ∀ hG : IsGeneric I.poset G,
        W₀ ⊆ (M.extend I.poset hG).carrier →
        ∀ z ∈ tuples (M.extend I.poset hG).carrier
          (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n),
        (∀ a ∈ B.P, ZFSet.pair a ∅ ∈ G ↔
          evalCodeOn (M.extend I.poset hG).carrier n (apply f_base a) z) →
        (∀ a ∈ B.P, ∀ u ∈ C.pool δ, ∀ j ∈ dom u,
          ZFSet.pair a (restrict u (insert j j)) ∈ G ↔
            evalCodeOn (M.extend I.poset hG).carrier n
              (apply f_coord (ZFSet.pair a (restrict u (insert j j)))) z) →
        ∀ q ∈ I.poset.P,
          q ∈ G ↔ evalCodeOn (M.extend I.poset hG).carrier n (apply f_read q) z :=
  I.exists_limit_read_table_core hn hMW₀ hfb_m hfb_f hfb_ev hfc_m hfc_f hfc_ev
    fun {_} hG {a u} ha hu ↦ I.mem_generic_iff_cuts hG ha hu (hagree_pair a ha u hu)

set_option linter.longDeclaration false in
/-- Unconditional version of `PairIter.exists_limit_read_table` (no
`hagree_pair` hypothesis), powered by `LimitCutProofs.mem_generic_of_coord_tests`. -/
theorem PairIter.exists_limit_read_table_uncond {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (I : PairIter C B f δ) {n : ℕ} (hn : 0 < n) (hMW₀ : M.carrier ⊆ W₀)
    {f_base f_coord : ZFSet.{u}}
    (hfb_m : f_base ∈ W₀)
    (hfb_f : ZFSet.IsFunc B.P (powersetIn W₀ (codeBase (zfNat n))) f_base)
    (hfb_ev : ∀ a ∈ B.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_base a) A)
    (hfc_m : f_coord ∈ W₀)
    (hfc_f : ZFSet.IsFunc I.poset.P (powersetIn W₀ (codeBase (zfNat n))) f_coord)
    (hfc_ev : ∀ q ∈ I.poset.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_coord q) A) :
    ∃ f_read ∈ W₀,
      ZFSet.IsFunc I.poset.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ I.poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      ∀ G, ∀ hG : IsGeneric I.poset G,
        W₀ ⊆ (M.extend I.poset hG).carrier →
        ∀ z ∈ tuples (M.extend I.poset hG).carrier
          (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n),
        (∀ a ∈ B.P, ZFSet.pair a ∅ ∈ G ↔
          evalCodeOn (M.extend I.poset hG).carrier n (apply f_base a) z) →
        (∀ a ∈ B.P, ∀ u ∈ C.pool δ, ∀ j ∈ dom u,
          ZFSet.pair a (restrict u (insert j j)) ∈ G ↔
            evalCodeOn (M.extend I.poset hG).carrier n
              (apply f_coord (ZFSet.pair a (restrict u (insert j j)))) z) →
        ∀ q ∈ I.poset.P,
          q ∈ G ↔ evalCodeOn (M.extend I.poset hG).carrier n (apply f_read q) z :=
  I.exists_limit_read_table_core hn hMW₀ hfb_m hfb_f hfb_ev hfc_m hfc_f hfc_ev
    fun {_} hG {_ _} ha hu ↦ I.mem_generic_iff_cuts_uncond hG ha hu

end TopologyByExample.Forcing.CaptureWideModels
