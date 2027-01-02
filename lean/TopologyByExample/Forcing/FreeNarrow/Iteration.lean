/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Mixed
public import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.FreeHechler.Sum
import TopologyByExample.Forcing.FreeNarrow.Presentation
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# The free set and narrow iteration

The free set stages ensure free or bounded sets. At the other stages use the forcing of
sequences avoiding narrow sets. The iteration has presentations allowing the comparison of
two generic filters, and both kinds of stages preserve catching families with spines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

open Narrow

/-- Mix the free set orders with cofinally many narrow orders. -/
theorem Mixes.narrow {M : CTM.{u}} (hmix : Mixes M) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      B.Kept questions ∧ ∀ G, ∀ hg : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hg).carrier ∧
        ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier ∧
        FreeOrBoundedIn (M.extend _ hg).carrier := by
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL := levels_mem hJ
  have hs : levels J ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
    intro x hx
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨Φ, hΦ, hspec⟩ := Narrow.exists_property.{u}
  have hp := pair_mem omega_mem (pair_mem natSeqs_mem hL)
  obtain ⟨B, A, ha, hg, cases, late, hf⟩ := hmix
    (freeHechler.sum family) hp hΦ (fun {V _} hV hCH ↦ by
      obtain ⟨R, hr, hr', h⟩ := Narrow.exists_isCopy hCH (hV hL)
      exact ⟨R, hr, hr', (hspec V _ _ _ (hV hL)).mpr h⟩) (fun {V _ R} hV h ↦ by
        have hn := (hspec V _ R _ (hV hL)).mp h
        have hc := Narrow.companion (I := questions) hn
        exact ⟨.of_companion (hV hL) hc,
          freeHechler.right family (present (hV hL) hs hn)⟩)
    (fun h ↦ freeHechler.left family h.present)
  refine ⟨B, A, ha, hg, ?_, fun G hG ↦ ?_⟩
  · intro β hβ _ K hK
    let V := (M.extend _ hK).carrier
    have hV : M.carrier ⊆ V := B.subset_ext _ hK
    have hw := B.aleph1_stage (B.index_lt hβ) hK
    obtain ⟨S, hc⟩ : ∃ S, Companion V questions (levels J) (B.rel hβ K) S := by
      rcases cases β hβ K hK with ⟨S, h⟩ | h
      · exact ⟨S, .inr (.inl h)⟩
      exact ⟨∅, Narrow.companion ((hspec V _ _ _ (hV hL)).mp h)⟩
    have hR : B.rel hβ K ⊆ ZFSet.prod (aleph1In V) (aleph1In V) := by
      rw [show aleph1In V = _ from hw]
      exact fun z hz ↦ (ZFSet.mem_sep.mp (show z ∈ fsEvalRel _ _ _ from hz)).1
    have ht := hc.keepsCatching_or_settles (hV hL) (B.rel_mem_ext hβ hK) hR questions_mem
      isCountableIn_questions
    rwa [show aleph1In V = _ from hw] at ht
  obtain ⟨hn, hc⟩ := not_meagreUniformity_and_not_meagreCovering hJ hJi hL (fun γ hγ ↦ by
    obtain ⟨α, hα, hγα, h⟩ := late γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦
      (hspec (M.extend _ hK).carrier _ _ _ (B.subset_ext _ hK hL)).mp (h K hK)⟩) hG
  exact ⟨hn, hc, hf G hG⟩

/-- The iteration with narrow copies over a ground satisfying GCH. -/
theorem exists_free_narrow (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      B.Kept questions ∧ ∀ G, ∀ hg : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hg).carrier ∧
        ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier ∧
        FreeOrBoundedIn (M.extend _ hg).carrier :=
  (exists_free_mixed M hGCH).narrow

/-- The preserved catching families keep the bounding number small. -/
theorem bounding_of_kept_questions {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hCH : CHIn M.carrier) (hkept : B.Kept questions)
    (hG : IsGeneric (B.poset B.index_top) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  (B.small_of_catches hCH hG fun _ hγ hK _ hr _ hEm hE hs h ↦
    catches_extend_kept questions_mem isCountableIn_questions hkept hE
      (B.index_lt hγ) hK hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ)
        B.index_top G hG rfl).1

end Book

end TopologyByExample.Forcing
