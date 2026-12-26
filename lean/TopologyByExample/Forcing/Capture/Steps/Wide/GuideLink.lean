/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideTag
public import TopologyByExample.Forcing.Capture.Iteration.Projection.GuideDetection
public import TopologyByExample.Forcing.Capture.Iteration.Locate.GuideProjects
public import TopologyByExample.Forcing.Capture.Iteration.Step.Present

/-!
# Estimates, projections and detection for a table of guides

Each property of the successor reduces to its intrinsic analogue
in each prefix extension. The table supplies the correspondence
between tags and members of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CaptureStep CaptureProjection CaptureLocate

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {j f m X A : ZFSet.{u}} {J : C.Iter f (insert j j)} {W : J.prev.poset.Name}

/-- The row estimate requires only the intrinsic estimates of its guides. -/
theorem localEstimate (B : GuideLink J W A) (hx : X ∈ M.carrier)
    (he : ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, GuideCover Q C.indices (W.eval hg) ∧
        ∀ k ∈ C.indices, GuideEstimate M.carrier Q X (fun p ↦ p ∈ apply (W.eval hg) k)) :
    LocalEstimate J X := by
  refine LocalEstimate.of_guides hx fun G hg ↦ ?_
  obtain ⟨Q, hQ, hh⟩ := he _ hg
  exact ⟨_, _, (B.lastMap hg hQ).dense, fun _ hk ↦
    ⟨_, hh _ hk, (B.guideTags hg hQ hk).tag⟩⟩

variable {C : Plan M.carrier true} {J : C.Iter f (insert j j)} {W : J.prev.poset.Name}

/-- Projection requires only Borel tests at the guides in the prefix extension. -/
theorem projects (B : GuideLink J W A) (h : CaptureWide.Safe J)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hp : ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, GuideCover Q C.indices (W.eval hg) ∧
        ∀ k ∈ C.indices, GuideProjects Q X m (fun p ↦ p ∈ apply (W.eval hg) k)) :
    Projects J.prev J X m := by
  refine Projects.of_guides h hx hm fun G hg ↦ ?_
  obtain ⟨Q, hQ, hh⟩ := hp _ hg
  exact ⟨_, _, (B.lastMap hg hQ).dense, fun _ hk ↦ ⟨_, B.guideTags hg hQ hk, hh _ hk⟩⟩

/-- Positivity detection requires only detection by the cover of each iterand. -/
theorem detects (B : GuideLink J W A) (hc : HasCCC M.carrier J.poset) (hx : X ∈ M.carrier)
    (hd : ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, GuideCover Q C.indices (W.eval hg) ∧
        GuideDetection Q X C.indices (fun k p ↦ p ∈ apply (W.eval hg) k)) :
    Detects J X := by
  refine Detects.of_guides hc hx fun G hg ↦ ?_
  obtain ⟨Q, hQ, hh⟩ := hd _ hg
  exact ⟨_, _, _, (B.lastMap hg hQ).dense, hh, fun _ hk ↦ (B.guideTags hg hQ hk).tag⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
