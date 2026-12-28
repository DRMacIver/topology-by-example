/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinFirst
public import TopologyByExample.Spaces.IncidentTwinSequential

/-!
# Recognising Fréchet–Urysohn incidence spaces

A sequence of vertices cannot converge to an old nonanchor.
Otherwise it uses every incident label only finitely often,
so an open set of all old points avoids the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TopologicalSpace Space

variable (G : Graph)

/-- Assign an arbitrary zero height at old points. -/
def height : G.Space → ℕ
  | old _ => 0
  | node e _ => G.level e

theorem vertex_limit {x : G.base.Space} (h : old x ∈ seqClosure G.vertices) :
    x ∈ G.active := by
  obtain ⟨u, hu, ht⟩ := h
  by_contra hn
  have hx : old x ∉ G.vertices := by rintro ⟨_, _, h⟩; cases h
  have ho : IsOpen ((range u)ᶜ) := by
    rw [G.open_iff]
    have he : old ⁻¹' (range u)ᶜ = univ := by
      refine eq_univ_of_forall fun y h ↦ ?_
      obtain ⟨n, he⟩ := h
      obtain ⟨e, i, h⟩ := hu n
      cases he.symm.trans h
    rw [he]
    refine ⟨isOpen_univ, fun a i _ ↦ ?_⟩
    by_cases hy : x = G.anchor a i
    · have h : ¬G.Active a := fun ha ↦ hn ⟨a, i, hy, ha⟩
      unfold Active at h
      push Not at h
      obtain ⟨n, h⟩ := h
      exact ⟨n, fun e he hl ↦ ((h e he).not_ge hl).elim⟩
    have h := ht.eventually ((G.tail_closed a i 0).isOpen_compl.eventually_mem
      (show old x ∉ G.tail a i 0 from fun he ↦ hy (G.old_tail.mp he)))
    obtain ⟨m, hm⟩ := eventually_atTop.1 h
    obtain ⟨k, hk⟩ := ((finite_Iio m).image (G.height ∘ u)).bddAbove
    refine ⟨k + 1, fun e he hl h ↦ ?_⟩
    obtain ⟨n, hn⟩ := h
    rcases le_or_gt m n with h | h
    · exact hm n h (hn.symm ▸ G.node_tail.mpr ⟨he, Nat.zero_le _, rfl⟩)
    have hh : G.height (u n) ≤ k := hk (mem_image_of_mem _ (show n ∈ Iio m from h))
    rw [hn] at hh
    exact hl.not_gt (Nat.lt_succ_of_le hh)
  have hh : old x ∈ (range u)ᶜ := fun h ↦ hx (range_subset_iff.mpr hu h)
  obtain ⟨n, hn⟩ := (ht.eventually (ho.eventually_mem hh)).exists
  exact hn (mem_range_self n)

theorem active_closed (h : FrechetUrysohnSpace G.Space) : IsClosed G.active := by
  have he : G.active = old ⁻¹' closure G.vertices := by
    ext x
    exact ⟨G.active_closure, fun hx ↦ G.vertex_limit
      ((seqClosure_eq_closure G.vertices).symm ▸ hx)⟩
  exact he.symm ▸ isClosed_closure.preimage G.continuous_old

theorem frechet_iff : FrechetUrysohnSpace G.Space ↔ IsClosed G.active :=
  ⟨G.active_closed, fun h ↦ by have := G.first_countable h; infer_instance⟩

theorem first_iff : FirstCountableTopology G.Space ↔ IsClosed G.active :=
  ⟨fun _ ↦ G.active_closed inferInstance, G.first_countable⟩

end TopologyByExample.IncidentTwins.Graph
