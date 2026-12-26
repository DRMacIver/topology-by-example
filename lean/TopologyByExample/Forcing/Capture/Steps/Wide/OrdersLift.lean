/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.ConePanel
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodCone
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodFan
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodTree
public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideRowsLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.Orders
public import TopologyByExample.Forcing.Capture.Steps.Wide.ResolutionLift

/-!
# Transferring a mixed guide family to a later preparation

The original and enlarged preparations have the same countable ground
data. Their intermediate extensions agree about both countable sets and
the chain condition of old orders. The same family can therefore be used
for the one-step estimates after enlarging the preparation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces CaptureStart CaptureFrame

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {V L : CTM.{u}} {X S W : ZFSet.{u}} {Q : ForcingPoset V.carrier}

/-- A realization over a larger prefix extension with the very same indexed guides. -/
theorem Guides.transfer (g : Guides M V X S W Q)
    (h : FixedCounts M N) (a : Accurate V.carrier L.carrier)
    (hv : M ⊆ V.carrier) (hn : N ⊆ L.carrier) (hb : Base M X S)
    (hf : Full V.carrier X) (hl : Full L.carrier X) :
    ∃ P : ForcingPoset L.carrier, GoodOrder N P X (aleph1In V.carrier) W := by
  have b := hb.lift hv
  have c := hb.lift h.sub
  have k := a.toFixedCounts
  cases g with
  | fan F hm rows nodes =>
    obtain ⟨J, -, r, f⟩ := rows.fan_system h k b hf.sections nodes
    exact ⟨_, .fan J hn c hl (hm.mono k.sub) omega_subset_aleph1In r f⟩
  | tree H rows panel lists trace =>
    have J := H.lift a
    exact ⟨_, .tree J hn c hl (rows.tree_lift H k) (panel.lift_tests k b hf.sections)
      (lists.lift h k b hf.sections) (H.system.trace_lift a b.mem_X trace J.system)⟩
  | cone D hp =>
    exact ⟨_, .cone (D.lift k) hn (c.lift hn).reals hl (hp.lift h k hv hn)⟩

end TopologyByExample.Forcing.CaptureWide
