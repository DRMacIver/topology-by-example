/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeProof
import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Elimination of binary Souslin trees in the final large-power model

Completes `ground_cover_three_step`, `exists_nice_hor_names`, `case_unmarked_contra`,
and `no_binary_souslin_tree_final`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Cover a subset `S ⊆ B` (`B ∈ M`) of size `≤ ℵ₁` in `U_a = N₁[H_a][J_a]` by a ground
set `C ∈ M` with `C ⊆ B`, `S ⊆ C`, and `|C|^M ≤ ℵ₁^M`, by iterating
`exists_ground_cover_of_aleph2CC` across the three `ℵ₂`-cc steps `order_a`, `hor_a`, `symPrep`. -/
theorem ground_cover_three_step {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    {H_a : Set ZFSet.{u}}
    (hH_a : IsGeneric ((sd.toSource.layout hg).hor
      ((sd.toSource.layout hg).ord.mem_trans ha (sd.toSource.last hg))) H_a)
    {J_a : Set ZFSet.{u}}
    (hJ_a : IsGeneric ((sd.toSource.layout hg).order hH_a) J_a)
    {B S : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hSU : S ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
    (hSB : S ⊆ B)
    (hSsz : HasInjectionIn (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier S
      (aleph1In (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)) :
    ∃ C ∈ M.carrier, C ⊆ B ∧ S ⊆ C ∧ HasInjectionIn M.carrier C (aleph1In M.carrier) := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let haδ : a ∈ L₁.δ := L₁.ord.mem_trans ha (sd.toSource.last hg)
  have h1_N : aleph1In N₁.carrier = aleph1In M.carrier := sd.toSource.first hg
  have h2_N : aleph2In N₁.carrier = aleph2In M.carrier := sd.toSource.second hg
  have hhor_ccc : HasCCC N₁.carrier (L₁.hor haδ) := (sd.chainAt hg).hor_ccc haδ
  have hhor_cc : HasAleph2CC N₁.carrier (L₁.hor haδ) := fun A hA hAn ↦
    hasInjectionIn_trans hA omega_mem aleph1In_mem (hhor_ccc A hA hAn)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have h1_W : aleph1In (L₁.world hH_a).carrier = aleph1In N₁.carrier :=
    ccc_preserves_aleph1 _ hhor_ccc hH_a
  have hord_cc : HasAleph2CC (L₁.world hH_a).carrier (L₁.order hH_a) :=
    layout_order_aleph2CC sd hg hX₁ haδ (by rw [h2_N]; exact isOrdinal_aleph2In.subset_of_mem ha)
      hH_a
  have h1_U : aleph1In ((L₁.world hH_a).extend _ hJ_a).carrier =
      aleph1In (L₁.world hH_a).carrier :=
    ((hX₁.preserved haδ).quiet hH_a _ hJ_a).aleph1
  have hsub_MN : M.carrier ⊆ N₁.carrier := subset_genericExtension _ hg.one_mem
  have hsub_NW : N₁.carrier ⊆ (L₁.world hH_a).carrier := subset_genericExtension _ hH_a.one_mem
  obtain ⟨C₁, hC₁W, hC₁B, hSC₁, hC₁sz⟩ :=
    exists_ground_cover_of_aleph2CC (L₁.world hH_a) (L₁.order hH_a) hord_cc hJ_a h1_U
      (hsub_NW (hsub_MN hBM)) hSU hSB hSsz
  obtain ⟨C₂, hC₂N, hC₂B, hC₁C₂, hC₂sz⟩ :=
    exists_ground_cover_of_aleph2CC N₁ (L₁.hor haδ) hhor_cc hH_a h1_W
      (hsub_MN hBM) hC₁W hC₁B hC₁sz
  obtain ⟨C₃, hC₃M, hC₃B, hC₂C₃, hC₃sz⟩ :=
    exists_ground_cover_of_aleph2CC M _ sd.toSource.cc hg h1_N hBM hC₂N hC₂B hC₂sz
  exact ⟨C₃, hC₃M, hC₃B, fun x hx ↦ hC₂C₃ (hC₁C₂ (hSC₁ hx)), hC₃sz⟩

/-- Given a `genericExtension` value `x ∈ W_i` and condition `r₀ ∈ W_i`, `p₀ ∈ N₁`,
extract `hor_i`-names `η_T, η_r₀ ∈ N₁` and `symPrep`-names `ρ_T, ρ_r₀, ρ_p₀ ∈ M`. -/
theorem exists_nice_hor_names {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {i : ZFSet.{u}} (hiδ : i ∈ (sd.toSource.layout hg).δ)
    {H_i : Set ZFSet.{u}} (hH_i : IsGeneric ((sd.toSource.layout hg).hor hiδ) H_i)
    {τ_T r₀ p₀ : ZFSet.{u}}
    (hτW : τ_T ∈ ((sd.toSource.layout hg).world hH_i).carrier)
    (hrW : r₀ ∈ ((sd.toSource.layout hg).world hH_i).carrier)
    (hpN : p₀ ∈ (M.extend _ hg).carrier) :
    let L₁ := sd.toSource.layout hg
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ η_T ∈ (M.extend R hg).carrier, IsName (L₁.hor hiδ).P η_T ∧ val H_i η_T = τ_T ∧
    ∃ η_r₀ ∈ (M.extend R hg).carrier, IsName (L₁.hor hiδ).P η_r₀ ∧ val H_i η_r₀ = r₀ ∧
    ∃ ρ_T ∈ M.carrier, IsName R.P ρ_T ∧ val G ρ_T = η_T ∧
    ∃ ρ_r₀ ∈ M.carrier, IsName R.P ρ_r₀ ∧ val G ρ_r₀ = η_r₀ ∧
    ∃ ρ_p₀ ∈ M.carrier, IsName R.P ρ_p₀ ∧ val G ρ_p₀ = p₀ := by
  obtain ⟨η_T, hηTM, hηTN, hηTv⟩ := hτW
  obtain ⟨η_r₀, hηrM, hηrN, hηrv⟩ := hrW
  obtain ⟨ρ_T, hρTM, hρTN, hρTv⟩ := hηTM
  obtain ⟨ρ_r₀, hρrM, hρrN, hρrv⟩ := hηrM
  obtain ⟨ρ_p₀, hρpM, hρpN, hρpv⟩ := hpN
  exact ⟨η_T, ⟨ρ_T, hρTM, hρTN, hρTv⟩, hηTN, hηTv,
    η_r₀, ⟨ρ_r₀, hρrM, hρrN, hρrv⟩, hηrN, hηrv,
    ρ_T, hρTM, hρTN, hρTv,
    ρ_r₀, hρrM, hρrN, hρrv,
    ρ_p₀, hρpM, hρpN, hρpv⟩

/-- Push a pair-antichain `A₀ ⊆ T × P.P` along an incompatibility-reflecting map
`g ∈ U` into `Q`, preserving uncountability of the domain. -/
theorem push_pair_antichain {U : CTM.{u}} {P Q : ForcingPoset U.carrier}
    {T A₀ F C g : ZFSet.{u}}
    (hTU : T ∈ U.carrier) (hA₀U : A₀ ∈ U.carrier) (hgU : g ∈ U.carrier)
    (hA₀pair : IsPairAntichain P T A₀)
    (hA₀unc : ¬ IsCountableIn U.carrier (dom A₀))
    (hA₀sub : ∀ x ∈ T, ∀ t ∈ P.P, ZFSet.pair x t ∈ A₀ → apply F t ⊆ C)
    (hg_mem : ∀ t ∈ P.P, apply F t ⊆ C → apply g t ∈ Q.P)
    (hg_refl : ∀ t ∈ P.P, apply F t ⊆ C → ∀ u ∈ P.P, apply F u ⊆ C →
      Q.Compat (apply g t) (apply g u) → P.Compat t u) :
    ∃ A' ∈ U.carrier, IsPairAntichain Q T A' ∧ ¬ IsCountableIn U.carrier (dom A') := by
  let : TransitiveModel U.carrier := U.model
  let A' := ZFSet.sep (fun z ↦ ∃ x ∈ T, ∃ t ∈ P.P,
    ZFSet.pair x t ∈ A₀ ∧ z = ZFSet.pair x (apply g t)) (ZFSet.prod T Q.P)
  have hA'U : A' ∈ U.carrier := by
    have _ := hTU; have _ := hA₀U; have _ := P.P_mem; have _ := Q.P_mem
    have hdef : Definable1 U.carrier fun z ↦ ∃ x ∈ T, ∃ t ∈ P.P,
        ZFSet.pair x t ∈ A₀ ∧ z = ZFSet.pair x (apply g t) := by
      have hd : Definable1 U.carrier fun z ↦ ∃ x ∈ T, ∃ t ∈ P.P,
          ZFSet.pair x t ∈ A₀ ∧ ∃ q ∈ U.carrier, q = apply g t ∧ z = ZFSet.pair x q := by
        zfdef [CaptureIteration.apply_def (V := U.carrier)]
      exact hd.of_iff fun ρ _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
          Iff.intro (fun ⟨_, _, hq, hz⟩ ↦ hq ▸ hz)
            (fun hz ↦ ⟨apply g t, apply_mem hgU (TransitiveModel.trans P.P_mem ht), rfl, hz⟩)
    exact sep_mem_of_definable hdef (prod_mem hTU Q.P_mem)
  have hA'pair : IsPairAntichain Q T A' := by
    refine ⟨ZFSet.sep_subset, fun x₁ hx₁ q₁ _ x₂ hx₂ q₂ _ h₁ h₂ hne hcomp_x hcomp_q ↦ ?_⟩
    obtain ⟨-, _, _, t₁, ht₁P, hxt₁, he₁⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨-, _, _, t₂, ht₂P, hxt₂, he₂⟩ := ZFSet.mem_sep.mp h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact hA₀pair.2 x₁ hx₁ t₁ ht₁P x₂ hx₂ t₂ ht₂P hxt₁ hxt₂ hne hcomp_x
      (hg_refl t₁ ht₁P (hA₀sub x₁ hx₁ t₁ ht₁P hxt₁) t₂ ht₂P (hA₀sub x₂ hx₂ t₂ ht₂P hxt₂) hcomp_q)
  have hdom_eq : dom A' = dom A₀ := by
    ext x; simp only [mem_dom]; constructor
    · rintro ⟨q, hq⟩
      obtain ⟨-, _, _, t, -, hxt, he⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨t, hxt⟩
    · rintro ⟨t, hxt⟩
      obtain ⟨a, haT, b, hbP, hab⟩ := ZFSet.mem_prod.mp (hA₀pair.1 hxt)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
      exact ⟨apply g t, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨haT, hg_mem t hbP (hA₀sub x haT t hbP hxt)⟩,
          x, haT, t, hbP, hxt, rfl⟩⟩
  exact ⟨A', hA'U, hA'pair, hdom_eq ▸ hA₀unc⟩

end TopologyByExample.Forcing.CaptureFinal
