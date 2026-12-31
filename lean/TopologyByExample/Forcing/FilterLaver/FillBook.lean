/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Filled
public import TopologyByExample.Forcing.FilterLaver.StepFormula
public import TopologyByExample.Forcing.PartitionForcing.Guess

/-!
# Reflecting sequential families to a filling stage

A book names all small subsets at stages closed under any prescribed test.
To fill sequential families in the final extension it suffices that each such
stage fills the family named there, whenever it is sequential at that stage.
This works both for the poset of a single coideal and in a tower iteration.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC
open PartitionForcing PPointLimit

variable {M : CTM.{u}} {b : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- The family read at a coordinate. -/
abbrev readFamily {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (S : CSIterSpec M (aleph2In M.carrier)) (b : ZFSet.{u}) (K : Set ZFSet.{u}) :=
  famOf (aleph1In M.carrier) (entry b α)
    (genericSet (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K)

/-- It suffices to fill the family named by the book at each stage of
uncountable cofinality at which the family is sequential. -/
theorem filled_of_guesses (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hbs : GuessesAtClosedStages M.carrier b) (hPs : (StageReflect.full S).P ⊆
      PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (StageReflect.full S) G)
    (hfill : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α →
      ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K),
        IsSequentialIn (M.extend _ hK).carrier (aleph1In M.carrier) (readFamily hα S b K) →
        ∀ H (hH : IsGeneric ((csIterStageQ M S hα).eval hK) H),
          IsFilledIn ((M.extend _ hK).extend _ hH).carrier (aleph1In M.carrier)
            (readFamily hα S b K)) :
    SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hN1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  intro v hv hs
  rw [hN1] at hs ⊢
  obtain ⟨T, hP, hPs'⟩ := exists_closureTest_sequential hG hAll hCH (ground_subset hG h1) hv hs
  have hZ : ZFSet.prod (aleph1In M.carrier) ZFSet.omega ∈ PartitionForcing.Small M.carrier :=
    SymmetricSystems.hered_prod SymmetricSystems.aleph1_mem_hered omega_small
  obtain ⟨α, hα, hcb, hcl, -, hread⟩ := hbs.guess (hAll.aleph2CC hCH) hPs hG hZ hv hP
  have hK := ProperIteration.generic_upTo hG hα
  have hvw (a) (ha : a ∈ aleph1In M.carrier) (n) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair a n ∈ v ↔
        ZFSet.pair a n ∈ readFamily hα S b (ProperIteration.upTo (S := S) α G) := by
    have hz := ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩
    rw [hread _ hz, readFamily, famOf, ZFSet.mem_sep, and_iff_right hz]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ (mem_genericSet hK.subset).symm
  have hsα := FilterLaver.isSequentialIn_congr hvw (hPs' α hα hcb hcl)
  obtain ⟨H, hH, hle⟩ := ProperIteration.exists_step hG hα
  obtain ⟨X, hX, hXi, hXa⟩ := hfill α hα hcb _ hK hsα H hH
  refine ⟨X, hle hX, hXi, fun a ha ↦ ?_⟩
  obtain ⟨k, hk, h⟩ := hXa a ha
  exact ⟨k, hk, fun n hn hkn hnX ↦ (hvw a ha n hn).mpr (h n hn hkn hnX)⟩

end TopologyByExample.Forcing.FilterLaver.Iteration
