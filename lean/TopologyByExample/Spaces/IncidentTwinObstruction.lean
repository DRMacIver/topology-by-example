/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinZero
public import TopologyByExample.Spaces.IncidentTwinCutoffs
public import TopologyByExample.Spaces.IncidentTwinGaps

/-!
# Uniform separators force disjoint incident tails

If two anchor pairs are both close to a vertex pair along an edge,
the separator at the first anchor pair still distinguishes the
second one. Only countably many neighbours of each code can remain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TwinPatches Space UrysohnSeparators

variable (G : Graph)

/-- One ordered pair over an old isolated code. -/
def anchorPair (a : G.base.extra) : Pairs G.Space :=
  ⟨(old (G.anchor a false), old (G.anchor a true)),
    fun h ↦ Bool.false_ne_true (G.anchor_injective (old.inj h)).2⟩

/-- The corresponding two vertices attached for an edge. -/
def edgePair (e : G.Edge) : Pairs G.Space :=
  ⟨(node e false, node e true), fun h ↦ Bool.false_ne_true (node.inj h).2⟩

theorem incident_pairs {a : G.base.extra} {U : Set (Pairs G.Space)}
    (hu : U ∈ 𝓝 (G.anchorPair a)) :
    ∃ n, ∀ e : G.Edge, G.Incident e a → n ≤ G.level e → G.edgePair e ∈ U := by
  obtain ⟨W, hw, hs⟩ :=
    (mem_nhds_subtype {x : G.Space × G.Space | x.1 ≠ x.2} (G.anchorPair a) U).mp hu
  obtain ⟨V, hv, V', hv', hh⟩ := mem_nhds_prod_iff.mp hw
  obtain ⟨n, hn⟩ := G.incident_nhds (a := a) (i := false) hv
  obtain ⟨m, hm⟩ := G.incident_nhds (a := a) (i := true) hv'
  exact ⟨max n m, fun e he hl ↦ hs (hh
    (show (G.edgePair e).val ∈ V ×ˢ V' from
      ⟨hn e he ((le_max_left _ _).trans hl), hm e he ((le_max_right _ _).trans hl)⟩))⟩

theorem cutoffs_of_test (hs : G.base.Selective) (T : Test G.Space) : G.Cutoffs := by
  choose n hn using fun a ↦ G.incident_pairs (a := a) (T.close_nhds (G.anchorPair a))
  refine G.cutoffs_of_countable n (fun a ↦ ?_)
  have hc := (T.f (G.anchorPair a)).continuous.comp G.continuous_old
  obtain ⟨E, he, hm⟩ := G.base.collapse hs hc
  apply (he.preimage (Subtype.val_injective (p := fun x ↦ x ∈ G.base.extra))).mono
  rintro b ⟨e, ha, hb, h₁, h₂⟩
  by_contra h
  exact T.distinguishes (hn a e ha h₁) (hn b e hb h₂) (hm b h)

theorem cutoffs_of_strong (hs : G.base.Selective) (h : Strong G.Space) : G.Cutoffs :=
  G.cutoffs_of_test hs h.has_test.some

end TopologyByExample.IncidentTwins.Graph
