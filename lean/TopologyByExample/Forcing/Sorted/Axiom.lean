/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.MixedIteration.Reserve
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
  intro 𝒟 h𝒟 h𝒟i h𝒟d
  have hO := aleph1In_mem (M := M.carrier)
  have hσ : ∀ i, envCons (aleph1In M.carrier) (fun _ ↦ ZFSet.omega) i ∈ M.carrier
    | 0 => hO
    | _ + 1 => omega_mem
  have hY := prod_mem (prod_mem hO hO) hO
  have hYi := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In
    (prod_mem hO hO) hO hasInjectionIn_square (hasInjectionIn_of_subset hO fun _ h ↦ h)
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  rw [h1] at hQ h𝒟i
  refine FSFrame.cccPreorders_exists_filter B.mem aleph2In_mem isOrdinal_aleph2In B.func
    long_fsFrame pureFormula_withSort hσ hY hYi (fun _ _ _ _ h ↦ h.1.toBoundedPreorder)
    (fun _ _ he _ _ _ _ h ↦ h.anti he) ?_ hhit hG Q hQ ?_ h𝒟 h𝒟i h𝒟d
  · intro α hα K hK
    have hf := withSort_full (N := (M.extend _ hK).carrier)
    have he : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
    rwa [he] at hf
  rw [← h1]
  have hcc : HasCCC (M.extend _ hG).carrier Q := by
    obtain ⟨C, Cl, Bd, hs⟩ := hs
    exact fun A hA ha ↦ hs.countable A hA ha.1 ha.2
  intro π hπ hπf hπ0 hπs
  refine withSort_of_poset hcc ht hs hπ hπf hπ0 hπs fun ξ hξ η hη ↦ ?_
  rw [pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩

/-- The specialising poset of a Souslin tree is sorted and has countable traces. -/
theorem not_existsBinarySouslinTreeIn (hhit : B.SchedulesNames (SomeSet WithSort) ZFSet.omega)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hT, h⟩
  have hi := (souslinTree_empty_and_inj hT h).2
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := exists_not_filter_specialisingPoset hT h
  obtain ⟨H, hH, hHP, -, -, hd, hm⟩ := hasFiltersFor hhit hG
    (CoherentTree.hasInjectionIn_colourPoset hi) (hasCountableTraces_specialisingPoset hT h)
    (exists_isSorted_colourPoset hT (strictInclusionOn_mem hT) (thinOrder_strictIncl hT h) hi)
    𝒟 h𝒟 h𝒟i h𝒟d
  exact hno H hH hHP hd hm

end Sorted

end TopologyByExample.Forcing
