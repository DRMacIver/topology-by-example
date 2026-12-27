/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTransversal

/-!
# A countable dense set with distinct first coordinates

The image of each ambient open set under projection is open, and all fibre traces are dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {X : Set V}

theorem fibre_meets (hX : Bernstein X) {U : Set V} (hu : IsOpen U)
    {z : ℂ} (hz : z ∈ Prod.fst '' U) : ∃ v ∈ fibre X z, (z, v) ∈ U := by
  obtain ⟨x, hx, he⟩ := hz
  obtain ⟨v, hv, hh⟩ := (fibre_dense hX _).inter_open_nonempty _
    (hu.preimage (continuous_const.prodMk continuous_id : Continuous (Prod.mk z)))
    ⟨x.2, show (z, x.2) ∈ U from by rw [← he]; exact hx⟩
  exact ⟨v, hh, hv⟩

theorem off_transversal (hX : Bernstein X) [Nonempty (off X)] :
    ∃ E : Set (off X), E.Countable ∧ Dense E ∧ InjOn (fun p : off X ↦ p.val.1) E := by
  apply transversal
  intro U hu hn A hc
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨x, hx⟩ := hn
  obtain ⟨z, hz, hm⟩ := ((hc.insert 0).dense_compl ℂ).inter_open_nonempty _
    (isOpenMap_fst O ho) ⟨_, x.val, hx, rfl⟩
  obtain ⟨w, hw, h⟩ := fibre_meets hX ho hz
  exact ⟨⟨(z, w), hw, (not_or.mp hm).1⟩, h, (not_or.mp hm).2⟩

end TopologyByExample.VerticalBernstein
