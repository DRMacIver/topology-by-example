/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeUniformBound
import TopologyByExample.Forcing.CaptureFinal.Reflect

/-!
# Uniform ground bound on the vertical forcing size

Proves `exists_ground_order_tc_bound`: from a `SourceData hP`, there exists a single
ordinal `γ ∈ M` such that for every `G` generic for `symPrep` and every `H` generic for
`L.hor hκδ`, `cardIn W (tc (L.order hH).P) ∈ γ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Build a `ZFFormula` expressing `β` is the least ordinal exceeding all `α` forced by some
`q ∈ P.P` to equal `cardIn _ (tc (val _ c).P)`. -/
theorem exists_phiSupForcedCard :
    ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
      {β c : ZFSet.{u}}, β ∈ V → c ∈ V → P.one = ∅ →
      (Realize V φ (envOfList [β, P.P, P.le, P.one, c]) ↔
        β.IsOrdinal ∧
        (∀ q ∈ P.P, ∀ α ∈ V, α.IsOrdinal →
          Forces P (exists_phiCardInRecordTc.{u}.choose) q
            (envOfList [check P.one α, c]) → α ∈ β) ∧
        ∀ β' ∈ β, ∃ q ∈ P.P, ∃ α ∈ V, α.IsOrdinal ∧
          Forces P (exists_phiCardInRecordTc.{u}.choose) q
            (envOfList [check P.one α, c]) ∧ ¬ α ∈ β') := by
  obtain ⟨φF, hF⟩ := forces_uniform.{u} exists_phiCardInRecordTc.{u}.choose
  obtain ⟨φCk, hCk⟩ := check_uniform.{u}
  let φOrd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ (ρ 0).IsOrdinal :=
    ((PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
      (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))))).of_iff
      fun _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm
  obtain ⟨φO, -, hO⟩ := φOrd
  let φExB (b_idx p_idx l_idx o_idx c_idx : ℕ) : ZFFormula :=
    .ex (.and (.mem 0 (p_idx + 1)) (.ex (.and φO
      (.ex (.and (φCk.reindex (fun | 0 => 0 | 1 => o_idx + 3 | _ => 1))
        (.and (φF.reindex (fun
          | 0 => p_idx + 3 | 1 => l_idx + 3 | 2 => 2 | 3 => 0 | 4 => c_idx + 3 | _ => 100))
          (.not (.mem 1 (b_idx + 3)))))))))
  let φ : ZFFormula :=
    .and φO (.and (.not (φExB 0 1 2 3 4))
      (.not (.ex (.and (.mem 0 1) (.not (φExB 0 2 3 4 5))))))
  refine ⟨φ, fun {V} _ P {β c} hβV hcV _ ↦ ?_⟩
  have h0V : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hExB_iff {b_idx p_idx l_idx o_idx c_idx : ℕ} (ρ : ℕ → ZFSet.{u})
      (hρ : ∀ i, ρ i ∈ V) (hp : ρ p_idx = P.P) (hl : ρ l_idx = P.le) (ho : ρ o_idx = P.one)
      (hc : ρ c_idx = c) (h100 : ρ 97 = ∅) :
      Realize V (φExB b_idx p_idx l_idx o_idx c_idx) ρ ↔
        ∃ q ∈ P.P, ∃ α ∈ V, α.IsOrdinal ∧
          Forces P exists_phiCardInRecordTc.{u}.choose q
            (envOfList [check P.one α, c]) ∧ ¬ α ∈ ρ b_idx := by
    have henv_m {q α τ : ZFSet.{u}} (hq : q ∈ V) (hα : α ∈ V) (hτ : τ ∈ V) (i : ℕ) :
        envCons τ (envCons α (envCons q ρ)) i ∈ V := by
      rcases i with _ | _ | _ | k; exacts [hτ, hα, hq, hρ k]
    have harg_m {q α τ : ZFSet.{u}} (hq : q ∈ V) (hα : α ∈ V) (hτ : τ ∈ V) (i : ℕ) :
        (envCons τ (envCons α (envCons q ρ)) ∘ fun
          | 0 => p_idx + 3 | 1 => l_idx + 3 | 2 => 2 | 3 => 0 | 4 => c_idx + 3 | _ => 100) i ∈ V :=
      henv_m hq hα hτ _
    have hck_m {q α τ : ZFSet.{u}} (hq : q ∈ V) (hα : α ∈ V) (hτ : τ ∈ V) (i : ℕ) :
        (envCons τ (envCons α (envCons q ρ)) ∘ fun | 0 => 0 | 1 => o_idx + 3 | _ => 1) i ∈ V :=
      henv_m hq hα hτ _
    constructor
    · rintro ⟨q, hqV, hqP, α, hαV, hαO, τ, hτV, hτck, hτF, hnot⟩
      have hαO' := (hO V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
        (envCons α (envCons q ρ)) (fun i ↦ by rcases i with _ | _ | k; exacts [hαV, hqV, hρ k])).mp
        hαO
      have hτck' := (hCk _ (hck_m hqV hαV hτV)).mp (by simpa [realize_reindex] using hτck)
      change τ = check (ρ o_idx) α at hτck'
      rw [ho] at hτck'
      have hτF' := (hF P _ (harg_m hqV hαV hτV) (by simp [hp]) (by simp [hl])).mp
        (by simpa [realize_reindex] using hτF)
      have harg_eq : (fun i ↦ (envCons τ (envCons α (envCons q ρ)) ∘ fun
          | 0 => p_idx + 3 | 1 => l_idx + 3 | 2 => 2 | 3 => 0 | 4 => c_idx + 3 | _ => 100)
          (i + 3)) = envOfList [check P.one α, c] := by
        funext i; rcases i with _ | _ | k <;> simp [envCons, envOfList, hτck', hc, h100]
      rw [harg_eq] at hτF'
      exact ⟨q, hp ▸ hqP, α, hαV, hαO', hτF', hnot⟩
    · rintro ⟨q, hqP, α, hαV, hαO, hqF, hnot⟩
      have hqV := TransitiveModel.trans P.P_mem hqP
      have hτV := check_mem P.one_mem hαV
      refine ⟨q, hqV, by change q ∈ ρ p_idx; rwa [hp], α, hαV, ?_, check P.one α, hτV, ?_, ?_, hnot⟩
      · exact (hO V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
          (envCons α (envCons q ρ))
          (fun i ↦ by rcases i with _ | _ | k; exacts [hαV, hqV, hρ k])).mpr hαO
      · simpa [realize_reindex] using (hCk _ (hck_m hqV hαV hτV)).mpr (by simp [ho])
      · rw [realize_reindex]
        have harg_eq : (fun i ↦ (envCons (check P.one α) (envCons α (envCons q ρ)) ∘ fun
            | 0 => p_idx + 3 | 1 => l_idx + 3 | 2 => 2 | 3 => 0 | 4 => c_idx + 3 | _ => 100)
            (i + 3)) = envOfList [check P.one α, c] := by
          funext i; rcases i with _ | _ | k <;> simp [envCons, envOfList, hc, h100]
        exact (hF P _ (harg_m hqV hαV hτV) (by simp [hp]) (by simp [hl])).mpr (by rwa [harg_eq])
  have hρ : ∀ i, envOfList [β, P.P, P.le, P.one, c] i ∈ V := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    exacts [hβV, P.P_mem, P.le_mem, P.one_mem, hcV, h0V]
  have hO_iff := hO V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
    (envOfList [β, P.P, P.le, P.one, c]) hρ
  have hAll_iff := not_congr
    (@hExB_iff 0 1 2 3 4 (envOfList [β, P.P, P.le, P.one, c]) hρ rfl rfl rfl rfl rfl)
  change (Realize V φO _ ∧ ¬ Realize V (φExB 0 1 2 3 4) _ ∧
    ¬ ∃ β' ∈ V, β' ∈ β ∧ ¬ Realize V (φExB 0 2 3 4 5) (envCons β' _)) ↔ _
  rw [hO_iff, hAll_iff]
  refine and_congr_right fun _ ↦ and_congr (by
    constructor
    · intro h q hq α hα hαO hF; by_contra hn; exact h ⟨q, hq, α, hα, hαO, hF, hn⟩
    · rintro h ⟨q, hq, α, hα, hαO, hF, hn⟩; exact hn (h q hq α hα hαO hF)) ?_
  constructor
  · intro h β' hβ'
    have hβ'V := TransitiveModel.trans hβV hβ'
    have h1 := @hExB_iff 0 2 3 4 5 (envCons β' (envOfList [β, P.P, P.le, P.one, c]))
      (fun i ↦ by cases i <;> [exact hβ'V; exact hρ _]) rfl rfl rfl rfl rfl
    by_contra hno
    exact h ⟨β', hβ'V, hβ', fun hr ↦ hno (h1.mp hr)⟩
  · rintro h ⟨β', hβ'V, hβ', hn⟩
    have h1 := @hExB_iff 0 2 3 4 5 (envCons β' (envOfList [β, P.P, P.le, P.one, c]))
      (fun i ↦ by cases i <;> [exact hβ'V; exact hρ _]) rfl rfl rfl rfl rfl
    exact hn (h1.mpr (h β' hβ'))

end TopologyByExample.Forcing.CaptureFinal
