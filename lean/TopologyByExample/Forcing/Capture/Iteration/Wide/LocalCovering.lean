/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.GroundLists
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Covering

/-!
# Small meagre covering at a localized cut

The simultaneous ground list at any cut gives ordinary localization by
using the zeroth power. Each list on an old alphabet belongs to the
original ground, so the original graph parameters remain valid. Apply
the covering theorem with that same ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureWords CaptureIteration CaptureIteration.Plan CreatureQSet

variable {V W N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- Localization over an intermediate model which adds no countable
subsets of old sets implies localization over the ground. -/
theorem CaptureStart.FixedCounts.localizesIn (h : FixedCounts V W)
    (hl : LocalizesIn (widths W) (Bound W) W N) : LocalizesIn (widths V) (Bound V) V N := by
  intro c γ hw hg h₁ hb Y hy H hm hs hr F hf hF hsub
  have ha : Capture.Trace.Alphabet V Y H := ⟨hy, hm, hs, hr⟩
  have hb' := Capture.Trace.widths_wide_iff.mp hb
  obtain ⟨L, hl, he⟩ := hl c γ (hw.mono h.sub) hg h₁
    (Capture.Trace.widths_wide_iff.mpr hb') Y (h.sub hy) H (h.sub hm)
    hs (ha.mono h.sub).bound F hf hF hsub
  exact ⟨L, h.slim hy hw hl, he⟩

namespace CaptureWide.Localizing

variable {M : CTM.{u}} {C : Plan M.carrier true} {i X f : ZFSet.{u}}
  {I : C.Iter f i} {G : Set ZFSet.{u}}

/-- Ordinary localization follows from the simultaneous list for all parameter tuples. -/
theorem prefixLocalizes (h : Localizing I X) : PrefixLocalizes I :=
  h.global.prefixLocalizes h.here.ccc h.here.presentation.vertices

/-- The original graph parameters remain valid at the localized cut. -/
theorem valid (h : Localizing I X) (hv : FixedCounts V M.carrier) (P : Params V)
    (hg : IsGeneric I.poset G) : P.Valid (M.extend _ hg).carrier Num.s' :=
  Plan.valid P (hv.sub.trans (subset_genericExtension _ hg.one_mem))
    ((ccc_aleph1In_eq _ _ h.here.ccc hg).trans hv.aleph1) (hv.localizesIn (h.prefixLocalizes G hg))

/-- The small meagre covering follows from CH in any earlier model
agreeing with the prepared ground on countable subsets of old sets. -/
theorem covering (h : Localizing I X)
    (hv : FixedCounts V M.carrier) (hCH : CHIn V) (hg : IsGeneric I.poset G) :
    MeagreCoveringEqAleph1In (M.extend _ hg).carrier :=
  Plan.covering hCH (hv.sub.trans (subset_genericExtension _ hg.one_mem))
    ((ccc_aleph1In_eq _ _ h.here.ccc hg).trans hv.aleph1) (hv.localizesIn (h.prefixLocalizes G hg))

end CaptureWide.Localizing

end TopologyByExample.Forcing
