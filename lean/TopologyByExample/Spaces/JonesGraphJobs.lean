/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphControl
public import TopologyByExample.Spaces.JonesGraphMeet

/-!
# Combining ordinary matching steps with additional requirements

After matching the designated point as both source and target,
meet one further requirement. Keep a closed neighbourhood on which
it persists for drafts agreeing on all new marks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

/-- A list of requirements on the marks and the eventual draft. -/
abbrev Jobs := ℕ → Set ℝ → Draft → Prop

/-- Each requirement can be secured locally by preserving a finite match. -/
def Available (a : Frame) (J : Jobs) : Prop :=
  ∀ (n : ℕ) (r : Room a) (U : Set Draft), U ∈ 𝓝 r.d →
    ∃ s : Room a, r ≤ s ∧ s.d ∈ U ∧ ∀ᶠ e in 𝓝 s.d, Frozen s.marks s.d e → J n s.marks e

variable {a : Frame} {J : Jobs}

theorem Room.both (r : Room a) (p : Plane) {U : Set Draft} (hu : U ∈ 𝓝 r.d) :
    ∃ s : Room a, r ≤ s ∧ s.d ∈ interior U ∧ (p ∈ r.graph → p.1 ∈ s.marks ∧ s.Reached p) := by
  have ht := isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hu)
  by_cases hp : p ∈ r.graph
  · obtain ⟨u, h, hm, hx⟩ := Room.forth hp ht
    obtain ⟨v, hv, hh, hz⟩ := Room.back (h.1 hp) (isOpen_interior.mem_nhds hm)
    exact ⟨v, h.trans hv, hh, fun _ ↦ ⟨hv.2.1 hx, hz⟩⟩
  exact ⟨r, le_rfl, mem_of_mem_nhds ht, fun h ↦ (hp h).elim⟩

/-- An interpolation stage keeps a reserve for all subsequent changes. -/
structure Move (a : Frame) where
  /-- The current marked pairs. -/
  r : Room a
  /-- A neighbourhood reserved for the rest of the construction. -/
  U : Set Draft
  closed : IsClosed U
  near : U ∈ 𝓝 r.d

namespace Move

instance : Preorder (Move a) where
  le u v := u.r ≤ v.r ∧ v.U ⊆ u.U
  le_refl _ := ⟨le_rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, k.2.trans h.2⟩

/-- The requirements of stage n. -/
structure Next (J : Jobs) (n : ℕ) (p : Plane) (u v : Move a) : Prop where
  grows : u ≤ v
  small : v.U ⊆ control.sets (n + 1) v.r.d
  meets : p ∈ u.r.graph → p.1 ∈ v.r.marks ∧ v.r.Reached p
  secures : ∀ e ∈ v.U, Frozen v.r.marks v.r.d e → J n v.r.marks e

theorem next_exists (h : Available a J) (n : ℕ) (p : Plane) (u : Move a) :
    ∃ v, Next J n p u v := by
  obtain ⟨r, hr, hm, hx⟩ := u.r.both p u.near
  obtain ⟨s, hs, ht, he⟩ := h n r _ (isOpen_interior.mem_nhds hm)
  have hn := inter_mem (mem_interior_iff_mem_nhds.mp ht)
    (inter_mem (control.near (n + 1) s.d) he)
  obtain ⟨V, hv, hc, hb⟩ := exists_mem_nhds_isClosed_subset hn
  refine ⟨⟨s, V, hc, hv⟩, ⟨⟨hr.trans hs, fun _ hy ↦ (hb hy).1⟩,
    fun _ hy ↦ (hb hy).2.1, ?_, fun _ hy ↦ (hb hy).2.2⟩⟩
  intro hp
  exact ⟨hs.2.1 (hx hp).1, (hx hp).2.mono hs⟩

end Move

end TopologyByExample.JonesGraph
