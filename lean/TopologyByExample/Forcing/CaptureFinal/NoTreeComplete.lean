/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeElimFinal
import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Uniform ordinal bounds and final Souslin-tree elimination

Proves:
1. `exists_ground_ord_sup_of_formula`: any ordinal uniquely defined in every `P`-generic
   extension of `V` from ground names is uniformly bounded by a single ordinal in `V`.
2. `fits_of_tc_inj`: turns a `tc P.P ↪ B₀` bound and `iterPowProd M B₀ 6 ∈ space V θ`
   into `Fits P θ`.
3. `powersets_of_binPairs_in_space`: turns `aleph2In M ⊆ B₀` and `iterPowProd M B₀ 6 ∈ space V θ`
   into `P(binPairs V), P(binPairs V × ω) ∈ space V θ`.
4. `exists_generic_extending_cut`: extends any generic `G` on a `Cut P Q` to a generic `H` on `Q`
   with `part P H = G`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Any ordinal uniquely defined by a `ZFFormula` `φ` in every `P`-generic extension of `V`
from a single `P`-name parameter `τ` is uniformly bounded below a single ordinal `γ ∈ V`. -/
theorem exists_ground_ord_sup_of_formula (V : CTM.{u}) (P : ForcingPoset V.carrier)
    (φ : ZFFormula) {τ : ZFSet.{u}} (hτV : τ ∈ V.carrier) (hτN : IsName P.P τ)
    (huniq : ∀ G (hG : IsGeneric P G),
      ∃ α ∈ (V.extend P hG).carrier, α.IsOrdinal ∧
        Realize (V.extend P hG).carrier φ (envOfList [α, val G τ]) ∧
        ∀ β ∈ (V.extend P hG).carrier, β.IsOrdinal →
          Realize (V.extend P hG).carrier φ (envOfList [β, val G τ]) → β = α) :
    ∃ γ ∈ V.carrier, γ.IsOrdinal ∧
      ∀ G (hG : IsGeneric P G), ∀ α ∈ (V.extend P hG).carrier, α.IsOrdinal →
        Realize (V.extend P hG).carrier φ (envOfList [α, val G τ]) → α ∈ γ := by
  let : TransitiveModel V.carrier := V.model
  have hF_def : Definable2 V.carrier fun p α ↦
      α.IsOrdinal ∧ Forces P φ p (envOfList [check P.one α, τ]) := by
    have hF3 : Definable3 V.carrier fun p a b ↦ Forces P φ p (envOfList [a, b]) := by
      obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forces P φ
      let e := empty_mem V.carrier
      refine ⟨ψ.reindex (fun n ↦
        if n = 0 then 0
        else if n = 2 then 2
        else if n = 4 then 4
        else if n % 2 = 0 then 1
        else 2 * (2 * (n / 2) + 1) + 1), interleave (fun _ ↦ (∅ : ZFSet.{u})) σ,
        interleave_mem (fun _ ↦ e) hσ, fun ρ hρ ↦ ?_⟩
      rw [realize_reindex]
      have hcomp : interleave ρ (interleave (fun _ ↦ (∅ : ZFSet.{u})) σ) ∘
          (fun n ↦ if n = 0 then 0 else if n = 2 then 2 else if n = 4 then 4
            else if n % 2 = 0 then 1 else 2 * (2 * (n / 2) + 1) + 1) =
          interleave (envCons (ρ 0) (envOfList [ρ 1, ρ 2])) σ := by
        funext n
        rcases n with _ | _ | _ | _ | _ | k
        · rfl
        · simp [interleave]
        · rfl
        · simp [interleave]
        · rfl
        · by_cases he : (k + 5) % 2 = 0
          · simp only [Function.comp_apply, show k + 5 ≠ 0 by omega,
              show k + 5 ≠ 2 by omega, show k + 5 ≠ 4 by omega, he, ↓reduceIte,
              interleave, envCons, envOfList]
            have hdiv : (k + 5) / 2 ≥ 3 := by omega
            cases hd : (k + 5) / 2 with
            | zero => omega
            | succ m =>
              cases m with
              | zero => omega
              | succ m' =>
                cases m' with
                | zero => omega
                | succ m'' => simp [List.getD]
          · simp only [Function.comp_apply, show k + 5 ≠ 0 by omega,
              show k + 5 ≠ 2 by omega, show k + 5 ≠ 4 by omega, he, ↓reduceIte, interleave]
            have h1 : (2 * (2 * ((k + 5) / 2) + 1) + 1) / 2 = 2 * ((k + 5) / 2) + 1 := by omega
            have h2 : (2 * ((k + 5) / 2) + 1) % 2 = 1 := by omega
            have h3 : (2 * ((k + 5) / 2) + 1) / 2 = (k + 5) / 2 := by omega
            simp [h1, h2, h3]
      rw [hcomp]
      have harg : ∀ i, envCons (ρ 0) (envOfList [ρ 1, ρ 2]) i ∈ V.carrier := fun i ↦ by
        rcases i with _ | _ | _ | _ <;> simp [envCons, envOfList, hρ 0, hρ 1, hρ 2, e]
      exact hψ _ harg
    have hck := definable2_check P.one_mem
    have hord : Definable1 V.carrier ZFSet.IsOrdinal :=
      (by zfdef : Definable1 V.carrier fun a ↦
        (∀ x ∈ a, ∀ y ∈ x, y ∈ a) ∧ ∀ x ∈ a, ∀ y ∈ x, ∀ z ∈ y, z ∈ x).of_iff fun _ _ ↦ by
        rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
        exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ Iff.rfl
    have hP := P.P_mem
    have hd : Definable2 V.carrier fun p α ↦
        α.IsOrdinal ∧ ∃ a ∈ V.carrier, a = check P.one α ∧
          Forces P φ p (envOfList [a, τ]) := by
      zfdef [hF3, hck, hord]
    exact hd.of_iff fun η hη ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, ha, hF⟩ ↦ ha ▸ hF,
        fun hF ↦ ⟨check P.one (η 1), check_mem P.one_mem (hη 1), rfl, hF⟩⟩
  have hF_uniq : ∀ p ∈ P.P, ∀ α₁ ∈ V.carrier, ∀ α₂ ∈ V.carrier,
      (α₁.IsOrdinal ∧ Forces P φ p (envOfList [check P.one α₁, τ])) →
      (α₂.IsOrdinal ∧ Forces P φ p (envOfList [check P.one α₂, τ])) → α₁ = α₂ := by
    intro p hp α₁ hα₁ α₂ hα₂ ⟨hO₁, hF₁⟩ ⟨hO₂, hF₂⟩
    obtain ⟨G, hG, hpG⟩ := exists_generic V P hp
    have hv (α : ZFSet.{u}) : val G ∘ envOfList [check P.one α, τ] = envOfList [α, val G τ] := by
      funext i; rcases i with _ | _ | k <;> simp [envOfList, val_check hG.one_mem, val_empty]
    have hM (α : ZFSet.{u}) (hα : α ∈ V.carrier) (i : ℕ) :
        envOfList [check P.one α, τ] i ∈ V.carrier := by
      rcases i with _ | _ | k <;> simp [envOfList, check_mem P.one_mem hα, hτV, empty_mem]
    have hN (α : ZFSet.{u}) (hα : α ∈ V.carrier) (i : ℕ) :
        IsName P.P (envOfList [check P.one α, τ] i) := by
      rcases i with _ | _ | k <;> simp [envOfList, isName_check P.one_mem_P, hτN, isName_empty]
    obtain ⟨α₀, -, -, -, huniq₀⟩ := huniq G hG
    have hr₁ := (truth_lemma hG φ (hM α₁ hα₁) (hN α₁ hα₁)).mpr ⟨p, hpG, hF₁⟩
    have hr₂ := (truth_lemma hG φ (hM α₂ hα₂) (hN α₂ hα₂)).mpr ⟨p, hpG, hF₂⟩
    rw [hv] at hr₁ hr₂
    exact (huniq₀ α₁ (subset_genericExtension P hG.one_mem hα₁) hO₁ hr₁).trans
      (huniq₀ α₂ (subset_genericExtension P hG.one_mem hα₂) hO₂ hr₂).symm
  let Rrel (p α : ZFSet.{u}) : Prop :=
    (p ∈ P.P ∧ α.IsOrdinal ∧ Forces P φ p (envOfList [check P.one α, τ])) ∨
    ((¬ ∃ β ∈ V.carrier, β.IsOrdinal ∧ Forces P φ p (envOfList [check P.one β, τ])) ∧ α = ∅)
  have hR_def : Definable2 V.carrier Rrel := by
    have hP := P.P_mem
    unfold Rrel; zfdef [hF_def]
  obtain ⟨A, hAV, hAiff⟩ := replacement_of_definable hR_def P.P_mem fun p hp ↦ by
    by_cases hex : ∃ β ∈ V.carrier, β.IsOrdinal ∧ Forces P φ p (envOfList [check P.one β, τ])
    · obtain ⟨β, hβV, hβ⟩ := hex
      refine ⟨β, ⟨hβV, .inl ⟨hp, hβ⟩⟩, fun α ⟨hαV, hα⟩ ↦ ?_⟩
      rcases hα with ⟨-, hαF⟩ | ⟨hno, -⟩
      · exact hF_uniq p hp α hαV β hβV hαF hβ
      · exact (hno ⟨β, hβV, hβ⟩).elim
    · refine ⟨∅, ⟨empty_mem _, .inr ⟨hex, rfl⟩⟩, fun α ⟨hαV, hα⟩ ↦ ?_⟩
      rcases hα with ⟨-, hαF⟩ | ⟨-, he⟩
      · exact (hex ⟨α, hαV, hαF⟩).elim
      · exact he
  have hAO : ∀ α ∈ A, α.IsOrdinal := by
    intro α hα
    obtain ⟨-, p, hp, hR⟩ := (hAiff α).mp hα
    rcases hR with ⟨-, hO, -⟩ | ⟨-, rfl⟩
    · exact hO
    · exact ZFSet.isOrdinal_empty
  have hSUO : (ZFSet.sUnion A).IsOrdinal := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
    refine ⟨fun x hx y hy ↦ ?_, fun x hx y hy z hz ↦ ?_⟩
    · obtain ⟨α, hαA, hxα⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr ⟨α, hαA, (hAO α hαA).isTransitive x hxα hy⟩
    · obtain ⟨α, hαA, hxα⟩ := ZFSet.mem_sUnion.mp hx
      exact ((hAO α hαA).mem hxα).isTransitive y hy hz
  refine ⟨insert (ZFSet.sUnion A) (ZFSet.sUnion A),
    insert_mem (sUnion_mem hAV) (sUnion_mem hAV),
    ZFSet.isOrdinal_succ hSUO, fun G hG α hαE hαO hreal ↦ ?_⟩
  have hαV : α ∈ V.carrier := ord_mem_ground V P hG hαE hαO
  have hv : val G ∘ envOfList [check P.one α, τ] = envOfList [α, val G τ] := by
    funext i; rcases i with _ | _ | k <;> simp [envOfList, val_check hG.one_mem, val_empty]
  have hM (i : ℕ) : envOfList [check P.one α, τ] i ∈ V.carrier := by
    rcases i with _ | _ | k <;> simp [envOfList, check_mem P.one_mem hαV, hτV, empty_mem]
  have hN (i : ℕ) : IsName P.P (envOfList [check P.one α, τ] i) := by
    rcases i with _ | _ | k <;> simp [envOfList, isName_check P.one_mem_P, hτN, isName_empty]
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φ hM hN).mp (by rwa [hv])
  have hαA : α ∈ A := (hAiff α).mpr ⟨hαV, p, hG.subset hpG, .inl ⟨hG.subset hpG, hαO, hpF⟩⟩
  have hsub : α ⊆ ZFSet.sUnion A := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨α, hαA, hz⟩
  rcases (hαO.subset_iff_eq_or_mem hSUO).mp hsub with heq | hlt
  · rw [heq]; exact ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ hlt

