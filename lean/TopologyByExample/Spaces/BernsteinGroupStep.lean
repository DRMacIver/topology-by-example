/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupFinite
import TopologyByExample.Spaces.CDHBernsteinDense
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Extending the finite matching

A request inside a marked dense set is met by density. Otherwise
adjoin a fresh partner from a suitable neighbourhood. In both cases
the old generators and forbidden points stay unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

namespace Stage

variable {A : Task} {n : ℕ} (p : Stage A n)

/-- In a prescribed neighbourhood, find either a point of a marked
dense set or a fresh point outside the current subgroup. -/
theorem partner {T : Set ℝ} (ht : T ⊆ p.X) (hd : Dense T) (marked : Prop)
    {x : ℝ} {P : ℝ → Prop} (hp : ∀ᶠ y in 𝓝 x, P y) :
    ∃ y, P y ∧ (marked ↔ y ∈ T) ∧
      ∃ Z : Set ℝ, p.X ⊆ Z ∧ y ∈ Z ∧ A.allowed Z := by
  have hu : {y | P y} ∈ 𝓝 x := hp
  by_cases hm : marked
  · obtain ⟨y, hy, he⟩ := hd.inter_nhds_nonempty hu
    exact ⟨y, he, iff_of_true hm hy, p.X, Subset.rfl, ht hy, p.ok⟩
  · have hc : ¬{y | P y}.Countable := by
      intro h
      obtain ⟨y, hy, he⟩ := (CDHBernstein.dense_compl h).inter_nhds_nonempty hu
      exact hy he
    obtain ⟨y, hy, ho, Z, hs, hz, hZ⟩ :=
      p.ok.2.1.adjoin p.ok.2.2 p.ok.1 A.generators A.forbidden hc
    exact ⟨y, hy, iff_of_false hm (fun h ↦ ho (ht h)), Z, hs, hz, hZ⟩

/-- Extend the finite matching with one new pair inside an allowed
overgroup, preserving all earlier matches. -/
theorem advance {x y : ℝ} {Z : Set ℝ} (hs : p.X ⊆ Z) (hz : A.allowed Z)
    (hx : x ∈ Z) (hy : y ∈ Z) (ha : x ∈ A.D ↔ y ∈ A.E)
    (hm : CanMatch p.h p.P (size n) x y) :
    ∃ q : Stage A (n + 1), Next p q ∧ x ∈ q.P ∧ y ∈ q.h '' q.P := by
  obtain ⟨-, f, hf, hw, he⟩ := hm
  have hb := p.cost.add hf
  rw [← total_succ] at hb
  obtain ⟨g, hg⟩ := hb.homeo (total_le _)
  have heq (t : ℝ) : g t = p.h t + f t := by rw [hg]; abel
  have hxy : g x = y := (heq x).trans he
  have hold (t : ℝ) (ht : t ∈ p.P) : g t = p.h t := by rw [heq, hw _ ht, add_zero]
  have hd : Bound (total (n + 1)) (fun t ↦ g t - t) := by
    simpa only [hg, add_sub_cancel_left] using hb
  have hc : Bound (size n) (fun t ↦ g t - p.h t) := by
    simpa only [heq, add_sub_cancel_left] using hf
  have ho (t : ℝ) (ht : t ∈ insert x p.P) : g t ∈ Z := by
    rcases ht with rfl | ht
    · rwa [hxy]
    · rw [hold _ ht]
      exact hs (p.outputs _ ht)
  have hal (t : ℝ) (ht : t ∈ insert x p.P) : t ∈ A.D ↔ g t ∈ A.E := by
    rcases ht with rfl | ht
    · rwa [hxy]
    · rw [hold _ ht]
      exact p.aligned _ ht
  let q : Stage A (n + 1) :=
    ⟨Z, hz, p.source.trans hs, p.target.trans hs, g, hd, insert x p.P, p.finite.insert x,
      insert_subset hx (p.inputs.trans hs), ho, hal⟩
  exact ⟨q, ⟨⟨hs, subset_insert _ _, hold⟩, hc⟩, mem_insert _ _, x, mem_insert _ _, hxy⟩

/-- A single back-and-forth request, including skipped repetitions. -/
theorem perform (back : Bool) (x : ℝ) :
    ∃ q : Stage A (n + 1), Next p q ∧ (x ∈ p.X → q.Covers back x) := by
  by_cases hx : x ∈ p.X
  · by_cases h : p.Covers back x
    · exact ⟨p.idle, p.next_idle, fun _ ↦ (p.next_idle.1.covers h)⟩
    cases back
    · obtain ⟨y, hm, ha, Z, hs, hy, hz⟩ :=
        p.partner p.target A.denseE (x ∈ A.D) (forward p.h p.finite (size_pos n) h)
      obtain ⟨q, hq, hq', -⟩ := p.advance hs hz (hs hx) hy ha hm
      exact ⟨q, hq, fun _ ↦ hq'⟩
    · obtain ⟨y, hm, ha, Z, hs, hy, hz⟩ :=
        p.partner p.source A.denseD (x ∈ A.E) (backward p.h p.finite (size_pos n) h)
      obtain ⟨q, hq, -, hq'⟩ := p.advance hs hz hy (hs hx) ha.symm hm
      exact ⟨q, hq, fun _ ↦ hq'⟩
  · exact ⟨p.idle, p.next_idle, fun h ↦ (hx h).elim⟩

end Stage

end TopologyByExample.BernsteinGroup
