/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanPureK1
public import TopologyByExample.Forcing.Layer015

/-!
# Converting a generic Cantor code into a ground Borel event for `PureK1`

Given a deterministic Cantor code `C ∈ M₀[K₀]` with `HasEval M₀[K₀] (2^ω) k C B`
(`0 < k`), we collapse its evaluation rank into `aleph1In M₀[K₀] = aleph1In M₀`
and build a ground table `E_tab` of `CaptureEvents.Borel F₀.poset X (zfNat k)`
events by internal transfinite recursion on rank using `Layer011.ForcesMem` on
names `C_n, r_n ∈ M₀.carrier` for `C` and its rank function `r_ev`.

At the root `∅`, the resulting ground event `E ∈ M₀.carrier` satisfies:
1. `CaptureEvents.Borel F₀.poset X (zfNat k) E`,
2. `eval (tuples M₀.carrier X (zfNat k)) E K₀ = B ∩ tuples M₀.carrier X (zfNat k)`,
3. `evalCodeOn W_ev k C y ↔ PureK1 M₀.carrier W₁ F₀ X k (branch K₁) E y`
   for any transitive model `W_ev` containing both `W₁` and `M₀[K₀]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration Capture.Trace CaptureEvents CaptureFan

/-! ### 1. Basic helpers -/

private theorem pair_lr_fce {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem empty_mem_finSeqs_fce : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, ZFSet.empty_subset _, fun _ h ↦ by simp [zfNat] at h⟩

private theorem def_fst_snd_fce (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V (fun pr a ↦ a = (unpack pr).1) ∧
    Definable2 V (fun pr b ↦ b = (unpack pr).2) := by
  have h1 : Definable2 V fun pr a ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ a = x) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ a = ∅) := by zfdef
  have h2 : Definable2 V fun pr b ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ b = y) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ b = ∅) := by zfdef
  refine ⟨h1.of_iff fun ρ hρ ↦ ?_, h2.of_iff fun ρ hρ ↦ ?_⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := pair_lr_fce (he ▸ hρ 0)
      exact ⟨fun o ↦ o.elim (fun ⟨_, _, _, _, he', ha⟩ ↦
          ha.trans (ZFSet.pair_inj.mp (he'.symm.trans he)).1)
        (fun ⟨hn, _⟩ ↦ (hn ⟨_, hx, _, hy, he⟩).elim),
        fun ha ↦ .inl ⟨_, hx, _, hy, he, ha⟩⟩
    · have hf : (unpack (ρ 0)).1 = ∅ := congrArg Prod.fst hnp
      dsimp only; rw [hf]
      exact ⟨fun o ↦ o.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
          have hp := congrArg Prod.fst (unpack_pair x y)
          rw [← he, hf] at hp; exact ha.trans hp.symm) And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.fst (unpack_pair x y)
            rw [← he, hf] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := pair_lr_fce (he ▸ hρ 0)
      exact ⟨fun o ↦ o.elim (fun ⟨_, _, _, _, he', hb⟩ ↦
          hb.trans (ZFSet.pair_inj.mp (he'.symm.trans he)).2)
        (fun ⟨hn, _⟩ ↦ (hn ⟨_, hx, _, hy, he⟩).elim),
        fun hb ↦ .inl ⟨_, hx, _, hy, he, hb⟩⟩
    · have hs : (unpack (ρ 0)).2 = ∅ := congrArg Prod.snd hnp
      dsimp only; rw [hs]
      exact ⟨fun o ↦ o.elim (fun ⟨x, _, y, _, he, hb⟩ ↦ by
          have hp := congrArg Prod.snd (unpack_pair x y)
          rw [← he, hs] at hp; exact hb.trans hp.symm) And.right,
        fun hb ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.snd (unpack_pair x y)
            rw [← he, hs] at hp; exact .inl ⟨x, hx, y, hy, he, hb.trans hp⟩
          · exact .inr ⟨hex, hb⟩⟩

private theorem def_cyl_g_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx u : ZFSet.{u}}
    (hTx : Tx ∈ V) (hum : u ∈ V)
    {fC_cyl_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_cyl_p : Definable3 V fC_cyl_p) :
    Definable2 V fun q F ↦ ∀ pr ∈ V, pr ∈ F ↔
      ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧ fC_cyl_p p u q ∧
        ∃ i ∈ V, ∃ jb ∈ V, q = ZFSet.pair i jb ∧
          ∃ j ∈ V, ∃ b ∈ V, jb = ZFSet.pair j b ∧ apply (apply t i) j = b := by
  have _ := hTx; have _ := hum; have _ := P.P_mem
  zfdef [hfC_cyl_p, def_app (V := V), app_mem (V := V)]

private theorem def_uni_g_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx u E_tab : ZFSet.{u}}
    (hTx : Tx ∈ V) (hum : u ∈ V) (hEtm : E_tab ∈ V)
    {fC_uni : ZFSet.{u} → ZFSet.{u} → Prop}
    {fR_sn_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_uni : Definable2 V fC_uni) (hfR_sn_p : Definable3 V fR_sn_p) :
    Definable2 V fun q F ↦ ∀ pr ∈ V, pr ∈ F ↔
      ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧ fC_uni p u ∧
        ∃ m ∈ V, ∃ γ ∈ V, q = ZFSet.pair m γ ∧ fR_sn_p p (snocSeq u m) γ ∧
          ZFSet.pair p t ∈ apply (apply E_tab γ) (snocSeq u m) := by
  have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have _ := hTx; have _ := hum; have _ := hEtm; have _ := P.P_mem
  zfdef [def_snocSeq, hsn, def_app (V := V), app_mem (V := V), hfC_uni, hfR_sn_p]

private theorem def_neg_g_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx f0 u E_tab : ZFSet.{u}}
    (hTx : Tx ∈ V) (hf0 : f0 ∈ V) (hum : u ∈ V) (hEtm : E_tab ∈ V)
    {fC_neg : ZFSet.{u} → ZFSet.{u} → Prop}
    {fR_sn_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_neg : Definable2 V fC_neg) (hfR_sn_p : Definable3 V fR_sn_p) :
    Definable2 V fun γ F ↦ ∀ pr ∈ V, pr ∈ F ↔
      ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
        fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
        ∀ q ∈ P.P, P.Le q p → ZFSet.pair q t ∉ apply (apply E_tab γ) (snocSeq u f0) := by
  have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hle_P := definable_le P
  have _ := hTx; have _ := hf0; have _ := hum; have _ := hEtm; have _ := P.P_mem
  zfdef [def_snocSeq, hsn, def_app (V := V), app_mem (V := V), hfC_neg, hfR_sn_p, hle_P]

private theorem def_pair_mem_set {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}
    (hSm : S ∈ V) : Definable2 V fun a b ↦ ZFSet.pair a b ∈ S := by
  have hdp : Definable3 V fun w a b ↦ w = ZFSet.pair a b :=
    (PureDelta0.isPair 1 2 0).toDefinablePred
  have h := DefinablePred.bex_const (TransitiveModel.trans (M := V)) hSm
    ((hdp.reindex fun | 0 => 0 | 1 => 1 | _ => 2).and (DefinablePred.mem_const hSm 0))
  exact h.of_iff fun _ _ ↦
    ⟨fun ⟨_, _, he, hm⟩ ↦ by dsimp only at he ⊢; exact he ▸ hm,
     fun hm ↦ ⟨_, hm, rfl, hm⟩⟩

private theorem prod_empty_fce (A : ZFSet.{u}) : ZFSet.prod A ∅ = ∅ :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ by
      obtain ⟨_, _, _, hb, _⟩ := ZFSet.mem_prod.mp hz; exact (ZFSet.notMem_empty _ hb).elim,
    fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩

private theorem mem_mask_pair {D T E p t : ZFSet.{u}} :
    ZFSet.pair p t ∈ mask D T E ↔ p ∈ D ∧ t ∈ T ∧ ZFSet.pair p t ∈ E := by
  simp only [mask, ZFSet.mem_inter, ZFSet.pair_mem_prod]; tauto

private theorem def_forcesMem_check {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) {τ : ZFSet.{u}} (hτ : τ ∈ V) :
    Definable2 V fun p x ↦ ForcesMem P p (check P.one x) τ := by
  have hfm := definable3_forcesMem P
  have hck := definable2_check (M := V) P.one_mem
  have hc_m : ∀ x ∈ V, check P.one x ∈ V := fun _ hx ↦ check_mem P.one_mem hx
  have hf2 : Definable2 V fun p c ↦ ForcesMem P p c τ :=
    (((hfm.reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hτ).of_iff fun _ _ ↦ Iff.rfl)
  have h_ex : Definable2 V fun p x ↦ ∃ c ∈ V, c = check P.one x ∧ ForcesMem P p c τ := by
    zfdef [hck, hc_m, hf2]
  exact h_ex.of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, he, hf⟩ ↦ by dsimp only at he ⊢; rwa [← he],
     fun hf ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, hf⟩⟩

/-- Private helper: definability of the one-step code-table relation in any transitive model. -/
private theorem def_etab_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx fk f0 : ZFSet.{u}}
    (hTx : Tx ∈ V) (hfk : fk ∈ V) (hf0 : f0 ∈ V)
    {fC_cyl_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {fC_neg fC_uni : ZFSet.{u} → ZFSet.{u} → Prop}
    {fR_sn_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_cyl_p : Definable3 V fC_cyl_p)
    (hfC_neg : Definable2 V fC_neg)
    (hfC_uni : Definable2 V fC_uni)
    (hfR_sn_p : Definable3 V fR_sn_p) :
    DefinablePred V fun ρ ↦
      ∃ p ∈ P.P, ∃ t ∈ Tx, ρ 0 = ZFSet.pair p t ∧
        ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            fC_cyl_p p (ρ 1) (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
         (∃ γ ∈ ρ 2, fC_neg p (ρ 1) ∧ fR_sn_p p (snocSeq (ρ 1) f0) γ ∧
            ∀ q ∈ P.P, P.Le q p →
              ZFSet.pair q t ∉ apply (apply (ρ 3) γ) (snocSeq (ρ 1) f0)) ∨
         (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ ρ 2, fC_uni p (ρ 1) ∧ fR_sn_p p (snocSeq (ρ 1) m) γ ∧
            ZFSet.pair p t ∈ apply (apply (ρ 3) γ) (snocSeq (ρ 1) m))) := by
  have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hpm : ∀ a ∈ V, ∀ b ∈ V, ZFSet.pair a b ∈ V := fun _ ha _ hb ↦ pair_mem ha hb
  have hle_P := definable_le P
  have _ := hTx; have _ := hfk; have _ := hf0
  have _ := P.P_mem; have _ := omega_mem (M := V)
  zfdef [def_snocSeq, hsn, def_app (V := V), app_mem (V := V), hpm,
    hfC_cyl_p, hfC_neg, hfC_uni, hfR_sn_p, hle_P]

private theorem def_cyl_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx fk u : ZFSet.{u}}
    (hTx : Tx ∈ V) (hfk : fk ∈ V) (hum : u ∈ V)
    {fC_cyl_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_cyl_p : Definable3 V fC_cyl_p) :
    Definable1 V fun F ↦ ∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u},
      ∃ b ∈ ZFSet.omega.{u}, ∀ pr ∈ V, pr ∈ F ↔
        ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
          fC_cyl_p p u (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b := by
  have hpm : ∀ a ∈ V, ∀ b ∈ V, ZFSet.pair a b ∈ V := fun _ ha _ hb ↦ pair_mem ha hb
  have _ := hTx; have _ := hfk; have _ := hum; have _ := P.P_mem; have _ := omega_mem (M := V)
  zfdef [hpm, hfC_cyl_p, def_app (V := V), app_mem (V := V)]

private theorem def_neg_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx f0 u β E_tab : ZFSet.{u}}
    (hTx : Tx ∈ V) (hf0 : f0 ∈ V) (hum : u ∈ V) (hβm : β ∈ V) (hEtm : E_tab ∈ V)
    {fC_neg : ZFSet.{u} → ZFSet.{u} → Prop}
    {fR_sn_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_neg : Definable2 V fC_neg) (hfR_sn_p : Definable3 V fR_sn_p) :
    Definable1 V fun F ↦ ∃ γ ∈ β, ∀ pr ∈ V, pr ∈ F ↔
      ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
        fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
        ∀ q ∈ P.P, P.Le q p → ZFSet.pair q t ∉ apply (apply E_tab γ) (snocSeq u f0) := by
  have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hle_P := definable_le P
  have _ := hTx; have _ := hf0; have _ := hum; have _ := hβm; have _ := hEtm; have _ := P.P_mem
  zfdef [def_snocSeq, hsn, def_app (V := V), app_mem (V := V), hfC_neg, hfR_sn_p, hle_P]

private theorem def_uni_body {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {Tx u β E_tab : ZFSet.{u}}
    (hTx : Tx ∈ V) (hum : u ∈ V) (hβm : β ∈ V) (hEtm : E_tab ∈ V)
    {fC_uni : ZFSet.{u} → ZFSet.{u} → Prop}
    {fR_sn_p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hfC_uni : Definable2 V fC_uni) (hfR_sn_p : Definable3 V fR_sn_p) :
    Definable1 V fun F ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ∀ pr ∈ V, pr ∈ F ↔
      ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
        fC_uni p u ∧ fR_sn_p p (snocSeq u m) γ ∧
        ZFSet.pair p t ∈ apply (apply E_tab γ) (snocSeq u m) := by
  have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have _ := hTx; have _ := hum; have _ := hβm; have _ := hEtm; have _ := P.P_mem
  have _ := omega_mem (M := V)
  zfdef [def_snocSeq, hsn, def_app (V := V), app_mem (V := V), hfC_uni, hfR_sn_p]

private theorem region_forcesMem_check {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) {x τ : ZFSet.{u}} (hx : x ∈ V) (hτ : τ ∈ V) :
    Region P (ZFSet.sep (fun p ↦ ForcesMem P p (check P.one x) τ) P.P) :=
  ⟨sep_mem_of_definable (((def_forcesMem_check P hτ).reindex fun | 0 => 1 | _ => 0).spec hx
      |>.of_iff fun _ _ ↦ Iff.rfl) P.P_mem,
   ZFSet.sep_subset,
   fun {_ _} hqp hp ↦ ZFSet.mem_sep.mpr
     ⟨hqp.mem_left, ForcesMem.mono (ZFSet.mem_sep.mp hp).2 hqp⟩⟩

private theorem region_inter_fce {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {D₁ D₂ : ZFSet.{u}} (h₁ : Region P D₁) (h₂ : Region P D₂) :
    Region P (D₁ ∩ D₂) :=
  ⟨inter_mem h₁.mem h₂.mem, fun _ h ↦ h₁.sub (ZFSet.mem_inter.mp h).1,
   fun {_ _} hqp h ↦ ZFSet.mem_inter.mpr
     ⟨h₁.down hqp (ZFSet.mem_inter.mp h).1, h₂.down hqp (ZFSet.mem_inter.mp h).2⟩⟩

private theorem tag_ne01_fce : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem tag_ne02_fce {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hmem

private theorem tag_ne12_fce {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hmem
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem hit_forcesMem_check_iff {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric P K₀) {x τ : ZFSet.{u}}
    (hx : x ∈ M₀.carrier) (hτ : τ ∈ M₀.carrier) (hτN : IsName P.P τ) :
    (∃ p ∈ K₀, p ∈ ZFSet.sep (fun p ↦ ForcesMem P p (check P.one x) τ) P.P) ↔
      x ∈ val K₀ τ := by
  have ht := truth_mem hK₀ (check_mem P.one_mem hx) hτ
    (isName_check P.one_mem_P x) hτN
  rw [val_check hK₀.one_mem x] at ht
  rw [ht]
  exact exists_congr fun p ↦ ⟨fun ⟨hpK, hpS⟩ ↦ ⟨hpK, (ZFSet.mem_sep.mp hpS).2⟩,
    fun ⟨hpK, hf⟩ ↦ ⟨hpK, ZFSet.mem_sep.mpr ⟨hK₀.subset hpK, hf⟩⟩⟩

private theorem isCountableIn_of_mem_a1 {V : Set ZFSet.{u}} [TransitiveModel V]
    {α : ZFSet.{u}} (hα : α ∈ aleph1In V) : IsCountableIn V α :=
  isCountableIn_of_mem_aleph1In hα

private theorem isCountableIn_prod_fce {V : Set ZFSet.{u}} [TransitiveModel V]
    {A B : ZFSet.{u}} (hAm : A ∈ V) (hBm : B ∈ V)
    (hAc : IsCountableIn V A) (hBc : IsCountableIn V B) :
    IsCountableIn V (ZFSet.prod A B) := by
  obtain ⟨e₁, he₁m, he₁f, he₁i⟩ := hAc
  obtain ⟨e₂, he₂m, he₂f, he₂i⟩ := hBc
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hdef : Definable2 V fun p q ↦ ∃ a ∈ A, ∃ b ∈ B,
      p = ZFSet.pair a b ∧ q = ZFSet.pair (apply e₁ a) (apply e₂ b) := by
    zfdef [def_app (V := V), app_mem (V := V)]
  let F := ZFSet.pairSep (fun p q ↦ ∃ a ∈ A, ∃ b ∈ B,
      p = ZFSet.pair a b ∧ q = ZFSet.pair (apply e₁ a) (apply e₂ b))
      (ZFSet.prod A B) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hFm : F ∈ V := pairSep_mem hdef (prod_mem hAm hBm) (prod_mem hω hω)
  have hFf : ZFSet.IsFunc (ZFSet.prod A B) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) F :=
    ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ⟨ZFSet.pair (apply e₁ a) (apply e₂ b), Filling.pair_mem_pairSep.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr
          ⟨apply_mem_codomain he₁f ha, apply_mem_codomain he₂f hb⟩, a, ha, b, hb, rfl, rfl⟩,
        fun q hq ↦ by
          obtain ⟨a', -, b', -, he, rfl⟩ := (Filling.pair_mem_pairSep.mp hq).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩⟩
  have hFi : HasInjectionIn V (ZFSet.prod A B) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
    ⟨F, hFm, hFf, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ by
      obtain ⟨a₁, ha₁, b₁, hb₁, rfl, hq1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨a₂, ha₂, b₂, hb₂, rfl, hq2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      have ha := he₁i a₁ ha₁ a₂ ha₂ _ (apply_mem_codomain he₁f ha₁)
        (pair_apply_mem (isFunction_of_isFunc he₁f) ((dom_eq_of_isFunc he₁f).symm ▸ ha₁))
        (he1 ▸ pair_apply_mem (isFunction_of_isFunc he₁f) ((dom_eq_of_isFunc he₁f).symm ▸ ha₂))
      have hb := he₂i b₁ hb₁ b₂ hb₂ _ (apply_mem_codomain he₂f hb₁)
        (pair_apply_mem (isFunction_of_isFunc he₂f) ((dom_eq_of_isFunc he₂f).symm ▸ hb₁))
        (he2 ▸ pair_apply_mem (isFunction_of_isFunc he₂f) ((dom_eq_of_isFunc he₂f).symm ▸ hb₂))
      rw [ha, hb]⟩
  exact hasInjectionIn_trans (prod_mem hAm hBm) (prod_mem hω hω) hω hFi
    hasInjectionIn_omega_prod_omega

private theorem borel_empty_fce {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {X : ZFSet.{u}} {k : ℕ} (hX : X ∈ M₀.carrier) :
    CaptureEvents.Borel P X (zfNat k) ∅ :=
  (borel_iff hX (zfNat_mem_omega k)).mpr
    ⟨⟨empty_mem _, ZFSet.empty_subset _, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
     fun G hG ↦ by
       have hsub := subset_genericExtension P hG.one_mem
       have he : eval (tuples M₀.carrier X (zfNat k)) ∅ G = ∅ := ZFSet.ext fun t ↦ by
         simp only [eval, Happens, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
         rintro ⟨_, _, _, h⟩; exact ZFSet.notMem_empty _ h
       rw [he]
       exact (borel_closed (V := (M₀.extend P hG).carrier) (hsub hX)
         (hsub (TransitiveModel.trans (M := M₀.carrier) omega_mem (zfNat_mem_omega k)))).empty⟩

private theorem borel_mask_fce {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {X D E : ZFSet.{u}} {k : ℕ} (hX : X ∈ M₀.carrier)
    (hD : Region P D) (hE : CaptureEvents.Borel P X (zfNat k) E) :
    CaptureEvents.Borel P X (zfNat k) (mask D (tuples M₀.carrier X (zfNat k)) E) := by
  have hkw := zfNat_mem_omega.{u} k
  have hkv : zfNat.{u} k ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) omega_mem hkw
  have hTx := tuples_mem _ hX _ hkv
  exact (borel_iff hX hkw).mpr ⟨mask_code hTx hD hE.toCode, fun G hG ↦ by
    have hsub := subset_genericExtension P hG.one_mem
    by_cases hhit : ∃ p ∈ G, p ∈ D
    · obtain ⟨p, hpG, hpD⟩ := hhit
      have he : eval (tuples M₀.carrier X (zfNat k))
            (mask D (tuples M₀.carrier X (zfNat k)) E) G =
          eval (tuples M₀.carrier X (zfNat k)) E G := ZFSet.ext fun t ↦ by
        simp only [eval, Happens, ZFSet.mem_sep]
        refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
        · rintro ⟨q, hqG, hqt⟩; exact ⟨q, hqG, (at_mask hE.toCode).mp hqt |>.2⟩
        · rintro ⟨q, hqG, hqt⟩
          obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
          exact ⟨r, hrG, (at_mask hE.toCode).mpr ⟨hD.down hrp hpD, hE.toCode.down hrq hqt⟩⟩
      rw [he]; exact ((borel_iff hX hkw).mp hE).2 G hG
    · have he : eval (tuples M₀.carrier X (zfNat k))
            (mask D (tuples M₀.carrier X (zfNat k)) E) G = ∅ := ZFSet.ext fun t ↦ by
        simp only [eval, Happens, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
        rintro ⟨_, p, hpG, hpt⟩; exact hhit ⟨p, hpG, ((at_mask hE.toCode).mp hpt).1⟩
      rw [he]
      exact (borel_closed (V := (M₀.extend P hG).carrier) (hsub hX) (hsub hkv)).empty⟩

private theorem borel_opposite_fce {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {X E : ZFSet.{u}} {k : ℕ} (hX : X ∈ M₀.carrier)
    (hE : CaptureEvents.Borel P X (zfNat k) E) :
    CaptureEvents.Borel P X (zfNat k) (opposite P (tuples M₀.carrier X (zfNat k)) E) := by
  have hkw := zfNat_mem_omega.{u} k
  have hkv : zfNat.{u} k ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) omega_mem hkw
  have hTx := tuples_mem _ hX _ hkv
  exact (borel_iff hX hkw).mpr ⟨opposite_code P hTx hE.toCode.mem, fun G hG ↦ by
    have hsub := subset_genericExtension P hG.one_mem
    have hev_b := ((borel_iff hX hkw).mp hE).2 G hG
    have h_eq : eval (tuples M₀.carrier X (zfNat k))
          (opposite P (tuples M₀.carrier X (zfNat k)) E) G =
        CaptureTraces.neg (tuples M₀.carrier X (zfNat k))
          (eval (tuples M₀.carrier X (zfNat k)) E G) := by
      ext t; simp only [eval, Happens, ZFSet.mem_sep, CaptureTraces.mem_neg]
      refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
      · rintro ⟨p, hpG, hpt⟩ ⟨_, q, hqG, hqt⟩
        obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
        exact (at_opposite.mp hpt).2.2 r (hG.subset hrG) hrp (hE.toCode.down hrq hqt)
      · intro hno
        have htM : t ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) hTx ht
        have hle := definable_le P
        have hpair_t : Definable1 M₀.carrier fun r ↦ ZFSet.pair r t ∈ E :=
          (((def_pair_mem_set hE.toCode.mem).reindex fun | 0 => 1 | _ => 0).spec htM).of_iff
            fun _ _ ↦ Iff.rfl
        have h_inner : Definable2 M₀.carrier fun q p ↦
            P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ ZFSet.pair r t ∈ E :=
          hle.imp (DefinablePred.bex_const (TransitiveModel.trans (M := M₀.carrier)) P.P_mem
            ((hle.reindex fun | 0 => 0 | _ => 1).and (hpair_t.reindex fun _ ↦ 0)))
        have h1 : Definable1 M₀.carrier fun p ↦ CaptureEvents.Forces P E p t :=
          (DefinablePred.ball_const (TransitiveModel.trans (M := M₀.carrier)) P.P_mem
            h_inner).of_iff fun _ _ ↦ Iff.rfl
        have h2 : Definable1 M₀.carrier fun p ↦ Refutes P E p t :=
          (DefinablePred.ball_const (TransitiveModel.trans (M := M₀.carrier)) P.P_mem
            (hle.imp ((hpair_t.reindex fun _ ↦ 0).not))).of_iff fun _ _ ↦ Iff.rfl
        have hd : P.IsDense (ZFSet.sep (fun p ↦ CaptureEvents.Forces P E p t ∨
            Refutes P E p t) P.P) := fun p hp ↦ by
          by_cases hr : Refutes P E p t
          · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hr⟩, P.le_refl p hp⟩
          · unfold Refutes at hr; push Not at hr
            obtain ⟨q, _, hqp, hqt⟩ := hr
            exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left,
              .inl (fun u _ huq ↦ ⟨u, huq.mem_left, P.le_refl u huq.mem_left,
                hE.toCode.down huq hqt⟩)⟩, hqp⟩
        obtain ⟨p, hpG, hpS⟩ := hG.meets_dense _
          (sep_mem_of_definable ((h1.or h2).of_iff fun _ _ ↦ Iff.rfl) P.P_mem) hd
        rcases (ZFSet.mem_sep.mp hpS).2 with hf | hr
        · exact (hno ⟨ht, hf.truth hE.toCode.mem htM hG hpG⟩).elim
        · exact ⟨p, hpG, at_opposite.mpr ⟨hG.subset hpG, ht, hr⟩⟩
    let N := M₀.extend P hG
    have hsubN : M₀.carrier ⊆ N.carrier := hsub
    have hm : eval (tuples M₀.carrier X (zfNat k))
          (opposite P (tuples M₀.carrier X (zfNat k)) E) G ∈ borel N.carrier X (zfNat k) := by
      rw [h_eq, ← tuples_ext hsubN hX hkw]
      exact (borel_closed (V := N.carrier) (hsubN hX) (hsubN hkv)).compl _
        (by rw [tuples_ext hsubN hX hkw]; exact hev_b)
    exact hm⟩

private theorem borel_sUnion_fce {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {X C_fam : ZFSet.{u}} {k : ℕ} (hX : X ∈ M₀.carrier)
    (hCm : C_fam ∈ M₀.carrier) (hCcnt : IsCountableIn M₀.carrier C_fam)
    (hCb : ∀ F ∈ C_fam, CaptureEvents.Borel P X (zfNat k) F) :
    CaptureEvents.Borel P X (zfNat k) (ZFSet.sUnion C_fam) := by
  have hkw := zfNat_mem_omega.{u} k
  have hkv : zfNat.{u} k ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) omega_mem hkw
  have hTx := tuples_mem _ hX _ hkv
  exact (borel_iff hX hkw).mpr
    ⟨⟨sUnion_mem hCm,
      fun pr hpr ↦ by
        obtain ⟨F, hFC, hp⟩ := ZFSet.mem_sUnion.mp hpr
        exact (hCb F hFC).toCode.sub hp,
      fun {p q t} hqp hmem ↦ by
        obtain ⟨F, hFC, hFp⟩ := ZFSet.mem_sUnion.mp hmem
        exact ZFSet.mem_sUnion.mpr ⟨F, hFC, (hCb F hFC).toCode.down hqp hFp⟩⟩,
     fun G hG ↦ by
       let N := M₀.extend P hG
       have hsubN : M₀.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
       have heq : eval (tuples M₀.carrier X (zfNat k)) (ZFSet.sUnion C_fam) G =
           ZFSet.sUnion (ZFSet.sep (fun A ↦
             ∃ F ∈ C_fam, A = eval (tuples M₀.carrier X (zfNat k)) F G)
             (borel N.carrier X (zfNat k))) := by
         ext t; simp only [eval, Happens, ZFSet.mem_sep, ZFSet.mem_sUnion]
         constructor
         · rintro ⟨ht, p, hpG, hmem⟩
           obtain ⟨F, hFC, hpt⟩ := ZFSet.mem_sUnion.mp hmem
           have hFb : eval (tuples M₀.carrier X (zfNat k)) F G ∈ borel N.carrier X (zfNat k) :=
             ((borel_iff hX hkw).mp (hCb F hFC)).2 G hG
           exact ⟨_, ⟨hFb, F, hFC, rfl⟩, by
             simpa only [eval, Happens, ZFSet.mem_sep] using ⟨ht, p, hpG, hpt⟩⟩
         · rintro ⟨A, ⟨_, F, hFC, rfl⟩, hAt⟩
           obtain ⟨ht, p, hpG, hpt⟩ := by simpa only [eval, Happens, ZFSet.mem_sep] using hAt
           exact ⟨ht, p, hpG, ZFSet.mem_sUnion.mpr ⟨F, hFC, hpt⟩⟩
       have hm : eval (tuples M₀.carrier X (zfNat k)) (ZFSet.sUnion C_fam) G ∈
           borel N.carrier X (zfNat k) := by
         rw [heq]
         let Tx := tuples M₀.carrier X (zfNat k)
         let Gm := genericSet P G
         have hGm : Gm ∈ N.carrier := genericSet_mem_genericExtension P hG.toIsFilter
         have hdef_ev : Definable2 N.carrier fun F A ↦ A = eval Tx F G := by
           have _ : Tx ∈ N.carrier := hsubN hTx
           have _ : Gm ∈ N.carrier := hGm
           have h : Definable2 N.carrier fun F A ↦
               ∀ t ∈ N.carrier, t ∈ A ↔ t ∈ Tx ∧ ∃ p ∈ Gm, ZFSet.pair p t ∈ F := by zfdef
           exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun t ↦ by
               by_cases ht : t ∈ N.carrier
               · exact (hall t ht).trans (by
                   rw [eval, ZFSet.mem_sep]; exact and_congr_right fun _ ↦
                     exists_congr fun p ↦ by rw [mem_genericSet hG.subset]; rfl)
               · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (M := N.carrier) (hρ 1) h1)).elim,
                   fun h1 ↦ (ht (TransitiveModel.trans (M := N.carrier) (hsubN hTx)
                     (ZFSet.mem_sep.mp h1).1)).elim⟩,
             fun he t _ ↦ by
               rw [he, eval, ZFSet.mem_sep]; exact and_congr_right fun _ ↦
                 exists_congr fun p ↦ by rw [mem_genericSet hG.subset]; rfl⟩
         obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable (M := N.carrier) (hsubN hCm)
           (borel_mem _ (hsubN hX) _ (hsubN hkv)) hdef_ev
           (fun F hFC ↦ ⟨_, ((borel_iff hX hkw).mp (hCb F hFC)).2 G hG, rfl⟩)
         have hFam_eq : ZFSet.sep (fun A ↦ ∃ F ∈ C_fam, A = eval Tx F G)
             (borel N.carrier X (zfNat k)) = ran g := by
           ext A; simp only [ZFSet.mem_sep, mem_ran]; constructor
           · rintro ⟨_, F, hFC, rfl⟩
             exact ⟨F, hgr F hFC ▸ pair_apply_mem (isFunction_of_isFunc hgf)
               ((dom_eq_of_isFunc hgf).symm ▸ hFC)⟩
           · rintro ⟨F, hFA⟩
             have hFC : F ∈ C_fam := (ZFSet.pair_mem_prod.mp (hgf.1 hFA)).1
             exact ⟨(ZFSet.pair_mem_prod.mp (hgf.1 hFA)).2, F, hFC,
               (apply_eq_of_mem (isFunction_of_isFunc hgf) hFA).symm.trans (hgr F hFC)⟩
         rw [hFam_eq]
         have hCcnt' : IsCountableIn N.carrier C_fam :=
           let ⟨e, heM, heI⟩ := hCcnt; ⟨e, hsubN heM, heI⟩
         exact (borel_closed (V := N.carrier) (hsubN hX) (hsubN hkv)).join (ran g) (ran_mem hgm)
           (fun A hA ↦ let ⟨_, hFA⟩ := mem_ran.mp hA; (ZFSet.pair_mem_prod.mp (hgf.1 hFA)).2)
           (countable_range (hsubN hCm) hCcnt' hgm hgf)
       exact hm⟩

private theorem borel_cyl_cantor_fce {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {X i j b : ZFSet.{u}} {k : ℕ} (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hi : i ∈ zfNat.{u} k) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    CaptureEvents.Borel P X (zfNat k)
      (ZFSet.prod P.P (cylSet M₀.carrier X (zfNat k) i j b)) := by
  by_cases hb2 : b ∈ zfNat.{u} 2
  · have hkw := zfNat_mem_omega.{u} k
    have hkv : zfNat.{u} k ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) omega_mem hkw
    have hc_m : cylSet M₀.carrier X (zfNat k) i j b ∈ M₀.carrier :=
      TransitiveModel.trans (M := M₀.carrier) (borel_mem _ hX _ hkv)
        (cylinder_borel hX hkv (cylSet_mem_cylinders hX hkv hi hj hb))
    exact (borel_iff hX hkw).mpr
      ⟨⟨prod_mem P.P_mem hc_m,
        fun pr hpr ↦ by
          obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.mem_sep.mp ht).1⟩,
        fun {p q t} hqp hmem ↦ ZFSet.pair_mem_prod.mpr
          ⟨hqp.mem_left, (ZFSet.pair_mem_prod.mp hmem).2⟩⟩,
       fun G hG ↦ by
         let N := M₀.extend P hG
         have hsub : M₀.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
         have he : eval (tuples M₀.carrier X (zfNat k))
               (ZFSet.prod P.P (cylSet M₀.carrier X (zfNat k) i j b)) G =
             cylSet N.carrier X (zfNat k) i j b := by
           ext t; simp only [eval, Happens, At, cylSet, ZFSet.mem_sep, ZFSet.pair_mem_prod]
           rw [tuples_ext hsub hX hkw]
           constructor
           · rintro ⟨ht, _, _, _, htc⟩; exact ⟨ht, htc.2⟩
           · rintro ⟨ht, heq⟩; exact ⟨ht, P.one, hG.one_mem, P.one_mem_P, ht, heq⟩
         have hm : eval (tuples M₀.carrier X (zfNat k))
               (ZFSet.prod P.P (cylSet M₀.carrier X (zfNat k) i j b)) G ∈
             borel N.carrier X (zfNat k) := by
           rw [he]
           exact cylinder_borel (hsub hX) (hsub hkv)
             (cylSet_mem_cylinders (hsub hX) (hsub hkv) hi hj hb)
         exact hm⟩
  · have hce : cylSet M₀.carrier X (zfNat k) i j b = ∅ := by
      ext t; simp only [cylSet, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨ht, heq⟩
      have htf := (CaptureTraces.mem_tuples hX (zfNat_mem_omega k)).mp ht
      have hti := apply_mem_codomain htf hi
      have hcf := (mem_cantorRealsIn.mp (hXsub hti)).2
      exact hb2 (heq ▸ apply_mem_codomain hcf hj)
    rw [hce, prod_empty_fce]; exact borel_empty_fce hX

private theorem pureK1_empty_false {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {X b₀ y : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    ¬ PureK1 M₀.carrier W₁ F₀ X k b₀ ∅ y := by
  rintro ⟨m₀, hm₀, hall⟩
  obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m₀ hm₀ (fun _ h ↦ h)
  have hnp : ¬ Positive M₀.carrier X (zfNat k) (B ∩ tuples M₀.carrier X (zfNat k)) := by
    rw [hBe]; intro hpos
    obtain ⟨t, -, -, -, htS⟩ := hpos ∅ (empty_mem M₀.carrier) (ZFSet.empty_subset _)
      isCountableIn_empty
    obtain ⟨p, hp, -, hf⟩ := CaptureRank.value_iff.mp (ZFSet.mem_sep.mp htS).2
    obtain ⟨_, -, -, hrt⟩ := hf p hp (F₀.poset.le_refl p hp)
    exact ZFSet.notMem_empty _ hrt
  exact hnonpos C _ hCm (hasEval_trace hX hXsub hCB) hnp hCy

private theorem pureK1_cyl_any {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {X b₀ y : ZFSet.{u}} {k i j b : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hi : i < k) (hbf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b₀)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    PureK1 M₀.carrier W₁ F₀ X k b₀
        (ZFSet.prod F₀.poset.P
          (cylSet M₀.carrier X (zfNat k) (zfNat i) (zfNat j) (zfNat b))) y ↔
      apply (apply y (zfNat i)) (zfNat j) = zfNat b := by
  by_cases hb2 : b < 2
  · exact pureK1_cyl hW₀W₁ hX hXsub hi hb2 hbf hy hnonpos
  · have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
    have hny : apply (apply y (zfNat i)) (zfNat j) ≠ zfNat b := fun heq ↦ by
      have huf := (CaptureTraces.mem_tuples (hW₀W₁ hX) (zfNat_mem_omega k)).mp hy
      have hcf := (mem_cantorRealsIn.mp (hXsub₁ (apply_mem_codomain huf (zfNat_mem_iff.mpr hi)))).2
      have h2 := apply_mem_codomain hcf (zfNat_mem_omega j)
      exact hb2 (zfNat_mem_iff.mp (heq ▸ h2))
    have hce : cylSet M₀.carrier X (zfNat k) (zfNat i) (zfNat j) (zfNat b) = ∅ := by
      ext t; simp only [cylSet, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨ht, heq⟩
      have htf := (CaptureTraces.mem_tuples hX (zfNat_mem_omega k)).mp ht
      have hcf := (mem_cantorRealsIn.mp (hXsub (apply_mem_codomain htf (zfNat_mem_iff.mpr hi)))).2
      have h2 := apply_mem_codomain hcf (zfNat_mem_omega j)
      exact hb2 (zfNat_mem_iff.mp (heq ▸ h2))
    rw [hce, prod_empty_fce]
    exact iff_of_false (pureK1_empty_false hX hXsub hnonpos) hny

private theorem eval_sUnion_events {T C_fam : ZFSet.{u}}
    {G : Set ZFSet.{u}} :
    eval T (ZFSet.sUnion C_fam) G =
      ZFSet.sUnion (ZFSet.sep (fun A ↦ ∃ F ∈ C_fam, A = eval T F G)
        (ZFSet.powerset T)) := by
  ext t; simp only [eval, Happens, ZFSet.mem_sep, ZFSet.mem_sUnion, ZFSet.mem_powerset]
  constructor
  · rintro ⟨ht, p, hpG, hmem⟩
    obtain ⟨F, hFC, hpt⟩ := ZFSet.mem_sUnion.mp hmem
    exact ⟨eval T F G, ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, F, hFC, rfl⟩,
      by simpa only [eval, Happens, ZFSet.mem_sep] using ⟨ht, p, hpG, hpt⟩⟩
  · rintro ⟨_, ⟨_, F, hFC, rfl⟩, hAt⟩
    obtain ⟨ht, p, hpG, hpt⟩ := by simpa only [eval, Happens, ZFSet.mem_sep] using hAt
    exact ⟨ht, p, hpG, ZFSet.mem_sUnion.mpr ⟨F, hFC, hpt⟩⟩

private theorem eval_mask_eq {T D E : ZFSet.{u}} {G : Set ZFSet.{u}}
    {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier} (hG : IsGeneric P G)
    (hD : Region P D) (hE : Code P T E) :
    ((∃ p ∈ G, p ∈ D) → eval T (mask D T E) G = eval T E G) ∧
    ((¬ ∃ p ∈ G, p ∈ D) → eval T (mask D T E) G = ∅) := by
  constructor
  · rintro ⟨p, hpG, hpD⟩; ext t; simp only [eval, Happens, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ⟨fun ⟨q, hqG, hqt⟩ ↦ ⟨q, hqG, ((at_mask hE).mp hqt).2⟩,
      fun ⟨q, hqG, hqt⟩ ↦ by
        obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
        exact ⟨r, hrG, (at_mask hE).mpr ⟨hD.down hrp hpD, hE.down hrq hqt⟩⟩⟩
  · intro hno; ext t; simp only [eval, Happens, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
    rintro ⟨_, p, hpG, hpt⟩; exact hno ⟨p, hpG, ((at_mask hE).mp hpt).1⟩

private theorem eval_opposite_eq {M₀ : CTM.{u}} {P : ForcingPoset M₀.carrier}
    {T E : ZFSet.{u}} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hTm : T ∈ M₀.carrier) (hE : Code P T E) :
    eval T (opposite P T E) G = CaptureTraces.neg T (eval T E G) := by
  ext t; simp only [eval, Happens, ZFSet.mem_sep, CaptureTraces.mem_neg]
  refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
  · rintro ⟨p, hpG, hpt⟩ ⟨_, q, hqG, hqt⟩
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    exact (at_opposite.mp hpt).2.2 r (hG.subset hrG) hrp (hE.down hrq hqt)
  · intro hno
    have htM : t ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) hTm ht
    have hle := definable_le P
    have hpair_t : Definable1 M₀.carrier fun r ↦ ZFSet.pair r t ∈ E :=
      (((def_pair_mem_set hE.mem).reindex fun | 0 => 1 | _ => 0).spec htM).of_iff
        fun _ _ ↦ Iff.rfl
    have h_inner : Definable2 M₀.carrier fun q p ↦
        P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ ZFSet.pair r t ∈ E :=
      hle.imp (DefinablePred.bex_const (TransitiveModel.trans (M := M₀.carrier)) P.P_mem
        ((hle.reindex fun | 0 => 0 | _ => 1).and (hpair_t.reindex fun _ ↦ 0)))
    have h1 : Definable1 M₀.carrier fun p ↦ CaptureEvents.Forces P E p t :=
      (DefinablePred.ball_const (TransitiveModel.trans (M := M₀.carrier)) P.P_mem
        h_inner).of_iff fun _ _ ↦ Iff.rfl
    have h2 : Definable1 M₀.carrier fun p ↦ Refutes P E p t :=
      (DefinablePred.ball_const (TransitiveModel.trans (M := M₀.carrier)) P.P_mem
        (hle.imp ((hpair_t.reindex fun _ ↦ 0).not))).of_iff fun _ _ ↦ Iff.rfl
    have hd : P.IsDense (ZFSet.sep (fun p ↦ CaptureEvents.Forces P E p t ∨
        Refutes P E p t) P.P) := fun p hp ↦ by
      by_cases hr : Refutes P E p t
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hr⟩, P.le_refl p hp⟩
      · unfold Refutes at hr; push Not at hr
        obtain ⟨q, _, hqp, hqt⟩ := hr
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left,
          .inl (fun u _ huq ↦ ⟨u, huq.mem_left, P.le_refl u huq.mem_left,
            hE.down huq hqt⟩)⟩, hqp⟩
    obtain ⟨p, hpG, hpS⟩ := hG.meets_dense _
      (sep_mem_of_definable ((h1.or h2).of_iff fun _ _ ↦ Iff.rfl) P.P_mem) hd
    rcases (ZFSet.mem_sep.mp hpS).2 with hf | hr
    · exact (hno ⟨ht, hf.truth hE.mem htM hG hpG⟩).elim
    · exact ⟨p, hpG, at_opposite.mpr ⟨hG.subset hpG, ht, hr⟩⟩

/-! ### 2. Evaluating a `M₀[K₀]` code in any larger transitive model `W_ev` -/

set_option linter.longDeclaration false in
private theorem exists_eval_in_extension {W₀ W₁ : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W₁] (hsub : W₀ ⊆ W₁)
    {C E α r : ZFSet.{u}} {k : ℕ}
    (hCm : C ∈ W₀) (hCsub : C ⊆ codeBase (zfNat k)) (hdet : IsDetCode C)
    (hαm : α ∈ W₀) (hrm : r ∈ W₀)
    (hce : IsCodeEval W₀ (cantorRealsIn W₀) (zfNat k) C E α r)
    (hd0 : ∅ ∈ dom E) :
    ∃ B' ∈ W₁, HasEval W₁ (cantorRealsIn W₁) (zfNat k) C B' ∧
      ∃ E' ∈ W₁, IsCodeEval W₁ (cantorRealsIn W₁) (zfNat k) C E' α r ∧
        apply E' ∅ = B' := by
  have hkw := zfNat_mem_omega.{u} k
  have hkv : zfNat.{u} k ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem hkw
  have hcr₁ : cantorRealsIn W₁ ∈ W₁ := cantorRealsIn_mem
  have hT₁ : tuples W₁ (cantorRealsIn W₁) (zfNat k) ∈ W₁ := tuples_mem _ hcr₁ _ hkv
  have hPT₁ : powersetIn W₁ (tuples W₁ (cantorRealsIn W₁) (zfNat k)) ∈ W₁ := powersetIn_mem hT₁
  have hdomE : dom E ∈ W₁ := hsub (hce.dom_eq ▸ dom_mem hrm)
  have hB : funsIn W₁ (dom E) (powersetIn W₁ (tuples W₁ (cantorRealsIn W₁) (zfNat k))) ∈ W₁ :=
    funsIn_mem hdomE hPT₁
  have hdef_emp : ZFSet.prod (dom E) {∅} ∈
      funsIn W₁ (dom E) (powersetIn W₁ (tuples W₁ (cantorRealsIn W₁) (zfNat k))) :=
    (mem_funsIn hdomE hPT₁).mpr ⟨prod_mem hdomE (singleton_mem (empty_mem W₁)),
      ⟨fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
          rw [ZFSet.mem_singleton.mp hb]
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn hT₁).mpr
            ⟨empty_mem W₁, ZFSet.empty_subset _⟩⟩,
       fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
         fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩⟩
  have hC₁ : C ∈ W₁ := hsub hCm
  have hα₁ : α ∈ W₁ := hsub hαm
  have hr₁ : r ∈ W₁ := hsub hrm
  have hsn : ∀ a ∈ W₁, ∀ b ∈ W₁, snocSeq a b ∈ W₁ := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have h0₁ : zfNat.{u} 0 ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega 0)
  have h1₁ : zfNat.{u} 1 ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega 1)
  have h2₁ : zfNat.{u} 2 ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega 2)
  have hR_def : Definable3 W₁ fun β prev g ↦
      ∀ s ∈ dom E,
        (apply r s = β →
          ((∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              ∀ t ∈ W₁, t ∈ apply g s ↔
                t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧ apply (apply t i) j = b) ∨
           (ZFSet.pair s (zfNat 0) ∈ C ∧
              ∀ t ∈ W₁, t ∈ apply g s ↔
                t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧
                t ∉ apply (apply prev (apply r (snocSeq s (zfNat 0)))) (snocSeq s (zfNat 0))) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧
              ∀ t ∈ W₁, t ∈ apply g s ↔
                t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧
                ∃ m ∈ ZFSet.omega.{u},
                  t ∈ apply (apply prev (apply r (snocSeq s m))) (snocSeq s m)))) ∧
        (apply r s ≠ β → apply g s = ∅) := by
    zfdef [def_snocSeq, hsn, def_app (V := W₁), app_mem (V := W₁)]
  obtain ⟨T, hTm, hTf, hTr⟩ := exists_recursion_of_definable hα₁ hce.ord hB hdef_emp hR_def
  have hT_sat : ∀ β ∈ α, ∀ s ∈ dom E, apply r s = β →
      (∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
        apply (apply T β) s = cylSet W₁ (cantorRealsIn W₁) (zfNat k) i j b) ∨
      (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ dom E ∧
        apply r (snocSeq s (zfNat 0)) ∈ β ∧
        apply (apply T β) s = CaptureTraces.neg (tuples W₁ (cantorRealsIn W₁) (zfNat k))
          (apply (apply T (apply r (snocSeq s (zfNat 0)))) (snocSeq s (zfNat 0)))) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧
        (∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom E ∧ apply r (snocSeq s m) ∈ β) ∧
        apply (apply T β) s = ZFSet.sep
          (fun t ↦ ∃ m ∈ ZFSet.omega.{u},
            t ∈ apply (apply T (apply r (snocSeq s m))) (snocSeq s m))
          (tuples W₁ (cantorRealsIn W₁) (zfNat k))) := by
    intro β hβ s hs hrb
    have hβm := TransitiveModel.trans (M := W₁) hα₁ hβ
    have hex_g : ∃ g ∈ funsIn W₁ (dom E) (powersetIn W₁
        (tuples W₁ (cantorRealsIn W₁) (zfNat k))),
        ∀ s ∈ dom E,
          (apply r s = β →
            ((∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
                ∀ t ∈ W₁, t ∈ apply g s ↔
                  t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧ apply (apply t i) j = b) ∨
             (ZFSet.pair s (zfNat 0) ∈ C ∧
                ∀ t ∈ W₁, t ∈ apply g s ↔
                  t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧
                  t ∉ apply (apply (restrict T β) (apply r (snocSeq s (zfNat 0))))
                    (snocSeq s (zfNat 0))) ∨
             (ZFSet.pair s (zfNat 1) ∈ C ∧
                ∀ t ∈ W₁, t ∈ apply g s ↔
                  t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧
                  ∃ m ∈ ZFSet.omega.{u},
                    t ∈ apply (apply (restrict T β) (apply r (snocSeq s m))) (snocSeq s m)))) ∧
          (apply r s ≠ β → apply g s = ∅) := by
      have hres_m : restrict T β ∈ W₁ := restrict_mem (M := W₁) hTm hβm
      have hdef_s : Definable2 W₁ fun s A ↦
          (apply r s = β →
            ((∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
                ∀ t ∈ W₁, t ∈ A ↔
                  t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧ apply (apply t i) j = b) ∨
             (ZFSet.pair s (zfNat 0) ∈ C ∧
                ∀ t ∈ W₁, t ∈ A ↔
                  t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧
                  t ∉ apply (apply (restrict T β) (apply r (snocSeq s (zfNat 0))))
                    (snocSeq s (zfNat 0))) ∨
             (ZFSet.pair s (zfNat 1) ∈ C ∧
                ∀ t ∈ W₁, t ∈ A ↔
                  t ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) ∧
                  ∃ m ∈ ZFSet.omega.{u},
                    t ∈ apply (apply (restrict T β) (apply r (snocSeq s m))) (snocSeq s m)))) ∧
          (apply r s ≠ β → A = ∅) := by
        have _ := hres_m; zfdef [def_snocSeq, hsn, def_app (V := W₁), app_mem (V := W₁)]
      obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hdomE hPT₁ hdef_s fun s' hs' ↦ by
        by_cases he : apply r s' = β
        · rcases hce.node s' hs' with ⟨i, hi, j, hj, b, hb, hc, _⟩ |
            ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩
          · refine ⟨cylSet W₁ (cantorRealsIn W₁) (zfNat k) i j b,
              (mem_powersetIn hT₁).mpr ⟨sep_mem_of_definable (by
                have _ : i ∈ W₁ := TransitiveModel.trans (M := W₁) hkv hi
                have _ : j ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem hj
                have _ : b ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem hb
                zfdef [def_app (V := W₁), app_mem (V := W₁)]) hT₁, ZFSet.sep_subset⟩,
              fun _ ↦ .inl ⟨i, hi, j, hj, b, hb, hc, fun _ _ ↦ ZFSet.mem_sep⟩,
              fun hn ↦ (hn he).elim⟩
          · let A := CaptureTraces.neg (tuples W₁ (cantorRealsIn W₁) (zfNat k))
              (apply (apply (restrict T β) (apply r (snocSeq s' (zfNat 0)))) (snocSeq s' (zfNat 0)))
            have hAm : A ∈ W₁ := sep_mem_of_definable (by
              have _ := hres_m; have _ : s' ∈ W₁ := TransitiveModel.trans (M := W₁) hdomE hs'
              zfdef [def_snocSeq, hsn, def_app (V := W₁), app_mem (V := W₁)]) hT₁
            refine ⟨A, (mem_powersetIn hT₁).mpr ⟨hAm, ZFSet.sep_subset⟩,
              fun _ ↦ .inr (.inl ⟨hc, fun _ _ ↦ ZFSet.mem_sep⟩), fun hn ↦ (hn he).elim⟩
          · let A := ZFSet.sep (fun t ↦ ∃ m ∈ ZFSet.omega.{u},
              t ∈ apply (apply (restrict T β) (apply r (snocSeq s' m))) (snocSeq s' m))
              (tuples W₁ (cantorRealsIn W₁) (zfNat k))
            have hAm : A ∈ W₁ := sep_mem_of_definable (by
              have _ := hres_m; have _ : s' ∈ W₁ := TransitiveModel.trans (M := W₁) hdomE hs'
              zfdef [def_snocSeq, hsn, def_app (V := W₁), app_mem (V := W₁)]) hT₁
            refine ⟨A, (mem_powersetIn hT₁).mpr ⟨hAm, ZFSet.sep_subset⟩,
              fun _ ↦ .inr (.inr ⟨hc, fun _ _ ↦ ZFSet.mem_sep⟩), fun hn ↦ (hn he).elim⟩
        · exact ⟨∅, (mem_powersetIn hT₁).mpr ⟨empty_mem W₁, ZFSet.empty_subset _⟩,
            fun he' ↦ (he he').elim, fun _ ↦ rfl⟩
      exact ⟨g, (mem_funsIn hdomE hPT₁).mpr ⟨hgm, hgf⟩, hgr⟩
    have hsat := (hTr β hβ hex_g s hs).1 hrb
    have hg_f := ((mem_funsIn hdomE hPT₁).mp (apply_mem_codomain hTf hβ)).2
    have hgs_m : apply (apply T β) s ∈ W₁ :=
      TransitiveModel.trans (M := W₁) hPT₁ (apply_mem_codomain hg_f hs)
    have heq_prev : ∀ γ ∈ β, apply (restrict T β) γ = apply T γ := fun γ hγ ↦
      apply_restrict (isFunction_of_isFunc hTf)
        ((dom_eq_of_isFunc hTf).symm ▸ hce.ord.isTransitive β hβ hγ) hγ
    rcases hsat with ⟨i, hi, j, hj, b, hb, hc, hiff⟩ | ⟨hc, hiff⟩ | ⟨hc, hiff⟩
    · refine .inl ⟨i, hi, j, hj, b, hb, hc, ZFSet.ext fun t ↦ ?_⟩
      by_cases ht : t ∈ W₁
      · exact (hiff t ht).trans (by rw [cylSet, ZFSet.mem_sep])
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (M := W₁) hgs_m h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans (M := W₁) hT₁ (ZFSet.mem_sep.mp h1).1)).elim⟩
    · rcases hce.node s hs with ⟨_, _, _, _, _, _, hc', _⟩ | ⟨_, hch, hr, _⟩ | ⟨hc', _, _⟩
      · exact (tag_ne02_fce (hdet s _ _ hc hc')).elim
      · refine .inr (.inl ⟨hc, hch, hrb ▸ hr, ZFSet.ext fun t ↦ ?_⟩)
        by_cases ht : t ∈ W₁
        · rw [heq_prev _ (hrb ▸ hr)] at hiff
          exact (hiff t ht).trans (by rw [CaptureTraces.mem_neg])
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (M := W₁) hgs_m h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans (M := W₁) hT₁ (ZFSet.mem_sep.mp h1).1)).elim⟩
      · exact (tag_ne01_fce (hdet s _ _ hc hc')).elim
    · rcases hce.node s hs with ⟨_, _, _, _, _, _, hc', _⟩ | ⟨hc', _, _, _⟩ | ⟨_, hch, _⟩
      · exact (tag_ne12_fce (hdet s _ _ hc hc')).elim
      · exact (tag_ne01_fce (hdet s _ _ hc' hc)).elim
      · refine .inr (.inr ⟨hc, fun m hm ↦ ⟨(hch m hm).1, hrb ▸ (hch m hm).2⟩, ZFSet.ext fun t ↦ ?_⟩)
        by_cases ht : t ∈ W₁
        · have hi' := hiff t ht
          simp only [ZFSet.mem_sep]
          refine hi'.trans (and_congr_right fun _ ↦ exists_congr fun m ↦
            and_congr_right fun hm ↦ ?_)
          rw [heq_prev _ (hrb ▸ (hch m hm).2)]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (M := W₁) hgs_m h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans (M := W₁) hT₁ (ZFSet.mem_sep.mp h1).1)).elim⟩
  -- Flatten `T` along `r` into `E' : dom E → powersetIn W₁ T₁`.
  have hdef_E' : Definable2 W₁ fun s A ↦ A = apply (apply T (apply r s)) s := by
    zfdef [def_app (V := W₁), app_mem (V := W₁)]
  obtain ⟨E', hE'm, hE'f, hE'r⟩ := exists_selector_of_definable hdomE hPT₁ hdef_E' fun s hs ↦
    ⟨_, apply_mem_codomain
      ((mem_funsIn hdomE hPT₁).mp (apply_mem_codomain hTf (hce.rank_mem s hs))).2 hs, rfl⟩
  have hdomE' : dom E' = dom E := dom_eq_of_isFunc hE'f
  have hce' : IsCodeEval W₁ (cantorRealsIn W₁) (zfNat k) C E' α r :=
    ⟨hce.ord, isFunction_of_isFunc hE'f, hce.rFun, hce.dom_eq.trans hdomE'.symm,
     fun s hs ↦ hce.rank_mem s (hdomE' ▸ hs),
     fun s hs ↦ by
       have hsE : s ∈ dom E := hdomE' ▸ hs
       have he := hE'r s hsE
       rw [he]
       rcases hT_sat (apply r s) (hce.rank_mem s hsE) s hsE rfl with
         h1 | ⟨hc, hch, hr, heq⟩ | ⟨hc, hch, heq⟩
       · exact .inl h1
       · refine .inr (.inl ⟨hc, hdomE'.symm ▸ hch, hr, ?_⟩)
         rw [hE'r _ hch]; exact heq
       · refine .inr (.inr ⟨hc, fun m hm ↦ ⟨hdomE'.symm ▸ (hch m hm).1, (hch m hm).2⟩, ?_⟩)
         rw [heq]; ext t; simp only [ZFSet.mem_sep]
         exact and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ by
           rw [hE'r _ (hch m hm).1]⟩
  refine ⟨apply E' ∅, TransitiveModel.trans (M := W₁) hPT₁
    (apply_mem_codomain hE'f hd0),
    ⟨hCsub, hdet, E', hE'm, α, hα₁, r, hr₁, hce', hdomE'.symm ▸ hd0, rfl⟩,
    E', hE'm, hce', rfl⟩

/-! ### 3. Main theorem: `evalCodeOn_iff_pureK1` -/

set_option linter.longDeclaration false in
/-- Name-level version of `evalCodeOn_iff_pureK1`: builds the ground Borel event
table `E_tab ∈ M₀.carrier` purely from the `F₀.poset`-names `(C_n, r_n)` and a
countable ordinal rank bound `α ∈ aleph1In M₀.carrier`, independent of the
generic filters `K₀, K₁`, ambient extensions `W₁, W_ev`, and tuple `y`. -/
theorem evalCodeOn_iff_pureK1_of_names
    {M₀ : CTM.{u}} {F₀ : CaptureFan.System M₀.carrier}
    {X C_n r_n α : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hk : 0 < k) (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hCnm : C_n ∈ M₀.carrier) (hCnN : IsName F₀.poset.P C_n)
    (hrnm : r_n ∈ M₀.carrier) (hrnN : IsName F₀.poset.P r_n)
    (hα_a1 : α ∈ aleph1In M₀.carrier) :
    ∃ E_tab ∈ M₀.carrier,
      (∀ β ∈ insert α α, ∀ u ∈ finSeqs ZFSet.omega.{u},
        apply (apply E_tab β) u ∈ M₀.carrier ∧
        CaptureEvents.Borel F₀.poset X (zfNat k) (apply (apply E_tab β) u)) ∧
      (∀ {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric F₀.poset K₀) {E_ev B : ZFSet.{u}},
        val K₀ C_n ⊆ codeBase (zfNat k) → IsDetCode (val K₀ C_n) →
        E_ev ∈ (M₀.extend F₀.poset hK₀).carrier →
        IsCodeEval (M₀.extend F₀.poset hK₀).carrier
          (cantorRealsIn (M₀.extend F₀.poset hK₀).carrier) (zfNat k)
          (val K₀ C_n) E_ev α (val K₀ r_n) →
        ∅ ∈ dom E_ev → apply E_ev ∅ = B →
        eval (tuples M₀.carrier X (zfNat k))
          (apply (apply E_tab (apply (val K₀ r_n) ∅)) ∅) K₀ =
          B ∩ tuples M₀.carrier X (zfNat k)) ∧
      ∀ {W₁ W_ev : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W_ev]
        {F₁ : CaptureFan.System W₁} {K₀ K₁ : Set ZFSet.{u}}
        (hK₀ : IsGeneric F₀.poset K₀) (_hK₁ : IsGeneric F₁.poset K₁),
        branch K₁ = branch K₀ →
        ∀ {E_ev B y : ZFSet.{u}},
        M₀.carrier ⊆ W₁ → W₁ ⊆ W_ev →
        (M₀.extend F₀.poset hK₀).carrier ⊆ W_ev →
        LargeTransfer M₀.carrier W₁ F₀ F₁ X y k →
        y ∈ tuples W₁ X (zfNat k) →
        (∀ C' D', C' ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C' D' →
          ¬ Positive M₀.carrier X (zfNat k) D' → ¬ evalCodeOn W₁ k C' y) →
        val K₀ C_n ⊆ codeBase (zfNat k) → IsDetCode (val K₀ C_n) →
        E_ev ∈ (M₀.extend F₀.poset hK₀).carrier →
        IsCodeEval (M₀.extend F₀.poset hK₀).carrier
          (cantorRealsIn (M₀.extend F₀.poset hK₀).carrier) (zfNat k)
          (val K₀ C_n) E_ev α (val K₀ r_n) →
        ∅ ∈ dom E_ev → apply E_ev ∅ = B →
        let E := apply (apply E_tab (apply (val K₀ r_n) ∅)) ∅
        eval (tuples M₀.carrier X (zfNat k)) E K₀ = B ∩ tuples M₀.carrier X (zfNat k) ∧
        (evalCodeOn W_ev k (val K₀ C_n) y ↔ PureK1 M₀.carrier W₁ F₀ X k (branch K₁) E y) := by
  let W₀ := M₀.carrier
  let P := F₀.poset
  have hkw := zfNat_mem_omega.{u} k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 2)
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
  have hTx : tuples W₀ X (zfNat k) ∈ W₀ := tuples_mem _ hX _ hkv
  have hPT : powersetIn W₀ (ZFSet.prod P.P (tuples W₀ X (zfNat k))) ∈ W₀ :=
    powersetIn_mem (prod_mem P.P_mem hTx)
  have hαm : α ∈ W₀ := TransitiveModel.trans (M := W₀) aleph1In_mem hα_a1
  have hα_ord : α.IsOrdinal := isOrdinal_aleph1In.mem hα_a1
  -- Shorthand regions from `ForcesMem P p (check P.one x) _`.
  let D_cyl (u i j b : ZFSet.{u}) :=
    ZFSet.sep (fun p ↦ ForcesMem P p
      (check P.one (ZFSet.pair u (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))))) C_n) P.P
  let D_neg (u : ZFSet.{u}) :=
    ZFSet.sep (fun p ↦ ForcesMem P p (check P.one (ZFSet.pair u (zfNat 0))) C_n) P.P
  let D_uni (u : ZFSet.{u}) :=
    ZFSet.sep (fun p ↦ ForcesMem P p (check P.one (ZFSet.pair u (zfNat 1))) C_n) P.P
  let D_rk (u γ : ZFSet.{u}) :=
    ZFSet.sep (fun p ↦ ForcesMem P p (check P.one (ZFSet.pair u γ)) r_n) P.P
  have hDc_reg : ∀ u ∈ W₀, ∀ i ∈ W₀, ∀ j ∈ W₀, ∀ b ∈ W₀, Region P (D_cyl u i j b) :=
    fun u hu i hi j hj b hb ↦ region_forcesMem_check P
      (pair_mem hu (pair_mem h2m (pair_mem hi (pair_mem hj hb)))) hCnm
  have hDn_reg : ∀ u ∈ W₀, Region P (D_neg u) :=
    fun u hu ↦ region_forcesMem_check P (pair_mem hu h0m) hCnm
  have hDu_reg : ∀ u ∈ W₀, Region P (D_uni u) :=
    fun u hu ↦ region_forcesMem_check P (pair_mem hu h1m) hCnm
  have hDr_reg : ∀ u ∈ W₀, ∀ γ ∈ W₀, Region P (D_rk u γ) :=
    fun u hu γ hγ ↦ region_forcesMem_check P (pair_mem hu hγ) hrnm
  -- Step 4: Define `E_tab : insert α α → funsIn W₀ (finSeqs ω) (powersetIn W₀ (P × T))`.
  let A₀ := insert α α
  have hA₀m : A₀ ∈ W₀ := insert_mem hαm hαm
  have hA₀_ord : A₀.IsOrdinal := ZFSet.isOrdinal_succ hα_ord
  have hA₀_a1 : ∀ β ∈ A₀, β ∈ aleph1In W₀ := fun β hβ ↦
    (ZFSet.mem_insert_iff.mp hβ).elim (· ▸ hα_a1) (isOrdinal_aleph1In.isTransitive α hα_a1 ·)
  let B_space := funsIn W₀ (finSeqs ZFSet.omega.{u})
    (powersetIn W₀ (ZFSet.prod P.P (tuples W₀ X (zfNat k))))
  have hBsm : B_space ∈ W₀ := funsIn_mem hfm hPT
  have hb_emp : ZFSet.prod (finSeqs ZFSet.omega.{u}) {∅} ∈ B_space :=
    (mem_funsIn hfm hPT).mpr ⟨prod_mem hfm (singleton_mem (empty_mem W₀)),
      ⟨fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
          rw [ZFSet.mem_singleton.mp hb]
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn (prod_mem P.P_mem hTx)).mpr
            ⟨empty_mem W₀, ZFSet.empty_subset _⟩⟩,
       fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
         fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩⟩
  have hsn : ∀ a ∈ W₀, ∀ b ∈ W₀, snocSeq a b ∈ W₀ := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hfm_C := def_forcesMem_check P hCnm
  have hfm_r := def_forcesMem_check P hrnm
  have hle_P := definable_le P
  have hfm_C_pair : Definable3 W₀ fun p u tag ↦
      ForcesMem P p (check P.one (ZFSet.pair u tag)) C_n := by
    have h1 : Definable3 W₀ fun p u tag ↦
        ∃ w ∈ W₀, w = ZFSet.pair u tag ∧ ForcesMem P p (check P.one w) C_n := by
      have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
      zfdef [hpm, hfm_C]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hw, hf⟩ ↦ by dsimp only at hw ⊢; rwa [← hw],
       fun hf ↦ ⟨_, pair_mem (hρ 1) (hρ 2), rfl, hf⟩⟩
  have hfm_r_pair : Definable3 W₀ fun p u γ ↦
      ForcesMem P p (check P.one (ZFSet.pair u γ)) r_n := by
    have h1 : Definable3 W₀ fun p u γ ↦
        ∃ w ∈ W₀, w = ZFSet.pair u γ ∧ ForcesMem P p (check P.one w) r_n := by
      have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
      zfdef [hpm, hfm_r]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hw, hf⟩ ↦ by dsimp only at hw ⊢; rwa [← hw],
       fun hf ↦ ⟨_, pair_mem (hρ 1) (hρ 2), rfl, hf⟩⟩
  let fC_cyl (p u i j b : ZFSet.{u}) : Prop :=
    ForcesMem P p (check P.one (ZFSet.pair u
      (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))))) C_n
  let fC_cyl_p (p u jb : ZFSet.{u}) : Prop :=
    ForcesMem P p (check P.one (ZFSet.pair u (ZFSet.pair (zfNat 2) jb))) C_n
  have hfC_cyl_p_def : Definable3 W₀ fC_cyl_p := by
    have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
    have h1 : Definable3 W₀ fun p u jb ↦
        ∃ w ∈ W₀, w = ZFSet.pair (zfNat 2) jb ∧
          ForcesMem P p (check P.one (ZFSet.pair u w)) C_n := by
      have _ := h2m; zfdef [hpm, hfm_C_pair]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hw, hf⟩ ↦ by rw [hw] at hf; exact hf,
       fun hf ↦ ⟨_, pair_mem h2m (hρ 2), rfl, hf⟩⟩
  let fC_neg (p u : ZFSet.{u}) : Prop :=
    ForcesMem P p (check P.one (ZFSet.pair u (zfNat 0))) C_n
  let fC_uni (p u : ZFSet.{u}) : Prop :=
    ForcesMem P p (check P.one (ZFSet.pair u (zfNat 1))) C_n
  let fR_sn (p u m γ : ZFSet.{u}) : Prop :=
    ForcesMem P p (check P.one (ZFSet.pair (snocSeq u m) γ)) r_n
  let fR_sn_p (p s γ : ZFSet.{u}) : Prop :=
    ForcesMem P p (check P.one (ZFSet.pair s γ)) r_n
  have hfC_neg_def : Definable2 W₀ fC_neg :=
    ((hfm_C_pair.reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec h0m).reindex
      (fun | 0 => 0 | _ => 1) |>.of_iff fun _ _ ↦ Iff.rfl
  have hfC_uni_def : Definable2 W₀ fC_uni :=
    ((hfm_C_pair.reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec h1m).reindex
      (fun | 0 => 0 | _ => 1) |>.of_iff fun _ _ ↦ Iff.rfl
  have hfR_sn_p_def : Definable3 W₀ fR_sn_p := hfm_r_pair
  have hpm_W₀ : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
  let Tx := tuples W₀ X (zfNat k)
  let fk := zfNat.{u} k
  let f0 := zfNat.{u} 0
  let f1 := zfNat.{u} 1
  have hTx' : Tx ∈ W₀ := hTx
  have hfk' : fk ∈ W₀ := hkv
  have hf0' : f0 ∈ W₀ := h0m
  have hf1' : f1 ∈ W₀ := h1m
  have hω' : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hbody :=
    def_etab_body (P := P) hTx' hfk' hf0' hfC_cyl_p_def hfC_neg_def hfC_uni_def hfR_sn_p_def
  have hR_def : Definable3 W₀ fun β prev g ↦
      ∀ u ∈ finSeqs ZFSet.omega.{u},
        ∀ pr ∈ W₀, pr ∈ apply g u ↔
          ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
            ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                fC_cyl_p p u (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
             (∃ γ ∈ β, fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
                ∀ q ∈ P.P, P.Le q p →
                  ZFSet.pair q t ∉ apply (apply prev γ) (snocSeq u f0)) ∨
             (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, fC_uni p u ∧ fR_sn_p p (snocSeq u m) γ ∧
                ZFSet.pair p t ∈ apply (apply prev γ) (snocSeq u m))) := by
    have _ := hfm
    have hmem_app : Definable3 W₀ fun pr g u ↦ pr ∈ apply g u := by
      zfdef [def_app (V := W₀), app_mem (V := W₀)]
    have h_iff : DefinablePred W₀ fun ρ ↦
        ρ 0 ∈ apply (ρ 4) (ρ 1) ↔
          ∃ p ∈ P.P, ∃ t ∈ Tx, ρ 0 = ZFSet.pair p t ∧
            ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                fC_cyl_p p (ρ 1) (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
             (∃ γ ∈ ρ 2, fC_neg p (ρ 1) ∧ fR_sn_p p (snocSeq (ρ 1) f0) γ ∧
                ∀ q ∈ P.P, P.Le q p →
                  ZFSet.pair q t ∉ apply (apply (ρ 3) γ) (snocSeq (ρ 1) f0)) ∨
             (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ ρ 2, fC_uni p (ρ 1) ∧ fR_sn_p p (snocSeq (ρ 1) m) γ ∧
                ZFSet.pair p t ∈ apply (apply (ρ 3) γ) (snocSeq (ρ 1) m))) :=
      (hmem_app.reindex fun | 0 => 0 | 1 => 4 | _ => 1).iff
        (hbody.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3)
    have h_all_pr : DefinablePred W₀ fun ρ ↦
        ∀ pr ∈ W₀, pr ∈ apply (ρ 3) (ρ 0) ↔
          ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
            ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                fC_cyl_p p (ρ 0) (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
             (∃ γ ∈ ρ 1, fC_neg p (ρ 0) ∧ fR_sn_p p (snocSeq (ρ 0) f0) γ ∧
                ∀ q ∈ P.P, P.Le q p →
                  ZFSet.pair q t ∉ apply (apply (ρ 2) γ) (snocSeq (ρ 0) f0)) ∨
             (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ ρ 1, fC_uni p (ρ 0) ∧ fR_sn_p p (snocSeq (ρ 0) m) γ ∧
                ZFSet.pair p t ∈ apply (apply (ρ 2) γ) (snocSeq (ρ 0) m))) :=
      DefinablePred.all h_iff
    exact (DefinablePred.ball_const (TransitiveModel.trans (M := W₀)) hfm h_all_pr).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨E_tab, hEtm, hEtf, hEtr⟩ := exists_recursion_of_definable hA₀m hA₀_ord hBsm hb_emp hR_def
  have hEt_spec : ∀ β ∈ A₀, ∀ u ∈ finSeqs ZFSet.omega.{u},
      ∀ pr, pr ∈ apply (apply E_tab β) u ↔
        ∃ p ∈ P.P, ∃ t ∈ tuples W₀ X (zfNat k), pr = ZFSet.pair p t ∧
          ((∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              p ∈ D_cyl u i j b ∧ apply (apply t i) j = b) ∨
           (∃ γ ∈ β, p ∈ D_neg u ∧ p ∈ D_rk (snocSeq u (zfNat 0)) γ ∧
              ZFSet.pair p t ∈ opposite P (tuples W₀ X (zfNat k))
                (apply (apply E_tab γ) (snocSeq u (zfNat 0)))) ∨
           (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, p ∈ D_uni u ∧ p ∈ D_rk (snocSeq u m) γ ∧
              ZFSet.pair p t ∈ apply (apply E_tab γ) (snocSeq u m))) := by
    intro β hβ
    have hβm := TransitiveModel.trans (M := W₀) hA₀m hβ
    have hres_m : restrict E_tab β ∈ W₀ := restrict_mem (M := W₀) hEtm hβm
    have hprev_eq : ∀ γ ∈ β, apply (restrict E_tab β) γ = apply E_tab γ := fun γ hγ ↦
      apply_restrict (isFunction_of_isFunc hEtf)
        ((dom_eq_of_isFunc hEtf).symm ▸ hA₀_ord.isTransitive β hβ hγ) hγ
    have hex_g : ∃ g ∈ B_space, ∀ u ∈ finSeqs ZFSet.omega.{u},
        ∀ pr ∈ W₀, pr ∈ apply g u ↔
          ∃ p ∈ P.P, ∃ t ∈ tuples W₀ X (zfNat k), pr = ZFSet.pair p t ∧
            ((∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ForcesMem P p
                  (check P.one (ZFSet.pair u
                    (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))))) C_n ∧
                apply (apply t i) j = b) ∨
             (∃ γ ∈ β,
                ForcesMem P p (check P.one (ZFSet.pair u (zfNat 0))) C_n ∧
                ForcesMem P p (check P.one (ZFSet.pair (snocSeq u (zfNat 0)) γ)) r_n ∧
                ∀ q ∈ P.P, P.Le q p →
                  ZFSet.pair q t ∉ apply (apply (restrict E_tab β) γ) (snocSeq u (zfNat 0))) ∨
             (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β,
                ForcesMem P p (check P.one (ZFSet.pair u (zfNat 1))) C_n ∧
                ForcesMem P p (check P.one (ZFSet.pair (snocSeq u m) γ)) r_n ∧
                ZFSet.pair p t ∈ apply (apply (restrict E_tab β) γ) (snocSeq u m))) := by
      have hdef_u : Definable2 W₀ fun u E ↦
          ∀ pr ∈ W₀, pr ∈ E ↔
            ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
              ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                  fC_cyl_p p u (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
               (∃ γ ∈ β, fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
                  ∀ q ∈ P.P, P.Le q p →
                    ZFSet.pair q t ∉ apply (apply (restrict E_tab β) γ) (snocSeq u f0)) ∨
               (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, fC_uni p u ∧ fR_sn_p p (snocSeq u m) γ ∧
                  ZFSet.pair p t ∈ apply (apply (restrict E_tab β) γ) (snocSeq u m))) := by
        have h_body2 := (hbody.reindex fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0).spec hres_m
        have h_body1 := (h_body2.reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hβm
        have h_iff : DefinablePred W₀ fun ρ ↦
            ρ 0 ∈ ρ 2 ↔
              ∃ p ∈ P.P, ∃ t ∈ Tx, ρ 0 = ZFSet.pair p t ∧
                ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                    fC_cyl_p p (ρ 1) (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
                 (∃ γ ∈ β, fC_neg p (ρ 1) ∧ fR_sn_p p (snocSeq (ρ 1) f0) γ ∧
                    ∀ q ∈ P.P, P.Le q p →
                      ZFSet.pair q t ∉ apply (apply (restrict E_tab β) γ) (snocSeq (ρ 1) f0)) ∨
                 (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, fC_uni p (ρ 1) ∧ fR_sn_p p (snocSeq (ρ 1) m) γ ∧
                    ZFSet.pair p t ∈ apply (apply (restrict E_tab β) γ) (snocSeq (ρ 1) m))) := by
          have h_mem : DefinablePred W₀ fun ρ ↦ ρ 0 ∈ ρ 2 :=
            (PureDelta0.mem 0 2).toDefinablePred
          exact h_mem.iff (h_body1.reindex fun | 0 => 0 | _ => 1)
        exact (DefinablePred.all h_iff).of_iff fun _ _ ↦ Iff.rfl
      obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hfm hPT hdef_u fun u hu ↦ by
        have hdef_pr : Definable1 W₀ fun pr ↦
            ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
              ((∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                  fC_cyl_p p u (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b) ∨
               (∃ γ ∈ β, fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
                  ∀ q ∈ P.P, P.Le q p →
                    ZFSet.pair q t ∉ apply (apply (restrict E_tab β) γ) (snocSeq u f0)) ∨
               (∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, fC_uni p u ∧ fR_sn_p p (snocSeq u m) γ ∧
                  ZFSet.pair p t ∈ apply (apply (restrict E_tab β) γ) (snocSeq u m))) := by
          have hum : u ∈ W₀ := TransitiveModel.trans (M := W₀) hfm hu
          have h_b2 := (hbody.reindex fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0).spec hres_m
          have h_b1 := (h_b2.reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hβm
          have h_b0 := (h_b1.reindex fun | 0 => 1 | _ => 0).spec hum
          exact h_b0.of_iff fun _ _ ↦ Iff.rfl
        exact ⟨_, (mem_powersetIn (prod_mem P.P_mem hTx)).mpr
          ⟨sep_mem_of_definable hdef_pr (prod_mem P.P_mem hTx), ZFSet.sep_subset⟩,
          fun pr _ ↦ ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨p, hp, t, ht, he, _⟩ ↦
            he ▸ ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩)⟩
      exact ⟨g, (mem_funsIn hfm hPT).mpr ⟨hgm, hgf⟩, hgr⟩
    intro u hu pr
    have hsat := hEtr β hβ hex_g u hu
    have hgf := ((mem_funsIn hfm hPT).mp (apply_mem_codomain hEtf hβ)).2
    have hE_m : apply (apply E_tab β) u ∈ W₀ :=
      TransitiveModel.trans (M := W₀) hPT (apply_mem_codomain hgf hu)
    by_cases hpr : pr ∈ W₀
    · refine (hsat pr hpr).trans (exists_congr fun p ↦ and_congr_right fun hp ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦ ?_)
      refine or_congr (exists_congr fun i ↦ and_congr_right fun _ ↦
        exists_congr fun j ↦ and_congr_right fun _ ↦ exists_congr fun b ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦
          ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩) ?_
      refine or_congr (exists_congr fun γ ↦ and_congr_right fun hγ ↦ ?_)
        (exists_congr fun m ↦ and_congr_right fun _ ↦
          exists_congr fun γ ↦ and_congr_right fun hγ ↦ ?_)
      · rw [hprev_eq γ hγ]
        exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨ZFSet.mem_sep.mpr ⟨hp, h1⟩, ZFSet.mem_sep.mpr ⟨hp, h2⟩,
            at_opposite.mpr ⟨hp, ht, h3⟩⟩,
          fun ⟨h1, h2, h3⟩ ↦ ⟨(ZFSet.mem_sep.mp h1).2, (ZFSet.mem_sep.mp h2).2,
            (at_opposite.mp h3).2.2⟩⟩
      · rw [hprev_eq γ hγ]
        exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨ZFSet.mem_sep.mpr ⟨hp, h1⟩, ZFSet.mem_sep.mpr ⟨hp, h2⟩, h3⟩,
          fun ⟨h1, h2, h3⟩ ↦ ⟨(ZFSet.mem_sep.mp h1).2, (ZFSet.mem_sep.mp h2).2, h3⟩⟩
    · exact ⟨fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀) hE_m h1)).elim,
        fun ⟨p, hp, t, ht, he, _⟩ ↦ (hpr (he ▸ pair_mem
          (TransitiveModel.trans (M := W₀) P.P_mem hp)
          (TransitiveModel.trans (M := W₀) hTx ht))).elim⟩
  -- Step 5: Prove `C_fam β u` is countable in `W₀`, represents `apply (apply E_tab β) u`,
  -- and every member (hence `apply (apply E_tab β) u` itself) is `Borel P X (zfNat k)`.
  let famAt (β u : ZFSet.{u}) : ZFSet.{u} :=
    let T := tuples W₀ X (zfNat k)
    let S_cyl := ZFSet.sep (fun F ↦ ∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u},
        ∃ b ∈ ZFSet.omega.{u}, F = mask (D_cyl u i j b) T
          (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b))) (powersetIn W₀ (ZFSet.prod P.P T))
    let S_neg := ZFSet.sep (fun F ↦ ∃ γ ∈ β,
        F = mask (D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ) T
          (opposite P T (apply (apply E_tab γ) (snocSeq u (zfNat 0)))))
        (powersetIn W₀ (ZFSet.prod P.P T))
    let S_uni := ZFSet.sep (fun F ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β,
        F = mask (D_uni u ∩ D_rk (snocSeq u m) γ) T
          (apply (apply E_tab γ) (snocSeq u m)))
        (powersetIn W₀ (ZFSet.prod P.P T))
    S_cyl ∪ (S_neg ∪ S_uni)
  have hfam_sUnion : ∀ β ∈ A₀, ∀ u ∈ finSeqs ZFSet.omega.{u},
      (∀ γ ∈ β, ∀ u' ∈ finSeqs ZFSet.omega.{u},
        CaptureEvents.Borel P X (zfNat k) (apply (apply E_tab γ) u')) →
      apply (apply E_tab β) u = ZFSet.sUnion (famAt β u) := by
    intro β hβ u hu hih
    have hum := TransitiveModel.trans (M := W₀) hfm hu
    ext pr; rw [hEt_spec β hβ u hu, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨p, hp, t, ht, rfl, h1 | h2 | h3⟩
      · obtain ⟨i, hi, j, hj, b, hb, hpc, heq⟩ := h1
        have him := TransitiveModel.trans (M := W₀) hkv hi
        have hjm := TransitiveModel.trans (M := W₀) omega_mem hj
        have hbm := TransitiveModel.trans (M := W₀) omega_mem hb
        have hFb := borel_mask_fce hX (hDc_reg u hum i him j hjm b hbm)
          (borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb)
        exact ⟨_, ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
          ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hFb.toCode.mem, hFb.toCode.sub⟩,
            i, hi, j, hj, b, hb, rfl⟩)),
          mem_mask_pair.mpr ⟨hpc, ht, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_sep.mpr ⟨ht, heq⟩⟩⟩⟩
      · obtain ⟨γ, hγ, hpn, hpr, hop⟩ := h2
        have hγm := TransitiveModel.trans (M := W₀) hA₀m (hA₀_ord.isTransitive β hβ hγ)
        have hsm := snocSeq_mem hum h0m
        have hDm := region_inter_fce (hDn_reg u hum) (hDr_reg _ hsm γ hγm)
        have hEc := (hih γ hγ _ (snocSeq_mem_finSeqs hu (zfNat_mem_omega 0))).toCode
        have hMc := mask_code hTx hDm (opposite_code P hTx hEc.mem)
        exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
          ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hMc.mem, hMc.sub⟩, γ, hγ, rfl⟩)))),
          mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr ⟨hpn, hpr⟩, ht, hop⟩⟩
      · obtain ⟨m, hm, γ, hγ, hpu, hpr, hmem⟩ := h3
        have hγm := TransitiveModel.trans (M := W₀) hA₀m (hA₀_ord.isTransitive β hβ hγ)
        have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
        have hDm := region_inter_fce (hDu_reg u hum) (hDr_reg _ hsm γ hγm)
        have hMc := mask_code hTx hDm (hih γ hγ _ (snocSeq_mem_finSeqs hu hm)).toCode
        exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hMc.mem, hMc.sub⟩, m, hm, γ, hγ, rfl⟩)))),
          mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr ⟨hpu, hpr⟩, ht, hmem⟩⟩
    · rintro ⟨F, hF, hprF⟩
      rcases ZFSet.mem_union.mp hF with h1 | h23
      · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h1
        have hsub' := (mask_code hTx (hDc_reg u hum i
          (TransitiveModel.trans (M := W₀) hkv hi) j
          (TransitiveModel.trans (M := W₀) omega_mem hj) b
          (TransitiveModel.trans (M := W₀) omega_mem hb))
          (borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb).toCode).sub hprF
        obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hsub'
        obtain ⟨hpc, ht, hpt⟩ := mem_mask_pair.mp hprF
        exact ⟨p, hp, t, ht, rfl, .inl ⟨i, hi, j, hj, b, hb, hpc,
          (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp hpt).2).2⟩⟩
      · rcases ZFSet.mem_union.mp h23 with h2 | h3
        · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hprF).1
          obtain ⟨hp_in, ht, hop⟩ := mem_mask_pair.mp hprF
          obtain ⟨hpn, hpr⟩ := ZFSet.mem_inter.mp hp_in
          exact ⟨p, (hDn_reg u hum).sub hpn, t, ht, rfl, .inr (.inl ⟨γ, hγ, hpn, hpr, hop⟩)⟩
        · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
          obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hprF).1
          obtain ⟨hp_in, ht, hmem⟩ := mem_mask_pair.mp hprF
          obtain ⟨hpu, hpr⟩ := ZFSet.mem_inter.mp hp_in
          exact ⟨p, (hDu_reg u hum).sub hpu, t, ht, rfl,
            .inr (.inr ⟨m, hm, γ, hγ, hpu, hpr, hmem⟩)⟩
  -- Helper: `famAt β u` is in `W₀`, countable in `W₀`, and every member is Borel.
  have hfam_props : ∀ β ∈ A₀, ∀ u ∈ finSeqs ZFSet.omega.{u},
      (∀ γ ∈ β, ∀ u' ∈ finSeqs ZFSet.omega.{u},
        CaptureEvents.Borel P X (zfNat k) (apply (apply E_tab γ) u')) →
      famAt β u ∈ W₀ ∧ IsCountableIn W₀ (famAt β u) ∧
        ∀ F ∈ famAt β u, CaptureEvents.Borel P X (zfNat k) F := by
    intro β hβ u hu hih
    have hum := TransitiveModel.trans (M := W₀) hfm hu
    have hβm := TransitiveModel.trans (M := W₀) hA₀m hβ
    have hβc : IsCountableIn W₀ β := isCountableIn_of_mem_a1 (hA₀_a1 β hβ)
    let T := tuples W₀ X (zfNat k)
    let S_cyl := ZFSet.sep (fun F ↦ ∃ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega.{u},
        ∃ b ∈ ZFSet.omega.{u}, F = mask (D_cyl u i j b) T
          (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b))) (powersetIn W₀ (ZFSet.prod P.P T))
    let S_neg := ZFSet.sep (fun F ↦ ∃ γ ∈ β,
        F = mask (D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ) T
          (opposite P T (apply (apply E_tab γ) (snocSeq u (zfNat 0)))))
        (powersetIn W₀ (ZFSet.prod P.P T))
    let S_uni := ZFSet.sep (fun F ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β,
        F = mask (D_uni u ∩ D_rk (snocSeq u m) γ) T
          (apply (apply E_tab γ) (snocSeq u m)))
        (powersetIn W₀ (ZFSet.prod P.P T))
    have hD_cyl_eq : ∀ p i j b, p ∈ D_cyl u i j b ↔
        p ∈ P.P ∧ ForcesMem P p
          (check P.one (ZFSet.pair u
            (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))))) C_n :=
      fun _ _ _ _ ↦ ZFSet.mem_sep
    have hS_cyl_m : S_cyl ∈ W₀ := sep_mem_of_definable (by
      have h1 : Definable1 W₀ fun F ↦ ∃ i ∈ fk, ∃ j ∈ ZFSet.omega.{u},
          ∃ b ∈ ZFSet.omega.{u}, ∀ pr ∈ W₀, pr ∈ F ↔
            ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
              fC_cyl_p p u (ZFSet.pair i (ZFSet.pair j b)) ∧ apply (apply t i) j = b :=
        def_cyl_body hTx' hfk' hum hfC_cyl_p_def
      exact h1.of_iff fun ρ hρ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦ exists_congr fun b ↦
        and_congr_right fun hb ↦ by
          have him := TransitiveModel.trans (M := W₀) hkv hi
          have hjm := TransitiveModel.trans (M := W₀) omega_mem hj
          have hbm := TransitiveModel.trans (M := W₀) omega_mem hb
          let F₀' := mask (D_cyl u i j b) T (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b))
          have hF₀m : F₀' ∈ W₀ := (borel_mask_fce hX (hDc_reg u hum i him j hjm b hbm)
            (borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb)).toCode.mem
          constructor
          · intro hall; refine ZFSet.ext fun pr ↦ ?_
            by_cases hpr : pr ∈ W₀
            · refine (hall pr hpr).trans ?_
              constructor
              · rintro ⟨p, hp, t, ht, rfl, hf, heq⟩
                exact mem_mask_pair.mpr ⟨ZFSet.mem_sep.mpr ⟨hp, hf⟩, ht,
                  ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_sep.mpr ⟨ht, heq⟩⟩⟩
              · intro hmem
                obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hmem).1
                obtain ⟨hpc, ht, hpt⟩ := mem_mask_pair.mp hmem
                exact ⟨p, (ZFSet.mem_sep.mp hpc).1, t, ht, rfl, (ZFSet.mem_sep.mp hpc).2,
                  (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp hpt).2).2⟩
            · exact ⟨fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀) (hρ 0) h1)).elim,
                fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀) hF₀m h1)).elim⟩
          · intro he pr _
            rw [he]; constructor
            · intro hmem
              obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hmem).1
              obtain ⟨hpc, ht, hpt⟩ := mem_mask_pair.mp hmem
              exact ⟨p, (ZFSet.mem_sep.mp hpc).1, t, ht, rfl, (ZFSet.mem_sep.mp hpc).2,
                (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp hpt).2).2⟩
            · rintro ⟨p, hp, t, ht, rfl, hf, heq⟩
              exact mem_mask_pair.mpr ⟨ZFSet.mem_sep.mpr ⟨hp, hf⟩, ht,
                ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_sep.mpr ⟨ht, heq⟩⟩⟩) hPT
    have hS_neg_m : S_neg ∈ W₀ := sep_mem_of_definable (by
      have h1 : Definable1 W₀ fun F ↦ ∃ γ ∈ β, ∀ pr ∈ W₀, pr ∈ F ↔
          ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
            fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
            ∀ q ∈ P.P, P.Le q p →
              ZFSet.pair q t ∉ apply (apply E_tab γ) (snocSeq u f0) :=
        def_neg_body hTx' hf0' hum hβm hEtm hfC_neg_def hfR_sn_p_def
      exact h1.of_iff fun ρ hρ ↦ exists_congr fun γ ↦ and_congr_right fun hγ ↦ by
        have hγm := TransitiveModel.trans (M := W₀) hβm hγ
        have hsm := snocSeq_mem hum h0m
        have hEc := (hih γ hγ _ (snocSeq_mem_finSeqs hu (zfNat_mem_omega 0))).toCode
        let F₀' := mask (D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ) T
          (opposite P T (apply (apply E_tab γ) (snocSeq u (zfNat 0))))
        have hF₀m : F₀' ∈ W₀ := (mask_code hTx
          (region_inter_fce (hDn_reg u hum) (hDr_reg _ hsm γ hγm))
          (opposite_code P hTx hEc.mem)).mem
        constructor
        · intro hall; refine ZFSet.ext fun pr ↦ ?_
          by_cases hpr : pr ∈ W₀
          · refine (hall pr hpr).trans ?_
            constructor
            · rintro ⟨p, hp, t, ht, rfl, h1', h2', h3'⟩
              exact mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
                ⟨ZFSet.mem_sep.mpr ⟨hp, h1'⟩, ZFSet.mem_sep.mpr ⟨hp, h2'⟩⟩, ht,
                at_opposite.mpr ⟨hp, ht, h3'⟩⟩
            · intro hmem
              obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hmem).1
              obtain ⟨hp_in, ht, h3'⟩ := mem_mask_pair.mp hmem
              obtain ⟨h1', h2'⟩ := ZFSet.mem_inter.mp hp_in
              exact ⟨p, (ZFSet.mem_sep.mp h1').1, t, ht, rfl, (ZFSet.mem_sep.mp h1').2,
                (ZFSet.mem_sep.mp h2').2, (at_opposite.mp h3').2.2⟩
          · exact ⟨fun h1' ↦ (hpr (TransitiveModel.trans (M := W₀) (hρ 0) h1')).elim,
              fun h1' ↦ (hpr (TransitiveModel.trans (M := W₀) hF₀m h1')).elim⟩
        · intro he pr _
          rw [he]; constructor
          · intro hmem
            obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hmem).1
            obtain ⟨hp_in, ht, h3'⟩ := mem_mask_pair.mp hmem
            obtain ⟨h1', h2'⟩ := ZFSet.mem_inter.mp hp_in
            exact ⟨p, (ZFSet.mem_sep.mp h1').1, t, ht, rfl, (ZFSet.mem_sep.mp h1').2,
              (ZFSet.mem_sep.mp h2').2, (at_opposite.mp h3').2.2⟩
          · rintro ⟨p, hp, t, ht, rfl, h1', h2', h3'⟩
            exact mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
              ⟨ZFSet.mem_sep.mpr ⟨hp, h1'⟩, ZFSet.mem_sep.mpr ⟨hp, h2'⟩⟩, ht,
              at_opposite.mpr ⟨hp, ht, h3'⟩⟩) hPT
    have hS_uni_m : S_uni ∈ W₀ := sep_mem_of_definable (by
      have h1 : Definable1 W₀ fun F ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ∀ pr ∈ W₀, pr ∈ F ↔
          ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
            fC_uni p u ∧ fR_sn_p p (snocSeq u m) γ ∧
            ZFSet.pair p t ∈ apply (apply E_tab γ) (snocSeq u m) :=
        def_uni_body hTx' hum hβm hEtm hfC_uni_def hfR_sn_p_def
      exact h1.of_iff fun ρ hρ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦
        exists_congr fun γ ↦ and_congr_right fun hγ ↦ by
        have hγm := TransitiveModel.trans (M := W₀) hβm hγ
        have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
        have hEc := (hih γ hγ _ (snocSeq_mem_finSeqs hu hm)).toCode
        let F₀' := mask (D_uni u ∩ D_rk (snocSeq u m) γ) T
          (apply (apply E_tab γ) (snocSeq u m))
        have hF₀m : F₀' ∈ W₀ := (mask_code hTx
          (region_inter_fce (hDu_reg u hum) (hDr_reg _ hsm γ hγm)) hEc).mem
        constructor
        · intro hall; refine ZFSet.ext fun pr ↦ ?_
          by_cases hpr : pr ∈ W₀
          · refine (hall pr hpr).trans ?_
            constructor
            · rintro ⟨p, hp, t, ht, rfl, h1', h2', h3'⟩
              exact mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
                ⟨ZFSet.mem_sep.mpr ⟨hp, h1'⟩, ZFSet.mem_sep.mpr ⟨hp, h2'⟩⟩, ht, h3'⟩
            · intro hmem
              obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hmem).1
              obtain ⟨hp_in, ht, h3'⟩ := mem_mask_pair.mp hmem
              obtain ⟨h1', h2'⟩ := ZFSet.mem_inter.mp hp_in
              exact ⟨p, (ZFSet.mem_sep.mp h1').1, t, ht, rfl, (ZFSet.mem_sep.mp h1').2,
                (ZFSet.mem_sep.mp h2').2, h3'⟩
          · exact ⟨fun h1' ↦ (hpr (TransitiveModel.trans (M := W₀) (hρ 0) h1')).elim,
              fun h1' ↦ (hpr (TransitiveModel.trans (M := W₀) hF₀m h1')).elim⟩
        · intro he pr _
          rw [he]; constructor
          · intro hmem
            obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hmem).1
            obtain ⟨hp_in, ht, h3'⟩ := mem_mask_pair.mp hmem
            obtain ⟨h1', h2'⟩ := ZFSet.mem_inter.mp hp_in
            exact ⟨p, (ZFSet.mem_sep.mp h1').1, t, ht, rfl, (ZFSet.mem_sep.mp h1').2,
              (ZFSet.mem_sep.mp h2').2, h3'⟩
          · rintro ⟨p, hp, t, ht, rfl, h1', h2', h3'⟩
            exact mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
              ⟨ZFSet.mem_sep.mpr ⟨hp, h1'⟩, ZFSet.mem_sep.mpr ⟨hp, h2'⟩⟩, ht, h3'⟩) hPT
    have hcyl_cnt : IsCountableIn W₀ S_cyl := by
      let I₁ := ZFSet.prod (zfNat.{u} k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      have hI₁m : I₁ ∈ W₀ := prod_mem hkv (prod_mem omega_mem omega_mem)
      have hI₁c : IsCountableIn W₀ I₁ :=
        isCountableIn_prod_fce hkv (prod_mem omega_mem omega_mem)
          (isCountableIn_of_subset hkv omega_mem (isOrdinal_omega.isTransitive _ hkw)
            isCountableIn_omega)
          (isCountableIn_prod_fce omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
      have hpr_d := def_fst_snd_fce W₀
      have hdef_g : Definable2 W₀ fun q F ↦
          ∀ pr ∈ W₀, pr ∈ F ↔
            ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧ fC_cyl_p p u q ∧
              ∃ i ∈ W₀, ∃ jb ∈ W₀, q = ZFSet.pair i jb ∧
                ∃ j ∈ W₀, ∃ b ∈ W₀, jb = ZFSet.pair j b ∧ apply (apply t i) j = b :=
        def_cyl_g_body hTx' hum hfC_cyl_p_def
      obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hI₁m hPT hdef_g fun q hq ↦ by
        obtain ⟨i, hi, p2, hp2, rfl⟩ := ZFSet.mem_prod.mp hq
        obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp2
        have him := TransitiveModel.trans (M := W₀) hkv hi
        have hjm := TransitiveModel.trans (M := W₀) omega_mem hj
        have hbm := TransitiveModel.trans (M := W₀) omega_mem hb
        have hFb := borel_mask_fce hX (hDc_reg u hum i him j hjm b hbm)
          (borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb)
        refine ⟨mask (D_cyl u i j b) T (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b)),
          (mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hFb.toCode.mem, hFb.toCode.sub⟩,
          fun pr _ ↦ ?_⟩
        exact ⟨fun hm ↦ by
            obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hm).1
            obtain ⟨hpc, ht, hpt⟩ := mem_mask_pair.mp hm
            exact ⟨p, (ZFSet.mem_sep.mp hpc).1, t, ht, rfl, (ZFSet.mem_sep.mp hpc).2,
              i, him, _, pair_mem hjm hbm, rfl, j, hjm, b, hbm, rfl,
              (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp hpt).2).2⟩,
          fun ⟨p, hp, t, ht, he, hf, i', _, jb', _, hq1, j', _, b', _, hq2, heq⟩ ↦ by
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq2
            exact he ▸ mem_mask_pair.mpr ⟨ZFSet.mem_sep.mpr ⟨hp, hf⟩, ht,
              ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_sep.mpr ⟨ht, heq⟩⟩⟩⟩
      refine isCountableIn_of_subset hS_cyl_m (ran_mem hgm) (fun F hF ↦ ?_)
        (countable_range hI₁m hI₁c hgm hgf)
      obtain ⟨hFp, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp hF
      have him := TransitiveModel.trans (M := W₀) hkv hi
      have hjm := TransitiveModel.trans (M := W₀) omega_mem hj
      have hbm := TransitiveModel.trans (M := W₀) omega_mem hb
      have hq : ZFSet.pair i (ZFSet.pair j b) ∈ I₁ :=
        ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
      have heq_F : apply g (ZFSet.pair i (ZFSet.pair j b)) =
          mask (D_cyl u i j b) T (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b)) := by
        ext pr
        by_cases hpr : pr ∈ W₀
        · exact (hgr _ hq pr hpr).trans
            ⟨fun ⟨p, hp, t, ht, he, hf, i', _, jb', _, hq1, j', _, b', _, hq2, heq⟩ ↦ by
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq1
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq2
                exact he ▸ mem_mask_pair.mpr ⟨ZFSet.mem_sep.mpr ⟨hp, hf⟩, ht,
                  ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_sep.mpr ⟨ht, heq⟩⟩⟩,
             fun hm ↦ by
                obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hm).1
                obtain ⟨hpc, ht, hpt⟩ := mem_mask_pair.mp hm
                exact ⟨p, (ZFSet.mem_sep.mp hpc).1, t, ht, rfl, (ZFSet.mem_sep.mp hpc).2,
                  i, him, _, pair_mem hjm hbm, rfl, j, hjm, b, hbm, rfl,
                  (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp hpt).2).2⟩⟩
        · exact ⟨fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀)
              (TransitiveModel.trans (M := W₀) hPT (apply_mem_codomain hgf hq)) h1)).elim,
            fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀)
              (TransitiveModel.trans (M := W₀) hPT hFp) h1)).elim⟩
      exact mem_ran.mpr ⟨_, heq_F ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ hq)⟩
    have hneg_cnt : IsCountableIn W₀ S_neg := by
      have hdef_g : Definable2 W₀ fun γ F ↦
          ∀ pr ∈ W₀, pr ∈ F ↔
            ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧
              fC_neg p u ∧ fR_sn_p p (snocSeq u f0) γ ∧
              ∀ q ∈ P.P, P.Le q p →
                ZFSet.pair q t ∉ apply (apply E_tab γ) (snocSeq u f0) :=
        def_neg_g_body hTx' hf0' hum hEtm hfC_neg_def hfR_sn_p_def
      obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hβm hPT hdef_g fun γ hγ ↦ by
        have hγm := TransitiveModel.trans (M := W₀) hβm hγ
        have hsm := snocSeq_mem hum h0m
        have hEc := (hih γ hγ _ (snocSeq_mem_finSeqs hu (zfNat_mem_omega 0))).toCode
        have hMc := mask_code hTx (region_inter_fce (hDn_reg u hum) (hDr_reg _ hsm γ hγm))
          (opposite_code P hTx hEc.mem)
        exact ⟨_, (mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hMc.mem, hMc.sub⟩, fun pr _ ↦
          ⟨fun hm ↦ by
              obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hm).1
              obtain ⟨hp_in, ht, h3⟩ := mem_mask_pair.mp hm
              obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hp_in
              exact ⟨p, (ZFSet.mem_sep.mp h1).1, t, ht, rfl, (ZFSet.mem_sep.mp h1).2,
                (ZFSet.mem_sep.mp h2).2, (at_opposite.mp h3).2.2⟩,
           fun ⟨p, hp, t, ht, he, h1, h2, h3⟩ ↦ he ▸
              mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
                ⟨ZFSet.mem_sep.mpr ⟨hp, h1⟩, ZFSet.mem_sep.mpr ⟨hp, h2⟩⟩, ht,
                at_opposite.mpr ⟨hp, ht, h3⟩⟩⟩⟩
      refine isCountableIn_of_subset hS_neg_m (ran_mem hgm) (fun F hF ↦ ?_)
        (countable_range hβm hβc hgm hgf)
      obtain ⟨hFp, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hF
      have heq_F : apply g γ = mask (D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ) T
          (opposite P T (apply (apply E_tab γ) (snocSeq u (zfNat 0)))) := by
        ext pr
        by_cases hpr : pr ∈ W₀
        · exact (hgr γ hγ pr hpr).trans
            ⟨fun ⟨p, hp, t, ht, he, h1, h2, h3⟩ ↦ he ▸
                mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
                  ⟨ZFSet.mem_sep.mpr ⟨hp, h1⟩, ZFSet.mem_sep.mpr ⟨hp, h2⟩⟩, ht,
                  at_opposite.mpr ⟨hp, ht, h3⟩⟩,
             fun hm ↦ by
                obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hm).1
                obtain ⟨hp_in, ht, h3⟩ := mem_mask_pair.mp hm
                obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hp_in
                exact ⟨p, (ZFSet.mem_sep.mp h1).1, t, ht, rfl, (ZFSet.mem_sep.mp h1).2,
                  (ZFSet.mem_sep.mp h2).2, (at_opposite.mp h3).2.2⟩⟩
        · exact ⟨fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀)
              (TransitiveModel.trans (M := W₀) hPT (apply_mem_codomain hgf hγ)) h1)).elim,
            fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀)
              (TransitiveModel.trans (M := W₀) hPT hFp) h1)).elim⟩
      exact mem_ran.mpr ⟨_, heq_F ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ hγ)⟩
    have huni_cnt : IsCountableIn W₀ S_uni := by
      let I₂ := ZFSet.prod ZFSet.omega.{u} β
      have hI₂m : I₂ ∈ W₀ := prod_mem omega_mem hβm
      have hI₂c : IsCountableIn W₀ I₂ :=
        isCountableIn_prod_fce omega_mem hβm isCountableIn_omega hβc
      have hpr_d := def_fst_snd_fce W₀
      have hdef_g : Definable2 W₀ fun q F ↦
          ∀ pr ∈ W₀, pr ∈ F ↔
            ∃ p ∈ P.P, ∃ t ∈ Tx, pr = ZFSet.pair p t ∧ fC_uni p u ∧
              ∃ m ∈ W₀, ∃ γ ∈ W₀, q = ZFSet.pair m γ ∧ fR_sn_p p (snocSeq u m) γ ∧
                ZFSet.pair p t ∈ apply (apply E_tab γ) (snocSeq u m) :=
        def_uni_g_body hTx' hum hEtm hfC_uni_def hfR_sn_p_def
      obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hI₂m hPT hdef_g fun q hq ↦ by
        obtain ⟨m, hm, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hq
        have hmm := TransitiveModel.trans (M := W₀) omega_mem hm
        have hγm := TransitiveModel.trans (M := W₀) hβm hγ
        have hsm := snocSeq_mem hum hmm
        have hEc := (hih γ hγ _ (snocSeq_mem_finSeqs hu hm)).toCode
        have hMc := mask_code hTx (region_inter_fce (hDu_reg u hum) (hDr_reg _ hsm γ hγm)) hEc
        refine ⟨_, (mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hMc.mem, hMc.sub⟩, fun pr _ ↦ ?_⟩
        exact ⟨fun hm' ↦ by
            obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hm').1
            obtain ⟨hp_in, ht, h3⟩ := mem_mask_pair.mp hm'
            obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hp_in
            exact ⟨p, (ZFSet.mem_sep.mp h1).1, t, ht, rfl, (ZFSet.mem_sep.mp h1).2,
              m, hmm, γ, hγm, rfl, (ZFSet.mem_sep.mp h2).2, h3⟩,
          fun ⟨p, hp, t, ht, he, h1, m', _, γ', _, hqe, h2, h3⟩ ↦ by
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqe
            exact he ▸ mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
              ⟨ZFSet.mem_sep.mpr ⟨hp, h1⟩, ZFSet.mem_sep.mpr ⟨hp, h2⟩⟩, ht, h3⟩⟩
      refine isCountableIn_of_subset hS_uni_m (ran_mem hgm) (fun F hF ↦ ?_)
        (countable_range hI₂m hI₂c hgm hgf)
      obtain ⟨hFp, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hF
      have hmm := TransitiveModel.trans (M := W₀) omega_mem hm
      have hγm := TransitiveModel.trans (M := W₀) hβm hγ
      have hq : ZFSet.pair m γ ∈ I₂ := ZFSet.pair_mem_prod.mpr ⟨hm, hγ⟩
      have heq_F : apply g (ZFSet.pair m γ) =
          mask (D_uni u ∩ D_rk (snocSeq u m) γ) T (apply (apply E_tab γ) (snocSeq u m)) := by
        ext pr
        by_cases hpr : pr ∈ W₀
        · exact (hgr _ hq pr hpr).trans
            ⟨fun ⟨p, hp, t, ht, he, h1, m', _, γ', _, hqe, h2, h3⟩ ↦ by
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqe
                exact he ▸ mem_mask_pair.mpr ⟨ZFSet.mem_inter.mpr
                  ⟨ZFSet.mem_sep.mpr ⟨hp, h1⟩, ZFSet.mem_sep.mpr ⟨hp, h2⟩⟩, ht, h3⟩,
             fun hm' ↦ by
                obtain ⟨p, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hm').1
                obtain ⟨hp_in, ht, h3⟩ := mem_mask_pair.mp hm'
                obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hp_in
                exact ⟨p, (ZFSet.mem_sep.mp h1).1, t, ht, rfl, (ZFSet.mem_sep.mp h1).2,
                  m, hmm, γ, hγm, rfl, (ZFSet.mem_sep.mp h2).2, h3⟩⟩
        · exact ⟨fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀)
              (TransitiveModel.trans (M := W₀) hPT (apply_mem_codomain hgf hq)) h1)).elim,
            fun h1 ↦ (hpr (TransitiveModel.trans (M := W₀)
              (TransitiveModel.trans (M := W₀) hPT hFp) h1)).elim⟩
      exact mem_ran.mpr ⟨_, heq_F ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ hq)⟩
    refine ⟨union_mem hS_cyl_m (union_mem hS_neg_m hS_uni_m),
      isCountableIn_union hS_cyl_m (union_mem hS_neg_m hS_uni_m) hcyl_cnt
        (isCountableIn_union hS_neg_m hS_uni_m hneg_cnt huni_cnt),
      fun F hF ↦ ?_⟩
    rcases ZFSet.mem_union.mp hF with h1 | h23
    · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h1
      exact borel_mask_fce hX
        (hDc_reg u hum i (TransitiveModel.trans (M := W₀) hkv hi) j
          (TransitiveModel.trans (M := W₀) omega_mem hj) b
          (TransitiveModel.trans (M := W₀) omega_mem hb))
        (borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb)
    · rcases ZFSet.mem_union.mp h23 with h2 | h3
      · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
        exact borel_mask_fce hX
          (region_inter_fce (hDn_reg u hum) (hDr_reg _ (snocSeq_mem hum h0m) γ
            (TransitiveModel.trans (M := W₀) hβm hγ)))
          (borel_opposite_fce hX (hih γ hγ _ (snocSeq_mem_finSeqs hu (zfNat_mem_omega 0))))
      · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
        exact borel_mask_fce hX
          (region_inter_fce (hDu_reg u hum)
            (hDr_reg _ (snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)) γ
              (TransitiveModel.trans (M := W₀) hβm hγ)))
          (hih γ hγ _ (snocSeq_mem_finSeqs hu hm))
  have hEt_borel : ∀ β ∈ A₀, ∀ u ∈ finSeqs ZFSet.omega.{u},
      CaptureEvents.Borel P X (zfNat k) (apply (apply E_tab β) u) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ u hu
      have hih : ∀ γ ∈ β, ∀ u' ∈ finSeqs ZFSet.omega.{u},
          CaptureEvents.Borel P X (zfNat k) (apply (apply E_tab γ) u') :=
        fun γ hγ ↦ ih γ hγ (hA₀_ord.isTransitive β hβ hγ)
      obtain ⟨hfm', hfc, hfb⟩ := hfam_props β hβ u hu hih
      rw [hfam_sUnion β hβ u hu hih]
      exact borel_sUnion_fce hX hfm' hfc hfb
  have hEt_eval : ∀ {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric P K₀) {E_ev B : ZFSet.{u}},
      val K₀ C_n ⊆ codeBase (zfNat k) → IsDetCode (val K₀ C_n) →
      E_ev ∈ (M₀.extend P hK₀).carrier →
      IsCodeEval (M₀.extend P hK₀).carrier
        (cantorRealsIn (M₀.extend P hK₀).carrier) (zfNat k)
        (val K₀ C_n) E_ev α (val K₀ r_n) →
      ∅ ∈ dom E_ev → apply E_ev ∅ = B →
      eval (tuples W₀ X (zfNat k))
        (apply (apply E_tab (apply (val K₀ r_n) ∅)) ∅) K₀ =
        B ∩ tuples W₀ X (zfNat k) := by
    intro K₀ hK₀ E_ev B hCsub hdet _ hce_ev hd0 hB_eq
    let N₀ := M₀.extend P hK₀
    let C := val K₀ C_n
    let r_ev := val K₀ r_n
    have hsub₀ : W₀ ⊆ N₀.carrier := subset_genericExtension P hK₀.one_mem
    have hDc_hit : ∀ u ∈ W₀, ∀ i ∈ W₀, ∀ j ∈ W₀, ∀ b ∈ W₀,
        (∃ p ∈ K₀, p ∈ D_cyl u i j b) ↔
          ZFSet.pair u (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C :=
      fun u hu i hi j hj b hb ↦ hit_forcesMem_check_iff hK₀
        (pair_mem hu (pair_mem h2m (pair_mem hi (pair_mem hj hb)))) hCnm hCnN
    have hDn_hit : ∀ u ∈ W₀,
        (∃ p ∈ K₀, p ∈ D_neg u) ↔ ZFSet.pair u (zfNat 0) ∈ C :=
      fun u hu ↦ hit_forcesMem_check_iff hK₀ (pair_mem hu h0m) hCnm hCnN
    have hDu_hit : ∀ u ∈ W₀,
        (∃ p ∈ K₀, p ∈ D_uni u) ↔ ZFSet.pair u (zfNat 1) ∈ C :=
      fun u hu ↦ hit_forcesMem_check_iff hK₀ (pair_mem hu h1m) hCnm hCnN
    have hDr_hit : ∀ u ∈ W₀, ∀ γ ∈ W₀,
        (∃ p ∈ K₀, p ∈ D_rk u γ) ↔ ZFSet.pair u γ ∈ r_ev :=
      fun u hu γ hγ ↦ hit_forcesMem_check_iff hK₀ (pair_mem hu hγ) hrnm hrnN
    have hdom_fin : ∀ u ∈ dom E_ev, u ∈ finSeqs ZFSet.omega.{u} := fun u hu ↦ by
      rcases hce_ev.node u hu with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
    have hmain_ev : ∀ β, ∀ u ∈ dom E_ev, apply r_ev u = β →
        eval (tuples W₀ X (zfNat k)) (apply (apply E_tab β) u) K₀ =
          apply E_ev u ∩ tuples W₀ X (zfNat k) := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro u hu hrb
        have hβa : β ∈ α := hrb ▸ hce_ev.rank_mem u hu
        have hβA : β ∈ A₀ := ZFSet.mem_insert_of_mem _ hβa
        have hβm : β ∈ W₀ := TransitiveModel.trans (M := W₀) hA₀m hβA
        have hu_fin : u ∈ finSeqs ZFSet.omega.{u} := hdom_fin u hu
        have hum : u ∈ W₀ := TransitiveModel.trans (M := W₀) hfm hu_fin
        have hih_b : ∀ γ ∈ β, ∀ u' ∈ finSeqs ZFSet.omega.{u},
            CaptureEvents.Borel P X (zfNat k) (apply (apply E_tab γ) u') :=
          fun γ hγ ↦ hEt_borel γ (hA₀_ord.isTransitive β hβA hγ)
        have hEq_sU := hfam_sUnion β hβA u hu_fin hih_b
        have hE_sU_eval : ∀ t, t ∈ eval (tuples W₀ X (zfNat k)) (apply (apply E_tab β) u) K₀ ↔
            ∃ F ∈ famAt β u, t ∈ eval (tuples W₀ X (zfNat k)) F K₀ := fun t ↦ by
          rw [hEq_sU, eval_sUnion_events, ZFSet.mem_sUnion]
          constructor
          · rintro ⟨_, hS, hmem⟩
            obtain ⟨_, F, hF, rfl⟩ := ZFSet.mem_sep.mp hS; exact ⟨F, hF, hmem⟩
          · rintro ⟨F, hF, hmem⟩
            exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr fun _ h ↦ (ZFSet.mem_sep.mp h).1,
              F, hF, rfl⟩, hmem⟩
        rcases hce_ev.node u hu with ⟨i, hi, j, hj, b, hb, hc, he_ev⟩ |
            ⟨hc, hch, hr, he_ev⟩ | ⟨hc, hch, he_ev⟩
        · have him := TransitiveModel.trans (M := W₀) hkv hi
          have hjm := TransitiveModel.trans (M := W₀) omega_mem hj
          have hbm := TransitiveModel.trans (M := W₀) omega_mem hb
          have hhit_c : ∃ p ∈ K₀, p ∈ D_cyl u i j b :=
            (hDc_hit u hum i him j hjm b hbm).mpr hc
          let F_win := mask (D_cyl u i j b) (tuples W₀ X (zfNat k))
            (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b))
          have hbc := borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb
          have hF_win : F_win ∈ famAt β u := by
            have hb' := borel_mask_fce hX (hDc_reg u hum i him j hjm b hbm) hbc
            exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
              ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hb'.toCode.mem, hb'.toCode.sub⟩,
                i, hi, j, hj, b, hb, rfl⟩))
          ext t; rw [hE_sU_eval, he_ev, ZFSet.mem_inter]
          constructor
          · rintro ⟨F, hF, ht⟩
            by_cases hFe : F = F_win
            · subst hFe
              rw [(eval_mask_eq hK₀ (hDc_reg u hum i him j hjm b hbm) hbc.toCode).1 hhit_c] at ht
              simp only [eval, Happens, At, ZFSet.mem_sep, ZFSet.pair_mem_prod] at ht
              obtain ⟨htT, _, _, _, htc⟩ := ht
              exact ⟨ZFSet.mem_sep.mpr ⟨tuples_sub_cantor (hsub₀ hX)
                (hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)) _ hkw
                ((tuples_ext hsub₀ hX hkw).symm ▸ htT),
                (ZFSet.mem_sep.mp htc).2⟩, htT⟩
            · exfalso
              rcases ZFSet.mem_union.mp hF with h1 | h23
              · obtain ⟨_, i', hi', j', hj', b', hb', rfl⟩ := ZFSet.mem_sep.mp h1
                have hn : ¬ ∃ p ∈ K₀, p ∈ D_cyl u i' j' b' := fun hh ↦ by
                  have hc' := (hDc_hit u hum i' (TransitiveModel.trans (M := W₀) hkv hi')
                    j' (TransitiveModel.trans (M := W₀) omega_mem hj')
                    b' (TransitiveModel.trans (M := W₀) omega_mem hb')).mp hh
                  obtain ⟨-, hq⟩ := ZFSet.pair_inj.mp (hdet u _ _ hc' hc)
                  obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'; exact hFe rfl
                rw [(eval_mask_eq hK₀ (hDc_reg u hum i' (TransitiveModel.trans (M := W₀) hkv hi')
                  j' (TransitiveModel.trans (M := W₀) omega_mem hj')
                  b' (TransitiveModel.trans (M := W₀) omega_mem hb'))
                  (borel_cyl_cantor_fce hX hXsub hi' hj' hb').toCode).2 hn] at ht
                exact ZFSet.notMem_empty _ ht
              · rcases ZFSet.mem_union.mp h23 with h2 | h3
                · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
                  have hn : ¬ ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ := by
                    rintro ⟨p, hp, hm⟩
                    exact tag_ne02_fce (hdet u _ _
                      ((hDn_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hm).1⟩) hc)
                  rw [(eval_mask_eq hK₀ (region_inter_fce (hDn_reg u hum)
                    (hDr_reg _ (snocSeq_mem hum h0m) γ (TransitiveModel.trans (M := W₀) hβm hγ)))
                    (borel_opposite_fce hX
                      (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0)))).toCode).2
                    hn] at ht
                  exact ZFSet.notMem_empty _ ht
                · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
                  have hn : ¬ ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) γ := by
                    rintro ⟨p, hp, hm'⟩
                    exact tag_ne12_fce (hdet u _ _
                      ((hDu_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hm').1⟩) hc)
                  rw [(eval_mask_eq hK₀ (region_inter_fce (hDu_reg u hum)
                    (hDr_reg _ (snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)) γ
                      (TransitiveModel.trans (M := W₀) hβm hγ)))
                    (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin hm)).toCode).2 hn] at ht
                  exact ZFSet.notMem_empty _ ht
          · rintro ⟨htc, htT⟩
            refine ⟨F_win, hF_win, ?_⟩
            rw [(eval_mask_eq hK₀ (hDc_reg u hum i him j hjm b hbm) hbc.toCode).1 hhit_c]
            exact ZFSet.mem_sep.mpr ⟨htT, P.one, hK₀.one_mem,
              ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, ZFSet.mem_sep.mpr
                ⟨(tuples_ext hsub₀ hX hkw).symm ▸ htT, (ZFSet.mem_sep.mp htc).2⟩⟩⟩
        · let γ₀ := apply r_ev (snocSeq u (zfNat 0))
          have hγ₀_lt : γ₀ ∈ β := hrb ▸ hr
          have hγ₀m : γ₀ ∈ W₀ := TransitiveModel.trans (M := W₀) hβm hγ₀_lt
          have hsm := snocSeq_mem hum h0m
          have hhit_n : ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ₀ := by
            obtain ⟨p₁, hp₁, h1⟩ := (hDn_hit u hum).mpr hc
            obtain ⟨p₂, hp₂, h2⟩ := (hDr_hit _ hsm γ₀ hγ₀m).mpr
              (pair_apply_mem hce_ev.rFun (hce_ev.dom_eq.symm ▸ hch))
            obtain ⟨p, hp, hpp₁, hpp₂⟩ := hK₀.directed hp₁ hp₂
            exact ⟨p, hp, ZFSet.mem_inter.mpr
              ⟨(hDn_reg u hum).down hpp₁ h1,
               (hDr_reg _ hsm γ₀ hγ₀m).down hpp₂ h2⟩⟩
          have hreg_w := region_inter_fce (hDn_reg u hum) (hDr_reg _ hsm γ₀ hγ₀m)
          have hbc_ch := hih_b γ₀ hγ₀_lt _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0))
          have hbc_op := borel_opposite_fce hX hbc_ch
          let F_win := mask (D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ₀) (tuples W₀ X (zfNat k))
            (opposite P (tuples W₀ X (zfNat k)) (apply (apply E_tab γ₀) (snocSeq u (zfNat 0))))
          have hF_win : F_win ∈ famAt β u :=
            ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
              ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr
                ⟨(borel_mask_fce hX hreg_w hbc_op).toCode.mem,
                 (borel_mask_fce hX hreg_w hbc_op).toCode.sub⟩, γ₀, hγ₀_lt, rfl⟩))))
          have hih_ev := ih γ₀ hγ₀_lt _ hch rfl
          ext t; rw [hE_sU_eval, he_ev, ZFSet.mem_inter, CaptureTraces.mem_neg]
          constructor
          · rintro ⟨F, hF, ht⟩
            by_cases hFe : F = F_win
            · subst hFe
              rw [(eval_mask_eq hK₀ hreg_w hbc_op.toCode).1 hhit_n,
                eval_opposite_eq hK₀ hTx hbc_ch.toCode, hih_ev, CaptureTraces.mem_neg,
                ZFSet.mem_inter] at ht
              exact ⟨⟨tuples_sub_cantor (hsub₀ hX)
                (hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)) _ hkw
                ((tuples_ext hsub₀ hX hkw).symm ▸ ht.1),
                fun hn ↦ ht.2 ⟨hn, ht.1⟩⟩, ht.1⟩
            · exfalso
              rcases ZFSet.mem_union.mp hF with h1 | h23
              · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h1
                have hn : ¬ ∃ p ∈ K₀, p ∈ D_cyl u i j b := fun hh ↦
                  tag_ne02_fce (hdet u _ _ hc ((hDc_hit u hum i
                    (TransitiveModel.trans (M := W₀) hkv hi)
                    j (TransitiveModel.trans (M := W₀) omega_mem hj)
                    b (TransitiveModel.trans (M := W₀) omega_mem hb)).mp hh))
                rw [(eval_mask_eq hK₀ (hDc_reg u hum i (TransitiveModel.trans (M := W₀) hkv hi)
                  j (TransitiveModel.trans (M := W₀) omega_mem hj)
                  b (TransitiveModel.trans (M := W₀) omega_mem hb))
                  (borel_cyl_cantor_fce hX hXsub hi hj hb).toCode).2 hn] at ht
                exact ZFSet.notMem_empty _ ht
              · rcases ZFSet.mem_union.mp h23 with h2 | h3
                · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
                  have hn : ¬ ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ := by
                    rintro ⟨p, hp, hm⟩
                    have hr' := (hDr_hit _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ)).mp
                      ⟨p, hp, (ZFSet.mem_inter.mp hm).2⟩
                    have hγe : γ = γ₀ := (apply_eq_of_mem hce_ev.rFun hr').symm
                    exact hFe (hγe ▸ rfl)
                  rw [(eval_mask_eq hK₀ (region_inter_fce (hDn_reg u hum)
                    (hDr_reg _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ)))
                    (borel_opposite_fce hX
                      (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0)))).toCode).2
                    hn] at ht
                  exact ZFSet.notMem_empty _ ht
                · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
                  have hn : ¬ ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) γ := by
                    rintro ⟨p, hp, hm'⟩
                    exact tag_ne01_fce (hdet u _ _ hc
                      ((hDu_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hm').1⟩))
                  rw [(eval_mask_eq hK₀ (region_inter_fce (hDu_reg u hum)
                    (hDr_reg _ (snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)) γ
                      (TransitiveModel.trans (M := W₀) hβm hγ)))
                    (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin hm)).toCode).2 hn] at ht
                  exact ZFSet.notMem_empty _ ht
          · rintro ⟨⟨_, hn⟩, htT⟩
            refine ⟨F_win, hF_win, ?_⟩
            rw [(eval_mask_eq hK₀ hreg_w hbc_op.toCode).1 hhit_n,
              eval_opposite_eq hK₀ hTx hbc_ch.toCode, hih_ev, CaptureTraces.mem_neg,
              ZFSet.mem_inter]
            exact ⟨htT, fun h' ↦ hn h'.1⟩
        · let F_of (m : ZFSet.{u}) :=
            mask (D_uni u ∩ D_rk (snocSeq u m) (apply r_ev (snocSeq u m)))
              (tuples W₀ X (zfNat k))
              (apply (apply E_tab (apply r_ev (snocSeq u m))) (snocSeq u m))
          have hhit_u : ∀ m ∈ ZFSet.omega.{u},
              ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) (apply r_ev (snocSeq u m)) := by
            intro m hm
            have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
            have hγm := TransitiveModel.trans (M := W₀) hβm (hrb ▸ (hch m hm).2)
            obtain ⟨p₁, hp₁, h1⟩ := (hDu_hit u hum).mpr hc
            obtain ⟨p₂, hp₂, h2⟩ := (hDr_hit _ hsm _ hγm).mpr
              (pair_apply_mem hce_ev.rFun (hce_ev.dom_eq.symm ▸ (hch m hm).1))
            obtain ⟨p, hp, hpp₁, hpp₂⟩ := hK₀.directed hp₁ hp₂
            exact ⟨p, hp, ZFSet.mem_inter.mpr
              ⟨(hDu_reg u hum).down hpp₁ h1,
               (hDr_reg _ hsm _ hγm).down hpp₂ h2⟩⟩
          have hF_win : ∀ m ∈ ZFSet.omega.{u}, F_of m ∈ famAt β u := by
            intro m hm
            have hγ_lt := hrb ▸ (hch m hm).2
            have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
            have hb' := borel_mask_fce hX (region_inter_fce (hDu_reg u hum)
              (hDr_reg _ hsm _ (TransitiveModel.trans (M := W₀) hβm hγ_lt)))
              (hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm))
            exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hb'.toCode.mem, hb'.toCode.sub⟩,
                m, hm, apply r_ev (snocSeq u m), hγ_lt, rfl⟩))))
          ext t; rw [hE_sU_eval, he_ev, ZFSet.mem_inter, ZFSet.mem_sep]
          constructor
          · rintro ⟨F, hF, ht⟩
            by_cases hex : ∃ m ∈ ZFSet.omega.{u}, F = F_of m
            · obtain ⟨m, hm, rfl⟩ := hex
              have hγ_lt := hrb ▸ (hch m hm).2
              have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
              have hreg := region_inter_fce (hDu_reg u hum)
                (hDr_reg _ hsm _ (TransitiveModel.trans (M := W₀) hβm hγ_lt))
              have hb' := hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm)
              rw [(eval_mask_eq hK₀ hreg hb'.toCode).1 (hhit_u m hm),
                ih _ hγ_lt _ (hch m hm).1 rfl, ZFSet.mem_inter] at ht
              exact ⟨⟨tuples_sub_cantor (hsub₀ hX)
                (hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)) _ hkw
                ((tuples_ext hsub₀ hX hkw).symm ▸ ht.2), m, hm, ht.1⟩, ht.2⟩
            · exfalso; push Not at hex
              rcases ZFSet.mem_union.mp hF with h1 | h23
              · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h1
                have hn : ¬ ∃ p ∈ K₀, p ∈ D_cyl u i j b := fun hh ↦
                  tag_ne12_fce (hdet u _ _ hc ((hDc_hit u hum i
                    (TransitiveModel.trans (M := W₀) hkv hi)
                    j (TransitiveModel.trans (M := W₀) omega_mem hj)
                    b (TransitiveModel.trans (M := W₀) omega_mem hb)).mp hh))
                rw [(eval_mask_eq hK₀ (hDc_reg u hum i (TransitiveModel.trans (M := W₀) hkv hi)
                  j (TransitiveModel.trans (M := W₀) omega_mem hj)
                  b (TransitiveModel.trans (M := W₀) omega_mem hb))
                  (borel_cyl_cantor_fce hX hXsub hi hj hb).toCode).2 hn] at ht
                exact ZFSet.notMem_empty _ ht
              · rcases ZFSet.mem_union.mp h23 with h2 | h3
                · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
                  have hn : ¬ ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ := by
                    rintro ⟨p, hp, hm⟩
                    exact tag_ne01_fce (hdet u _ _
                      ((hDn_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hm).1⟩) hc)
                  rw [(eval_mask_eq hK₀ (region_inter_fce (hDn_reg u hum)
                    (hDr_reg _ (snocSeq_mem hum h0m) γ (TransitiveModel.trans (M := W₀) hβm hγ)))
                    (borel_opposite_fce hX
                      (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0)))).toCode).2
                    hn] at ht
                  exact ZFSet.notMem_empty _ ht
                · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
                  have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
                  have hn : ¬ ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) γ := by
                    rintro ⟨p, hp, hm'⟩
                    have hr' := (hDr_hit _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ)).mp
                      ⟨p, hp, (ZFSet.mem_inter.mp hm').2⟩
                    exact hex m hm ((apply_eq_of_mem hce_ev.rFun hr').symm ▸ rfl)
                  rw [(eval_mask_eq hK₀ (region_inter_fce (hDu_reg u hum)
                    (hDr_reg _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ)))
                    (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin hm)).toCode).2 hn] at ht
                  exact ZFSet.notMem_empty _ ht
          · rintro ⟨⟨_, m, hm, htm⟩, htT⟩
            have hγ_lt := hrb ▸ (hch m hm).2
            have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
            have hreg := region_inter_fce (hDu_reg u hum)
              (hDr_reg _ hsm _ (TransitiveModel.trans (M := W₀) hβm hγ_lt))
            have hb' := hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm)
            refine ⟨F_of m, hF_win m hm, ?_⟩
            rw [(eval_mask_eq hK₀ hreg hb'.toCode).1 (hhit_u m hm),
              ih _ hγ_lt _ (hch m hm).1 rfl, ZFSet.mem_inter]
            exact ⟨htm, htT⟩
    exact hB_eq ▸ hmain_ev _ ∅ hd0 rfl
  refine ⟨E_tab, hEtm, fun β hβ u hu ↦
    ⟨TransitiveModel.trans (M := W₀) hPT
        (apply_mem_codomain ((mem_funsIn hfm hPT).mp (apply_mem_codomain hEtf hβ)).2 hu),
     hEt_borel β hβ u hu⟩, hEt_eval, ?_⟩
  intro W₁ W_ev _ _ F₁ K₀ K₁ hK₀ hK₁ hb_eq E_ev B y hW₀W₁ hW₁Wev hK₀Wev htr hy hnonpos
    hCsub hdet hEvm hce_ev hd0 hB_eq
  let N₀ := M₀.extend P hK₀
  let C := val K₀ C_n
  let r_ev := val K₀ r_n
  have hsub₀ : W₀ ⊆ N₀.carrier := subset_genericExtension P hK₀.one_mem
  have hC : C ∈ N₀.carrier := ⟨C_n, hCnm, hCnN, rfl⟩
  have hrevm : r_ev ∈ N₀.carrier := ⟨r_n, hrnm, hrnN, rfl⟩
  obtain ⟨B_big, _, hCB_big, E_big, hEbigm, hce_big, hBbig_eq⟩ :=
    exists_eval_in_extension hK₀Wev hC hCsub hdet (hsub₀ hαm) hrevm hce_ev hd0
  have hCB_big' : HasEval W_ev (cantorRealsIn W_ev) (zfNat k) C B_big :=
    ⟨hCsub, hdet, E_big, hEbigm, α, hK₀Wev (hsub₀ hαm), r_ev, hK₀Wev hrevm,
      hce_big, hce_big.dom_eq.symm ▸ (hce_ev.dom_eq ▸ hd0), hBbig_eq⟩
  have hDc_hit : ∀ u ∈ W₀, ∀ i ∈ W₀, ∀ j ∈ W₀, ∀ b ∈ W₀,
      (∃ p ∈ K₀, p ∈ D_cyl u i j b) ↔
        ZFSet.pair u (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C :=
    fun u hu i hi j hj b hb ↦ hit_forcesMem_check_iff hK₀
      (pair_mem hu (pair_mem h2m (pair_mem hi (pair_mem hj hb)))) hCnm hCnN
  have hDn_hit : ∀ u ∈ W₀,
      (∃ p ∈ K₀, p ∈ D_neg u) ↔ ZFSet.pair u (zfNat 0) ∈ C :=
    fun u hu ↦ hit_forcesMem_check_iff hK₀ (pair_mem hu h0m) hCnm hCnN
  have hDu_hit : ∀ u ∈ W₀,
      (∃ p ∈ K₀, p ∈ D_uni u) ↔ ZFSet.pair u (zfNat 1) ∈ C :=
    fun u hu ↦ hit_forcesMem_check_iff hK₀ (pair_mem hu h1m) hCnm hCnN
  have hDr_hit : ∀ u ∈ W₀, ∀ γ ∈ W₀,
      (∃ p ∈ K₀, p ∈ D_rk u γ) ↔ ZFSet.pair u γ ∈ r_ev :=
    fun u hu γ hγ ↦ hit_forcesMem_check_iff hK₀ (pair_mem hu hγ) hrnm hrnN
  -- Step 6: Prove both evaluation identity in `K₀` and `PureK1` identity at `y`
  -- by induction on `β = apply r_ev u` for `u ∈ dom E_ev`.
  have hdom_fin : ∀ u ∈ dom E_ev, u ∈ finSeqs ZFSet.omega.{u} := fun u hu ↦ by
    rcases hce_ev.node u hu with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
  have hbr_f := System.isFunc_branch hK₁
  have hmain : ∀ β, ∀ u ∈ dom E_ev, apply r_ev u = β →
      eval (tuples W₀ X (zfNat k)) (apply (apply E_tab β) u) K₀ =
        apply E_ev u ∩ tuples W₀ X (zfNat k) ∧
      (y ∈ apply E_big u ↔ PureK1 W₀ W₁ F₀ X k (branch K₁) (apply (apply E_tab β) u) y) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro u hu hrb
      have hβa : β ∈ α := hrb ▸ hce_ev.rank_mem u hu
      have hβA : β ∈ A₀ := ZFSet.mem_insert_of_mem _ hβa
      have hβm : β ∈ W₀ := TransitiveModel.trans (M := W₀) hA₀m hβA
      have hu_fin : u ∈ finSeqs ZFSet.omega.{u} := hdom_fin u hu
      have hum : u ∈ W₀ := TransitiveModel.trans (M := W₀) hfm hu_fin
      have hih_b : ∀ γ ∈ β, ∀ u' ∈ finSeqs ZFSet.omega.{u},
          CaptureEvents.Borel P X (zfNat k) (apply (apply E_tab γ) u') :=
        fun γ hγ ↦ hEt_borel γ (hA₀_ord.isTransitive β hβA hγ)
      obtain ⟨hfm', hfc, hfb⟩ := hfam_props β hβA u hu_fin hih_b
      have hEq_sU := hfam_sUnion β hβA u hu_fin hih_b
      have hnode_big := hce_big.node u (hce_big.dom_eq.symm ▸ hce_ev.dom_eq ▸ hu)
      have hnode_ev := hce_ev.node u hu
      have hE_sU_eval : ∀ t, t ∈ eval (tuples W₀ X (zfNat k)) (apply (apply E_tab β) u) K₀ ↔
          ∃ F ∈ famAt β u, t ∈ eval (tuples W₀ X (zfNat k)) F K₀ := fun t ↦ by
        rw [hEq_sU, eval_sUnion_events, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨_, hS, hmem⟩
          obtain ⟨_, F, hF, rfl⟩ := ZFSet.mem_sep.mp hS
          exact ⟨F, hF, hmem⟩
        · rintro ⟨F, hF, hmem⟩
          exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr fun _ h ↦ (ZFSet.mem_sep.mp h).1,
            F, hF, rfl⟩, hmem⟩
      have hPure_sU : PureK1 W₀ W₁ F₀ X k (branch K₁) (apply (apply E_tab β) u) y ↔
          ∃ F ∈ famAt β u, PureK1 W₀ W₁ F₀ X k (branch K₁) F y := by
        rw [hEq_sU]
        exact pureK1_sUnion hK₁ hW₀W₁ hX hXsub hk hTrace hLim hfm' hfc hfb htr hy hnonpos
      rcases hnode_ev with ⟨i, hi, j, hj, b, hb, hc, he_ev⟩ |
          ⟨hc, hch, hr, he_ev⟩ | ⟨hc, hch, he_ev⟩
      · -- Cylinder case
        have him := TransitiveModel.trans (M := W₀) hkv hi
        have hjm := TransitiveModel.trans (M := W₀) omega_mem hj
        have hbm := TransitiveModel.trans (M := W₀) omega_mem hb
        have hhit_c : (∃ p ∈ K₀, p ∈ D_cyl u i j b) :=
          (hDc_hit u hum i him j hjm b hbm).mpr hc
        have hmiss_other : ∀ F ∈ famAt β u,
            F ≠ mask (D_cyl u i j b) (tuples W₀ X (zfNat k))
              (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b)) →
            (∀ t, t ∉ eval (tuples W₀ X (zfNat k)) F K₀) ∧
            ¬ PureK1 W₀ W₁ F₀ X k (branch K₁) F y := by
          intro F hF hne
          rcases ZFSet.mem_union.mp hF with h1 | h23
          · obtain ⟨_, i', hi', j', hj', b', hb', rfl⟩ := ZFSet.mem_sep.mp h1
            have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_cyl u i' j' b' := fun hh ↦ by
              have hc' := (hDc_hit u hum i' (TransitiveModel.trans (M := W₀) hkv hi')
                j' (TransitiveModel.trans (M := W₀) omega_mem hj')
                b' (TransitiveModel.trans (M := W₀) omega_mem hb')).mp hh
              obtain ⟨-, hq⟩ := ZFSet.pair_inj.mp (hdet u _ _ hc' hc)
              obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'
              exact hne rfl
            have hreg := hDc_reg u hum i' (TransitiveModel.trans (M := W₀) hkv hi')
              j' (TransitiveModel.trans (M := W₀) omega_mem hj')
              b' (TransitiveModel.trans (M := W₀) omega_mem hb')
            exact ⟨fun t ht ↦ by
                rw [(eval_mask_eq hK₀ hreg (borel_cyl_cantor_fce hX hXsub hi' hj' hb').toCode).2
                  hn_hit] at ht
                exact ZFSet.notMem_empty _ ht,
              fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg
                (borel_cyl_cantor_fce hX hXsub hi' hj' hb') hy hnonpos).mp hp).1⟩
          · rcases ZFSet.mem_union.mp h23 with h2 | h3
            · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
              have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ := by
                rintro ⟨p, hp, hmem⟩
                have hc' := (hDn_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hmem).1⟩
                exact tag_ne02_fce (hdet u _ _ hc' hc)
              have hreg := region_inter_fce (hDn_reg u hum)
                (hDr_reg _ (snocSeq_mem hum h0m) γ (TransitiveModel.trans (M := W₀) hβm hγ))
              have hb' := borel_opposite_fce hX
                (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0)))
              exact ⟨fun t ht ↦ by
                  rw [(eval_mask_eq hK₀ hreg hb'.toCode).2 hn_hit] at ht
                  exact ZFSet.notMem_empty _ ht,
                fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb'
                  hy hnonpos).mp hp).1⟩
            · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
              have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) γ := by
                rintro ⟨p, hp, hmem⟩
                have hc' := (hDu_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hmem).1⟩
                exact tag_ne12_fce (hdet u _ _ hc' hc)
              have hreg := region_inter_fce (hDu_reg u hum)
                (hDr_reg _ (snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)) γ
                  (TransitiveModel.trans (M := W₀) hβm hγ))
              have hb' := hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin hm)
              exact ⟨fun t ht ↦ by
                  rw [(eval_mask_eq hK₀ hreg hb'.toCode).2 hn_hit] at ht
                  exact ZFSet.notMem_empty _ ht,
                fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb'
                  hy hnonpos).mp hp).1⟩
        let F_win := mask (D_cyl u i j b) (tuples W₀ X (zfNat k))
          (ZFSet.prod P.P (cylSet W₀ X (zfNat k) i j b))
        have hF_win : F_win ∈ famAt β u := by
          have hb' := borel_mask_fce hX (hDc_reg u hum i him j hjm b hbm)
            (borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb)
          exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
            ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr ⟨hb'.toCode.mem, hb'.toCode.sub⟩,
              i, hi, j, hj, b, hb, rfl⟩))
        have hbc := borel_cyl_cantor_fce (P := P) hX hXsub hi hj hb
        have he_big : apply E_big u = cylSet W_ev (cantorRealsIn W_ev) (zfNat k) i j b := by
          rcases hnode_big with ⟨i', _, j', _, b', _, hc', hE'⟩ |
              ⟨hc', _, _, _⟩ | ⟨hc', _, _⟩
          · obtain ⟨-, hq⟩ := ZFSet.pair_inj.mp (hdet u _ _ hc' hc)
            obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'; exact hE'
          · exact (tag_ne02_fce (hdet u _ _ hc' hc)).elim
          · exact (tag_ne12_fce (hdet u _ _ hc' hc)).elim
        refine ⟨ZFSet.ext fun t ↦ ?_, ?_⟩
        · rw [hE_sU_eval, he_ev, ZFSet.mem_inter]
          constructor
          · rintro ⟨F, hF, ht⟩
            by_cases hFe : F = F_win
            · subst hFe
              rw [(eval_mask_eq hK₀ (hDc_reg u hum i him j hjm b hbm) hbc.toCode).1 hhit_c] at ht
              simp only [eval, Happens, At, ZFSet.mem_sep, ZFSet.pair_mem_prod] at ht
              obtain ⟨htT, _, _, _, htc⟩ := ht
              exact ⟨ZFSet.mem_sep.mpr ⟨tuples_sub_cantor (hsub₀ hX)
                (hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)) _ hkw
                ((tuples_ext hsub₀ hX hkw).symm ▸ htT),
                (ZFSet.mem_sep.mp htc).2⟩, htT⟩
            · exact ((hmiss_other F hF hFe).1 t ht).elim
          · rintro ⟨htc, htT⟩
            refine ⟨F_win, hF_win, ?_⟩
            rw [(eval_mask_eq hK₀ (hDc_reg u hum i him j hjm b hbm) hbc.toCode).1 hhit_c]
            simp only [eval, Happens, At, ZFSet.mem_sep, ZFSet.pair_mem_prod]
            exact ⟨htT, P.one, hK₀.one_mem, P.one_mem_P,
              ZFSet.mem_sep.mpr ⟨htT, (ZFSet.mem_sep.mp htc).2⟩⟩
        · rw [hPure_sU, he_big]
          have hP_iff : (∃ F ∈ famAt β u, PureK1 W₀ W₁ F₀ X k (branch K₁) F y) ↔
              PureK1 W₀ W₁ F₀ X k (branch K₁) F_win y :=
            ⟨fun ⟨F, hF, hp⟩ ↦ by
                by_cases hFe : F = F_win
                · exact hFe ▸ hp
                · exact ((hmiss_other F hF hFe).2 hp).elim,
              fun hp ↦ ⟨F_win, hF_win, hp⟩⟩
          rw [hP_iff, hb_eq, pureK1_mask hK₀ hW₀W₁ hX hXsub hk
            (hDc_reg u hum i him j hjm b hbm) hbc hy hnonpos, and_iff_right hhit_c]
          obtain ⟨in', hin'⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hkw hi)
          obtain ⟨jn', hjn'⟩ := mem_omega_iff.mp hj
          obtain ⟨bn', hbn'⟩ := mem_omega_iff.mp hb
          subst hin' hjn' hbn'
          have hi_lt : in' < k := zfNat_mem_iff.mp hi
          rw [← hb_eq, pureK1_cyl_any hW₀W₁ hX hXsub hi_lt hbr_f hy hnonpos]
          simp only [cylSet, ZFSet.mem_sep]
          exact and_iff_right (tuples_sub_cantor (hK₀Wev (hsub₀ hX))
            (hXsub.trans (cantorRealsIn_sub_of_subset (hsub₀.trans hK₀Wev))) _ hkw
            ((tuples_ext hW₁Wev (hW₀W₁ hX) hkw).symm ▸ hy))
      · -- Negation case
        let γ₀ := apply r_ev (snocSeq u (zfNat 0))
        have hγ₀_lt : γ₀ ∈ β := hrb ▸ hr
        have hγ₀_m : γ₀ ∈ W₀ := TransitiveModel.trans (M := W₀) hβm hγ₀_lt
        have hsm := snocSeq_mem hum h0m
        have hhit_n : ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ₀ := by
          obtain ⟨p₁, hp₁, h1⟩ := (hDn_hit u hum).mpr hc
          obtain ⟨p₂, hp₂, h2⟩ := (hDr_hit _ hsm γ₀ hγ₀_m).mpr
            (pair_apply_mem hce_ev.rFun (hce_ev.dom_eq.symm ▸ hch))
          obtain ⟨p, hp, hpp₁, hpp₂⟩ := hK₀.directed hp₁ hp₂
          exact ⟨p, hp, ZFSet.mem_inter.mpr
            ⟨(hDn_reg u hum).down hpp₁ h1, (hDr_reg _ hsm γ₀ hγ₀_m).down hpp₂ h2⟩⟩
        let F_win := mask (D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ₀) (tuples W₀ X (zfNat k))
          (opposite P (tuples W₀ X (zfNat k)) (apply (apply E_tab γ₀) (snocSeq u (zfNat 0))))
        have hreg_w := region_inter_fce (hDn_reg u hum) (hDr_reg _ hsm γ₀ hγ₀_m)
        have hbc_ch := hih_b γ₀ hγ₀_lt _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0))
        have hbc_op := borel_opposite_fce hX hbc_ch
        have hF_win : F_win ∈ famAt β u :=
          ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
            ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr
              ⟨(mask_code hTx hreg_w hbc_op.toCode).mem,
               (mask_code hTx hreg_w hbc_op.toCode).sub⟩, γ₀, hγ₀_lt, rfl⟩))))
        have hmiss_other : ∀ F ∈ famAt β u, F ≠ F_win →
            (∀ t, t ∉ eval (tuples W₀ X (zfNat k)) F K₀) ∧
            ¬ PureK1 W₀ W₁ F₀ X k (branch K₁) F y := by
          intro F hF hne
          rcases ZFSet.mem_union.mp hF with h1 | h23
          · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h1
            have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_cyl u i j b := fun hh ↦ by
              have hc' := (hDc_hit u hum i (TransitiveModel.trans (M := W₀) hkv hi)
                j (TransitiveModel.trans (M := W₀) omega_mem hj)
                b (TransitiveModel.trans (M := W₀) omega_mem hb)).mp hh
              exact tag_ne02_fce (hdet u _ _ hc hc')
            have hreg := hDc_reg u hum i (TransitiveModel.trans (M := W₀) hkv hi)
              j (TransitiveModel.trans (M := W₀) omega_mem hj)
              b (TransitiveModel.trans (M := W₀) omega_mem hb)
            exact ⟨fun t ht ↦ by
                rw [(eval_mask_eq hK₀ hreg (borel_cyl_cantor_fce hX hXsub hi hj hb).toCode).2
                  hn_hit] at ht
                exact ZFSet.notMem_empty _ ht,
              fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg
                (borel_cyl_cantor_fce hX hXsub hi hj hb) hy hnonpos).mp hp).1⟩
          · rcases ZFSet.mem_union.mp h23 with h2 | h3
            · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
              have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ := by
                rintro ⟨p, hp, hm⟩
                have hr' := (hDr_hit _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ)).mp
                  ⟨p, hp, (ZFSet.mem_inter.mp hm).2⟩
                have hγe : γ = γ₀ := apply_eq_of_mem hce_ev.rFun hr' |>.symm
                exact hne (hγe ▸ rfl)
              have hreg := region_inter_fce (hDn_reg u hum)
                (hDr_reg _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ))
              have hb' := borel_opposite_fce hX
                (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0)))
              exact ⟨fun t ht ↦ by
                  rw [(eval_mask_eq hK₀ hreg hb'.toCode).2 hn_hit] at ht
                  exact ZFSet.notMem_empty _ ht,
                fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb'
                  hy hnonpos).mp hp).1⟩
            · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
              have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) γ := by
                rintro ⟨p, hp, hm'⟩
                have hc' := (hDu_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hm').1⟩
                exact tag_ne01_fce (hdet u _ _ hc hc')
              have hreg := region_inter_fce (hDu_reg u hum)
                (hDr_reg _ (snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)) γ
                  (TransitiveModel.trans (M := W₀) hβm hγ))
              have hb' := hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin hm)
              exact ⟨fun t ht ↦ by
                  rw [(eval_mask_eq hK₀ hreg hb'.toCode).2 hn_hit] at ht
                  exact ZFSet.notMem_empty _ ht,
                fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb'
                  hy hnonpos).mp hp).1⟩
        obtain ⟨hih_ev, hih_pk⟩ := ih γ₀ hγ₀_lt _ hch rfl
        have he_big : apply E_big u = CaptureTraces.neg
            (tuples W_ev (cantorRealsIn W_ev) (zfNat k)) (apply E_big (snocSeq u (zfNat 0))) := by
          rcases hnode_big with ⟨_, _, _, _, _, _, hc', _⟩ | ⟨_, _, _, hE'⟩ | ⟨hc', _, _⟩
          · exact (tag_ne02_fce (hdet u _ _ hc hc')).elim
          · exact hE'
          · exact (tag_ne01_fce (hdet u _ _ hc hc')).elim
        refine ⟨ZFSet.ext fun t ↦ ?_, ?_⟩
        · rw [hE_sU_eval, he_ev, ZFSet.mem_inter, CaptureTraces.mem_neg]
          constructor
          · rintro ⟨F, hF, ht⟩
            by_cases hFe : F = F_win
            · subst hFe
              rw [(eval_mask_eq hK₀ hreg_w hbc_op.toCode).1 hhit_n,
                eval_opposite_eq hK₀ hTx hbc_ch.toCode, hih_ev, CaptureTraces.mem_neg,
                ZFSet.mem_inter] at ht
              exact ⟨⟨tuples_sub_cantor (hsub₀ hX)
                (hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)) _ hkw
                ((tuples_ext hsub₀ hX hkw).symm ▸ ht.1),
                fun hn ↦ ht.2 ⟨hn, ht.1⟩⟩, ht.1⟩
            · exact ((hmiss_other F hF hFe).1 t ht).elim
          · rintro ⟨⟨_, hn⟩, htT⟩
            refine ⟨F_win, hF_win, ?_⟩
            rw [(eval_mask_eq hK₀ hreg_w hbc_op.toCode).1 hhit_n,
              eval_opposite_eq hK₀ hTx hbc_ch.toCode, hih_ev, CaptureTraces.mem_neg,
              ZFSet.mem_inter]
            exact ⟨htT, fun h' ↦ hn h'.1⟩
        · rw [hPure_sU, he_big, CaptureTraces.mem_neg]
          have hP_iff : (∃ F ∈ famAt β u, PureK1 W₀ W₁ F₀ X k (branch K₁) F y) ↔
              PureK1 W₀ W₁ F₀ X k (branch K₁) F_win y :=
            ⟨fun ⟨F, hF, hp⟩ ↦ by
                by_cases hFe : F = F_win
                · exact hFe ▸ hp
                · exact ((hmiss_other F hF hFe).2 hp).elim,
              fun hp ↦ ⟨F_win, hF_win, hp⟩⟩
          rw [hP_iff, hb_eq, pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg_w hbc_op hy hnonpos,
            and_iff_right hhit_n, ← hb_eq,
            pureK1_opposite hK₁ hW₀W₁ hX hXsub hk hTrace hLim hbc_ch htr hy hnonpos,
            ← hih_pk]
          exact and_iff_right (tuples_sub_cantor (hK₀Wev (hsub₀ hX))
            (hXsub.trans (cantorRealsIn_sub_of_subset (hsub₀.trans hK₀Wev))) _ hkw
            ((tuples_ext hW₁Wev (hW₀W₁ hX) hkw).symm ▸ hy))
      · -- Union case
        let F_of (m : ZFSet.{u}) :=
          mask (D_uni u ∩ D_rk (snocSeq u m) (apply r_ev (snocSeq u m))) (tuples W₀ X (zfNat k))
            (apply (apply E_tab (apply r_ev (snocSeq u m))) (snocSeq u m))
        have hF_win : ∀ m ∈ ZFSet.omega.{u}, F_of m ∈ famAt β u := fun m hm ↦ by
          have hγ_lt : apply r_ev (snocSeq u m) ∈ β := hrb ▸ (hch m hm).2
          have hγ_m := TransitiveModel.trans (M := W₀) hβm hγ_lt
          have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
          have hreg := region_inter_fce (hDu_reg u hum) (hDr_reg _ hsm _ hγ_m)
          have hb' := hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm)
          exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
            ⟨(mem_powersetIn (prod_mem P.P_mem hTx)).mpr
              ⟨(mask_code hTx hreg hb'.toCode).mem, (mask_code hTx hreg hb'.toCode).sub⟩,
              m, hm, _, hγ_lt, rfl⟩))))
        have hhit_u : ∀ m ∈ ZFSet.omega.{u},
            ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) (apply r_ev (snocSeq u m)) := fun m hm ↦ by
          have hγ_lt : apply r_ev (snocSeq u m) ∈ β := hrb ▸ (hch m hm).2
          have hγ_m := TransitiveModel.trans (M := W₀) hβm hγ_lt
          have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
          obtain ⟨p₁, hp₁, h1⟩ := (hDu_hit u hum).mpr hc
          obtain ⟨p₂, hp₂, h2⟩ := (hDr_hit _ hsm _ hγ_m).mpr
            (pair_apply_mem hce_ev.rFun (hce_ev.dom_eq.symm ▸ (hch m hm).1))
          obtain ⟨p, hp, hpp₁, hpp₂⟩ := hK₀.directed hp₁ hp₂
          exact ⟨p, hp, ZFSet.mem_inter.mpr
            ⟨(hDu_reg u hum).down hpp₁ h1, (hDr_reg _ hsm _ hγ_m).down hpp₂ h2⟩⟩
        have hmiss_other : ∀ F ∈ famAt β u, (∀ m ∈ ZFSet.omega.{u}, F ≠ F_of m) →
            (∀ t, t ∉ eval (tuples W₀ X (zfNat k)) F K₀) ∧
            ¬ PureK1 W₀ W₁ F₀ X k (branch K₁) F y := by
          intro F hF hne
          rcases ZFSet.mem_union.mp hF with h1 | h23
          · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h1
            have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_cyl u i j b := fun hh ↦ by
              have hc' := (hDc_hit u hum i (TransitiveModel.trans (M := W₀) hkv hi)
                j (TransitiveModel.trans (M := W₀) omega_mem hj)
                b (TransitiveModel.trans (M := W₀) omega_mem hb)).mp hh
              exact tag_ne12_fce (hdet u _ _ hc hc')
            have hreg := hDc_reg u hum i (TransitiveModel.trans (M := W₀) hkv hi)
              j (TransitiveModel.trans (M := W₀) omega_mem hj)
              b (TransitiveModel.trans (M := W₀) omega_mem hb)
            exact ⟨fun t ht ↦ by
                rw [(eval_mask_eq hK₀ hreg (borel_cyl_cantor_fce hX hXsub hi hj hb).toCode).2
                  hn_hit] at ht
                exact ZFSet.notMem_empty _ ht,
              fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg
                (borel_cyl_cantor_fce hX hXsub hi hj hb) hy hnonpos).mp hp).1⟩
          · rcases ZFSet.mem_union.mp h23 with h2 | h3
            · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h2
              have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_neg u ∩ D_rk (snocSeq u (zfNat 0)) γ := by
                rintro ⟨p, hp, hm⟩
                have hc' := (hDn_hit u hum).mp ⟨p, hp, (ZFSet.mem_inter.mp hm).1⟩
                exact tag_ne01_fce (hdet u _ _ hc' hc)
              have hreg := region_inter_fce (hDn_reg u hum)
                (hDr_reg _ (snocSeq_mem hum h0m) γ (TransitiveModel.trans (M := W₀) hβm hγ))
              have hb' := borel_opposite_fce hX
                (hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin (zfNat_mem_omega 0)))
              exact ⟨fun t ht ↦ by
                  rw [(eval_mask_eq hK₀ hreg hb'.toCode).2 hn_hit] at ht
                  exact ZFSet.notMem_empty _ ht,
                fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb'
                  hy hnonpos).mp hp).1⟩
            · obtain ⟨_, m, hm, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp h3
              have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
              have hn_hit : ¬ ∃ p ∈ K₀, p ∈ D_uni u ∩ D_rk (snocSeq u m) γ := by
                rintro ⟨p, hp, hm'⟩
                have hr' := (hDr_hit _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ)).mp
                  ⟨p, hp, (ZFSet.mem_inter.mp hm').2⟩
                have hγe : γ = apply r_ev (snocSeq u m) := (apply_eq_of_mem hce_ev.rFun hr').symm
                exact hne m hm (hγe ▸ rfl)
              have hreg := region_inter_fce (hDu_reg u hum)
                (hDr_reg _ hsm γ (TransitiveModel.trans (M := W₀) hβm hγ))
              have hb' := hih_b γ hγ _ (snocSeq_mem_finSeqs hu_fin hm)
              exact ⟨fun t ht ↦ by
                  rw [(eval_mask_eq hK₀ hreg hb'.toCode).2 hn_hit] at ht
                  exact ZFSet.notMem_empty _ ht,
                fun hp ↦ hn_hit ((hb_eq ▸ pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb'
                  hy hnonpos).mp hp).1⟩
        have he_big : apply E_big u = ZFSet.sep
            (fun t ↦ ∃ m ∈ ZFSet.omega.{u}, t ∈ apply E_big (snocSeq u m))
            (tuples W_ev (cantorRealsIn W_ev) (zfNat k)) := by
          rcases hnode_big with ⟨_, _, _, _, _, _, hc', _⟩ | ⟨hc', _, _, _⟩ | ⟨_, _, hE'⟩
          · exact (tag_ne12_fce (hdet u _ _ hc hc')).elim
          · exact (tag_ne01_fce (hdet u _ _ hc' hc)).elim
          · exact hE'
        refine ⟨ZFSet.ext fun t ↦ ?_, ?_⟩
        · rw [hE_sU_eval, he_ev, ZFSet.mem_inter, ZFSet.mem_sep]
          constructor
          · rintro ⟨F, hF, ht⟩
            by_cases hex : ∃ m ∈ ZFSet.omega.{u}, F = F_of m
            · obtain ⟨m, hm, rfl⟩ := hex
              have hγ_lt := hrb ▸ (hch m hm).2
              have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
              have hreg := region_inter_fce (hDu_reg u hum)
                (hDr_reg _ hsm _ (TransitiveModel.trans (M := W₀) hβm hγ_lt))
              have hb' := hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm)
              rw [(eval_mask_eq hK₀ hreg hb'.toCode).1 (hhit_u m hm),
                (ih _ hγ_lt _ (hch m hm).1 rfl).1, ZFSet.mem_inter] at ht
              exact ⟨⟨tuples_sub_cantor (hsub₀ hX)
                (hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)) _ hkw
                ((tuples_ext hsub₀ hX hkw).symm ▸ ht.2),
                m, hm, ht.1⟩, ht.2⟩
            · push Not at hex; exact ((hmiss_other F hF hex).1 t ht).elim
          · rintro ⟨⟨_, m, hm, htm⟩, htT⟩
            have hγ_lt := hrb ▸ (hch m hm).2
            have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
            have hreg := region_inter_fce (hDu_reg u hum)
              (hDr_reg _ hsm _ (TransitiveModel.trans (M := W₀) hβm hγ_lt))
            have hb' := hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm)
            refine ⟨F_of m, hF_win m hm, ?_⟩
            rw [(eval_mask_eq hK₀ hreg hb'.toCode).1 (hhit_u m hm),
              (ih _ hγ_lt _ (hch m hm).1 rfl).1, ZFSet.mem_inter]
            exact ⟨htm, htT⟩
        · rw [hPure_sU, he_big, ZFSet.mem_sep]
          have hP_iff : (∃ F ∈ famAt β u, PureK1 W₀ W₁ F₀ X k (branch K₁) F y) ↔
              ∃ m ∈ ZFSet.omega.{u}, PureK1 W₀ W₁ F₀ X k (branch K₁) (F_of m) y :=
            ⟨fun ⟨F, hF, hp⟩ ↦ by
                by_cases hex : ∃ m ∈ ZFSet.omega.{u}, F = F_of m
                · obtain ⟨m, hm, rfl⟩ := hex; exact ⟨m, hm, hp⟩
                · push Not at hex; exact ((hmiss_other F hF hex).2 hp).elim,
              fun ⟨m, hm, hp⟩ ↦ ⟨F_of m, hF_win m hm, hp⟩⟩
          rw [hP_iff, and_iff_right (tuples_sub_cantor (hK₀Wev (hsub₀ hX))
            (hXsub.trans (cantorRealsIn_sub_of_subset (hsub₀.trans hK₀Wev))) _ hkw
            ((tuples_ext hW₁Wev (hW₀W₁ hX) hkw).symm ▸ hy))]
          exact exists_congr fun m ↦ and_congr_right fun hm ↦ by
            have hγ_lt := hrb ▸ (hch m hm).2
            have hsm := snocSeq_mem hum (TransitiveModel.trans (M := W₀) omega_mem hm)
            have hreg := region_inter_fce (hDu_reg u hum)
              (hDr_reg _ hsm _ (TransitiveModel.trans (M := W₀) hβm hγ_lt))
            have hb' := hih_b _ hγ_lt _ (snocSeq_mem_finSeqs hu_fin hm)
            rw [hb_eq, pureK1_mask hK₀ hW₀W₁ hX hXsub hk hreg hb' hy hnonpos,
              and_iff_right (hhit_u m hm), ← hb_eq]
            exact (ih _ hγ_lt _ (hch m hm).1 rfl).2
  have hβ₀_A : apply r_ev ∅ ∈ A₀ := ZFSet.mem_insert_of_mem _ (hce_ev.rank_mem ∅ hd0)
  have hβ₀_m : apply r_ev ∅ ∈ W₀ := TransitiveModel.trans (M := W₀) hA₀m hβ₀_A
  obtain ⟨hev0, hpk0⟩ := hmain (apply r_ev ∅) ∅ hd0 rfl
  exact ⟨hB_eq ▸ hev0, (evalCodeOn_iff_of_hasEval hCB_big').trans (hBbig_eq ▸ hpk0)⟩

set_option linter.longDeclaration false in
/-- Every deterministic Cantor code `C ∈ M₀[K₀]` (with `0 < k`) is represented
by a ground Borel event `E ∈ M₀.carrier` whose `K₀`-evaluation matches `B ∩ X^k`
and whose `PureK1` truth at `y` matches `evalCodeOn W_ev k C y`. -/
theorem evalCodeOn_iff_pureK1
    {M₀ : CTM.{u}} {W₁ W_ev : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W_ev]
    {F₀ : CaptureFan.System M₀.carrier} {F₁ : CaptureFan.System W₁}
    {K₀ K₁ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F₀.poset K₀) (hK₁ : IsGeneric F₁.poset K₁)
    (hb_eq : branch K₁ = branch K₀)
    {X C B y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hW₁Wev : W₁ ⊆ W_ev)
    (hK₀Wev : (M₀.extend F₀.poset hK₀).carrier ⊆ W_ev)
    (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hk : 0 < k) (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (htr : LargeTransfer M₀.carrier W₁ F₀ F₁ X y k)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C' D', C' ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C' D' →
      ¬ Positive M₀.carrier X (zfNat k) D' → ¬ evalCodeOn W₁ k C' y)
    (hC : C ∈ (M₀.extend F₀.poset hK₀).carrier)
    (_hB : B ∈ (M₀.extend F₀.poset hK₀).carrier)
    (hCB : HasEval (M₀.extend F₀.poset hK₀).carrier
      (cantorRealsIn (M₀.extend F₀.poset hK₀).carrier) (zfNat k) C B) :
    ∃ E ∈ M₀.carrier, CaptureEvents.Borel F₀.poset X (zfNat k) E ∧
      eval (tuples M₀.carrier X (zfNat k)) E K₀ = B ∩ tuples M₀.carrier X (zfNat k) ∧
      (evalCodeOn W_ev k C y ↔ PureK1 M₀.carrier W₁ F₀ X k (branch K₁) E y) := by
  obtain ⟨E_ev, hEvm, α, hα_a1', r_ev, hrevm, hce_ev, hd0, hB_eq⟩ := hasEval_countable_rank hCB
  have hα_a1 : α ∈ aleph1In M₀.carrier :=
    (ccc_aleph1In_eq M₀ F₀.poset (system_hasCCC F₀) hK₀) ▸ hα_a1'
  obtain ⟨C_n, hCnm, hCnN, hCn_val⟩ := hC
  obtain ⟨r_n, hrnm, hrnN, hrn_val⟩ := hrevm
  obtain ⟨E_tab, _, hEt, _, hall⟩ :=
    evalCodeOn_iff_pureK1_of_names hX hXsub hk hTrace hLim hCnm hCnN hrnm hrnN hα_a1
  have hβ₀_A : apply r_ev ∅ ∈ insert α α := ZFSet.mem_insert_of_mem _ (hce_ev.rank_mem ∅ hd0)
  obtain ⟨hEm, hEb⟩ := hEt _ hβ₀_A ∅ empty_mem_finSeqs_fce
  have ⟨hev, hpk⟩ := hall hK₀ hK₁ hb_eq hW₀W₁ hW₁Wev hK₀Wev htr hy hnonpos
    (hCn_val.symm ▸ hCB.1) (hCn_val.symm ▸ hCB.2.1) hEvm
    (by rwa [hCn_val, hrn_val]) hd0 hB_eq
  exact ⟨_, hEm, hEb, by simpa [hrn_val] using hev,
    by simpa [hCn_val, hrn_val] using hpk⟩

end TopologyByExample.Forcing.CaptureTheta
