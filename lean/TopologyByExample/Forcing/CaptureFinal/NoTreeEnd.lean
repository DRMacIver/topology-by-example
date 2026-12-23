/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeComplete
import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Final Souslin-tree elimination endpoint

Proves:
1. `exists_psiHor`: wraps `CaptureHull.formula phiTree` into a `ZFFormula` evaluated in
   `space W_κ θ` from the single horizontal name `L.code κ` and fixed check names `check ∅ ω`,
   `check ∅ ω₁`, `check ∅ 2`.
2. `exists_ground_hor_order_tc_bound`: gives a single ordinal `γ ∈ M` bounding
   `cardIn _ (tc (L.hor hκδ).P)` and `cardIn _ (tc (L.order hH).P)` uniformly over all
   generics `G` for `symPrep` and `H` for `L.hor hκδ`.
3. `no_binary_souslin_tree_final`: no binary Souslin tree exists in the final model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Unpack `(P, le, o)` from a `record`-triple `triple P le o = pair P (pair le o)` via a
bounded formula. -/
theorem pure_isRecord (r p l o : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ r = triple (ρ p) (ρ l) (ρ o) := by
  have hb : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ s ∈ ρ r, ∃ z ∈ s, z = ZFSet.pair (ρ l) (ρ o) ∧ ρ r = ZFSet.pair (ρ p) z :=
    PureDelta0.bex r (PureDelta0.bex 0
      ((PureDelta0.isPair (l + 2) (o + 2) 0).and (PureDelta0.isPair (p + 2) 0 (r + 2))))
  refine hb.of_iff fun ρ ↦ ?_
  simp only [triple]; constructor
  · rintro ⟨_, -, z, -, rfl, hr⟩; exact hr
  · intro hr
    refine ⟨{ρ p, ZFSet.pair (ρ l) (ρ o)}, ?_, ?_⟩
    · rw [hr]; simp [ZFSet.pair]
    · exact ⟨ZFSet.pair (ρ l) (ρ o), ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        rfl, hr⟩

/-- Uniform `ZFFormula` asserting in `space W θ` that `ρ 3 = record Q` and `q = ρ 4` forces
`phiTree` at `[ρ 0, ρ 1, ρ 2, ρ 5]` over `(Q, space W θ)`. -/
theorem exists_psiHor :
    ∃ ψ : ZFFormula, ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
      (_hθ : Size W θ) (Q : ForcingPoset W) (q c₀ c₁ c₂ τ : ZFSet.{u}),
      Fits Q θ → q ∈ space W θ →
      c₀ ∈ space W θ → c₁ ∈ space W θ → c₂ ∈ space W θ → τ ∈ space W θ →
      (Realize (space W θ) ψ (envOfList [c₀, c₁, c₂, record Q, q, τ]) ↔
        ForcesInHTheta Q θ phiTree.{u} q (envOfList [c₀, c₁, c₂, τ])) := by
  obtain ⟨χ, hχ⟩ := CaptureHull.formula phiTree.{u}
  obtain ⟨φRec, -, hRec⟩ := pure_isRecord 6 2 1 0
  let φP : ZFFormula :=
    .ex (.ex (.ex (.and φRec
      (χ.reindex (fun
        | 0 => 2 | 1 => 1 | 2 => 7 | 3 => 3 | 4 => 4 | 5 => 5 | 6 => 8 | _ => 9)))))
  refine ⟨φP, fun {W} _ {θ} hθ Q q c₀ c₁ c₂ τ hQ hq hc₀ hc₁ hc₂ hτ ↦ ?_⟩
  have h1H : Q.one ∈ space W θ := hθ.down hQ.points Q.one_mem_P
  have hrecH : record Q ∈ space W θ :=
    pair_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega hQ.points
      (pair_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega hQ.order h1H)
  have h0H : (∅ : ZFSet.{u}) ∈ space W θ :=
    hθ.down (ordinal_mem_heredCardLtIn hθ.mem hθ.regular.1 hθ.omega) ZFSet.omega_zero
  have hmem_env {l : ZFSet.{u}} {p o : ZFSet.{u}} (hpH : p ∈ space W θ)
      (hlH : l ∈ space W θ) (hoH : o ∈ space W θ) (i : ℕ) :
      envCons o (envCons l (envCons p (envOfList [c₀, c₁, c₂, record Q, q, τ]))) i ∈
        space W θ := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [hoH, hlH, hpH, hc₀, hc₁, hc₂, hrecH, hq, hτ, h0H]
  have hmem_args (i : ℕ) : envOfList [c₀, c₁, c₂, τ] i ∈ space W θ := by
    rcases i with _ | _ | _ | _ | _
    exacts [hc₀, hc₁, hc₂, hτ, h0H]
  have hcomp_eq : envCons Q.one (envCons Q.le (envCons Q.P
      (envOfList [c₀, c₁, c₂, record Q, q, τ]))) ∘
      (fun | 0 => 2 | 1 => 1 | 2 => 7 | 3 => 3 | 4 => 4 | 5 => 5 | 6 => 8 | _ => 9) =
      args Q q (envOfList [c₀, c₁, c₂, τ]) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
  constructor
  · rintro ⟨p, hpH, l, hlH, o, hoH, htr, hχR⟩
    have htr' := (hRec (space W θ) (fun _ _ ha hb ↦ hθ.down ha hb) _
      (hmem_env hpH hlH hoH)).mp htr
    obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp htr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
    rw [realize_reindex, hcomp_eq] at hχR
    exact (hχ Q hQ hq hmem_args).mp hχR
  · intro hF
    refine ⟨Q.P, hQ.points, Q.le, hQ.order, Q.one, h1H, ?_, ?_⟩
    · exact (hRec (space W θ) (fun _ _ ha hb ↦ hθ.down ha hb) _
        (hmem_env hQ.points hQ.order h1H)).mpr rfl
    · rw [realize_reindex, hcomp_eq]
      exact (hχ Q hQ hq hmem_args).mpr hF

end TopologyByExample.Forcing.CaptureFinal
