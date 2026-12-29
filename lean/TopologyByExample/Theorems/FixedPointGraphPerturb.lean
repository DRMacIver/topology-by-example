/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphBaire
import TopologyByExample.Theorems.FixedPointAvoidance
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Changing a graph without changing its fixed set

Make a countable sequence of graph conditions hold at once, keeping
the set of fixed points. It suffices to achieve each condition by
arbitrarily small isotopies supported in a compact set disjoint from
the fixed points. The compact set can depend on the condition and
the current map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X : Type} [MetricSpace X] [CompactSpace X] {h : X → X} {O : Set X}

omit [CompactSpace X] in
private theorem small_preserve (hh : Continuous h) {K : Set X} (hk : IsCompact K)
    (hfix : ∀ x ∈ K, h x ≠ x) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ H ∈ supportedIn K, (∀ t x, dist (H.map t x) x < δ) →
      ∀ x, H.map 1 (h x) = x ↔ h x = x := by
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap hk hh hfix
  refine ⟨δ, hδ, fun H hs hnear x ↦ ⟨fun he ↦ ?_, fun he ↦ ?_⟩⟩
  · by_cases hx : x ∈ K
    · have hlt := hnear 1 (h x)
      rw [he, dist_comm] at hlt
      exact (hlt.not_ge (hgap x hx)).elim
    exact (H.map 1).injective (he.trans (hs 1 x hx).symm)
  · rw [he]
    exact hs 1 x fun hx ↦ hfix _ hx he

/-- Countably many closed relations can be avoided by the graph while
preserving all fixed points if each relation can be avoided by small
motions supported in compact subsets of the allowed region. -/
theorem perturb_graph (hh : Continuous h) (hO : ∀ x ∈ O, h x ≠ x)
    {R : ℕ → Set (X × X)} (hr : ∀ n, IsClosed (R n))
    (hstep : ∀ F ∈ supportedIn O, (∀ x, F.map 1 (h x) = x ↔ h x = x) →
      ∀ n, ∃ D : Set X, IsOpen D ∧ closure D ⊆ O ∧
        ∀ ε : ℝ, 0 < ε → ∃ H ∈ supportedIn D, (∀ t x, dist (H.map t x) x < ε) ∧
          ∀ x, (x, H.map 1 (F.map 1 (h x))) ∉ R n) :
    ∃ G ∈ supportedIn O, (∀ x, G.map 1 (h x) = x ↔ h x = x) ∧
      ∀ n x, (x, G.map 1 (h x)) ∉ R n := by
  let Y := {F ∈ supportedIn O | ∀ x, F.map 1 (h x) = x ↔ h x = x}
  have hy : Y.Nonempty := ⟨refl X, refl_mem_supportedIn O, fun _ ↦ Iff.rfl⟩
  obtain ⟨K, hk, hs, he, -⟩ := (isOpen_ne_fun hh continuous_id).exists_iUnion_isClosed
  let B (n) := R n ∪ {p : X × X | p.1 ∈ K n ∧ p.2 = p.1}
  have hb (n) : IsClosed (B n) := (hr n).union
    (((hk n).preimage continuous_fst).inter (isClosed_eq continuous_snd continuous_fst))
  have step (F) (hf : F ∈ Y) (n) (ε : ℝ) (hε : 0 < ε) :
      ∃ G ∈ Y, dist G F < ε ∧ ∀ x, (x, G.map 1 (h x)) ∉ B n := by
    obtain ⟨D, -, hd, hmove⟩ := hstep F hf.1 hf.2 n
    obtain ⟨δ, hδ, hfix⟩ := small_preserve ((F.map 1).continuous.comp hh)
      isClosed_closure.isCompact (fun x hx heq ↦ hO x (hd hx) ((hf.2 x).mp heq))
    obtain ⟨r, hr, hsmall⟩ := F.postcompose_small hε
    obtain ⟨H, hH, hclose, hgood⟩ := hmove _ (lt_min hδ hr)
    have hh' (x) : (F.trans H).map 1 (h x) = x ↔ h x = x :=
      (hfix H (fun t y hy ↦ hH t y (fun h ↦ hy (subset_closure h)))
        (fun t y ↦ (lt_min_iff.mp (hclose t y)).1) x).trans (hf.2 x)
    refine ⟨F.trans H, ⟨trans_mem_supportedIn hf.1
      (fun t y hy ↦ hH t y fun h ↦ hy (hd (subset_closure h))), hh'⟩,
      hsmall H (fun t y ↦ (lt_min_iff.mp (hclose t y)).2), fun x ↦ ?_⟩
    exact fun h ↦ h.elim (hgood x) (fun h' ↦ hs n h'.1 ((hh' x).mp h'.2))
  obtain ⟨G, hg, hg'⟩ := graph_avoids_in_closure hh hy hb step
  have hgO : G ∈ supportedIn O :=
    closure_minimal (show Y ⊆ supportedIn O from fun _ h ↦ h.1) (isClosed_supportedIn O) hg
  refine ⟨G, hgO, fun x ↦ ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩, fun n x h ↦ hg' n x (.inl h)⟩
  · by_contra hn
    obtain ⟨n, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ n, K n from he.symm ▸ hn)
    exact hg' n x (.inr ⟨hx, h'⟩)
  · rw [h']
    exact hgO _ _ fun hx ↦ hO _ hx h'

end TopologyByExample.FixedPointIndex.Isotopy
