/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.NewPoint
public import TopologyByExample.Forcing.PartitionPromise.Rows
public import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
public import TopologyByExample.Forcing.SequentialModels.NamedOrder
public import TopologyByExample.Forcing.FreePoints.SmallNames
import TopologyByExample.Forcing.Miller.Stage
import TopologyByExample.Forcing.FreePoints.FamilyNames
import all TopologyByExample.Forcing.PartitionPromise.Iterand

/-!
# The forcing with promises with small names for its conditions

The iterand `promiseSpec` uses all names for the conditions of the forcing with promises, and these
names are not small. We define an iterand with the same forcing, which uses only the small names if
every name for a condition is equal to a small one. This is the case over a poset with the
`ℵ₂`-chain condition and small conditions which preserves `ω₁` and forces CH.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel ProperIteration
open TreePoset hiding pool pool_mem definable_pool
open NamedOrder (pool pool_mem definable_pool)

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- Every name for a condition of the forcing with promises is equal to a small name, below each
condition of `P` which forces that it is a name for a condition. -/
def Full (P le : ZFSet.{u}) : Prop :=
  ∀ σ ∈ condN M P, ∀ r ∈ P, ForcesLe M P le r σ σ → ∃ τ ∈ pool M P, UniformForcesEq M P le r τ σ

open Classical in
/-- The small names if they suffice, and otherwise all names. -/
def fewN (P le : ZFSet.{u}) : ZFSet.{u} := if Full M P le then pool M P else condN M P

variable {M} {P le τ : ZFSet.{u}}

theorem fewN_mem (hP : P ∈ M) : fewN M P le ∈ M := by
  unfold fewN
  split_ifs
  exacts [pool_mem hP, condN_mem hP]

theorem isName_fewN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ fewN M P le) : IsName P τ := by
  unfold fewN at hτ
  split_ifs at hτ
  exacts [(ZFSet.mem_sep.mp hτ).2, isName_condN hP h0 hτ]

theorem definable_full : DefinablePred M fun ρ ↦ Full M (ρ 0) (ρ 1) := by
  have hb := (definable_condN (M := M)).reindex (fun | 0 => 1 | _ => 0)
  have hp := (definable_pool (V := M)).reindex (fun | 0 => 2 | 1 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.ex (hp.and (DefinablePred.ball trans 1
    (DefinablePred.ball trans 3 ((definable_forcesLe 4 5 0 1 1).imp (DefinablePred.bex trans 2
      (definable5_uniformForcesEq.reindex
        (fun | 0 => 5 | 1 => 6 | 2 => 1 | 3 => 0 | _ => 2)))))))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, _, he, _, _, he', h⟩
    subst he he'
    exact h
  · exact fun h ↦ ⟨_, condN_mem (hρ 0), rfl, _, pool_mem (hρ 0), rfl, h⟩

theorem definable_fewN : DefinablePred M fun ρ ↦ ρ 2 = fewN M (ρ 0) (ρ 1) := by
  have hb := (definable_condN (M := M)).reindex (fun | 0 => 0 | _ => 2)
  refine ((definable_full.and definable_pool).or (definable_full.not.and hb)).of_iff fun ρ _ ↦ ?_
  simp only [Function.comp_apply, fewN]
  by_cases h : Full M (ρ 0) (ρ 1) <;> simp [h]

end Names

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)

private theorem stageOne_small : stageOne.{u} ∈ PartitionForcing.Small M.carrier :=
  small_opairName (PartitionForcing.small_check small_nodes) PartitionForcing.small_empty

