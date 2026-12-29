/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedLocalization.Internal
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.JointProfiles.Keep
import TopologyByExample.Forcing.PartitionForcing.Cardinals

/-!
# Slaloms and the uniformity of the meagre ideal

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing

/-- If a proper iteration over a model of the continuum hypothesis has the slalom property over it,
then the slalom property and bounded localisation hold in the extension. -/
theorem ProperIteration.AllPic.principles_of_slalom {M : CTM.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hS : AllPic S) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (h : Slalom M.carrier (M.extend _ hG).carrier) :
    SlalomPropertyIn (M.extend _ hG).carrier ∧ BoundedLocalizationIn (M.extend _ hG).carrier :=
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hS.proper (ZFSet.mem_insert _ _) hG
  ⟨h.slalomPropertyIn hsub hCH h1, h.boundedLocalizationIn hsub hCH h1⟩

/-- A choice between localising all functions by ground-model slaloms and
making the old reals meagre cofinally often fixes the uniformity number.
In the first case retain the two localisation principles as well. -/
theorem ProperIteration.AllPic.uniformity_of_slalom_or_meagre {M : CTM.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hS : AllPic S) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (n : Bool) (hs : n = false → Slalom M.carrier (M.extend _ hG).carrier)
    (hm : n = true → Cofinally S MakesMeagre) :
    (n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier) ∧
      (n = false → SlalomPropertyIn (M.extend _ hG).carrier ∧
        BoundedLocalizationIn (M.extend _ hG).carrier) := by
  refine ⟨?_, fun h ↦ hS.principles_of_slalom hCH hG (hs h)⟩
  cases n
  · exact iff_of_false Bool.false_ne_true (not_not_intro ((hs rfl).meagreUniformityEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH (iter_aleph1 hS.proper (ZFSet.mem_insert _ _) hG)))
  · exact iff_of_true rfl (hS.not_meagreUniformity hCH hG (hm rfl))

end TopologyByExample.Forcing
