/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.ClosureIntersections

/-!
# The two isolated points of a two-level space

These points form a finite dense set whose supersets are open.
When the lower level is nonempty, each of its points belongs to the
closure of every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TwoTops

variable {G : Type*}

private theorem meets_top {U : Set (TwoTops G)} (hu : IsOpen U) (hn : U.Nonempty) :
    a ∈ U ∨ b ∈ U := by
  obtain ⟨(_ | _ | g), hx⟩ := hn
  · exact .inl hx
  · exact .inr hx
  · exact .inl (hu g hx).1

/-- Every dense set contains both isolated points and thus is open. -/
theorem submaximal : SubmaximalSpace (TwoTops G) := by
  intro U hu g _
  have hm {x : TwoTops G} (hx : IsOpen ({x} : Set (TwoTops G))) : x ∈ U := by
    obtain ⟨y, rfl, hy⟩ := hu.inter_open_nonempty _ hx (singleton_nonempty _)
    exact hy
  exact ⟨hm (fun _ h ↦ by simp at h), hm (fun _ h ↦ by simp at h)⟩

/-- At most two pairwise disjoint nonempty open sets are possible. -/
theorem regularOpens : CountablyManyRegularOpenSets (TwoTops G) := by
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  have ht (i : ℕ) := meets_top (ho i) (hn i)
  have he (i j : ℕ) (h : i ≠ j) (x : TwoTops G) : x ∈ U i → x ∈ U j → False :=
    fun hi hj ↦ disjoint_left.mp (hd h) hi hj
  rcases ht 0 with ha | hb
  · have h₁ := (ht 1).resolve_left (he _ _ (by decide : 0 ≠ 1) _ ha)
    have h₂ := (ht 2).resolve_left (he _ _ (by decide : 0 ≠ 2) _ ha)
    exact he _ _ (by decide : 1 ≠ 2) _ h₁ h₂
  · have h₁ := (ht 1).resolve_right (he _ _ (by decide : 0 ≠ 1) _ hb)
    have h₂ := (ht 2).resolve_right (he _ _ (by decide : 0 ≠ 2) _ hb)
    exact he _ _ (by decide : 1 ≠ 2) _ h₁ h₂

/-- Every point on the lower level belongs to all nonempty open closures. -/
theorem superconnected [Nonempty G] : SuperconnectedSpace (TwoTops G) := by
  obtain ⟨g⟩ := ‹Nonempty G›
  refine ⟨fun S _ _ h ↦ ⟨lower g, fun U hu ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_⟩⟩
  rcases meets_top (h U hu).1 (h U hu).2 with ha | hb
  · exact ⟨a, (hv g hx).1, ha⟩
  · exact ⟨b, (hv g hx).2, hb⟩

end TopologyByExample.TwoTops
