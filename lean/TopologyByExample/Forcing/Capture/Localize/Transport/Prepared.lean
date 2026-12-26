/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Localization
public import TopologyByExample.Forcing.Capture.Frame.Start.Zero

/-!
# Trace properties at every cut of the prepared iteration

At the empty cut, forcing with patterns preserves the initial
properties of the vertices. Pure projection transports sections
and the trace chain condition to every augmented cut, and removing
the remaining patterns gives both properties for the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {D f j X : ZFSet.{u}}
  {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G) (ho : ZFSet.IsOrdinal D)
  (I₀ : (plan hG ho).Iter f ∅) (J : (plan hG ho).Iter f j)

/-- Transfer of the trace properties to the augmented cut. -/
theorem at_augmented (s : Setup M.carrier X) (hb : Projects I₀ J X)
    (hH : IsGeneric J.augmented H) :
    TraceCCC ((M.extend _ hG).extend _ hH).carrier X ∧
      CaptureTraces.Sections ((M.extend _ hG).extend _ hH).carrier X := by
  have hp := projection I₀ J (s.prepared hG).mem (poset_ccc hG (generic_system hG).coords)
    (fun _ h ↦ zero_fixed hG ho I₀ h) hb
  exact ⟨hp.traceCCC (fun _ h ↦ (s.zero hG ho I₀ h).ccc) hH,
    hp.sections (fun _ h ↦ (s.zero hG ho I₀ h).sections) hH⟩

/-- Transfer of the trace properties to the iteration cut. -/
theorem at_prefix (s : Setup M.carrier X) (hb : Projects I₀ J X) (hH : IsGeneric J.poset H) :
    TraceCCC ((M.extend _ hG).extend _ hH).carrier X ∧
      CaptureTraces.Sections ((M.extend _ hG).extend _ hH).carrier X := by
  have hc := poset_ccc hG (generic_system hG).coords
  obtain ⟨G, h', hf⟩ := complete J hc hH
  have hx := subset_genericExtension _ hH.one_mem (s.prepared hG).mem
  obtain ⟨ht, hs⟩ := at_augmented hG ho I₀ J s hb h'
  exact ⟨ccc_down hf hx ht, sections_down hf hx hs⟩

end TopologyByExample.Forcing.CaptureTransport
