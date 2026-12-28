/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Small sets used in countable-support iterations

These closure properties of `H(ω₂)` apply both to free point families and
to countable promises in the forcing for thin sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B t : ZFSet.{u}}

local notation "Sm" => Small V

/-- Subsets in the model of small sets are small. -/
theorem small_subset (hA : A ∈ V) (hB : B ∈ Sm) (h : A ⊆ B) : A ∈ Sm :=
  subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In hA hB h

/-- A countable set of small sets is small. -/
theorem small_countable (hA : A ∈ V) (hc : IsCountableIn V A) (h : A ⊆ Sm) : A ∈ Sm :=
  small_of_subset hA h (hasInjectionIn_trans hA omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))

/-- The collection of finite subsets of a small set is small. -/
theorem small_fin (hA : A ∈ Sm) : finSubsetsIn V A ∈ Sm := by
  have hAV := trans small_mem hA
  have h2 := aleph2In_mem (M := V)
  have hr := aleph2_regular (V := V)
  have hS := finSeqs_mem_heredCardLtIn h2 hr omega_mem_aleph2 hA
  have hFV : finSubsetsIn V A ∈ V := finSubsetsIn_mem hAV
  obtain ⟨hSV, μ, hμ, hi⟩ := (mem_heredCardLtIn h2 hr.1).mp hS
  have hμV := trans h2 hμ
  exact mem_heredCardLtIn_of_subset h2 hr omega_mem_aleph2 hFV
    (fun E hE ↦ small_subset (trans hFV hE) hA ((mem_finSubsetsIn_iff hAV).mp hE).1)
      ⟨μ, hμ, hasInjectionIn_trans hFV hSV hμV (hasInjectionIn_of_hasSurjectionIn hFV hSV
        (hasSurjectionIn_finSeqs_finSubsetsIn hAV))
          (hasInjectionIn_trans hSV (tc_mem hSV) hμV
            (hasInjectionIn_of_subset hSV (subset_tc _)) hi)⟩

/-- The set of reals increases on passing to a larger transitive model. -/
theorem realsIn_mono {W : Set ZFSet.{u}} [TransitiveModel W] (h : V ⊆ W) :
    realsIn V ⊆ realsIn W := fun _ hx ↦
  let ⟨hxV, hs⟩ := (mem_powersetIn omega_mem).mp hx
  (mem_powersetIn omega_mem).mpr ⟨h hxV, hs⟩

/-- Under CH the set of all reals is small. -/
theorem reals_small (hCH : CHIn V) : realsIn V ∈ Sm :=
  small_of_subset realsIn_mem (fun _ h ↦ small_subset
    ((mem_powersetIn omega_mem).mp h).1 omega_small ((mem_powersetIn omega_mem).mp h).2) hCH

/-- Sets of natural numbers are hereditarily countable. -/
theorem real_mem_heredCardLtIn (ht : t ∈ realsIn V) : t ∈ heredCardLtIn V (aleph1In V) := by
  obtain ⟨htV, hs⟩ := (mem_powersetIn omega_mem).mp ht
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := V)
  exact subset_mem_heredCardLtIn_of_mem h1 hc htV
    (ordinal_mem_heredCardLtIn h1 hc (omega_mem_aleph1In (M := V))) hs

end TopologyByExample.Forcing.PartitionForcing
