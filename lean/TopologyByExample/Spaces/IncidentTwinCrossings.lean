/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinCutoffs

/-!
# Controlling edges across an old clopen set

A cutoff graph restricted to edges crossing a prescribed old set
admits thresholds as soon as the two projected closures have only
countably many common points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology PiNat TwinPatches

variable (G : Graph)

/-- Pairs of codes with some same-labelled anchors on opposite sides. -/
def crossing (U : Set G.base.Space) : Graph :=
  ⟨G.base, fun a b ↦ ∃ i, ¬(G.anchor a i ∈ U ↔ G.anchor b i ∈ U)⟩

/-- Common projected limits from the two sides. -/
def common (U : Set G.base.Space) : Set Code :=
  closure (G.base.code '' U) ∩ closure (G.base.code '' Uᶜ)

theorem both_sides (U : Set G.base.Space) (e : (G.crossing U).Edge)
    (a : G.base.extra) (ha : (G.crossing U).Incident e a)
    (k : ℕ) (hk : k ≤ (G.crossing U).level e) :
    (cylinder a.val k ∩ G.base.code '' U).Nonempty ∧
    (cylinder a.val k ∩ G.base.code '' Uᶜ).Nonempty := by
  have h₁ := (G.crossing U).incident_close e k hk ha (Or.inl rfl)
  have h₂ := (G.crossing U).incident_close e k hk ha (Or.inr rfl)
  obtain ⟨i, hi⟩ := e.property.2
  by_cases h : G.anchor e.val.1 i ∈ U
  · exact ⟨⟨_, h₁, _, h, rfl⟩, ⟨_, h₂, _, (fun h' ↦ hi (iff_of_true h h')), rfl⟩⟩
  have hh : G.anchor e.val.2 i ∈ U :=
    Classical.byContradiction fun h' ↦ hi (iff_of_false h h')
  exact ⟨⟨_, h₂, _, hh, rfl⟩, ⟨_, h₁, _, h, rfl⟩⟩

theorem crossing_cutoffs {U : Set G.base.Space} (h : (G.common U).Countable) :
    (G.crossing U).Cutoffs := by
  let H := G.crossing U
  have hx (a : G.base.extra) : ∃ k, ∀ e : H.Edge, H.Incident e a → k ≤ H.level e →
      a.val ∈ G.common U := by
    by_contra! hn
    obtain ⟨_, _, _, ha⟩ := hn 0
    apply ha
    constructor
    · refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
      obtain ⟨k, hk⟩ := cyl_mem hv
      obtain ⟨e, he, hl, _⟩ := hn k
      exact (G.both_sides U e a he k hl).1.mono (inter_subset_inter hk (Subset.refl _))
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨k, hk⟩ := cyl_mem hv
    obtain ⟨e, he, hl, _⟩ := hn k
    exact (G.both_sides U e a he k hl).2.mono (inter_subset_inter hk (Subset.refl _))
  choose n hn using hx
  refine H.cutoffs_of_countable n (fun a ↦ ?_)
  apply (h.preimage (Subtype.val_injective (p := fun x ↦ x ∈ G.base.extra))).mono
  rintro b ⟨e, _, hb, _, hl⟩
  exact hn b e hb hl

end TopologyByExample.IncidentTwins.Graph
