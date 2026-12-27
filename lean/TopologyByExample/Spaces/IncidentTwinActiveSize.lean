/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinRank
public import TopologyByExample.Spaces.IncidentTwinCriterion

/-!
# A cutoff theorem for first countable incidence spaces

With a selective base, closedness of the active anchors forces
even the closure of their codes to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TopologicalSpace Space UrysohnSeparators

variable (G : Graph)

theorem small_active (hs : G.base.Selective) (hc : IsClosed G.active) :
    (closure (G.base.code '' G.active)).Countable := by
  by_contra hn
  obtain ⟨u, hu, x, hx, he⟩ := hs (fun _ ↦ G.active) (by simpa only [iInter_const] using hn)
  have hm : x ∈ G.active := hc.mem_of_tendsto hx (Eventually.of_forall hu)
  obtain ⟨a, i, rfl, _⟩ := hm
  obtain ⟨n, h⟩ := (hx.eventually ((G.anchor_open a i).eventually_mem (mem_singleton _))).exists
  exact he n (congrArg G.base.code h)

theorem active_cutoffs (h : {a | G.Active a}.Countable) : G.Cutoffs := by
  have hb (a) : ∃ n, ∀ e : G.Edge, G.Incident e a → n ≤ G.level e → G.Active a := by
    by_cases ha : G.Active a
    · exact ⟨0, fun _ _ _ ↦ ha⟩
    unfold Active at ha
    push Not at ha
    obtain ⟨n, hn⟩ := ha
    exact ⟨n, fun e he hl ↦ ((hn e he).not_ge hl).elim⟩
  choose n hn using hb
  refine G.cutoffs_of_countable n fun a ↦ h.mono ?_
  rintro b ⟨e, _, he, _, hl⟩
  exact hn b e he hl

theorem first_strong (hs : G.base.Selective) (hf : FirstCountableTopology G.Space) :
    Strong G.Space := by
  apply G.strong_of_cutoffs
  apply G.active_cutoffs
  have hh := G.small_active hs (G.first_iff.mp hf)
  apply (hh.preimage (Subtype.val_injective (p := fun a ↦ a ∈ G.base.extra))).mono
  intro a ha
  exact subset_closure ⟨G.anchor a false, ⟨a, false, rfl, ha⟩, rfl⟩

theorem full_not_frechet (hs : G.base.Selective) (hf : G.Full)
    (ha : ¬G.base.extra.Countable) : ¬FrechetUrysohnSpace G.Space :=
  fun h ↦ G.no_strong hs hf ha (G.first_strong hs (G.first_countable (G.active_closed h)))

end TopologyByExample.IncidentTwins.Graph
