/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.Tags
public import TopologyByExample.Forcing.CaptureIteration.Link

/-!
# Tags on fans

The entry name is independent of the condition of the prefix filter
to which it is attached.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f A k m U : ZFSet.{u}} {J : C.Iter f (insert j j)}

/-- A name covering every recognized condition provides tags over
the entire prefix filter. -/
theorem CaptureIteration.Plan.LastMap.guideTags {hg : IsGeneric J.prev.poset G}
    {Q : ForcingPoset (M.extend _ hg).carrier} (B : LastMap J A hg Q)
    {R : ZFSet.{u} → Prop} (hk : k ∈ C.indices)
    (hv : ∀ ξ ∈ aleph1In M.carrier, R (val G (apply A (ZFSet.pair k ξ))))
    (ht : ∀ p ∈ Q.P, R p → ∃ ξ ∈ aleph1In M.carrier, val G (apply A (ZFSet.pair k ξ)) = p) :
    GuideTags J hg Q B.read k R := by
  have eq (ξ) (hξ : ξ ∈ aleph1In M.carrier) (u) (hu : u ∈ G) :
      B.read (push j u (ZFSet.pair k ξ)) = val G (apply A (ZFSet.pair k ξ)) :=
    B.read_push (J.prev.mem_iff.mp (hg.subset hu)) (mem_entries.mpr ⟨hk, hξ⟩)
  refine ⟨fun ξ hξ ↦ ⟨_, B.condition (mem_entries.mpr ⟨hk, hξ⟩), hv _ hξ, eq _ hξ⟩, ?_⟩
  intro p hp hr
  obtain ⟨ξ, hξ, he⟩ := ht p hp hr
  exact ⟨_, hξ, fun _ hu ↦ (eq _ hξ _ hu).trans he⟩

/-- At a fan, the tags represent the trees with the specified stem. -/
theorem CaptureIteration.Plan.Link.guideTags (B : Link J m U A)
    (hg : IsGeneric J.prev.poset G) (hk : k ∈ C.indices) :
    GuideTags J hg (B.system hg).poset (lastTree G A j) k
      (fun p ↦ (B.system hg).Stem p (apply m k)) :=
  (B.lastMap hg).guideTags hk (fun _ hξ ↦ (B.table.tree hg hk hξ).2)
    (fun _ hp hs ↦ B.table.tag hg hk hp hs)

end TopologyByExample.Forcing
