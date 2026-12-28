/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Stages
public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.PointKept.Stage
import TopologyByExample.Forcing.SuppliedRates.Large

/-!
# Common parameters for point tests

One regular cardinal works for the entire iteration. Pair the ground parameter
for the splitting posets with the parameter for the other iterands. Each submodel
containing this pair can recover either parameter. This gives the one-step property
at every sequence of lengths supported by the iterand at the stage in question.

One fixed sequence suffices to keep the ground family clear of narrow slaloms.
For Borel's conjecture, we use all sequences in each intermediate model so that
the tests can depend on the Laver reals already added.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel CreatureModel CreatureQSet LaverAlternation PartitionTight
open ProperIteration RandomGuess RandomPoint

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {D : Params M.carrier}

attribute [local irreducible] OneStepR

/-- A stage is a splitting stage or has the property supplied by the other iterands. -/
theorem stages_withSplitting (F : SplittingPoset M) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies S Φ) :
    AtStages (F.withSplitting hb S) fun N Q ↦
      ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q ∨ Φ N Q :=
  fun _ hγ _ hK ↦ F.withSplitting_stage hb
    (Φ := fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q ∨ Φ N Q)
    (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦ .inl (.split hd hg rfl))
    (h.mono fun _ _ hs _ ↦ .inr hs) hγ hK

/-- Choose the parameters before specifying the sequences of lengths at the stages. -/
theorem exists_point_step_parameters (hprop : CSIterAllProper M S)
    (hK : KeepsPoints M D) (hF : F.E = fullDescribed D) :
    ∃ z ∈ M.carrier, ∃ l ∈ M.carrier,
      (∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) G
        (hG : IsGeneric (csIterPoset M S hβ) G), IsRegularCardinalIn (M.extend _ hG).carrier l) ∧
      ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
        (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        aleph1In (M.extend _ hG).carrier ∈ l ∧ ∀ k : ℕ → ℕ,
          (IsIterand F (M.extend _ hG) (subset_genericExtension _ hG.one_mem)
            ((csIterStageQ M S hγ).eval hG) ∨ StepsFor k (M.extend _ hG)
              ((csIterStageQ M S hγ).eval hG)) →
          Ar (reals (M.extend _ hG).carrier) (fun p : ℕ × ℕ ↦ k p.1 = p.2) →
          ∀ y : ℕ → Bool, {i | y i = true} ∈ reals (M.extend _ hG).carrier →
            OneStepR (M.extend _ hG) (PointKept.pointSystem y) (PointKept.rates k)
              ((csIterStageQ M S hγ).eval hG)
              (ZFSet.pair z (heredCardLtIn (M.extend _ hG).carrier l)) := by
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := SuppliedRates.exists_large_of_proper F hprop (empty_mem _)
  obtain ⟨z, hz, hstep⟩ := exists_points_step hK hF
  refine ⟨_, TransitiveModel.pair_mem hz lineParam_mem, l, hl, fun β hβ G hG ↦
    (hlarge β hβ G hG).1, fun γ hγ K hG ↦ ?_⟩
  obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hG
  have he := iter_aleph1 hprop _ hG
  have h1' : aleph1In (M.extend _ hG).carrier ∈ l := he ▸ h1
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine ⟨h1', fun k hQ hk y hy ↦ ?_⟩
  rcases hQ with hQ | hQ
  · exact oneStepR_mono (hstep _ hMN he l hl hreg h1' _ hQ (hprop γ hγ K hG)
      (hpow _ hQ) k y hk hy) fst_mem
  exact oneStepR_mono (hQ l (hMN hl) hreg h1' y hy) snd_mem

/-- Arbitrarily late Laver forcing gives Borel's conjecture when all the additional
iterands preserve point tests at every sequence of lengths. -/
theorem borelIn_of_point_stages {G : Set ZFSet.{u}}
    (hS : AtStages S fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q ∨ StageSteps N Q)
    (hAll : AllPic S) (hL : LaverStages S) (hCH : CHIn M.carrier)
    (hK : KeepsPoints M D) (hF : F.E = fullDescribed D)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier := by
  obtain ⟨z, hz, l, hl, hreg, hstep⟩ := exists_point_step_parameters hAll.proper hK hF
  refine borelIn_of_laverStages hAll hL hCH hz hl (fun γ hγ _ K hG ↦ ?_) hG
  obtain ⟨h1, hs⟩ := hstep γ hγ K hG
  have h := hS γ hγ K hG (subset_genericExtension _ hG.one_mem)
  exact ⟨hreg _ _ K hG, h1, fun k y hk hy ↦ hs k (h.imp_right fun h ↦ h k) hk y hy⟩

end TopologyByExample.Forcing.MeasuredModel
