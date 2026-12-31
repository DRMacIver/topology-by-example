/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.Sacks.Fusion

/-!
# The countable support iteration of Sacks forcing

The order of Sacks forcing is given by a bounded formula, so there is a countable support iteration
of length `ω₂` whose iterand at each stage is Sacks forcing of the extension by that stage
(`sacksIterSpec`, `sacksIterStageQ_eval`). The iteration is proper, and over a model of CH it has
the `ℵ₂`-chain condition.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The order of Sacks forcing, as a bounded formula with the parameters `2^{<ω}`, `∅`, `1` and
`ω^{<ω}`. -/
def SacksOrderOn (S T B e o F : ZFSet.{u}) : Prop :=
  (S ⊆ B ∧ SacksShapeOn S e o F) ∧ (T ⊆ B ∧ SacksShapeOn T e o F) ∧ S ⊆ T

/-- The order of Sacks forcing is given by a bounded formula. -/
theorem PureDelta0.sacksOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) :=
  ((subset 0 2).and (sacksShape.reindex (fun | 0 => 0 | i + 1 => i + 3))).and
    (((subset 1 2).and (sacksShape.reindex (fun | 0 => 1 | i + 1 => i + 3))).and (subset 0 1))

/-- Sacks forcing in all transitive models, with the formula for its order. -/
def sacksDescribed (M : Set ZFSet.{u}) [TransitiveModel M] : Iterand.Described M where
  form _ ρ := SacksOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)
  par := fun | 2 => rndBinSeqs | 3 => ∅ | 4 => zfNat 1 | _ => finSeqs ZFSet.omega
  X := finSeqs ZFSet.omega
  one := rndBinSeqs
  pure := PureDelta0.sacksOrder.toPureFormula
  par_mem i := by
    split
    exacts [rndBinSeqs_mem, empty_mem M, trans omega_mem (zfNat_mem_omega 1),
      finSeqs_mem_of_mem omega_mem]
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := rndBinSeqs_mem
  one_subset := rndBinSeqs_subset_finSeqs
  poset N _ _ _ _ _ _ := sacksPoset N
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp := (mem_sacksP.mp hp).subset_finSeqs
  form_iff _ _ _ _ _ _ _ _ hσ _ hτ := Iff.trans
    ⟨fun ⟨hs, ht, h⟩ ↦ ⟨⟨hσ, hs⟩, ⟨hτ, ht⟩, h⟩, fun ⟨hs, ht, h⟩ ↦ ⟨hs.2, ht.2, h⟩⟩
    sacksPoset_le_iff.symm

variable (M : CTM.{u})

/-- The countable support iteration of Sacks forcing of length `ω₂`. -/
def sacksIterSpec : CSIterSpec M (aleph2In M.carrier) :=
  (sacksDescribed M.carrier).spec (empty_mem _)

/-- The poset of the countable support iteration of Sacks forcing of length `ω₂`. -/
def sacksIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand is Sacks forcing of the preceding extension. -/
theorem sacksIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (sacksIterSpec M) hγ).eval hK = sacksPoset (M.extend _ hK).carrier :=
  (sacksDescribed M.carrier).stage_eval_eq _ hγ hK

/-- All iterands of the Sacks iteration are proper. -/
theorem sacksIterSpec_allProper : CSIterAllProper M (sacksIterSpec M) :=
  (sacksDescribed M.carrier).allProper _ fun _ _ _ _ _ _ ↦ sacksPoset_isProper

/-- The countable support iteration of Sacks forcing is proper. -/
theorem sacksIterPoset_isProper : IsProperIn M.carrier (sacksIterPoset M) :=
  csIter_isProper _ (sacksIterSpec_allProper M)

/-- The iterands of the Sacks iteration satisfy the isomorphism condition. -/
theorem sacksIterSpec_isoFixed : CSIterStageIsoFixed M (sacksIterSpec M) :=
  (sacksDescribed M.carrier).isoFixed _ fun _ ↦ id

/-- Over a model of CH, the iteration of Sacks forcing has the `ℵ₂`-chain condition. -/
theorem sacksIterPoset_hasAleph2CC (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (sacksIterPoset M) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M))

end TopologyByExample.Forcing
