/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeSpace
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Uniform space bounds for the large-power Souslin-hypothesis models

Establishes `iterPow_three_step_bounds`: given an infinite cardinal `B₀ ∈ M` bounding
`aleph2In M`, `tc R.P`, `γ_hor`, and `γ_ord`, and `iterPowProd M B₀ 6 ∈ space M θ`,
every extension `M → N → W → U` satisfies `Size`, `Fits`, and has both
`powersetIn U (binPairs U)` and `powersetIn U (binPairs U × ω)` in `space U θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Any injection `Y ↪ B` inside `V` induces an injection `powersetIn V Y ↪ powersetIn V B`. -/
private theorem powerset_inj_of_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {Y B : ZFSet.{u}} (hYV : Y ∈ V) (hBV : B ∈ V) (hinj : HasInjectionIn V Y B) :
    HasInjectionIn V (powersetIn V Y) (powersetIn V B) := by
  obtain ⟨ι, hιV, hιf, hιinj⟩ := hinj
  let g := ZFSet.pairSep (fun S T ↦ ∀ b ∈ B, b ∈ T ↔ ∃ y ∈ S, ZFSet.pair y b ∈ ι)
    (powersetIn V Y) (powersetIn V B)
  refine ⟨g, pairSep_mem (by zfdef) (powersetIn_mem hYV) (powersetIn_mem hBV),
    ⟨Filling.pairSep_subset, fun S hS ↦ ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 ↦ ?_⟩
  · have hSV := ((mem_powersetIn hYV).mp hS).1
    let T := ZFSet.sep (fun b ↦ ∃ y ∈ S, ZFSet.pair y b ∈ ι) B
    refine ⟨T, Filling.pair_mem_pairSep.mpr ⟨hS,
      (mem_powersetIn hBV).mpr ⟨sep_mem_of_definable (by zfdef) hBV, ZFSet.sep_subset⟩,
      fun _ hb ↦ by rw [ZFSet.mem_sep]; exact and_iff_right hb⟩, fun T' hT' ↦ ?_⟩
    obtain ⟨_, hT'B⟩ := (mem_powersetIn hBV).mp (Filling.pair_mem_pairSep.mp hT').2.1
    ext b; by_cases hb : b ∈ B
    · rw [(Filling.pair_mem_pairSep.mp hT').2.2 b hb, ZFSet.mem_sep]
      exact (and_iff_right hb).symm
    · exact ⟨fun h ↦ (hb (hT'B h)).elim, fun h ↦ (hb (ZFSet.sep_subset h)).elim⟩
  · have hS₁Y := ((mem_powersetIn hYV).mp hS₁).2
    have hS₂Y := ((mem_powersetIn hYV).mp hS₂).2
    ext y; constructor
    · intro hy
      obtain ⟨b, hyb, -⟩ := hιf.2 y (hS₁Y hy)
      have hbB : b ∈ B := by
        obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hyb)
        exact (ZFSet.pair_inj.mp he).2 ▸ hc
      obtain ⟨y', hy', hy'b⟩ := ((Filling.pair_mem_pairSep.mp h2).2.2 b hbB).mp
        (((Filling.pair_mem_pairSep.mp h1).2.2 b hbB).mpr ⟨y, hy, hyb⟩)
      exact (hιinj y (hS₁Y hy) y' (hS₂Y hy') b hbB hyb hy'b) ▸ hy'
    · intro hy
      obtain ⟨b, hyb, -⟩ := hιf.2 y (hS₂Y hy)
      have hbB : b ∈ B := by
        obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hιf.1 hyb)
        exact (ZFSet.pair_inj.mp he).2 ▸ hc
      obtain ⟨y', hy', hy'b⟩ := ((Filling.pair_mem_pairSep.mp h1).2.2 b hbB).mp
        (((Filling.pair_mem_pairSep.mp h2).2.2 b hbB).mpr ⟨y, hy, hyb⟩)
      exact (hιinj y (hS₂Y hy) y' (hS₁Y hy') b hbB hyb hy'b) ▸ hy'

/-- Any injection `Y ↪ B` inside `V` induces `Y × Y ↪ B × B`. -/
private theorem prod_inj_of_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {Y B : ZFSet.{u}} (hYV : Y ∈ V) (hBV : B ∈ V) (hinj : HasInjectionIn V Y B) :
    HasInjectionIn V (ZFSet.prod Y Y) (ZFSet.prod B B) := by
  obtain ⟨f, hfV, hff, hfinj⟩ := hinj
  let g := ZFSet.pairSep (fun p q ↦ ∃ x₁ ∈ Y, ∃ x₂ ∈ Y, ∃ y₁ ∈ B, ∃ y₂ ∈ B,
    p = ZFSet.pair x₁ x₂ ∧ q = ZFSet.pair y₁ y₂ ∧
    ZFSet.pair x₁ y₁ ∈ f ∧ ZFSet.pair x₂ y₂ ∈ f) (ZFSet.prod Y Y) (ZFSet.prod B B)
  refine ⟨g, pairSep_mem (by zfdef) (prod_mem hYV hYV) (prod_mem hBV hBV),
    ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ ?_⟩
  · obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨y₁, hy₁f, -⟩ := hff.2 x₁ hx₁; obtain ⟨y₂, hy₂f, -⟩ := hff.2 x₂ hx₂
    have hy₁ : y₁ ∈ B := by
      obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hff.1 hy₁f)
      exact (ZFSet.pair_inj.mp he).2 ▸ hc
    have hy₂ : y₂ ∈ B := by
      obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hff.1 hy₂f)
      exact (ZFSet.pair_inj.mp he).2 ▸ hc
    refine ⟨ZFSet.pair y₁ y₂, Filling.pair_mem_pairSep.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hy₁, hy₂⟩, x₁, hx₁, x₂, hx₂, y₁, hy₁, y₂, hy₂,
        rfl, rfl, hy₁f, hy₂f⟩, fun q hq ↦ ?_⟩
    obtain ⟨-, -, x₁', _, x₂', _, y₁', _, y₂', _, he, rfl, hf1, hf2⟩ :=
      Filling.pair_mem_pairSep.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [(hff.2 x₁ hx₁).unique hf1 hy₁f, (hff.2 x₂ hx₂).unique hf2 hy₂f]
  · obtain ⟨-, -, x₁, hx₁, x₂, hx₂, y₁, hy₁, y₂, hy₂, rfl, hq1, hf1, hf2⟩ :=
      Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, x₁', hx₁', x₂', hx₂', y₁', _, y₂', _, rfl, hq2, hf1', hf2'⟩ :=
      Filling.pair_mem_pairSep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
    rw [hfinj x₁ hx₁ x₁' hx₁' y₁ hy₁ hf1 hf1', hfinj x₂ hx₂ x₂' hx₂' y₂ hy₂ hf2 hf2']

/-- Injection `Y ↪ B₁ = powersetIn M (B₀ × B₀)` from `Y ↪ B₀` (for nonempty `B₀`). -/
private theorem inj_pow_of_inj_base {V : Set ZFSet.{u}} [TransitiveModel V]
    {B₀ : ZFSet.{u}} (hB₀V : B₀ ∈ V) (hb₀ : ∃ b, b ∈ B₀) :
    HasInjectionIn V (powersetIn V B₀) (powersetIn V (ZFSet.prod B₀ B₀)) := by
  obtain ⟨b₀, hb₀M⟩ := hb₀
  have hb₀V : b₀ ∈ V := TransitiveModel.trans hB₀V hb₀M
  have hprodV : ZFSet.prod B₀ B₀ ∈ V := prod_mem hB₀V hB₀V
  let g := ZFSet.pairSep (fun S T ↦ T = ZFSet.sep (fun p ↦ ∃ x ∈ S, p = ZFSet.pair x b₀)
    (ZFSet.prod B₀ B₀)) (powersetIn V B₀) (powersetIn V (ZFSet.prod B₀ B₀))
  have hdef : Definable2 V fun S T ↦ T = ZFSet.sep (fun p ↦ ∃ x ∈ S, p = ZFSet.pair x b₀)
      (ZFSet.prod B₀ B₀) := by
    have hd : Definable2 V fun S T ↦ ∀ p ∈ V, p ∈ T ↔ p ∈ ZFSet.prod B₀ B₀ ∧
        ∃ x ∈ S, p = ZFSet.pair x b₀ := by zfdef [hprodV, hb₀V]
    refine hd.of_iff fun ρ hρ ↦ ?_
    constructor
    · intro h; ext p; by_cases hp : p ∈ V
      · rw [h p hp, ZFSet.mem_sep]
      · exact ⟨fun h' ↦ (hp (TransitiveModel.trans (hρ 1) h')).elim,
          fun h' ↦ (hp (TransitiveModel.trans (prod_mem hB₀V hB₀V) (ZFSet.sep_subset h'))).elim⟩
    · intro h p _; rw [h, ZFSet.mem_sep]
  refine ⟨g, pairSep_mem hdef (powersetIn_mem hB₀V) (powersetIn_mem (prod_mem hB₀V hB₀V)),
    ⟨Filling.pairSep_subset, fun S hS ↦ ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 ↦ ?_⟩
  · have hSV := ((mem_powersetIn hB₀V).mp hS).1
    let T := ZFSet.sep (fun p ↦ ∃ x ∈ S, p = ZFSet.pair x b₀) (ZFSet.prod B₀ B₀)
    exact ⟨T, Filling.pair_mem_pairSep.mpr ⟨hS, (mem_powersetIn (prod_mem hB₀V hB₀V)).mpr
      ⟨sep_mem_of_definable (by zfdef) (prod_mem hB₀V hB₀V), ZFSet.sep_subset⟩, rfl⟩,
      fun _ hT' ↦ (Filling.pair_mem_pairSep.mp hT').2.2⟩
  · have hEq : ZFSet.sep (fun p ↦ ∃ x ∈ S₁, p = ZFSet.pair x b₀) (ZFSet.prod B₀ B₀) =
        ZFSet.sep (fun p ↦ ∃ x ∈ S₂, p = ZFSet.pair x b₀) (ZFSet.prod B₀ B₀) :=
      (Filling.pair_mem_pairSep.mp h1).2.2.symm.trans (Filling.pair_mem_pairSep.mp h2).2.2
    have hS₁B := ((mem_powersetIn hB₀V).mp hS₁).2
    have hS₂B := ((mem_powersetIn hB₀V).mp hS₂).2
    ext x; constructor
    · intro hx
      have hm : ZFSet.pair x b₀ ∈ ZFSet.sep (fun p ↦ ∃ x ∈ S₂, p = ZFSet.pair x b₀)
          (ZFSet.prod B₀ B₀) :=
        hEq ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS₁B hx, hb₀M⟩, x, hx, rfl⟩
      obtain ⟨-, x', hx', he⟩ := ZFSet.mem_sep.mp hm
      exact (ZFSet.pair_inj.mp he).1 ▸ hx'
    · intro hx
      have hm : ZFSet.pair x b₀ ∈ ZFSet.sep (fun p ↦ ∃ x ∈ S₁, p = ZFSet.pair x b₀)
          (ZFSet.prod B₀ B₀) :=
        hEq.symm ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS₂B hx, hb₀M⟩, x, hx, rfl⟩
      obtain ⟨-, x', hx', he⟩ := ZFSet.mem_sep.mp hm
      exact (ZFSet.pair_inj.mp he).1 ▸ hx'

/-- Product of two injections into `B` followed by a pairing injection `B × B ↪ B`. -/
private theorem prod_inj_into_self {V : Set ZFSet.{u}} [TransitiveModel V]
    {X Y B : ZFSet.{u}} (hXV : X ∈ V) (hYV : Y ∈ V) (hBV : B ∈ V)
    (hX : HasInjectionIn V X B) (hY : HasInjectionIn V Y B)
    (hBB : HasInjectionIn V (ZFSet.prod B B) B) :
    HasInjectionIn V (ZFSet.prod X Y) B := by
  obtain ⟨f, hfV, hff, hfinj⟩ := hX
  obtain ⟨g, hgV, hgf, hginj⟩ := hY
  let p_inj := ZFSet.pairSep (fun p q ↦ ∃ x ∈ X, ∃ y ∈ Y,
    ∃ a ∈ B, ∃ b ∈ B,
    p = ZFSet.pair x y ∧ q = ZFSet.pair a b ∧ ZFSet.pair x a ∈ f ∧ ZFSet.pair y b ∈ g)
    (ZFSet.prod X Y) (ZFSet.prod B B)
  have h1 : HasInjectionIn V (ZFSet.prod X Y) (ZFSet.prod B B) := by
    refine ⟨p_inj, pairSep_mem (by zfdef) (prod_mem hXV hYV) (prod_mem hBV hBV),
      ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨a, hax, -⟩ := hff.2 x hx; obtain ⟨b, hby, -⟩ := hgf.2 y hy
      have ha : a ∈ B := by
        obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hff.1 hax)
        exact (ZFSet.pair_inj.mp he).2 ▸ hc
      have hb : b ∈ B := by
        obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hgf.1 hby)
        exact (ZFSet.pair_inj.mp he).2 ▸ hc
      refine ⟨ZFSet.pair a b, Filling.pair_mem_pairSep.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, x, hx, y, hy, a, ha, b, hb,
          rfl, rfl, hax, hby⟩, fun q hq ↦ ?_⟩
      obtain ⟨-, -, x', _, y', _, a', _, b', _, he, rfl, hf1, hg1⟩ :=
        Filling.pair_mem_pairSep.mp hq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [(hff.2 x hx).unique hf1 hax, (hgf.2 y hy).unique hg1 hby]
    · obtain ⟨-, -, x₁, hx₁, y₁, hy₁, a₁, ha₁, b₁, hb₁, rfl, hq1, hf1, hg1⟩ :=
        Filling.pair_mem_pairSep.mp h1
      obtain ⟨-, -, x₂, hx₂, y₂, hy₂, a₂, _, b₂, _, rfl, hq2, hf2, hg2⟩ :=
        Filling.pair_mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      rw [hfinj x₁ hx₁ x₂ hx₂ a₁ ha₁ hf1 hf2, hginj y₁ hy₁ y₂ hy₂ b₁ hb₁ hg1 hg2]
  exact hasInjectionIn_trans (prod_mem hXV hYV) (prod_mem hBV hBV) hBV h1 hBB

/-- Helper: `iterPowProd M B₀ 1` is closed under finite products and contains `powersetIn M B₀`. -/
private theorem iterPow1_properties {B₀ : ZFSet.{u}}
    (hB₀M : B₀ ∈ M.carrier) (hB₀Card : IsCardinalIn M.carrier B₀)
    (hB₀W : ZFSet.omega.{u} ⊆ B₀) :
    HasInjectionIn M.carrier (ZFSet.prod B₀ B₀) B₀ ∧
    HasInjectionIn M.carrier (powersetIn M.carrier B₀) (iterPowProd M.carrier B₀ 1) ∧
    HasInjectionIn M.carrier
      (ZFSet.prod (iterPowProd M.carrier B₀ 1) (iterPowProd M.carrier B₀ 1))
      (iterPowProd M.carrier B₀ 1) ∧
    HasInjectionIn M.carrier (powersetIn M.carrier (iterPowProd M.carrier B₀ 1))
      (iterPowProd M.carrier B₀ 2) := by
  have hBB := hasInjectionIn_card_prod_self hB₀M hB₀Card hB₀W
  have hB₀_2 : ∃ a b, a ∈ B₀ ∧ b ∈ B₀ ∧ a ≠ b :=
    ⟨∅, insert ∅ ∅, hB₀W ZFSet.omega_zero, hB₀W (ZFSet.omega_succ ZFSet.omega_zero),
      fun he ↦ ZFSet.notMem_empty ∅
        (@Eq.subst _ (fun x ↦ (∅ : ZFSet.{u}) ∈ x) _ _ he.symm (ZFSet.mem_insert ∅ ∅))⟩
  have hB1M : iterPowProd M.carrier B₀ 1 ∈ M.carrier := iterPowProd_mem hB₀M 1
  have hP0_1 : HasInjectionIn M.carrier (powersetIn M.carrier B₀) (iterPowProd M.carrier B₀ 1) :=
    inj_pow_of_inj_base hB₀M ⟨∅, hB₀W ZFSet.omega_zero⟩
  have hB1_2 : ∃ a b, a ∈ iterPowProd M.carrier B₀ 1 ∧
      b ∈ iterPowProd M.carrier B₀ 1 ∧ a ≠ b :=
    ⟨∅, {ZFSet.pair ∅ ∅},
      (mem_powersetIn (prod_mem hB₀M hB₀M)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
      (mem_powersetIn (prod_mem hB₀M hB₀M)).mpr
        ⟨singleton_mem (pair_mem (empty_mem _) (empty_mem _)),
        fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸
          ZFSet.pair_mem_prod.mpr ⟨hB₀W ZFSet.omega_zero, hB₀W ZFSet.omega_zero⟩⟩,
      fun he ↦ ZFSet.notMem_empty _ (he.symm ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hB1_prod : HasInjectionIn M.carrier
      (ZFSet.prod (iterPowProd M.carrier B₀ 1) (iterPowProd M.carrier B₀ 1))
      (iterPowProd M.carrier B₀ 1) := by
    have hP1_to_P := powerset_inj_of_inj (prod_mem hB₀M hB₀M) hB₀M hBB
    have h1 := prod_inj_of_inj hB1M (powersetIn_mem hB₀M) hP1_to_P
    exact hasInjectionIn_trans (prod_mem hB1M hB1M)
      (prod_mem (powersetIn_mem hB₀M) (powersetIn_mem hB₀M)) hB1M h1
      (hasInjectionIn_trans (prod_mem (powersetIn_mem hB₀M) (powersetIn_mem hB₀M))
        (powersetIn_mem hB₀M) hB1M (powersetIn_prod_self_inj hB₀M hBB hB₀_2) hP0_1)
  have hP1_2 : HasInjectionIn M.carrier (powersetIn M.carrier (iterPowProd M.carrier B₀ 1))
      (iterPowProd M.carrier B₀ 2) :=
    inj_pow_of_inj_base hB1M ⟨_, hB1_2.choose_spec.choose_spec.1⟩
  exact ⟨hBB, hP0_1, hB1_prod, hP1_2⟩

/-- Clean 3-step `Size`, `Fits`, and `binPairs` power-set tower across `M → N → W → U`. -/
theorem iterPow_three_step_bounds {hP : PowerBase M} (sd : SourceData hP)
    {B₀ γ_hor γ_ord : ZFSet.{u}}
    (hB₀M : B₀ ∈ M.carrier) (hB₀Card : IsCardinalIn M.carrier B₀)
    (hB₀W : ZFSet.omega.{u} ⊆ B₀) (hB₀2 : aleph2In M.carrier ⊆ B₀)
    (hR_B : HasInjectionIn M.carrier (tc (symPrep M.carrier (aleph2In M.carrier)
      aleph2In_mem).P) B₀)
    (hγ_horM : γ_hor ∈ M.carrier) (hγ_ordM : γ_ord ∈ M.carrier)
    (hγ_hor_O : γ_hor.IsOrdinal) (hγ_ord_O : γ_ord.IsOrdinal)
    (hγ_hor_B : HasInjectionIn M.carrier γ_hor B₀)
    (hγ_ord_B : HasInjectionIn M.carrier γ_ord B₀)
    (hγ_hor : ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      cardIn (M.extend _ hg).carrier (tc ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) ∈
        γ_hor)
    (hγ_ord : ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
        cardIn ((sd.toSource.layout hg).world hH).carrier
          (tc ((sd.toSource.layout hg).order hH).P) ∈ γ_ord)
    {θ : ZFSet.{u}} (hθM : Size M.carrier θ)
    (hiter : iterPowProd M.carrier B₀ 6 ∈ space M.carrier θ) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    Fits R θ ∧
    ∀ G (hg : IsGeneric R G),
      let N := M.extend R hg
      let L := sd.toSource.layout hg
      let hκδ := sd.toSource.last hg
      Size N.carrier θ ∧ Fits (L.hor hκδ) θ ∧
      ∀ H (hH : IsGeneric (L.hor hκδ) H),
        let W := L.world hH
        Size W.carrier θ ∧ Fits (L.order hH) θ ∧
        ∀ J (hJ : IsGeneric (L.order hH) J),
          let U := W.extend (L.order hH) hJ
          letI : TransitiveModel U.carrier := U.model
          Size U.carrier θ ∧
          powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
          powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
            space U.carrier θ := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨hBB, hP0_1, hB1_prod, hP1_2⟩ := iterPow1_properties hB₀M hB₀Card hB₀W
  have hB1M : iterPowProd M.carrier B₀ 1 ∈ M.carrier := iterPowProd_mem hB₀M 1
  have hB2M : iterPowProd M.carrier B₀ 2 ∈ M.carrier := iterPowProd_mem hB₀M 2
  have hM_step {k : ℕ} (hk : k ≤ 6) :
      HasInjectionIn M.carrier (iterPowProd M.carrier B₀ k) (iterPowProd M.carrier B₀ 6) :=
    iterPowProd_mono_inj hB₀M hk
  have hiter_up {V : Set ZFSet.{u}} [TransitiveModel V] (hMV : M.carrier ⊆ V)
      (hθV : Size V θ) : iterPowProd M.carrier B₀ 6 ∈ space V θ := by
    obtain ⟨h6M, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθM.mem hθM.regular.1).mp hiter
    exact (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr
      ⟨hMV h6M, μ, hμθ, HasInjectionIn.in_larger_model hμi hMV⟩
  have hinj_up {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
      (hMV : M.carrier ⊆ V) (hXV : X ∈ V) (hX : HasInjectionIn V X B₀) (n : ℕ) :
      HasInjectionIn V X (iterPowProd M.carrier B₀ n) :=
    hasInjectionIn_trans hXV (hMV hB₀M) (hMV (iterPowProd_mem hB₀M n)) hX
      (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (Nat.zero_le n)) hMV)
  have hR_P_B : HasInjectionIn M.carrier R.P B₀ :=
    hasInjectionIn_trans R.P_mem (tc_mem R.P_mem) hB₀M
      (hasInjectionIn_of_subset R.P_mem (subset_tc R.P)) hR_B
  have hR_fits : Fits R θ :=
    fits_of_tc_inj subset_rfl hB₀M hθM hiter hR_B
      (hasInjectionIn_trans (powersetIn_mem R.P_mem) (iterPowProd_mem hB₀M 1)
        (iterPowProd_mem hB₀M 6)
        (hasInjectionIn_trans (powersetIn_mem R.P_mem) (powersetIn_mem hB₀M)
          (iterPowProd_mem hB₀M 1) (powerset_inj_of_inj R.P_mem hB₀M hR_P_B) hP0_1)
        (hM_step (by decide)))
  refine ⟨hR_fits, fun G hg ↦ ?_⟩
  let N := M.extend R hg
  let L := sd.toSource.layout hg
  let hκδ := sd.toSource.last hg
  have hsub_MN : M.carrier ⊆ N.carrier := subset_genericExtension R hg.one_mem
  have h1N : aleph1In N.carrier = aleph1In M.carrier := sd.toSource.first hg
  have hθN : Size N.carrier θ :=
    ⟨hsub_MN hθM.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn M R hR_fits.mem hR_fits.regular hR_fits.omega
        hR_fits.points hg, h1N ▸ hθM.large⟩
  have hiterN : iterPowProd M.carrier B₀ 6 ∈ space N.carrier θ := hiter_up hsub_MN hθN
  have hB0_N_1 := fun Y (hYN : Y ∈ N.carrier) (hYB : HasInjectionIn N.carrier Y B₀) ↦
    powersetIn_ext_self M R hg hB₀M hB1M hBB hR_P_B hP0_1 hYN hYB
  have hB1_N_2 := fun Y (hYN : Y ∈ N.carrier)
      (hYB : HasInjectionIn N.carrier Y (iterPowProd M.carrier B₀ 1)) ↦
    powersetIn_ext_self M R hg hB1M hB2M hB1_prod
      (hinj_up subset_rfl R.P_mem hR_P_B 1) hP1_2 hYN hYB
  have hhor_tc_B : HasInjectionIn N.carrier (tc (L.hor hκδ).P) B₀ :=
    hasInjectionIn_trans (tc_mem (L.hor hκδ).P_mem)
      (cardIn_mem (tc_mem (L.hor hκδ).P_mem)) (hsub_MN hB₀M)
      (hasInjectionIn_cardIn (tc_mem (L.hor hκδ).P_mem))
      (hasInjectionIn_trans (cardIn_mem (tc_mem (L.hor hκδ).P_mem))
        (hsub_MN hγ_horM) (hsub_MN hB₀M)
        (hasInjectionIn_of_subset (cardIn_mem (tc_mem (L.hor hκδ).P_mem))
          (fun x hx ↦ hγ_hor_O.isTransitive _ (hγ_hor G hg) hx))
        (HasInjectionIn.in_larger_model hγ_hor_B hsub_MN))
  have hhor_P_B : HasInjectionIn N.carrier (L.hor hκδ).P B₀ :=
    hasInjectionIn_trans (L.hor hκδ).P_mem (tc_mem (L.hor hκδ).P_mem) (hsub_MN hB₀M)
      (hasInjectionIn_of_subset (L.hor hκδ).P_mem (subset_tc _)) hhor_tc_B
  have hhor_fits : Fits (L.hor hκδ) θ :=
    fits_of_tc_inj hsub_MN hB₀M hθN hiterN hhor_tc_B
      (hasInjectionIn_trans (powersetIn_mem (L.hor hκδ).P_mem) (hsub_MN hB1M)
        (hsub_MN (iterPowProd_mem hB₀M 6)) (hB0_N_1 _ (L.hor hκδ).P_mem hhor_P_B)
        (HasInjectionIn.in_larger_model (hM_step (by decide)) hsub_MN))
  refine ⟨hθN, hhor_fits, fun H hH ↦ ?_⟩
  let W := L.world hH
  have hsub_NW : N.carrier ⊆ W.carrier := subset_genericExtension _ hH.one_mem
  have hsub_MW : M.carrier ⊆ W.carrier := hsub_MN.trans hsub_NW
  have hhor_ccc : HasCCC N.carrier (L.hor hκδ) := (sd.chainAt hg).hor_ccc hκδ
  have h1W : aleph1In W.carrier = aleph1In M.carrier :=
    (ccc_preserves_aleph1 _ hhor_ccc hH).trans h1N
  have hθW : Size W.carrier θ :=
    ⟨hsub_MW hθM.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn N (L.hor hκδ) hθN.mem hθN.regular hθN.omega
        hhor_fits.points hH, h1W ▸ hθM.large⟩
  have hiterW : iterPowProd M.carrier B₀ 6 ∈ space W.carrier θ := hiter_up hsub_MW hθW
  have hB0_W_1 := fun Y (hYW : Y ∈ W.carrier) (hYB : HasInjectionIn W.carrier Y B₀) ↦
    powersetIn_ext_self N (L.hor hκδ) hH (hsub_MN hB₀M) (hsub_MN hB1M)
      (HasInjectionIn.in_larger_model hBB hsub_MN) hhor_P_B
      (hB0_N_1 B₀ (hsub_MN hB₀M) (hasInjectionIn_refl (hsub_MN hB₀M))) hYW hYB
  have hB1_W_2 := fun Y (hYW : Y ∈ W.carrier)
      (hYB : HasInjectionIn W.carrier Y (iterPowProd M.carrier B₀ 1)) ↦
    powersetIn_ext_self N (L.hor hκδ) hH (hsub_MN hB1M) (hsub_MN hB2M)
      (HasInjectionIn.in_larger_model hB1_prod hsub_MN)
      (hinj_up hsub_MN (L.hor hκδ).P_mem hhor_P_B 1)
      (hB1_N_2 _ (hsub_MN hB1M) (hasInjectionIn_refl (hsub_MN hB1M))) hYW hYB
  have hord_tc_B : HasInjectionIn W.carrier (tc (L.order hH).P) B₀ :=
    hasInjectionIn_trans (tc_mem (L.order hH).P_mem)
      (cardIn_mem (tc_mem (L.order hH).P_mem)) (hsub_MW hB₀M)
      (hasInjectionIn_cardIn (tc_mem (L.order hH).P_mem))
      (hasInjectionIn_trans (cardIn_mem (tc_mem (L.order hH).P_mem))
        (hsub_MW hγ_ordM) (hsub_MW hB₀M)
        (hasInjectionIn_of_subset (cardIn_mem (tc_mem (L.order hH).P_mem))
          (fun x hx ↦ hγ_ord_O.isTransitive _ (hγ_ord G hg H hH) hx))
        (HasInjectionIn.in_larger_model hγ_ord_B hsub_MW))
  have hord_P_B : HasInjectionIn W.carrier (L.order hH).P B₀ :=
    hasInjectionIn_trans (L.order hH).P_mem (tc_mem (L.order hH).P_mem) (hsub_MW hB₀M)
      (hasInjectionIn_of_subset (L.order hH).P_mem (subset_tc _)) hord_tc_B
  have hord_fits : Fits (L.order hH) θ :=
    fits_of_tc_inj hsub_MW hB₀M hθW hiterW hord_tc_B
      (hasInjectionIn_trans (powersetIn_mem (L.order hH).P_mem) (hsub_MW hB1M)
        (hsub_MW (iterPowProd_mem hB₀M 6)) (hB0_W_1 _ (L.order hH).P_mem hord_P_B)
        (HasInjectionIn.in_larger_model (hM_step (by decide)) hsub_MW))
  refine ⟨hθW, hord_fits, fun J hJ ↦ ?_⟩
  let U := W.extend (L.order hH) hJ
  let : TransitiveModel U.carrier := U.model
  have hsub_WU : W.carrier ⊆ U.carrier := subset_genericExtension _ hJ.one_mem
  have hsub_MU : M.carrier ⊆ U.carrier := hsub_MW.trans hsub_WU
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  have hord_cc : HasAleph2CC W.carrier (L.order hH) :=
    layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH
  have hord_noNew : NoNewReals.NoNew (L.order hH) :=
    noNew_of_quiet ((hX₁.preserved hκδ).quiet hH)
  have h1U : aleph1In U.carrier = aleph1In M.carrier :=
    (omegaCovers_of_noNew_aleph2CC _ _ hord_noNew hord_cc hJ).aleph1.trans h1W
  have hθU : Size U.carrier θ :=
    ⟨hsub_MU hθM.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn W (L.order hH) hθW.mem hθW.regular hθW.omega
        hord_fits.points hJ, h1U ▸ hθM.large⟩
  have hiterU : iterPowProd M.carrier B₀ 6 ∈ space U.carrier θ := hiter_up hsub_MU hθU
  have hB0_U_1 := fun Y (hYU : Y ∈ U.carrier) (hYB : HasInjectionIn U.carrier Y B₀) ↦
    powersetIn_ext_self W (L.order hH) hJ (hsub_MW hB₀M) (hsub_MW hB1M)
      (HasInjectionIn.in_larger_model hBB hsub_MW) hord_P_B
      (hB0_W_1 B₀ (hsub_MW hB₀M) (hasInjectionIn_refl (hsub_MW hB₀M))) hYU hYB
  have hB1_U_2 := fun Y (hYU : Y ∈ U.carrier)
      (hYB : HasInjectionIn U.carrier Y (iterPowProd M.carrier B₀ 1)) ↦
    powersetIn_ext_self W (L.order hH) hJ (hsub_MW hB1M) (hsub_MW hB2M)
      (HasInjectionIn.in_larger_model hB1_prod hsub_MW)
      (hinj_up hsub_MW (L.order hH).P_mem hord_P_B 1)
      (hB1_W_2 _ (hsub_MW hB1M) (hasInjectionIn_refl (hsub_MW hB1M))) hYU hYB
  have h1_sub_B0 : aleph1In U.carrier ⊆ B₀ := by
    rw [h1U]; exact fun x hx ↦ hB₀2 (isOrdinal_aleph2In.mem_trans hx aleph1In_mem_aleph2In)
  have h2_sub_B0 : zfNat.{u} 2 ⊆ B₀ :=
    fun x hx ↦ hB₀W (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have h2U : zfNat.{u} 2 ∈ U.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hBP_B1 : HasInjectionIn U.carrier (binPairs U.carrier) (iterPowProd M.carrier B₀ 1) :=
    hasInjectionIn_trans binPairs_mem (powersetIn_mem (hsub_MU hB₀M)) (hsub_MU hB1M)
      (powerset_inj_of_inj (prod_mem aleph1In_mem h2U) (hsub_MU hB₀M)
        (hasInjectionIn_trans (prod_mem aleph1In_mem h2U)
          (prod_mem (hsub_MU hB₀M) (hsub_MU hB₀M)) (hsub_MU hB₀M)
          (hasInjectionIn_of_subset (prod_mem aleph1In_mem h2U) fun p hp ↦ by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨h1_sub_B0 ha, h2_sub_B0 hb⟩)
          (HasInjectionIn.in_larger_model hBB hsub_MU)))
      (hB0_U_1 B₀ (hsub_MU hB₀M) (hasInjectionIn_refl (hsub_MU hB₀M)))
  have hBPω_B1 : HasInjectionIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega)
      (iterPowProd M.carrier B₀ 1) :=
    prod_inj_into_self binPairs_mem omega_mem (hsub_MU hB1M) hBP_B1
      (hinj_up hsub_MU omega_mem (hasInjectionIn_of_subset omega_mem hB₀W) 1)
      (HasInjectionIn.in_larger_model hB1_prod hsub_MU)
  refine ⟨hθU, powersets_of_binPairs_in_space hsub_MU hB₀M hθU hiterU hBP_B1
    (hasInjectionIn_trans (prod_mem binPairs_mem omega_mem)
      (hsub_MU hB1M) (hsub_MU hB2M) hBPω_B1
      (HasInjectionIn.in_larger_model (iterPowProd_step_inj hB₀M 1) hsub_MU))
    (hasInjectionIn_trans (powersetIn_mem binPairs_mem)
      (hsub_MU hB2M) (hsub_MU (iterPowProd_mem hB₀M 6))
      (hB1_U_2 _ binPairs_mem hBP_B1)
      (HasInjectionIn.in_larger_model (hM_step (by decide)) hsub_MU))
    (hasInjectionIn_trans (powersetIn_mem (prod_mem binPairs_mem omega_mem))
      (hsub_MU hB2M) (hsub_MU (iterPowProd_mem hB₀M 6))
      (hB1_U_2 _ (prod_mem binPairs_mem omega_mem) hBPω_B1)
      (HasInjectionIn.in_larger_model (hM_step (by decide)) hsub_MU))
    (h1U ▸ hθM.large)⟩

end TopologyByExample.Forcing.CaptureFinal
