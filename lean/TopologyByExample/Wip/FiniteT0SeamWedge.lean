/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SeamAssembly
public import TopologyByExample.Wip.FiniteT0SmallOrders.Free80
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Changing the Euler number by attaching the Seifert order at a maximum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open SmallOrders

theorem attach {a d : Code} {u v : List ℕ} {m n : ℕ}
    (data : (values false).Agrees a.Space) (p : d.Space)
    (ha : d.packedEmbedding a u m = true) (hb : d.packedEmbedding sphere v n = true)
    (hu : d.upperMask m = true) (hv : d.upperMask n = true)
    (hcov : m ||| n = 2 ^ d.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hc : a.checkConnected = true) : (values false).Agrees d.Space := by
  have h := Code.wedge_of_masks p hu hv hcov hpt
  obtain ⟨i, _⟩ := Code.chart ha
  obtain ⟨j, _⟩ := Code.chart hb
  have : Nonempty a.Space := ⟨i.symm ⟨p, h.mem_left⟩⟩
  have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr
    (a.checkConnected_eq_true_iff.mp hc)
  have : PathConnectedSpace a.Space := PathPreconnectedSpace.pathConnectedSpace
  have := i.surjective.pathConnectedSpace i.continuous
  have := j.surjective.pathConnectedSpace j.continuous
  have hj (z : d.Space) : _root_.Joined p z := ⟨(h.route z).choose⟩
  have : PathConnectedSpace d.Space := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  exact agrees (l := false) (r := true) (perfect := true)
    h i.symm j.symm data HomologyCert.Free80.homotopy

assert_standard_axioms attach

end TopologyByExample.FinitePoset.PerfectWedge
