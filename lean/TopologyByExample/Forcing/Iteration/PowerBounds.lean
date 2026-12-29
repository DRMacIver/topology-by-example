/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Iteration.SequenceNames
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# Powers of cardinals after a countable-support iteration over GCH

A proper poset with at most `ℵ₂` conditions and the `ℵ₂`-chain condition over a model of GCH gives
an extension with `2^ℵ₁ ≤ ℵ₂` and `2^ℵ₂ ≤ ℵ₃`. If the conditions at each stage of a countable
support iteration of length `ω₂` are nice names for sets of finite sequences, then all conditions
are hereditarily of size at most `ℵ₁`, so there are at most `ℵ₂` of them. This covers the iterations
of Sacks, Miller and Laver forcing.

The argument was first written by Gemini (Google's AI model) for Sacks forcing. Claude
(Anthropic's AI model) and Codex (OpenAI's AI model) made it general, working under the
direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **Powers after forcing with a small poset.** Let the poset preserve `ω₁` with at most `ℵ₂`
conditions and with the `ℵ₂`-chain condition. If GCH holds in the ground model, then `2^ℵ₁ ≤ ℵ₂`,
`2^ℵ₀ ≤ ℵ₂` and `2^ℵ₂ ≤ ℵ₃` in the extension. -/
theorem cardinal_upper_bounds_of_preserves (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hGCH : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hsize : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (h1Eq : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    let MG := (M.extend P hG).carrier
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) := by
  let MG := (M.extend P hG).carrier
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_preserves_alephNat M P hcc hG h1Eq 2
  have h3Eq : aleph3In MG = aleph3In M.carrier :=
    aleph2CC_preserves_alephNat M P hcc hG h1Eq 3
  have hAnt2 : HasInjectionIn M.carrier (antichainsIn M.carrier P) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH (antichainsIn_mem P) P.P_mem hsize
      (fun A hA => let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hA
        (mem_powersetIn P.P_mem).mpr ⟨hAM, hAAnti.1⟩)
      fun A hA => let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hA; hcc A hAM hAAnti
  have hLift : ∀ {A B}, HasInjectionIn M.carrier A B → HasInjectionIn MG A B :=
    fun ⟨f, hfM, hfI⟩ => ⟨f, subset_genericExtension P hG.one_mem hfM, hfI⟩
  have hPow1 : HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) := by
    rw [h1Eq, h2Eq]
    have hF1Ant := ccc_powersetIn_injects_funsIn_antichains M P hG aleph1In_mem
    have hAntTo2 := hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem P)
      aleph2In_mem hAnt2
    exact hasInjectionIn_trans (powersetIn_mem (h1Eq ▸ aleph1In_mem))
      (subset_genericExtension P hG.one_mem (funsIn_mem aleph1In_mem (antichainsIn_mem P)))
      (subset_genericExtension P hG.one_mem aleph2In_mem) hF1Ant
      (hLift (hasInjectionIn_trans (funsIn_mem aleph1In_mem (antichainsIn_mem P))
        (funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem hAntTo2
        (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)))
  have hPowW : HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) :=
    hasInjectionIn_trans (powersetIn_mem omega_mem) (powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem aleph1In_mem
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))) hPow1
  have hPow2 : HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) := by
    rw [h2Eq, h3Eq]
    have hF2Ant := ccc_powersetIn_injects_funsIn_antichains M P hG aleph2In_mem
    have hAntTo2 := hasInjectionIn_funsIn_of_codomain aleph2In_mem (antichainsIn_mem P)
      aleph2In_mem hAnt2
    exact hasInjectionIn_trans (powersetIn_mem (h2Eq ▸ aleph2In_mem))
      (subset_genericExtension P hG.one_mem (funsIn_mem aleph2In_mem (antichainsIn_mem P)))
      (subset_genericExtension P hG.one_mem aleph3In_mem) hF2Ant
      (hLift (hasInjectionIn_trans (funsIn_mem aleph2In_mem (antichainsIn_mem P))
        (funsIn_mem aleph2In_mem aleph2In_mem) aleph3In_mem hAntTo2
        (hasInjectionIn_funsIn_aleph2_aleph2_of_gch hGCH)))
  exact ⟨hPow1, hPowW, hPow2⟩

/-- **Powers after forcing with a small proper poset.** -/
theorem cardinal_upper_bounds_of_size (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hGCH : GCHIn M.carrier) (hProp : IsProperIn M.carrier P) (hcc : HasAleph2CC M.carrier P)
    (hsize : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    let MG := (M.extend P hG).carrier
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) :=
  cardinal_upper_bounds_of_preserves M P hGCH hcc hsize hG (proper_preserves_aleph1 M P hProp hG)

variable {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
  (hcc : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)))
  (hB : ∀ γ P le, spec.stageB γ P le = laverNiceB M.carrier P le)
include hcc hB

/-- Under GCH, every stage of the iteration has at most `ℵ₂` conditions. -/
theorem csIter_size_le_aleph2 (hGCH : GCHIn M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M spec α) (aleph2In M.carrier) := by
  have hP := (csIterPoset M spec hα).P_mem
  exact hasInjectionIn_trans hP PartitionForcing.small_mem aleph2In_mem
    (hasInjectionIn_of_subset hP (Iterand.small_conditions_of_stage spec hcc
      (fun γ P hc hs ↦ hB γ P.P P.le ▸ Iterand.small_niceName hc hs) α hα))
    (PartitionForcing.small_card hGCH)

/-- Under GCH in the ground model, `2^ℵ₁ ≤ ℵ₂`, `2^ℵ₀ ≤ ℵ₂` and `2^ℵ₂ ≤ ℵ₃` in the extension by the
iteration. -/
theorem csIter_cardinal_upper_bounds
    (hProp : IsProperIn M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)))
    (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend (csIterPoset M spec (ZFSet.mem_insert _ _)) hG).carrier
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) :=
  cardinal_upper_bounds_of_size M _ hGCH hProp hcc
    (csIter_size_le_aleph2 spec hcc hB hGCH (ZFSet.mem_insert _ _)) hG

end TopologyByExample.Forcing
