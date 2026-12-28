/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasicSetCovers
public import TopologyByExample.Theorems.SingletonSaturations
import all TopologyByExample.Theorems.SparsePiBases

/-!
# Locally finite covers of almost P-spaces

Closures of points chosen from a π-base cover the space because
every singleton saturation has nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasSigmaLocallyCountableBase

variable {X : Type*} [TopologicalSpace X]

/-- A singleton closure meets just the basic sets containing its centre. -/
theorem cover_of_almostP (h : HasSigmaLocallyCountableBase X)
    (ha : AlmostPSpace X) : HasCover X := by
  have hp := h.piBase_of_almostP ha
  have hs := hp.almostP_iff.mp ha
  obtain ⟨P, hb, hl⟩ := hp
  obtain ⟨B, hb', hc⟩ := h
  choose c hm using fun i (p : P i) ↦
    (hb.1 p.val (mem_iUnion.mpr ⟨i, p.property⟩)).2
  let F (i : ℕ) (p : P i) := closure ({c i p} : Set X)
  refine ⟨B, fun i ↦ range (F i), hb', hc, ?_, fun i ↦ ?_, ?_⟩
  · intro x
    obtain ⟨U, hu, hsub⟩ := hb.2 _ isOpen_interior (hs x)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu
    let p : P i := ⟨U, hi⟩
    refine ⟨i, F i p, mem_range_self _, mem_closure_iff.mpr ?_⟩
    intro V hv hx
    exact ⟨c i p, interior_subset (hsub (hm i p)) V
      ⟨hv, singleton_subset_iff.mpr hx⟩, rfl⟩
  · have hf : LocallyFinite (F i) :=
      (hl i).closure.subset fun p ↦ closure_mono (singleton_subset_iff.mpr (hm i p))
    exact hf.on_range
  rintro i _ ⟨p, rfl⟩
  choose V hv hv' using fun j ↦ hc j (c i p)
  refine (countable_iUnion hv').mono ?_
  rintro U ⟨hu, x, hx, hxc⟩
  obtain ⟨y, hy, rfl⟩ := mem_closure_iff.mp hxc U (hb'.isOpen hu) hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨j, hj, _, hy, mem_of_mem_nhds (hv j)⟩

/-- A σ-locally countable basis gives a σ-disjoint basis in an almost P-space. -/
theorem disjoint_of_almostP (h : HasSigmaLocallyCountableBase X)
    (ha : AlmostPSpace X) : HasSigmaDisjointBase X :=
  (h.cover_of_almostP ha).disjoint

/-- The same assumptions give a σ-locally finite network. -/
theorem network_of_almostP (h : HasSigmaLocallyCountableBase X)
    (ha : AlmostPSpace X) : SigmaLocallyFiniteNetwork X :=
  (h.cover_of_almostP ha).network

end TopologyByExample.HasSigmaLocallyCountableBase
