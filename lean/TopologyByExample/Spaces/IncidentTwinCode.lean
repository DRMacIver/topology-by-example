/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinTails

/-!
# A metrizable coordinate recording each isolated vertex

A point carries the two endpoint codes. At the first disagreement
of those codes record also the label of the attached vertex. On an
old point the endpoint codes coincide and the third bit is unused.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology TopologicalSpace PiNat TwinPatches Space

variable (G : Graph)

/-- Extending a continuous map on the old points is a matter of convergence
at each incidence filter. -/
theorem continuous_iff {Z : Type*} [TopologicalSpace Z] {f : G.Space → Z} :
    Continuous f ↔ Continuous (f ∘ old) ∧
      ∀ a i, ∀ U ∈ 𝓝 (f (old (G.anchor a i))), ∃ n, ∀ e : G.Edge,
        G.Incident e a → n ≤ G.level e → f (node e i) ∈ U := by
  refine ⟨fun hf ↦ ⟨hf.comp G.continuous_old, fun a i U hu ↦
    G.incident_nhds (hf.continuousAt.preimage_mem_nhds hu)⟩, ?_⟩
  rintro ⟨ho, hn⟩
  exact continuous_def.mpr fun U hu ↦ G.open_iff.mpr
    ⟨hu.preimage ho, fun a i h ↦ hn a i U (hu.mem_nhds h)⟩

/-- A sequence of triples of binary digits. -/
abbrev Key := ℕ → Bool × Bool × Bool

/-- At a new vertex, the extra bit only appears at the level of its edge. -/
def key : G.Space → Key
  | old x => fun k ↦ (G.base.code x k, G.base.code x k, false)
  | node e i => fun k ↦ (e.val.1.val k, e.val.2.val k, if k = G.level e then i else false)

theorem key_close (e : G.Edge) (i : Bool) {a : G.base.extra} (h : G.Incident e a)
    {k : ℕ} (hk : k < G.level e) :
    G.key (node e i) k = G.key (old (G.anchor a i)) k := by
  have he : e.val.1.val k = e.val.2.val k := apply_eq_of_lt_firstDiff hk
  change (_, _, if k = G.level e then i else false) = (a.val k, a.val k, false)
  rcases h with rfl | rfl <;> simp only [ite_eq_right hk.ne, he]

theorem continuous_key : Continuous G.key := by
  apply continuous_pi
  intro k
  rw [G.continuous_iff]
  have hc := (continuous_apply k).comp G.base.continuous_code
  refine ⟨hc.prodMk (hc.prodMk continuous_const), fun a i U hu ↦ ⟨k + 1, fun e h hk ↦ ?_⟩⟩
  rw [G.key_close e i h hk]
  exact mem_of_mem_nhds hu

end TopologyByExample.IncidentTwins.Graph
