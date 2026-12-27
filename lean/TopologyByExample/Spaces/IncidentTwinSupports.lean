/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinTails

/-!
# Controlling all endpoints near a retained point

An open set on the old points permits limits to be prescribed
for both endpoints of each new vertex. This gives neighbourhoods
in which conflicting labels never occur at the same endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology PiNat TwinPatches Space

variable (G : Graph)

/-- A constraint on the two labelled endpoints of any attached vertex. -/
def restrict (U : Set G.base.Space) (P : G.base.extra → Bool → Prop) : Set G.Space :=
  {x | match x with
    | old y => y ∈ U
    | node e i => ∀ a, G.Incident e a → P a i}

theorem restrict_open {U : Set G.base.Space} {P : G.base.extra → Bool → Prop}
    (hu : IsOpen U)
    (hp : ∀ a i, G.anchor a i ∈ U →
      ∃ n, ∀ b : G.base.extra, b.val ∈ cylinder a.val n → P b i) :
    IsOpen (G.restrict U P) := by
  refine G.open_iff.mpr ⟨hu, fun a i h ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp a i h
  exact ⟨n, fun e he hl b hb ↦ hn b (G.incident_close _ _ hl he hb)⟩

theorem restrict_tail {U : Set G.base.Space} {P : G.base.extra → Bool → Prop}
    (hp : ∀ a i, G.anchor a i ∈ U → P a i) {x : G.Space}
    {a : G.base.extra} {i : Bool} {n : ℕ}
    (hx : x ∈ G.restrict U P) (ht : x ∈ G.tail a i n) : P a i := by
  cases x with
  | old y =>
    obtain rfl := G.old_tail.mp ht
    exact hp a i hx
  | node e j =>
    obtain ⟨h, -, rfl⟩ := G.node_tail.mp ht
    exact hx a h

theorem endpoint_nhds {x : G.base.Space} {S : Set Code} (ho : IsOpen S)
    (hs : G.base.code x ∈ S) :
    ∀ᶠ y in 𝓝 (old (G := G) x), ∀ a i n, y ∈ G.tail a i n → a.val ∈ S := by
  let U := G.base.code ⁻¹' S
  let P := fun (a : G.base.extra) (_ : Bool) ↦ a.val ∈ S
  have h : IsOpen (G.restrict U P) := by
    apply G.restrict_open (ho.preimage G.base.continuous_code)
    intro a i ha
    obtain ⟨n, hn⟩ := cyl_mem (ho.mem_nhds (show a.val ∈ S from ha))
    exact ⟨n, fun _ hb ↦ hn hb⟩
  filter_upwards [h.mem_nhds (show old x ∈ G.restrict U P from hs)] with y hy a i n ht
  exact G.restrict_tail (fun _ _ ha ↦ ha) hy ht

end TopologyByExample.IncidentTwins.Graph
