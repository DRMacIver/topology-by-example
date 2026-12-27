/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupMatch
public import TopologyByExample.Spaces.BernsteinGroupPosition

/-!
# Persistent requests for Bernstein subgroups

Meet each uncountable closed set on both sides. For each pair
of countable dense sets, exclude an outsider or record a match.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

namespace Position

variable {p : BernsteinGroup.Position}

/-- Both colours are required for an uncountable closed set. -/
def Split (F : Closed ℝ) (p : BernsteinGroup.Position) : Prop :=
  ¬F.val.Countable → (F.val ∩ p.X).Nonempty ∧ (F.val ∩ p.Y).Nonempty

/-- A dense pair has a permanent obstruction or a permanent match.
For matches, both directions are recorded. -/
def Match (d : Test ℝ × Test ℝ) (p : BernsteinGroup.Position) : Prop :=
  ((d.1.val ∪ d.2.val) ∩ p.Y).Nonempty ∨
    ∃ h : ℝ ≃ₜ ℝ, (h : ℝ → ℝ) ∈ p.G ∧ (h.symm : ℝ → ℝ) ∈ p.G ∧ h '' d.1.val = d.2.val

theorem split_mono (F : Closed ℝ) : Monotone (Split F) := by
  intro p q h hp hu
  exact ⟨(hp hu).1.mono (inter_subset_inter_right _ h.1),
    (hp hu).2.mono (inter_subset_inter_right _ h.2.1)⟩

theorem match_mono (d : Test ℝ × Test ℝ) : Monotone (Match d) := by
  intro p q h hp
  rcases hp with he | ⟨g, hg, hi, he⟩
  · exact Or.inl (he.mono (inter_subset_inter_right _ h.2.1))
  · exact Or.inr ⟨g, h.2.2 hg, h.2.2 hi, he⟩

theorem split (hp : p.Small) (F : Closed ℝ) :
    ∃ q, p ≤ q ∧ q.Small ∧ Split F q := by
  by_cases hc : F.val.Countable
  · exact ⟨p, le_rfl, hp, fun h ↦ (h hc).elim⟩
  obtain ⟨x, hx, -, Z, hs, hz, hZ, ht, hd⟩ :=
    p.stable.adjoin p.disjoint hp.1 hp.2.2 hp.2.1 hc
  have hn : ¬ F.val ⊆ Z := fun he ↦ hc (hZ.mono he)
  obtain ⟨y, hy, ho⟩ := not_subset.mp hn
  let r : BernsteinGroup.Position := ⟨Z, p.Y, p.G, ht, hd⟩
  have hr : r.Small := ⟨hZ, hp.2⟩
  have hpr : p ≤ r := ⟨hs, Subset.rfl, Subset.rfl⟩
  obtain ⟨q, hq, hqc, hm⟩ := forbid hr ho
  exact ⟨q, hpr.trans hq, hqc, fun _ ↦ ⟨⟨x, hx, hq.1 hz⟩, ⟨y, hy, hm⟩⟩⟩

theorem match_pair (hp : p.Small) (d : Test ℝ × Test ℝ) :
    ∃ q, p ≤ q ∧ q.Small ∧ Match d q := by
  by_cases h : d.1.val ∪ d.2.val ⊆ p.X
  · let A : BernsteinGroup.Task :=
      ⟨p.G, p.Y, d.1.val, d.2.val, hp.2.2, hp.2.1, d.1.property.2, d.2.property.2⟩
    have ho : A.allowed p.X := ⟨hp.1, p.stable, p.disjoint⟩
    obtain ⟨Z, g, hs, hz, ha, hi, hg, he⟩ :=
      Task.matching ho (union_subset_iff.mp h).1 (union_subset_iff.mp h).2
    let q : BernsteinGroup.Position := ⟨Z, p.Y, _, hz.2.1.register ha hi hg, hz.2.2⟩
    have hq : p ≤ q := ⟨hs, Subset.rfl, (subset_insert _ _).trans (subset_insert _ _)⟩
    have hc : q.Small := ⟨hz.1, hp.2.1, (hp.2.2.insert _).insert _⟩
    exact ⟨q, hq, hc, Or.inr ⟨g, mem_insert _ _, Or.inr (mem_insert _ _), he⟩⟩
  · obtain ⟨x, hx, ho⟩ := not_subset.mp h
    obtain ⟨q, hq, hc, he⟩ := forbid hp ho
    exact ⟨q, hq, hc, Or.inl ⟨x, hx, he⟩⟩

theorem perform (hp : p.Small) (F : Closed ℝ) (d : Test ℝ × Test ℝ) :
    ∃ q, p ≤ q ∧ q.Small ∧ Split F q ∧ Match d q := by
  obtain ⟨r, hr, hr', hs⟩ := split hp F
  obtain ⟨q, hq, hc, hm⟩ := match_pair hr' d
  exact ⟨q, hr.trans hq, hc, split_mono F hq hs, hm⟩

end Position

end TopologyByExample.BernsteinGroup
