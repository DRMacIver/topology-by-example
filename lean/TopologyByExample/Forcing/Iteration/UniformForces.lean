/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Uniform definability of forcing for first-order formulas

The atomic relations are already uniformly definable with the
carrier and ordering as variables. The same holds for compound weak
forcing. In particular, the predicate describing an iterand can use a
single first-order formula evaluated over each preceding forcing.

At the end there are two facts which describe the names for the carrier and the order of an iterand
by formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Weak forcing with the carrier and order regarded as set parameters.
On an actual forcing poset and internal arguments this agrees with `Forces`. -/
def UniformForces (M : Set ZFSet.{u}) (P le : ZFSet.{u}) :
    ZFFormula → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, p, ρ => UniformForcesMem M P le p (ρ i) (ρ j)
  | .eq i j, p, ρ => UniformForcesEq M P le p (ρ i) (ρ j)
  | .not φ, p, ρ => p ∈ P ∧ ∀ q ∈ P, ZFSet.pair q p ∈ le → ¬ UniformForces M P le φ q ρ
  | .and φ ψ, p, ρ => UniformForces M P le φ p ρ ∧ UniformForces M P le ψ p ρ
  | .ex φ, p, ρ => p ∈ P ∧ ∀ q ∈ P, ZFSet.pair q p ∈ le →
      ∃ r ∈ P, ZFSet.pair r q ∈ le ∧ ∃ τ ∈ M, IsName P τ ∧ UniformForces M P le φ r (envCons τ ρ)

theorem uniformForces_iff_forces (P : ForcingPoset M) (φ : ZFFormula)
    {p : ZFSet.{u}} (hp : p ∈ M) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    UniformForces M P.P P.le φ p ρ ↔ Forces P φ p ρ := by
  induction φ generalizing p ρ with
  | mem i j => exact uniformForcesMem_iff_forcesMem P hp (hρ i) (hρ j)
  | eq i j => exact uniformForcesEq_iff_forcesEq P hp (hρ i) (hρ j)
  | and φ ψ hφ hψ => exact and_congr (hφ hp hρ) (hψ hp hρ)
  | not φ ih =>
    exact and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ not_congr (ih (trans P.P_mem hq) hρ)
  | ex φ ih =>
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
      and_congr_right fun _ ↦ exists_congr fun τ ↦ and_congr_right fun hτ ↦
      and_congr_right fun _ ↦ ih (trans P.P_mem hr) ?_
    rintro (_ | i)
    · exact hτ
    · exact hρ i

/-- Definability of being a name when the poset is also a variable. -/
theorem DefinablePred.isName (P τ : ℕ) : DefinablePred M (fun ρ ↦ IsName (ρ P) (ρ τ)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ (τ + 1) ∈ ρ 0 ∧ IsNameSet (ρ (P + 1)) (ρ 0)) := by
    exact (PureDelta0.mem (τ + 1) 0).and (PureDelta0.ball 0 (PureDelta0.ball 0
      (PureDelta0.bex 2 (PureDelta0.bex (P + 4) (PureDelta0.isPair 1 0 2)))))
  exact (DefinablePred.ex h.toDefinablePred).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, hx, hs⟩ ↦ hs.isName hx, IsName.exists_nameSet_mem (hρ P) (hρ τ)⟩

/-- Definability of forcing with a variable poset, condition and environment. -/
theorem DefinablePred.uniformForces (φ : ZFFormula) (P le p : ℕ) (σ : ℕ → ℕ) :
    DefinablePred M (fun ρ ↦ UniformForces M (ρ P) (ρ le) φ (ρ p) (ρ ∘ σ)) := by
  induction φ generalizing P le p σ with
  | mem i j =>
    exact definable5_uniformForcesMem.reindex
      (fun | 0 => P | 1 => le | 2 => p | 3 => σ i | _ => σ j)
  | eq i j =>
    exact definable5_uniformForcesEq.reindex
      (fun | 0 => P | 1 => le | 2 => p | 3 => σ i | _ => σ j)
  | and φ ψ hφ hψ => exact (hφ P le p σ).and (hψ P le p σ)
  | not φ ih =>
    exact (mem nonempty p P).and (ball trans P
      ((PureDelta0.pair_mem 0 (p + 1) (le + 1)).toDefinablePred.imp
        (ih (P + 1) (le + 1) 0 (fun i ↦ σ i + 1)).not))
  | ex φ ih =>
    have h : DefinablePred M (fun ρ ↦ UniformForces M (ρ (P + 3)) (ρ (le + 3)) φ (ρ 1)
        (envCons (ρ 0) (fun i ↦ ρ (σ i + 3)))) := by
      refine (ih (P + 3) (le + 3) 1 (fun | 0 => 0 | i + 1 => σ i + 3)).of_iff fun ρ _ ↦ ?_
      apply Iff.of_eq
      apply congrArg
      funext i
      cases i <;> rfl
    exact (mem nonempty p P).and (ball trans P
      ((PureDelta0.pair_mem 0 (p + 1) (le + 1)).toDefinablePred.imp
        (bex trans (P + 1) ((PureDelta0.pair_mem 0 1 (le + 2)).toDefinablePred.and
          (ex ((isName (P + 3) 0).and h))))))

/-- A uniformly definable membership predicate defines its set-valued function. -/
theorem DefinablePred.eq_value_of_mem {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ {a b}, a ∈ M → b ∈ M → F a b ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2))) :
    DefinablePred M (fun ρ ↦ ρ 2 = F (ρ 0) (ρ 1)) := by
  refine (all ((mem nonempty 0 3).iff hd)).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 2 ↔ x ∈ F (ρ 0) (ρ 1)) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 2) hx)).mp hx,
      fun hx ↦ (h x (trans (hm (hρ 0) (hρ 1)) hx)).mpr hx⟩
  · intro he x _
    rw [he]

/-- Definability of a pair whose first member is the name of an ordered pair. -/
theorem DefinablePred.pairOpairName (z σ τ p : ℕ) :
    DefinablePred M (fun ρ ↦ ρ z = ZFSet.pair (opairName ∅ (ρ σ) (ρ τ)) (ρ p)) := by
  have he := empty_mem M
  have hop := (definable3_opairName he).reindex (fun | 0 => σ + 1 | 1 => τ + 1 | _ => 0)
  refine (DefinablePred.ex (hop.and
    (PureDelta0.isPair 0 (p + 1) (z + 1)).toDefinablePred)).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, opairName_mem he (hρ σ) (hρ τ), rfl, h⟩⟩

end TopologyByExample.Forcing
