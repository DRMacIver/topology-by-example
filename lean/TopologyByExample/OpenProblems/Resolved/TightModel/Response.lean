/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Envelope

/-!
# Names for an order solving a given task

Use the maximum principle first for the carrier and then for
its order. The specification can depend on an arbitrary earlier
name and the ground length of the iteration.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y : ZFSet.{u}} {φ : ZFFormula}

/-- The selection formula with the order in variable zero. -/
def decision (φ : ZFFormula) := (chosen.{u} φ).choose

/-- Assign the order, its carrier, a name for the task and the ground size bound. -/
def arguments (κ ξ σ τ : ZFSet.{u}) :=
  envCons τ (envCons σ (envCons ξ fun _ ↦ check ∅ κ))

/-- The set-theoretic relation on the carrier and order of the preceding forcing,
the task name and the three parts of a response. -/
def Response (φ : ZFFormula) (V : Set ZFSet.{u}) [TransitiveModel V] (C L ξ y : ZFSet.{u}) :=
  ∃ B ∈ V, ∃ σ ∈ V, ∃ τ ∈ V, y = record B σ τ ∧ IsName C σ ∧ IsName C τ ∧
    Preferred V C L σ B ∧ UniformForces V C L (decision.{u} φ) ∅ (arguments (aleph2In V) ξ σ τ)

/-- The formula with a variable preceding order is definable over the ground. -/
theorem response_def (φ : ZFFormula) :
    DefinablePred V fun ρ ↦ Response φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hn : Definable2 V IsName := DefinablePred.isName 0 1
  have hm : check ∅ (aleph2In V) ∈ V := check_mem (empty_mem _) aleph2In_mem
  have hf : DefinablePred V fun ρ ↦ UniformForces V (ρ 3) (ρ 4) (decision.{u} φ) ∅
      (arguments (aleph2In V) (ρ 5) (ρ 1) (ρ 0)) := by
    have h := DefinablePred.uniformForces (M := V) (decision.{u} φ) 5 6 1
      (fun | 0 => 2 | 1 => 3 | 2 => 7 | _ => 0)
    have h' := ((DefinablePred.eq' (.var 1) (.const (empty_mem V))).and
      ((DefinablePred.eq' (.var 0) (.const hm)).and h)).ex.ex
    refine h'.of_iff fun ρ _ ↦ ?_
    have he : envCons (check ∅ (aleph2In V)) (envCons ∅ ρ) ∘
        (fun | 0 => 2 | 1 => 3 | 2 => 7 | _ => 0) =
        arguments (aleph2In V) (ρ 5) (ρ 1) (ρ 0) := by
      funext i
      rcases i with _ | _ | _ | _ <;> rfl
    constructor
    · rintro ⟨a, _, b, _, ha, hb, hc⟩
      change a = ∅ at ha
      change b = check ∅ (aleph2In V) at hb
      subst a b
      rw [← he]
      exact hc
    intro hu
    rw [← he] at hu
    exact ⟨_, empty_mem V, _, hm, rfl, rfl, hu⟩
  unfold Response record
  zfdef [hn, hf]
  exact preferred_def.reindex (fun | 0 => 3 | 1 => 4 | 2 => 1 | _ => 2)

/-- The actual forcing order is selected by a name. -/
theorem respond (φ : ZFFormula) (ho : P.one = ∅) (hx : ξ ∈ M.carrier) (hn : IsName P.P ξ) :
    ∃ y ∈ M.carrier, Response φ M.carrier P.P P.le ξ y := by
  let κ := aleph2In M.carrier
  have hk : κ ∈ M.carrier := aleph2In_mem
  have h₀ : ∅ ∈ κ := omega_subset_alephNatIn 2 ZFSet.omega_zero
  let ν := envCons ξ fun _ ↦ check ∅ κ
  have hm (i : ℕ) : ν i ∈ M.carrier := by
    cases i
    exacts [hx, check_mem (empty_mem _) hk]
  have hi (i : ℕ) : IsName P.P (ν i) := by
    cases i
    exacts [hn, isName_check (ho ▸ P.one_mem_P) κ]
  have he : Forces P (.ex (.ex (decision.{u} φ))) P.one ν := by
    refine (forces_iff_forall_generic M P _ P.one_mem_P hm hi).mpr fun G hg _ ↦ ?_
    let W := (M.extend P hg).carrier
    have hs : M.carrier ⊆ W := subset_genericExtension P hg.one_mem
    obtain ⟨C, hc, L, hl, hh⟩ := available φ W h₀ (val G ξ)
    have hv (i : ℕ) : envCons L (envCons C (val G ∘ ν)) i ∈ W := by
      rcases i with _ | _ | i
      exacts [hl, hc, ⟨ν i, hm i, hi i, rfl⟩]
    refine ⟨C, hc, L, hl, ((chosen φ).choose_spec W _ hv).mpr ?_⟩
    change Chosen φ W (val G (check ∅ κ)) (val G ξ) C L
    rwa [val_check (show ∅ ∈ G from ho ▸ hg.one_mem)]
  obtain ⟨σ, hs, hsn, hs'⟩ := maximum hm hi he
  have hσ (i : ℕ) : envCons σ ν i ∈ M.carrier := by
    cases i
    exacts [hs, hm _]
  have hi' (i : ℕ) : IsName P.P (envCons σ ν i) := by
    cases i
    exacts [hsn, hi _]
  obtain ⟨τ, ht, htn, hf⟩ := maximum hσ hi' hs'
  have ha (i : ℕ) : arguments κ ξ σ τ i ∈ M.carrier := by
    cases i
    exacts [ht, hσ _]
  obtain ⟨B, hb, hh⟩ := preferred hs hsn
  refine ⟨_, pair_mem hb (pair_mem hs ht), _, hb, _, hs, _, ht, rfl, hsn, htn, hh,
    (uniformForces_iff_forces P _ (empty_mem _) ha).mpr ?_⟩
  rw [← ho]
  exact hf

end TopologyByExample.Forcing.TightIteration
