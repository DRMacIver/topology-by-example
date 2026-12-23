/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeOrderSup
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Uniform `Size`, `Fits`, and `binPairs` power-set bounds across Track A models

Packages `fits_of_cut`, `powersetIn_ext_self`, and the 3-step tower
`M → N → W → U` so that `Size`, `Fits`, and `powersetIn _ (binPairs _) ∈ space _ θ`
hold uniformly in every model appearing in `no_binary_souslin_tree_final`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- A `Cut` subposet inherits `Fits` from its ambient poset. -/
theorem fits_of_cut {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    {P Q : ForcingPoset V} (c : Cut P Q) (hQ : Fits Q θ) : Fits P θ := by
  have hPH : P.P ∈ space V θ := hQ.toSize.subset P.P_mem hQ.points (fun _ h ↦ c.sub h)
  have hpowH : powersetIn V P.P ∈ space V θ :=
    hQ.toSize.subset (powersetIn_mem P.P_mem) hQ.power (fun S hS ↦ by
      obtain ⟨hSV, hSP⟩ := (mem_powersetIn P.P_mem).mp hS
      exact (mem_powersetIn Q.P_mem).mpr ⟨hSV, fun _ hx ↦ c.sub (hSP hx)⟩)
  have hleH : P.le ∈ space V θ :=
    hQ.toSize.subset P.le_mem (hQ.toSize.prod hPH hPH) P.le_subset
  exact ⟨hQ.toSize, hPH, hleH, hpowH⟩

/-- If `B ∈ V` is closed under pairing (`B × B ↪ B` in `V`), `P.P ↪ B` in `V`, and
`powersetIn V B ↪ C` in `V`, then in `V[G]` every `Y ↪ B` has `powersetIn V[G] Y ↪ C`. -/
theorem powersetIn_ext_self (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B C Y : ZFSet.{u}}
    (hBV : B ∈ V.carrier) (hCV : C ∈ V.carrier)
    (hBB : HasInjectionIn V.carrier (ZFSet.prod B B) B)
    (hP_inj : HasInjectionIn V.carrier P.P B)
    (hpow_B : HasInjectionIn V.carrier (powersetIn V.carrier B) C)
    (hYW : Y ∈ (V.extend P hG).carrier)
    (hY_inj : HasInjectionIn (V.extend P hG).carrier Y B) :
    HasInjectionIn (V.extend P hG).carrier (powersetIn (V.extend P hG).carrier Y) C := by
  let : TransitiveModel V.carrier := V.model
  let : TransitiveModel (V.extend P hG).carrier := (V.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  have hraw := powersetIn_inj_of_ext V P hG hBV hP_inj hYW hY_inj
  have hPBB : HasInjectionIn V.carrier (powersetIn V.carrier (ZFSet.prod B B))
      (powersetIn V.carrier B) := by
    obtain ⟨ι, hιV, hιf, hιinj⟩ := hBB
    let g := ZFSet.pairSep (fun S T ↦
      ∀ b ∈ B, b ∈ T ↔ ∃ p ∈ S, ZFSet.pair p b ∈ ι)
      (powersetIn V.carrier (ZFSet.prod B B)) (powersetIn V.carrier B)
    have hgV : g ∈ V.carrier := pairSep_mem (by zfdef)
      (powersetIn_mem (prod_mem hBV hBV)) (powersetIn_mem hBV)
    refine ⟨g, hgV, ⟨Filling.pairSep_subset, fun S hS ↦ ?_⟩,
      fun S₁ hS₁ S₂ hS₂ T _ h1 h2 ↦ ?_⟩
    · obtain ⟨hSV, _⟩ := (mem_powersetIn (prod_mem hBV hBV)).mp hS
      let T := ZFSet.sep (fun b ↦ ∃ p ∈ S, ZFSet.pair p b ∈ ι) B
      have hTV : T ∈ V.carrier := sep_mem_of_definable (by zfdef) hBV
      have hTP : T ∈ powersetIn V.carrier B := (mem_powersetIn hBV).mpr ⟨hTV, ZFSet.sep_subset⟩
      refine ⟨T, Filling.pair_mem_pairSep.mpr ⟨hS, hTP, fun _ hb ↦ by
        rw [ZFSet.mem_sep]; exact and_iff_right hb⟩, fun T' hT' ↦ ?_⟩
      obtain ⟨_, hT'B⟩ := (mem_powersetIn hBV).mp (Filling.pair_mem_pairSep.mp hT').2.1
      have hiff := (Filling.pair_mem_pairSep.mp hT').2.2
      ext b; by_cases hb : b ∈ B
      · rw [hiff b hb, ZFSet.mem_sep]; exact (and_iff_right hb).symm
      · exact ⟨fun h ↦ (hb (hT'B h)).elim, fun h ↦ (hb (ZFSet.sep_subset h)).elim⟩
    · have hiff₁ := (Filling.pair_mem_pairSep.mp h1).2.2
      have hiff₂ := (Filling.pair_mem_pairSep.mp h2).2.2
      have hS₁B := ((mem_powersetIn (prod_mem hBV hBV)).mp hS₁).2
      have hS₂B := ((mem_powersetIn (prod_mem hBV hBV)).mp hS₂).2
      ext p; constructor
      · intro hp
        obtain ⟨b, hpb, -⟩ := hιf.2 p (hS₁B hp)
        have hbB : b ∈ B := by
          obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hpb)
          exact (ZFSet.pair_inj.mp he).2 ▸ hc
        obtain ⟨p', hp'S₂, hp'b⟩ := (hiff₂ b hbB).mp ((hiff₁ b hbB).mpr ⟨p, hp, hpb⟩)
        exact (hιinj p (hS₁B hp) p' (hS₂B hp'S₂) b hbB hpb hp'b) ▸ hp'S₂
      · intro hp
        obtain ⟨b, hpb, -⟩ := hιf.2 p (hS₂B hp)
        have hbB : b ∈ B := by
          obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hpb)
          exact (ZFSet.pair_inj.mp he).2 ▸ hc
        obtain ⟨p', hp'S₁, hp'b⟩ := (hiff₁ b hbB).mp ((hiff₂ b hbB).mpr ⟨p, hp, hpb⟩)
        exact (hιinj p (hS₂B hp) p' (hS₁B hp'S₁) b hbB hpb hp'b) ▸ hp'S₁
  exact hasInjectionIn_trans (powersetIn_mem hYW)
    (hsub (powersetIn_mem (prod_mem hBV hBV))) (hsub hCV) hraw
    (HasInjectionIn.in_larger_model
      (hasInjectionIn_trans (powersetIn_mem (prod_mem hBV hBV))
        (powersetIn_mem hBV) hCV hPBB hpow_B) hsub)

/-- For any infinite ordinal `κ ∈ V`, `powersetIn V (prod κ κ) ↪ powersetIn V κ`,
and in fact `prod (powersetIn V κ) (powersetIn V κ) ↪ powersetIn V κ`. -/
theorem powersetIn_prod_self_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {B : ZFSet.{u}} (hBV : B ∈ V) (hBB : HasInjectionIn V (ZFSet.prod B B) B)
    (h2 : ∃ a b, a ∈ B ∧ b ∈ B ∧ a ≠ b) :
    HasInjectionIn V (ZFSet.prod (powersetIn V B) (powersetIn V B)) (powersetIn V B) := by
  obtain ⟨a₀, b₀, ha₀, hb₀, hne⟩ := h2
  have ha₀V := TransitiveModel.trans hBV ha₀
  have hb₀V := TransitiveModel.trans hBV hb₀
  obtain ⟨ι, hιV, hιf, hιinj⟩ := hBB
  let P := powersetIn V B
  have hPV : P ∈ V := powersetIn_mem hBV
  let enc (S T : ZFSet.{u}) :=
    ZFSet.sep (fun b ↦ (∃ x ∈ S, ZFSet.pair (ZFSet.pair x a₀) b ∈ ι) ∨
      (∃ y ∈ T, ZFSet.pair (ZFSet.pair y b₀) b ∈ ι)) B
  have henc_def : Definable3 V fun S T E ↦ E = enc S T := by
    have hd : Definable3 V fun S T E ↦ ∀ b ∈ V, b ∈ E ↔ b ∈ B ∧
        ((∃ x ∈ S, ZFSet.pair (ZFSet.pair x a₀) b ∈ ι) ∨
          (∃ y ∈ T, ZFSet.pair (ZFSet.pair y b₀) b ∈ ι)) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    constructor
    · intro h; ext b; by_cases hb : b ∈ V
      · rw [h b hb, ZFSet.mem_sep]
      · exact ⟨fun h' ↦ (hb (TransitiveModel.trans (hρ 2) h')).elim,
          fun h' ↦ (hb (TransitiveModel.trans hBV (ZFSet.sep_subset h'))).elim⟩
    · intro h b _; rw [h, ZFSet.mem_sep]
  let g := ZFSet.pairSep (fun p E ↦ ∃ S ∈ P, ∃ T ∈ P, p = ZFSet.pair S T ∧ E = enc S T)
    (ZFSet.prod P P) P
  have hgV : g ∈ V := pairSep_mem (by zfdef [henc_def]) (prod_mem hPV hPV) hPV
  refine ⟨g, hgV, ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩,
    fun p₁ hp₁ p₂ hp₂ E _ h1 h2 ↦ ?_⟩
  · obtain ⟨S, hSP, T, hTP, rfl⟩ := ZFSet.mem_prod.mp hp
    have hSV := ((mem_powersetIn hBV).mp hSP).1
    have hTV := ((mem_powersetIn hBV).mp hTP).1
    have hEV : enc S T ∈ V := sep_mem_of_definable (by zfdef) hBV
    have hEP : enc S T ∈ P := (mem_powersetIn hBV).mpr ⟨hEV, ZFSet.sep_subset⟩
    refine ⟨enc S T, Filling.pair_mem_pairSep.mpr ⟨hp, hEP, S, hSP, T, hTP, rfl, rfl⟩,
      fun E' hE' ↦ ?_⟩
    obtain ⟨-, -, S', _, T', _, he, rfl⟩ := Filling.pair_mem_pairSep.mp hE'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  · obtain ⟨-, -, S₁, hS₁P, T₁, hT₁P, rfl, hE1⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, S₂, hS₂P, T₂, hT₂P, rfl, hE2⟩ := Filling.pair_mem_pairSep.mp h2
    have hEq : enc S₁ T₁ = enc S₂ T₂ := hE1.symm.trans hE2
    have hS₁B := ((mem_powersetIn hBV).mp hS₁P).2
    have hS₂B := ((mem_powersetIn hBV).mp hS₂P).2
    have hT₁B := ((mem_powersetIn hBV).mp hT₁P).2
    have hT₂B := ((mem_powersetIn hBV).mp hT₂P).2
    have hS : S₁ = S₂ := by
      ext x; constructor
      · intro hx
        obtain ⟨b, hb, -⟩ := hιf.2 (ZFSet.pair x a₀) (ZFSet.pair_mem_prod.mpr ⟨hS₁B hx, ha₀⟩)
        have hbB : b ∈ B := by
          obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hb)
          exact (ZFSet.pair_inj.mp he).2 ▸ hc
        have hmem : b ∈ enc S₂ T₂ := hEq ▸ ZFSet.mem_sep.mpr ⟨hbB, .inl ⟨x, hx, hb⟩⟩
        rcases (ZFSet.mem_sep.mp hmem).2 with ⟨x', hx', hbx'⟩ | ⟨y', hy', hby'⟩
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hS₁B hx, ha₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hS₂B hx', ha₀⟩) b hbB hb hbx'
          exact (ZFSet.pair_inj.mp this).1 ▸ hx'
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hS₁B hx, ha₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hT₂B hy', hb₀⟩) b hbB hb hby'
          exact (hne (ZFSet.pair_inj.mp this).2).elim
      · intro hx
        obtain ⟨b, hb, -⟩ := hιf.2 (ZFSet.pair x a₀) (ZFSet.pair_mem_prod.mpr ⟨hS₂B hx, ha₀⟩)
        have hbB : b ∈ B := by
          obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hb)
          exact (ZFSet.pair_inj.mp he).2 ▸ hc
        have hmem : b ∈ enc S₁ T₁ := hEq.symm ▸ ZFSet.mem_sep.mpr ⟨hbB, .inl ⟨x, hx, hb⟩⟩
        rcases (ZFSet.mem_sep.mp hmem).2 with ⟨x', hx', hbx'⟩ | ⟨y', hy', hby'⟩
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hS₂B hx, ha₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hS₁B hx', ha₀⟩) b hbB hb hbx'
          exact (ZFSet.pair_inj.mp this).1 ▸ hx'
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hS₂B hx, ha₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hT₁B hy', hb₀⟩) b hbB hb hby'
          exact (hne (ZFSet.pair_inj.mp this).2).elim
    have hT : T₁ = T₂ := by
      ext y; constructor
      · intro hy
        obtain ⟨b, hb, -⟩ := hιf.2 (ZFSet.pair y b₀) (ZFSet.pair_mem_prod.mpr ⟨hT₁B hy, hb₀⟩)
        have hbB : b ∈ B := by
          obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hb)
          exact (ZFSet.pair_inj.mp he).2 ▸ hc
        have hmem : b ∈ enc S₂ T₂ := hEq ▸ ZFSet.mem_sep.mpr ⟨hbB, .inr ⟨y, hy, hb⟩⟩
        rcases (ZFSet.mem_sep.mp hmem).2 with ⟨x', hx', hbx'⟩ | ⟨y', hy', hby'⟩
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hT₁B hy, hb₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hS₂B hx', ha₀⟩) b hbB hb hbx'
          exact (hne (ZFSet.pair_inj.mp this).2.symm).elim
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hT₁B hy, hb₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hT₂B hy', hb₀⟩) b hbB hb hby'
          exact (ZFSet.pair_inj.mp this).1 ▸ hy'
      · intro hy
        obtain ⟨b, hb, -⟩ := hιf.2 (ZFSet.pair y b₀) (ZFSet.pair_mem_prod.mpr ⟨hT₂B hy, hb₀⟩)
        have hbB : b ∈ B := by
          obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hb)
          exact (ZFSet.pair_inj.mp he).2 ▸ hc
        have hmem : b ∈ enc S₁ T₁ := hEq.symm ▸ ZFSet.mem_sep.mpr ⟨hbB, .inr ⟨y, hy, hb⟩⟩
        rcases (ZFSet.mem_sep.mp hmem).2 with ⟨x', hx', hbx'⟩ | ⟨y', hy', hby'⟩
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hT₂B hy, hb₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hS₁B hx', ha₀⟩) b hbB hb hbx'
          exact (hne (ZFSet.pair_inj.mp this).2.symm).elim
        · have := hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hT₂B hy, hb₀⟩)
            _ (ZFSet.pair_mem_prod.mpr ⟨hT₁B hy', hb₀⟩) b hbB hb hby'
          exact (ZFSet.pair_inj.mp this).1 ▸ hy'
    rw [hS, hT]

end TopologyByExample.Forcing.CaptureFinal
