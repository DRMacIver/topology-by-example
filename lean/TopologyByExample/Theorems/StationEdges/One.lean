/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Dust
public import TopologyByExample.Theorems.StationEdges.Shift
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Affine adjustment on the lines of the first chart

First make the contact set totally disconnected. Every small correction
is supported inside a common working set, so the compact models needed
at the new contacts remain available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X : Type} [MetricSpace X] {a b : P → X} {K D : Set P} {O : Set X}

/-- Correct the transition to b at every contact of a compact line
family of a with a compact horizontal panel of b. -/
theorem one_side (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hd : IsCompact D) (hp : ∀ y ∈ D, y.2 = 0)
    (ho : IsOpen O) (hs : a '' K ∩ b '' D ⊆ O) (hr : O ⊆ range b)
    (hm : ∀ x, a x ∈ O → Model a b x) {ε : ℝ} (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G O ∧ (∀ z, dist (G z) z < ε) ∧
      ∀ x ∈ K, Correct (G ∘ a) b D x := by
  obtain ⟨G, hg, hgd, ht⟩ := cut_contacts ha hb hk hl hd hp ho hs (half_pos hε)
  have h (x) (hx : x ∈ K) (hy : G (a x) ∈ b '' D) :
      G (a x) ∈ O ∧ Model (G ∘ a) b x := by
    have hax : a x ∈ O := by
      by_contra hn
      exact hn (hs ⟨mem_image_of_mem _ hx, hg.fix hn ▸ hy⟩)
    exact ⟨hg.maps hax, (hm x hax).change hb (hg.mono hr)⟩
  obtain ⟨H, hh, hhd, hH⟩ := regularize_dust (G.isOpenEmbedding.comp ha) hb hk hl hd hp
    ht ho h (half_pos hε)
  exact ⟨G.trans H, hg.trans hh, fun y ↦ (dist_triangle _ (G y) _).trans_lt
    ((add_lt_add (hhd _) (hgd _)).trans_eq (add_halves ε)), hH⟩

assert_standard_axioms one_side

end TopologyByExample.FixedPointIndex.Stations
