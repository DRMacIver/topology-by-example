/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Builds
public import TopologyByExample.Forcing.Capture.Signs.Small.Split
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Boolean.ByRecipe
import TopologyByExample.Forcing.Capture.Signs.Small.QSet
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.Examples.RandomCichonBase
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Questions
import TopologyByExample.Forcing.Boolean.Measure

/-!
# Adding a small splitting family with one random real

Starting with an uncountable Q-set, a failure of Borel's conjecture and
`cov(ℳ) = ℵ₁ < 𝔟`, one random real yields a model with these properties and `𝔰 = ℵ₁`.
An old Souslin tree remains Souslin. The almost sure arguments give the conclusions
for every generic filter because the relevant assertions have closed formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel UniverseProfile

section

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}

/-- The small meagre cover persists in every generic extension. -/
theorem generic_meagreCovering (m : MeasureRep.{u, v} M.carrier P) (hp : HasCCC M.carrier P)
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier) :
    ∀ G, ∀ hG : IsGeneric P G, MeagreCoveringEqAleph1In (M.extend P hG).carrier := by
  let s : SentenceFor.{u} MeagreCoveringEqAleph1In := .ofExists meagreCovering_sentence
  exact (m.forall_generic_iff_ae (s.byRequests M)).mpr (ae_meagreCovering m hp hc hb)

/-- The splitting family argument works for every generic. -/
theorem generic_splitting (D : DenseEvents m) (C : Coins m) (hp : HasCCC M.carrier P)
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier) :
    ∀ G, ∀ hG : IsGeneric P G, SplittingNumberEqAleph1In (M.extend P hG).carrier :=
  (m.forall_generic_iff_ae (Test.splitting.byRequests M)).mpr (ae_splitting D C hp hc hb)

/-- A small Q-set persists whenever the bounding number is large in the extension. -/
theorem generic_qset (D : DenseEvents m) (hp : HasCCC M.carrier P) (hQ : ExistsQSetIn M.carrier) :
    ∀ G, ∀ hG : IsGeneric P G, ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier →
      ExistsQSetIn (M.extend P hG).carrier := by
  let s : SentenceFor.{u} (fun N _ ↦ ¬ BoundingNumberEqAleph1In N → ExistsQSetIn N) :=
    (Test.bounding.and Test.noQSet).neg.congr fun _ _ ↦ by simp only [not_and, not_not]
  apply (m.forall_generic_iff_ae (s.byRequests M)).mpr
  filter_upwards [ae_qset D hQ] with _ h hG using h hG (ccc_aleph1In_eq M P hp hG)

end

/-- Random forcing for a single real. -/
noncomputable abbrev oneRandomPoset (M : CTM.{u}) :=
  randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)

/-- Adding one random real keeps a Q-set and a small meagre cover and makes the
splitting number small. -/
theorem random_extension (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) {G} (hG : IsGeneric (oneRandomPoset M) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier := by
  have hp : HasCCC M.carrier (oneRandomPoset M) := randomPoset_hasCCC omega_mem (fun _ h ↦ h)
  obtain ⟨D⟩ := oneRandom_dense M
  obtain ⟨C⟩ := oneRandom_coins M
  exact ⟨generic_meagreCovering (oneRandom M) hp hc hb G hG, generic_splitting D C hp hc hb G hG,
    generic_qset D hp hQ G hG (mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb)⟩

/-- Choose a single random real preserving a Q-set and a small meagre cover and making the
splitting number small. -/
theorem exists_random_extension (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) :
    let P := randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)
    ∃ G, ∃ hG : IsGeneric P G, MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧ ExistsQSetIn (M.extend P hG).carrier := by
  intro P
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨G, hG, random_extension M hc hb hQ hG⟩

/-- The small splitting profile, given the value of Souslin's hypothesis in the random
extension. -/
theorem holds_of_random (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) (hB : ¬ BorelIn M.carrier) {G}
    (hG : IsGeneric (oneRandomPoset M) G) {sh : Bool}
    (ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (withQSet true true true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨hc', hs', hQ'⟩ := random_extension M hc hb hQ hG
  have hb' := mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb
  have hB' := randomPoset_not_borelIn M _ _ hG hB
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb'
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb'
  have hch := mt chIn_implies_boundingNumberEqAleph1In hb'
  have hp := hQ'.powerAleph1EqContinuumIn
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ ht (by simp [withQSet, hQ'])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs') rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- Realise the profile with the prescribed answer to Souslin's hypothesis. -/
theorem realised_of_random (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) (hB : ¬ BorelIn M.carrier) {sh : Bool}
    (ht : let P := randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)
      ∀ G, ∀ hG : IsGeneric P G, sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) :
    (withQSet true true true false true false false sh).Realised.{u} := by
  obtain ⟨G, hG, -⟩ := exists_generic M (oneRandomPoset M) (oneRandomPoset M).one_mem_P
  exact ⟨_, holds_of_random M hc hb hQ hB hG (ht G hG)⟩

/-- An old Souslin tree supplies the remaining field of the profile at every generic. -/
theorem holds_souslin (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) (hB : ¬ BorelIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) {G} (hG : IsGeneric (oneRandomPoset M) G) :
    (withQSet true true true false true false false false).Holds (M.extend _ hG).carrier := by
  refine holds_of_random M hc hb hQ hB hG ?_
  obtain ⟨T, hT, hTS⟩ := hT
  have ht : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      randomPoset_preserves_binarySouslinTree M _ _ hG hT hTS⟩
  simp [ht]

/-- An uncountable Q-set and a Souslin tree can coexist with small splitting and covering
numbers and a large bounding number if the corresponding model before adding the random real
exists. -/
theorem realised_souslin (M : CTM.{u})
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) (hB : ¬ BorelIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    (withQSet true true true false true false false false).Realised.{u} := by
  obtain ⟨_, hG, -⟩ := exists_generic M (oneRandomPoset M) (oneRandomPoset M).one_mem_P
  exact ⟨_, holds_souslin M hc hb hQ hB hT hG⟩

/-- Adding one random real takes the large splitting profile with a Q-set and a
Souslin tree to its small splitting counterpart. The change makes the step strict. -/
theorem next_souslin (M : CTM.{u})
    (hM : (withQSet false true true false true false false false).Holds M.carrier) :
    M.Next (fun N ↦ (withQSet true true true false true false false false).Holds N.carrier) := by
  refine CTM.Next.of_change M (oneRandomPoset M)
    (fun h ↦ Bool.false_ne_true (hM.smallSplitting.mpr (h.smallSplitting.mp rfl))) ?_
  intro _ hG
  refine holds_souslin M ?_ (hM.largeBounding.mp rfl) ?_ ?_ ?_ hG
  · simpa [withQSet, withTree] using hM.largeCovering
  · simpa [withQSet] using hM.noQSet
  · simpa [withQSet, withTree] using hM.borel
  · simpa [withQSet] using hM.souslinHypothesis

/-- Transfer from the large splitting profile with a Q-set and a Souslin tree to the
corresponding small splitting profile. -/
theorem transfer_souslin
    (h : (withQSet false true true false true false false false).Realised.{u}) :
    (withQSet true true true false true false false false).Realised.{u} := by
  obtain ⟨M, hM⟩ := h
  exact (next_souslin M hM).byRecipe.exists_model

end TopologyByExample.Forcing.CaptureSmall
