/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Sequences
public import TopologyByExample.OpenProblems.Resolved.TightModel.Effects
public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadIdeal
public import TopologyByExample.OpenProblems.Resolved.TightModel.Truth
import all TopologyByExample.OpenProblems.Resolved.TightModel.IdealSyntax

/-!
# A uniform test for ideals tall on every stationary subset

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace IdealRead StationaryIdeal TreePoset StageChoice
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- The hypothesis used in the stationary ideal construction. -/
def Tall (V : Set ZFSet.{u}) [TransitiveModel V] (S J : ZFSet.{u}) :=
  IsStationaryIn V S ∧ IdealAt V ZFSet.omega S J ∧
    ∀ D ∈ V, D ⊆ S → IsStationaryIn V D → ∃ A ∈ J, A ⊆ D ∧ Set.Infinite {i | i ∈ A}

/-- A failure of the dichotomy satisfies the test. -/
theorem tall_of_failure (hs : IsStationaryIn V S) (hj : J ∈ V)
    (hi : IdealAt V ZFSet.omega S J) (hn : ¬ Outcome V ZFSet.omega (aleph1In V) S J) :
    Tall V S J := by
  refine ⟨hs, hi, fun D hd hsub hst ↦ ?_⟩
  by_contra! h
  exact hn (.inr ⟨_, hd, hsub, hst, fun A ha has haj ↦ (finite_iff _ _).mpr
    (CohenSymmetry.finite_in (trans hj haj) (h A haj has))⟩)

/-- The underlying formula can be used on both sides of the truth lemma. -/
theorem uniform : Uniform.{u} fun V _ ρ ↦ Tall V (ρ 0) (ρ 1) := by
  have h1 : Uniform.{u} fun V _ ρ ↦ IdealAt V ZFSet.omega (ρ 0) (ρ 1) := by
    obtain ⟨φ, hφ⟩ := (ideal_def.{u} 0 1 2).exists_formula
    exact Term.omega.bind (P := fun V _ ρ ↦ IdealAt V (ρ 0) (ρ 1) (ρ 2))
      ⟨φ, fun V _ ↦ hφ V trans⟩
  have h2 : Uniform.{u} fun V _ ρ ↦
      ∀ D ∈ V, D ⊆ ρ 0 → IsStationaryIn V D →
        ∃ A ∈ ρ 1, A ⊆ D ∧ ¬ IsFiniteIn V A := by udef [stationary_test]
  refine ((stationary_test (Term.var 0)).and (h1.and h2)).of_iff fun V _ ρ hm ↦ ?_
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  apply forall_congr'
  intro D
  refine forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ ?_
  apply exists_congr
  intro A
  refine and_congr_right fun ha ↦ and_congr_right fun _ ↦ ?_
  exact not_congr ⟨CohenSymmetry.finite_out, CohenSymmetry.finite_in (trans (hm 1) ha)⟩

/-- Ground trace representation for an arbitrary subset of an old set. -/
theorem labels (hh : IsGeneric P H) (hx : X ∈ M.carrier)
    (ha : A ∈ (M.extend _ hh).carrier) (hs : A ⊆ X) :
    ∃ R ∈ M.carrier, A = traceOf X R H := by
  obtain ⟨R, hr, he⟩ := HighDiamond.ground_relation hh hx ha hs
  exact ⟨_, hr, ZFSet.ext fun i ↦ (he i).trans mem_trace.symm⟩

/-- A countable set of countable ordinals in the branch extension was already present. -/
theorem old {ht : T ∈ M.carrier} {hs : IsBinarySouslinTreeIn M.carrier T}
    (hh : IsGeneric (b3SouslinTreePoset T ht hs) H)
    (ha : A ∈ (M.extend _ hh).carrier) (hc : IsCountableIn (M.extend _ hh).carrier A)
    (hsu : A ⊆ aleph1In M.carrier) : A ∈ IdealRead.pool M.carrier := by
  obtain ⟨hm, hi⟩ := souslinTree_countable_mem M ht hs hh aleph1In_mem ha hc hsu
  exact (mem_cntSubsetsIn aleph1In_mem).mpr ⟨hm, hsu, hi⟩

end IdealCase

end TopologyByExample.Forcing.TightIteration
