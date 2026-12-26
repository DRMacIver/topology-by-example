/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CaptureSmall.Split
import TopologyByExample.Forcing.CaptureSmall.QSet
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.Examples.RandomCichonBase
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Universe.Partition

/-!
# Adding a small splitting family with one random real

Starting with an uncountable Q-set, a failure of Borel's conjecture and
`cov(ℳ) = ℵ₁ < 𝔟`, one random real yields a model with these properties and `𝔰 = ℵ₁`.
An old Souslin tree remains Souslin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open UniverseProfile

/-- Choose a single random real preserving a Q-set and a small meagre cover and making the
splitting number small. -/
theorem exists_random_extension (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) :
    let P := randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)
    ∃ G, ∃ hG : IsGeneric P G, MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧ ExistsQSetIn (M.extend P hG).carrier := by
  intro P
  have hp : HasCCC M.carrier P := randomPoset_hasCCC omega_mem (fun _ h ↦ h)
  obtain ⟨D⟩ := oneRandom_dense M
  obtain ⟨C⟩ := oneRandom_coins M
  have h₁ := ae_meagreCovering (oneRandom M) hp hc hb
  have h₂ := ae_splitting D C hp hc hb
  have h₃ := ae_qset D hQ
  obtain ⟨r, hG, hc', hs', hQ'⟩ := ((oneRandom M).ae_isGeneric.and
    (h₁.and (h₂.and h₃))).exists
  exact ⟨_, hG, hc' hG, hs' hG, hQ' hG (ccc_aleph1In_eq M P hp hG)
    (mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb)⟩

/-- The small splitting profile, given the value of Souslin's hypothesis in the random
extension. -/
theorem realised_of_random (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) (hB : ¬ BorelIn M.carrier) {sh : Bool}
    (ht : let P := randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)
      ∀ G, ∀ hG : IsGeneric P G, sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) :
    (withQSet true true true false true false false sh).Realised.{u} := by
  obtain ⟨G, hG, hc', hs', hQ'⟩ := exists_random_extension M hc hb hQ
  let N := M.extend _ hG
  have hb' := mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb
  have hB' := randomPoset_not_borelIn M _ _ hG hB
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb'
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb'
  have hch := mt chIn_implies_boundingNumberEqAleph1In hb'
  have hp := hQ'.powerAleph1EqContinuumIn
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet N ?_ (ht G hG) hQ'
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs')
  constructor <;> simp [withQSet, withTree, N, *]

/-- An uncountable Q-set and a Souslin tree can coexist with small splitting and covering
numbers and a large bounding number if the corresponding model before adding the random real
exists. -/
theorem realised_souslin (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) (hB : ¬ BorelIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    (withQSet true true true false true false false false).Realised.{u} := by
  refine realised_of_random M hc hb hQ hB ?_
  obtain ⟨T, hT, hTS⟩ := hT
  intro P G hG
  have ht : ExistsBinarySouslinTreeIn (M.extend P hG).carrier :=
    ⟨T, subset_genericExtension P hG.one_mem hT,
      randomPoset_preserves_binarySouslinTree M _ _ hG hT hTS⟩
  simp [ht]

/-- Transfer from the large splitting profile with a Q-set and a Souslin tree to the
corresponding small splitting profile. -/
theorem transfer_souslin
    (h : (withQSet false true true false true false false false).Realised.{u}) :
    (withQSet true true true false true false false false).Realised.{u} := by
  obtain ⟨M, hM⟩ := h
  refine realised_souslin M ?_ (hM.largeBounding.mp rfl) ?_ ?_ ?_
  · simpa [withQSet, withTree] using hM.largeCovering
  · simpa [withQSet] using hM.noQSet
  · simpa [withQSet, withTree] using hM.borel
  · simpa [withQSet] using hM.souslinHypothesis

end TopologyByExample.Forcing.CaptureSmall