/-- Extend a generic filter `G` on a complete suborder `c : Cut P Q` to a generic filter `H`
on `Q` with `part P H = G`. -/
theorem exists_generic_extending_cut (V : CTM.{u}) {P Q : ForcingPoset V.carrier}
    (c : Cut P Q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ H, ∃ _ : IsGeneric Q H, part P H = G := by
  let : TransitiveModel (V.extend P hG).carrier := (V.extend P hG).model
  have h1 : (quotient c hG).one ∈ (quotient c hG).P := (quotient c hG).one_mem_P
  obtain ⟨H, hH, -⟩ := exists_generic (V.extend P hG) (quotient c hG) h1
  exact ⟨H, generic_of_quotient_generic c hG hH⟩

/-- Turn a `tc P.P ↪ B₀` bound and `iterPowProd M B₀ 6 ∈ space V θ` into `Fits P θ`. -/
theorem fits_of_tc_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ B₀ : ZFSet.{u}} {P : ForcingPoset V}
    (hMV : M.carrier ⊆ V) (hB₀M : B₀ ∈ M.carrier) (hθ : Size V θ)
    (hiter : iterPowProd M.carrier B₀ 6 ∈ space V θ)
    (htc_inj : HasInjectionIn V (tc P.P) B₀)
    (hpow_inj : HasInjectionIn V (powersetIn V P.P) (iterPowProd M.carrier B₀ 6)) :
    Fits P θ := by
  obtain ⟨μ, hμθ, hμInj⟩ := ((mem_heredCardLtIn hθ.mem hθ.regular.1).mp hiter).2
  have hμV : μ ∈ V := TransitiveModel.trans hθ.mem hμθ
  have h6V : iterPowProd M.carrier B₀ 6 ∈ V := hMV (iterPowProd_mem hB₀M 6)
  have h6_tc := hasInjectionIn_of_subset h6V (subset_tc (iterPowProd M.carrier B₀ 6))
  have h6μ : HasInjectionIn V (iterPowProd M.carrier B₀ 6) μ :=
    hasInjectionIn_trans h6V (tc_mem h6V) hμV h6_tc hμInj
  have hB₀μ : HasInjectionIn V B₀ μ :=
    hasInjectionIn_trans (hMV hB₀M) h6V hμV
      (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (Nat.zero_le 6)) hMV) h6μ
  have htc_μ : HasInjectionIn V (tc P.P) μ :=
    hasInjectionIn_trans (tc_mem P.P_mem) (hMV hB₀M) hμV htc_inj hB₀μ
  have hP_sub : ∀ x ∈ P.P, x ∈ space V θ := fun x hx ↦
    (mem_heredCardLtIn hθ.mem hθ.regular.1).mpr
      ⟨TransitiveModel.trans P.P_mem hx, μ, hμθ,
        hasInjectionIn_trans (tc_mem (TransitiveModel.trans P.P_mem hx)) (tc_mem P.P_mem) hμV
          (hasInjectionIn_of_subset (tc_mem (TransitiveModel.trans P.P_mem hx))
            (fun z hz ↦ tc_mem_trans (subset_tc P.P hx) hz)) htc_μ⟩
  have hPH : P.P ∈ space V θ :=
    mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega P.P_mem hP_sub
      ⟨μ, hμθ, hasInjectionIn_trans P.P_mem (tc_mem P.P_mem) hμV
        (hasInjectionIn_of_subset P.P_mem (subset_tc P.P)) htc_μ⟩
  have hpowH : powersetIn V P.P ∈ space V θ :=
    mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega (powersetIn_mem P.P_mem)
      (fun S hS ↦ hθ.subset (TransitiveModel.trans (powersetIn_mem P.P_mem) hS) hPH
        ((mem_powersetIn P.P_mem).mp hS).2)
      ⟨μ, hμθ, hasInjectionIn_trans (powersetIn_mem P.P_mem) h6V hμV hpow_inj h6μ⟩
  have hleH : P.le ∈ space V θ := by
    have hprodH := hθ.prod hPH hPH
    exact hθ.subset P.le_mem hprodH P.le_subset
  exact ⟨hθ, hPH, hleH, hpowH⟩

