/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Countable avoidance conditions for the graph of a map

Postcompose a given map by the endpoint of an isotopy. Avoidance
of a closed relation by its graph is open. In the closure of any
family of isotopies it suffices to prove density for each condition
separately on the family itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X : Type} [MetricSpace X] [CompactSpace X] {h : X → X}

/-- Avoidance of a closed relation by the graph after a postcomposition
is an open condition on the isotopy. -/
theorem isOpen_graph_avoids (hh : Continuous h)
    {R : Set (X × X)} (hr : IsClosed R) :
    IsOpen {F : Isotopy X | ∀ x, (x, F.map 1 (h x)) ∉ R} := by
  let b (p : Isotopy X × X) := (p.2, p.1.map 1 (h p.2))
  have hb : Continuous b := continuous_snd.prodMk
    ((isometry_evaluations.continuous.comp continuous_fst).fst.eval
      (continuous_const.prodMk (hh.comp continuous_snd)))
  have he : {F : Isotopy X | ∀ x, (x, F.map 1 (h x)) ∉ R} =
      (Prod.fst '' (b ⁻¹' R))ᶜ := by
    ext F
    constructor
    · rintro hf ⟨⟨G, x⟩, hg, rfl⟩
      exact hf x hg
    · exact fun hf x hx ↦ hf ⟨(F, x), hx, rfl⟩
  rw [he]
  exact (isClosedMap_fst_of_compactSpace _ (hr.preimage hb)).isOpen_compl

/-- If each graph condition can be achieved by arbitrarily small
changes inside a given family, all conditions can be achieved in
its closure. -/
theorem graph_avoids_in_closure (hh : Continuous h)
    {Y : Set (Isotopy X)} (hy : Y.Nonempty)
    {R : ℕ → Set (X × X)} (hr : ∀ n, IsClosed (R n))
    (hstep : ∀ F ∈ Y, ∀ n, ∀ ε : ℝ, 0 < ε →
      ∃ G ∈ Y, dist G F < ε ∧ ∀ x, (x, G.map 1 (h x)) ∉ R n) :
    ∃ G ∈ closure Y, ∀ n x, (x, G.map 1 (h x)) ∉ R n := by
  let W (n) : Set (closure Y) := {F | ∀ x, (x, F.val.map 1 (h x)) ∉ R n}
  have ho (n) : IsOpen (W n) :=
    (isOpen_graph_avoids hh (hr n)).preimage continuous_subtypeVal
  have hd (n) : Dense (W n) := by
    apply Subtype.dense_iff.mpr
    apply closure_minimal _ isClosed_closure
    intro F hf
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨G, hg, hnear, hgood⟩ := hstep F hf n ε hε
    exact ⟨G, ⟨⟨G, subset_closure hg⟩, hgood, rfl⟩, (dist_comm _ _).trans_lt hnear⟩
  have : IsClosed (closure Y) := isClosed_closure
  have : Nonempty (closure Y) := hy.closure.to_subtype
  obtain ⟨G, hg⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact ⟨G.val, G.property, mem_iInter.mp hg⟩

end TopologyByExample.FixedPointIndex.Isotopy
