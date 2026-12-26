/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Borel.Origin
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Initial
public import TopologyByExample.Forcing.Capture.Frame.Fibres.SectionRules
public import TopologyByExample.Forcing.Capture.Localize.Transport.LinkedProjection

/-!
# Trace properties for finite powers

Combine the chain condition with the two section properties. A forcing
preserving countable subsets only needs to preserve the chain condition.
A countable cover by linked sets with Borel projections suffices for all
three properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureStart CaptureTransport CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {G : Set ZFSet.{u}} {P : ForcingPoset M.carrier} {X S : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The ordinary trace properties together with uniform supports for small sections. -/
structure Full (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop
    extends CaptureBorel.Traces V X where
  /-- A new last entry can always be replaced outside any countable set. -/
  fresh : FreshSections V X

namespace Full

/-- Transport trace properties across equality of extensions. -/
theorem of_eq (e : V = W) (h : Full W X) : Full V X := by
  subst W
  exact h

/-- The diamond construction supplies all three properties. -/
theorem initial (h : Setup V X) (hf : FreshSections V X) : Full V X :=
  ⟨⟨h.ccc, h.sections⟩, hf⟩

/-- If no countable subsets of old sets are added, both section properties remain true. -/
theorem fixed (h : Full V X) (hx : X ∈ V) (hw : FixedCounts V W) (hc : TraceCCC W X) :
    Full W X :=
  ⟨⟨hc, hw.sections hx h.sections⟩, hw.freshSections hx h.fresh⟩

/-- Transfer all three properties by Borel projection on linked pieces. -/
theorem linked (h : Full M.carrier X) (hx : X ∈ M.carrier)
    (hl : LinkedProjection P X S L) (hg : IsGeneric P G) : Full (M.extend _ hg).carrier X := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ⟨⟨hl.traceCCC hx h.ccc hg, (sections_iff (hv hx)).mpr ?_⟩,
    (freshSections_iff (hv hx)).mpr ?_⟩
  · intro n hn
    exact hl.replacement (reuse_rule (trans omega_mem hn)) hx (ZFSet.omega_succ hn)
      ((sections_iff hx).mp h.sections n hn) hg
  intro n hn
  exact hl.replacement (fresh_rule (trans omega_mem hn)) hx (ZFSet.omega_succ hn)
    ((freshSections_iff hx).mp h.fresh n hn) hg

end Full

end TopologyByExample.Forcing.CaptureTraces
