/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sorted.Filters
public import TopologyByExample.Forcing.Sorted.Witness
import TopologyByExample.Forcing.GenericLSpace.SpecialisingPoset
import TopologyByExample.Forcing.Sorted.Colour

/-!
# A forcing axiom for sorted orders with countable traces

The hypothesis on the iteration only mentions late stages. There may be different
iterands interleaved with the sorted orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

namespace Sorted

/-- Any sorted order of size at most `ℵ₁` with countable traces has a filter meeting
any given `ℵ₁` dense sets, provided the iteration uses the names with a sorting witness. -/
theorem hasFiltersFor (hhit : B.SchedulesNames (SomeSet WithSort) ZFSet.omega)
    (hG : IsGeneric (B.poset B.index_top) G) {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (ht : HasCountableTraces (M.extend _ hG).carrier Q)
    (hs : ∃ C Cl Bd, IsSorted (M.extend _ hG).carrier Q.P Q.le C Cl Bd) :
    HasFiltersFor (M.extend _ hG).carrier Q (aleph1In (M.extend _ hG).carrier) := by
  refine hhit.hasFiltersFor omega_mem pureFormula_withSort (fun _ _ _ h ↦ h.1.toBoundedPreorder)
    (fun _ _ _ he h ↦ h.anti he) (fun _ _ _ _ ↦ withSort_full) hG hQ ?_
  have hcc : HasCCC (M.extend _ hG).carrier Q := by
    obtain ⟨C, Cl, Bd, hs⟩ := hs
    exact fun A hA ha ↦ hs.countable A hA ha.1 ha.2
  exact fun _ hπ _ ↦ withSort_of_poset hcc ht hs hπ

/-- Filters for sorted ccc orders with countable traces rule out Souslin trees. -/
theorem not_existsBinarySouslinTreeIn_of_filters {N : Set ZFSet.{u}} [TransitiveModel N]
    (hF : ∀ Q : ForcingPoset N, HasCCC N Q → HasInjectionIn N Q.P (aleph1In N) →
      HasCountableTraces N Q → (∃ C Cl Bd, IsSorted N Q.P Q.le C Cl Bd) →
      HasFiltersFor N Q (aleph1In N)) : ¬ ExistsBinarySouslinTreeIn N := by
  rintro ⟨T, hT, h⟩
  have hi := (souslinTree_empty_and_inj hT h).2
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := exists_not_filter_specialisingPoset hT h
  obtain ⟨H, hH, hHP, -, -, hd, hm⟩ := hF _ (hasCCC_specialisingPoset hT h)
    (CoherentTree.hasInjectionIn_colourPoset hi) (hasCountableTraces_specialisingPoset hT h)
    (exists_isSorted_colourPoset hT (strictInclusionOn_mem hT) (thinOrder_strictIncl hT h) hi)
    𝒟 h𝒟 h𝒟i h𝒟d
  exact hno H hH hHP hd hm

/-- The specialising poset of a Souslin tree is sorted and has countable traces. -/
theorem not_existsBinarySouslinTreeIn (hhit : B.SchedulesNames (SomeSet WithSort) ZFSet.omega)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_filters fun _ _ ↦ hasFiltersFor hhit hG

end Sorted

end TopologyByExample.Forcing