/-- Under `aleph1In V ⊆ B₀` and `iterPowProd M B₀ 6 ∈ space V θ`, both
`powersetIn V (binPairs V)` and `powersetIn V (binPairs V × ω)` lie in `space V θ`. -/
theorem powersets_of_binPairs_in_space {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ B₀ : ZFSet.{u}}
    (hMV : M.carrier ⊆ V) (hB₀M : B₀ ∈ M.carrier) (hθ : Size V θ)
    (hiter : iterPowProd M.carrier B₀ 6 ∈ space V θ)
    (hBP_inj : HasInjectionIn V (binPairs V) (iterPowProd M.carrier B₀ 1))
    (_hBPω_inj : HasInjectionIn V (ZFSet.prod (binPairs V) ZFSet.omega)
      (iterPowProd M.carrier B₀ 2))
    (hPBP_inj : HasInjectionIn V (powersetIn V (binPairs V)) (iterPowProd M.carrier B₀ 6))
    (hPBPω_inj : HasInjectionIn V (powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega))
      (iterPowProd M.carrier B₀ 6))
    (h1θ : aleph1In V ∈ θ) :
    powersetIn V (binPairs V) ∈ space V θ ∧
    powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ space V θ := by
  have h1H : aleph1In V ∈ space V θ := ordinal_mem_heredCardLtIn hθ.mem hθ.regular.1 h1θ
  have hωH : ZFSet.omega.{u} ∈ space V θ := hθ.down h1H omega_mem_aleph1In
  have h2H : zfNat.{u} 2 ∈ space V θ := hθ.down hωH (zfNat_mem_omega 2)
  have hBP_sub : ∀ s ∈ binPairs V, s ∈ space V θ := fun s hs ↦
    hθ.subset (TransitiveModel.trans binPairs_mem hs)
      (hθ.prod h1H h2H) ((mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem_omega 2 |> fun h ↦
        TransitiveModel.trans omega_mem h))).mp hs).2
  have h6V : iterPowProd M.carrier B₀ 6 ∈ V := hMV (iterPowProd_mem hB₀M 6)
  have h1V : iterPowProd M.carrier B₀ 1 ∈ V := hMV (iterPowProd_mem hB₀M 1)
  have h2V : iterPowProd M.carrier B₀ 2 ∈ V := hMV (iterPowProd_mem hB₀M 2)
  obtain ⟨μ, hμθ, hμInj⟩ := ((mem_heredCardLtIn hθ.mem hθ.regular.1).mp hiter).2
  have hμV : μ ∈ V := TransitiveModel.trans hθ.mem hμθ
  have h6μ : HasInjectionIn V (iterPowProd M.carrier B₀ 6) μ :=
    hasInjectionIn_trans h6V (tc_mem h6V) hμV
      (hasInjectionIn_of_subset h6V (subset_tc _)) hμInj
  have hstep {k : ℕ} (hk : k ≤ 6) :
      HasInjectionIn V (iterPowProd M.carrier B₀ k) (iterPowProd M.carrier B₀ 6) := by
    have hloop : ∀ n m, n ≤ m →
        HasInjectionIn M.carrier (iterPowProd M.carrier B₀ n) (iterPowProd M.carrier B₀ m) := by
      intro n m hnm; induction hnm with
      | refl => exact hasInjectionIn_refl (iterPowProd_mem hB₀M n)
      | @step k _ ih =>
        exact hasInjectionIn_trans (iterPowProd_mem hB₀M n) (iterPowProd_mem hB₀M k)
          (iterPowProd_mem hB₀M (k + 1)) ih (iterPowProd_step_inj hB₀M k)
    exact HasInjectionIn.in_larger_model (hloop k 6 hk) hMV
  have hBPH : binPairs V ∈ space V θ :=
    mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega binPairs_mem hBP_sub
      ⟨μ, hμθ, hasInjectionIn_trans binPairs_mem h1V hμV hBP_inj
        (hasInjectionIn_trans h1V h6V hμV (hstep (by decide)) h6μ)⟩
  have hBPωH : ZFSet.prod (binPairs V) ZFSet.omega ∈ space V θ := hθ.prod hBPH hωH
  refine ⟨mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega (powersetIn_mem binPairs_mem)
      (fun S hS ↦ hθ.subset (TransitiveModel.trans (powersetIn_mem binPairs_mem) hS) hBPH
        ((mem_powersetIn binPairs_mem).mp hS).2)
      ⟨μ, hμθ, hasInjectionIn_trans (powersetIn_mem binPairs_mem) h6V hμV hPBP_inj h6μ⟩,
    mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega
      (powersetIn_mem (prod_mem binPairs_mem omega_mem))
      (fun S hS ↦ hθ.subset
        (TransitiveModel.trans (powersetIn_mem (prod_mem binPairs_mem omega_mem)) hS) hBPωH
        ((mem_powersetIn (prod_mem binPairs_mem omega_mem)).mp hS).2)
      ⟨μ, hμθ, hasInjectionIn_trans
        (powersetIn_mem (prod_mem binPairs_mem omega_mem)) h6V hμV hPBPω_inj h6μ⟩⟩

end TopologyByExample.Forcing.CaptureFinal
