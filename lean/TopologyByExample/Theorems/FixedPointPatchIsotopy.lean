/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchGrid
public import TopologyByExample.Theorems.FixedPointSmallGraph
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Confining fixed points on a compact part of an open patch

Impose countably many diagonal avoidance conditions by small
postcompositions. Each individual condition follows by inverting
a small motion avoiding the current map on a grid boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] {K O : Set X}
local notation "V" => (Fin m → ℝ)

/-- Postcompose a continuous map by a small isotopy in O so that
its fixed points in K admit disjoint chart box covers at every scale. -/
theorem tame_on_patch [NeZero m] (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {h : X → X} (hh : Continuous h) (hk : IsCompact K) (ho : IsOpen O) (hs : K ⊆ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      HasSmallChartBoxes m (K ∩ {x | H.map 1 (h x) = x}) := by
  obtain ⟨B, hb, hres⟩ := patch_grid hc hk ho hs
  let R n := {p : X × X | p.1 ∈ B n ∧ p.2 = p.1}
  have hr n : IsClosed (R n) := ((hb n).1.isClosed.preimage continuous_fst).inter
    (isClosed_eq continuous_snd continuous_fst)
  have step (F : Isotopy X) (_ : F ∈ Isotopy.supportedIn O) n (δ : ℝ) (hδ : 0 < δ) :
      ∃ G ∈ Isotopy.supportedIn O, (∀ t x, dist (G.map t x) x < δ) ∧
        ∀ x, (x, G.map 1 (F.map 1 (h x))) ∉ R n := by
    obtain ⟨P, hp, hd, hm⟩ := (hb n).2.1 ho (hb n).2.2 ((F.map 1).continuous.comp hh) hδ
    refine ⟨P.inverse, Isotopy.inverse_mem_supportedIn hp, fun t x ↦ ?_, fun x hx ↦ ?_⟩
    · change dist ((P.map t).symm x) x < δ
      rw [dist_comm]
      simpa only [Homeomorph.apply_symm_apply] using hd t ((P.map t).symm x)
    exact hm x hx.1 ((P.map 1).symm_apply_eq.mp hx.2).symm
  obtain ⟨H, hH, hd, hmiss⟩ := Isotopy.small_graph_avoidance hh O hr step hε
  refine ⟨H, hH, hd, hres _ inter_subset_left
    (hk.inter_right (isClosed_eq ((H.map 1).continuous.comp hh) continuous_id))
    (fun n ↦ disjoint_left.mpr ?_)⟩
  exact fun x hx hx' ↦ hmiss n x ⟨hx', hx.2⟩

assert_standard_axioms tame_on_patch

end TopologyByExample.FixedPointIndex
