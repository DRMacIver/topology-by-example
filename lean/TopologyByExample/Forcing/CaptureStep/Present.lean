/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.GuideEstimate
public import TopologyByExample.Forcing.CaptureStep.Match
import TopologyByExample.Forcing.CaptureIteration.ReflectQuotient

/-!
# Passing a guide estimate through a quotient presentation

The presentation and the family of allowed conditions can change
with the prefix generic. The only compatibility with the comparison
row required here is the availability of a tag for each condition
at its prescribed guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X j f : ZFSet.{u}} {J : C.Iter f (insert j j)}

/-- It suffices to present each quotient separately and prove the
intrinsic list estimate at each guide of that presentation. -/
theorem LocalEstimate.of_guides (hx : X ∈ M.carrier)
    (h : ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, ∃ π,
        DenseMap (J.quotient J.prev hg) Q π ∧
        ∀ k ∈ C.indices, ∃ R, GuideEstimate M.carrier Q X R ∧
          ∀ p ∈ Q.P, R p → ∃ ξ ∈ aleph1In M.carrier, ∀ u ∈ G,
            π (push j u (ZFSet.pair k ξ)) = p) : LocalEstimate J X := by
  intro G hg m hm c hc Y H ha E he s hs
  obtain ⟨Q, π, d, hq⟩ := h _ hg
  obtain ⟨k, hk, hsk⟩ := hs.value J.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨R, hr, tag⟩ := hq _ hk
  obtain ⟨B, hb, hb'⟩ := pull_names hg d (sub_succ _) hx hm ha.mem he
  obtain ⟨L, hl, hh⟩ := hr _ hm _ hc _ _ ha _ hb
  refine ⟨_, hl, fun t ht D hd hfin F hf ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have ht' : t ∈ tuples (M.extend _ hg).carrier X m := by rwa [tuples_ext hv hx hm]
  obtain ⟨p, hp, hp', hforce⟩ := hh _ ht' D hfin
  obtain ⟨ξ, hξ, hπ⟩ := tag _ hp hp'
  refine matching hg d hx hm ht ha.mem hd he hf hk hsk hξ (hπ _ hg.one_mem) hb' ?_
  intro K hK hpK a ha' had hat
  obtain ⟨q, hq, hq', hforce'⟩ := hforce _ hK hpK _ ha' had hat
  obtain ⟨η, hη, hπ'⟩ := tag _ hq hq'
  have hent : ZFSet.pair k η ∈ entries M.carrier wide := mem_entries.mpr ⟨hk, hη⟩
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  rw [hb' _ ha'] at hforce'
  obtain ⟨u, hu, hforce''⟩ := (J.forces_push hg d hent hπ' hT ht
    (he.borel _ ha').toCode).mp hforce'
  have hu' := J.prev.mem_iff.mp (hg.subset hu)
  exact ⟨_, J.mem_iff.mpr (hu'.push J.last_mem hent), by rwa [push_cut hu'],
    push_matches hu' J.last_mem hk hη hsk, hforce''⟩

end TopologyByExample.Forcing.CaptureStep
