/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.TreeRequest
public import TopologyByExample.Forcing.Capture.Steps.Transfer.GuideRealization

/-!
# Resolving a marked request from a table of guides

Fix the earlier prefix generic before choosing the order which realizes
the guide cover. The unchanged name and table also give a presentation
over the larger prefix. Its generic extension is the actual successor
extension, so the original resolution settles the request there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureBranch

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {W : P.Name} {i y r τ X : ZFSet.{u}}

/-- To discharge a marked slot it suffices to have, in each relevant
earlier prefix extension, a ccc realization of the guide cover that
resolves the unmarked request. -/
theorem Discharges.of_guides (ht : τ ∉ slots (aleph1In M.carrier)) (hn : Name P r)
    (h : GuideTable P W X true) (hs : W.SmallRows (letters M.carrier true))
    (he : y = row M.carrier P.P P.le X true)
    (hr : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (M.extend _ hg).carrier,
      A ⊆ slots (aleph1In M.carrier) → val G r = insert τ A →
      ∃ Q : ForcingPoset (M.extend _ hg).carrier,
        GuideCover Q (letters M.carrier true) (W.eval hg) ∧ HasCCC (M.extend _ hg).carrier Q ∧
        ∀ H, ∀ hh : IsGeneric Q H,
          Resolved (M.extend _ hg).carrier ((M.extend _ hg).extend _ hh).carrier A) :
    Discharges P i y r τ := by
  intro N B g J c eq H hh A hA ha
  have hg := J.prev_generic hh
  have hv := c.ground hg
  have hm := hn.value hv
  rw [ha] at hm
  have hA' := mem_of_marked hm fun h ↦ ht (hA h)
  obtain ⟨Q, hQ, hc, he'⟩ := hr _ hv A hA' hA ha
  obtain ⟨K, hk, hf⟩ := h.realizes hs he J c eq hh hQ hc
  exact ⟨_, inferInstance, (subset_genericExtension _ hk.one_mem).trans hf.sub,
    hf.aleph1.trans (ccc_aleph1In_eq _ _ hc hk), hA', (he' K hk).mono hf.sub hf.aleph1⟩

end TopologyByExample.Forcing.CaptureWide