/-- The forcing with promises in the extension by `P`, with small names if they suffice. -/
def fewForced : ForcedPosetData M P where
  __ := promiseForced M P ho
  B := fewN M.carrier P.P P.le
  B_mem := fewN_mem P.P_mem
  B_names := fun _ ↦ isName_fewN P.P_mem (ho ▸ P.one_mem_P)
  Q_one_mem_B := by
    have h := stageOne_mem_condN P.P_mem (ho ▸ P.one_mem_P)
    unfold fewN
    split_ifs
    exacts [ZFSet.mem_sep.mpr ⟨stageOne_small M, isName_condN P.P_mem (ho ▸ P.one_mem_P) h⟩, h]
  B_full := by
    intro r hr σ hσ hσn hf
    obtain ⟨τ, hτ, he⟩ := (promiseForced M P ho).B_full r hr σ hσ hσn hf
    unfold fewN
    split_ifs with h
    · have hτM := trans (condN_mem P.P_mem) hτ
      have hτn := isName_condN P.P_mem (ho ▸ P.one_mem_P) hτ
      have hle : ForcesLe M.carrier P.P P.le r τ τ := by
        have hρ (i) : testEnv τ τ i ∈ M.carrier := by
          rcases i with _ | _ <;> exact hτM
        have hn (i) : IsName P.P (testEnv τ τ i) := by
          rcases i with _ | _ <;> exact hτn
        refine (uniformForces_iff_forces P _ (trans P.P_mem hr) hρ).mpr
          ((forces_iff_forall_generic M P _ hr hρ hn).mpr fun G hG hrG ↦ ?_)
        refine ((Classical.choose_spec uniform_le.{u}) (M.extend P hG).carrier
          (val G ∘ testEnv τ τ) fun i ↦ ⟨_, hρ i, hn i, rfl⟩).mpr (.refl ?_)
        have hv := (truth_mem hG hσ (stageQP_mem P.P_mem P.le_mem) hσn
          (isName_stageQP M P ho)).mpr ⟨r, hrG, hf⟩
        rw [val_stageQP M P ho hG] at hv
        change val G τ ∈ _
        rw [(truth_eq hG hτM hσ hτn hσn).mpr ⟨r, hrG, he⟩]
        exact hv
      obtain ⟨τ', hτ', he'⟩ := h τ hτ r hr hle
      obtain ⟨hs, hn'⟩ := ZFSet.mem_sep.mp hτ'
      have hτ'M := trans PartitionForcing.small_mem hs
      have he' := (uniformForcesEq_iff_forcesEq P (trans P.P_mem hr) hτ'M hτM).mp he'
      refine ⟨τ', hτ', (forcesEq_iff_forall_generic M P hr hτ'M hσ hn' hσn).mpr fun G hG hrG ↦ ?_⟩
      exact ((truth_eq hG hτ'M hτM hn' hτn).mpr ⟨r, hrG, he'⟩).trans
        ((truth_eq hG hτM hσ hτn hσn).mpr ⟨r, hrG, he⟩)
    · exact ⟨τ, hτ, he⟩

/-- **The forcing with promises with small names**, as an iterand. -/
def fewSpec : CSIterSpec M (aleph2In M.carrier) where
  __ := promiseSpec M aleph2In_mem isOrdinal_aleph2In
  stageB := fun _ ↦ fewN M.carrier
  stageB_mem := fun _ _ _ _ hP _ ↦ fewN_mem hP
  stageB_def := (definable_fewN (M := M.carrier)).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨fewForced M P ho, rfl, rfl, rfl, rfl⟩

variable {M} in
/-- What the forcing with promises supplies is supplied with small names as well. -/
theorem supplies_fewSpec {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (promiseSpec M aleph2In_mem isOrdinal_aleph2In) Φ) : Supplies (fewSpec M) Φ :=
  fun β hβ P hP Q h₁ h₂ h₃ ↦ h β hβ P hP Q h₁ h₂ h₃

/-- The forcing with promises has small names. -/
theorem smallNames_fewSpec : SmallNames (fewSpec M) := by
  intro _ P ho hcc hs h1 hCH τ hτ
  have h0 : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hF : Full M.carrier P.P P.le := by
    intro σ hσ r hr hle
    have hσM := trans (condN_mem P.P_mem) hσ
    have hσn := isName_condN P.P_mem h0 hσ
    obtain ⟨τ, hτ, hτn, h⟩ := exists_small_condition M P ho hcc hs h1 hCH hσ hr fun G hG hrG ↦
      ((forcesLe_iff M P ho hG hσ hσ).mp ⟨r, hrG, hle⟩).mem_left
    have hτM := trans PartitionForcing.small_mem hτ
    exact ⟨τ, ZFSet.mem_sep.mpr ⟨hτ, hτn⟩, (uniformForcesEq_iff_forcesEq P (trans P.P_mem hr) hτM
      hσM).mpr ((forcesEq_iff_forall_generic M P hr hτM hσM hτn hσn).mpr h)⟩
  change τ ∈ fewN M.carrier P.P P.le at hτ
  rw [fewN, ite_eq_left hF] at hτ
  exact (ZFSet.mem_sep.mp hτ).1

end TopologyByExample.Forcing.PartitionPromise
