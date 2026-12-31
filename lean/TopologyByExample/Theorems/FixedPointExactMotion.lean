/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointDenseImages
public import TopologyByExample.Theorems.FixedPointAmbientApprox
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Exact ambient matching of compacta in chart lines

In dimension at least four, two parametrisations of a compactum on
finitely many straight lines in their respective charts are related
by an ambient isotopy whenever one can be moved arbitrarily close to
the other. For sufficiently close parametrisations the whole isotopy
can be chosen uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X P : Type} [MetricSpace X] [CompactSpace X]
  [TopologicalSpace P] [CompactSpace P]

private theorem matching_pair (hm : 4 ≤ m) {b c : C(P, X)}
    (hb : OnChartLines m b) (hc : OnChartLines m c)
    {O : Set X} (ho : IsOpen O) (hs : range b ⊆ O) (hs' : range c ⊆ O)
    {p q : Isotopy.supportedIn O} {r : ℝ} (hr : 0 < r)
    (h : Isotopy.endOn O c q ∈ closure (Isotopy.endOn O b '' ball p r)) :
    ∃ F G : Isotopy.supportedIn O, dist p F ≤ 2 * r ∧ dist q G ≤ 2 * r ∧
      ∀ x, F.val.map 1 (b x) = G.val.map 1 (c x) := by
  have := Isotopy.isClosed_supportedIn O
  obtain ⟨F, G, hf, hg, he⟩ := (hb.denseNearImages hm ho hs).matching
    (hc.denseNearImages hm ho hs') (Isotopy.continuous_endOn O b)
    (Isotopy.continuous_endOn O c) hr h
  exact ⟨F, G, hf, hg, fun x ↦ DFunLike.congr_fun he x⟩

omit [CompactSpace X] [TopologicalSpace P] [CompactSpace P] in
private theorem match_at_end {O : Set X} (F G : Isotopy.supportedIn O)
    {b c : P → X} (h : ∀ x, F.val.map 1 (b x) = G.val.map 1 (c x)) :
    ∀ x, (F.val.trans G.val.inverse).map 1 (b x) = c x :=
  fun x ↦ (G.val.map 1).symm_apply_eq.mpr (h x)

/-- A sufficiently close second embedding on chart lines can be reached
exactly by an arbitrarily small isotopy. Only the first embedding is
fixed before choosing the closeness tolerance. -/
theorem OnChartLines.match_nearby (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    {O : Set X} (ho : IsOpen O) (hs : range b ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ c : P → X, OnChartLines m c → range c ⊆ O →
      (∀ x, dist (c x) (b x) < δ) →
      ∃ H : Isotopy X, (∀ t y, dist (H.map t y) y < ε) ∧
        (∀ t y, y ∉ O → H.map t y = y) ∧ ∀ x, H.map 1 (b x) = c x := by
  let p : Isotopy.supportedIn O := ⟨.refl X, Isotopy.refl_mem_supportedIn O⟩
  let a : C(P, X) := ⟨b, hb.embedding.continuous⟩
  have hr : 0 < ε / 8 := by positivity
  have hd := OnChartLines.denseNearImages (b := a) hm hb ho hs p _ hr
  obtain ⟨δ, hδ, hd'⟩ := Metric.mem_nhds_iff.mp hd
  refine ⟨δ, hδ, fun c hc hs' hnear ↦ ?_⟩
  let d : C(P, X) := ⟨c, hc.embedding.continuous⟩
  have h : Isotopy.endOn O d p ∈ ball (Isotopy.endOn O a p) δ :=
    mem_ball.mpr ((ContinuousMap.dist_lt_iff hδ).mpr hnear)
  obtain ⟨F, G, hf, hg, he⟩ := matching_pair (b := a) (c := d) hm hb hc ho hs hs' hr (hd' h)
  refine ⟨F.val.trans G.val.inverse, fun t y ↦ ?_,
    Isotopy.trans_mem_supportedIn F.property (Isotopy.inverse_mem_supportedIn G.property),
    match_at_end F G he⟩
  have hf' : dist F.val (.refl X) < ε / 2 := by
    rw [dist_comm]
    exact lt_of_le_of_lt hf (by linarith)
  have hg' : dist G.val (.refl X) < ε / 2 := by
    rw [dist_comm]
    exact lt_of_le_of_lt hg (by linarith)
  have h₁ := ((Isotopy.dist_lt_iff (half_pos hε)).mp hf').1 t y
  have h₂ := ((Isotopy.dist_lt_iff (half_pos hε)).mp hg').2 t (F.val.map t y)
  exact (dist_triangle _ (F.val.map t y) _).trans_lt ((add_lt_add h₂ h₁).trans_eq (add_halves ε))

/-- For embeddings on finitely many lines, arbitrary approximation by
isotopies supported in a neighbourhood already gives exact matching by
one such isotopy. -/
theorem OnChartLines.match_of_limit (hm : 4 ≤ m)
    {b c : P → X} (hb : OnChartLines m b) (hc : OnChartLines m c)
    {O : Set X} (ho : IsOpen O) (hs : range b ⊆ O) (hs' : range c ⊆ O)
    (ha : AmbientLimit O b c) :
    ∃ H : Isotopy X, (∀ t y, y ∉ O → H.map t y = y) ∧ ∀ x, H.map 1 (b x) = c x := by
  obtain ⟨δ, hδ, hd⟩ := hc.match_nearby hm ho hs' one_pos
  obtain ⟨F, hf, hnear⟩ := ha _ hδ
  have hsub : range (F.map 1 ∘ b) ⊆ O := range_subset_iff.mpr fun x ↦
    Isotopy.mapsTo_supportedIn hf 1 (hs (mem_range_self x))
  obtain ⟨G, -, hg, he⟩ := hd _ (hb.move (F.map 1)) hsub hnear
  exact ⟨F.trans G.inverse, Isotopy.trans_mem_supportedIn hf (Isotopy.inverse_mem_supportedIn hg),
    fun x ↦ (G.map 1).symm_apply_eq.mpr (he x).symm⟩

assert_standard_axioms OnChartLines.match_nearby
assert_standard_axioms OnChartLines.match_of_limit

end TopologyByExample.FixedPointIndex
