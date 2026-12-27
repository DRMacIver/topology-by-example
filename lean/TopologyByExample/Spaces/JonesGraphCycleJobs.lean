/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBoxJob
public import TopologyByExample.Spaces.JonesGraphFusion

/-!
# Handling all finite cycle patterns

The old group is countable. List the signed patterns with their
rational constraints, and secure them one by one during the matching
construction. Any remaining cycle of distinct inputs must start
inside the assigned domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

/-- All horizontal cycles with distinct inputs already start on
an assigned vertical. -/
def Blocked (G : Set Skew) (S : Set Plane) (d : Draft) : Prop :=
  ∀ {n} (p : Pattern G n) (u : Coords n), Injective u → p.Solves d u → u 0 ∈ domain S

namespace Frame

/-- All the cycle tests in one matching problem. -/
abbrev Checks (a : Frame) := Σ n : ℕ, Pattern a.maps n × Bands n

instance (a : Frame) : Countable a.Checks := by
  have := a.countable.to_subtype
  unfold Checks
  infer_instance

variable {a : Frame}

/-- The mark obligation of a single test. -/
def obligation (c : a.Checks) (P : Set ℝ) (d : Draft) : Prop :=
  ∀ u ∈ c.2.1.solutions c.2.2 d, u 0 ∈ P

theorem do_check (c : a.Checks) (r : Room a) {U : Set Draft} (hu : U ∈ 𝓝 r.d) :
    ∃ s, r ≤ s ∧ s.d ∈ U ∧ ∀ᶠ e in 𝓝 s.d, Frozen s.marks s.d e → obligation c s.marks e := by
  obtain ⟨s, hrs, hs, hr⟩ := r.regularize c.2.1 c.2.2
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hu))
  obtain ⟨t, hst, ht, hm⟩ := s.box_job hr (mem_interior_iff_mem_nhds.mp hs)
  exact ⟨t, hrs.trans hst, ht, hm⟩

theorem match_all (r : Room a) :
    ∃ J, ∃ S ⊇ r.graph, ∃ d, Finished a J S d ∧ Blocked a.maps S d := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat a.Checks
  let J : Jobs := fun n P d ↦ ∀ c, f c = n → obligation c P d
  have hj : Available a J := by
    intro n u U hu
    by_cases hn : ∃ c, f c = n
    · obtain ⟨c, rfl⟩ := hn
      obtain ⟨s, h, ht, hs⟩ := do_check c u hu
      refine ⟨s, h, ht, ?_⟩
      filter_upwards [hs] with e he hz v hv
      exact hf hv ▸ he hz
    exact ⟨u, le_rfl, mem_of_mem_nhds hu,
      Eventually.of_forall (fun _ _ c h ↦ (hn ⟨c, h⟩).elim)⟩
  obtain ⟨S, hs, d, hd⟩ := finish hj r
  refine ⟨J, S, hs, d, hd, ?_⟩
  intro n p u hi hu
  obtain ⟨k, hk⟩ := Bands.cover hi
  let c : a.Checks := ⟨n, p, k⟩
  obtain ⟨P, hp, hm⟩ := hd.secured (f c)
  exact hp (hm c rfl u ⟨hk, hu⟩)

end Frame

end TopologyByExample.JonesGraph
