/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinAmbient
public import TopologyByExample.Spaces.CDHBernsteinDense
public import TopologyByExample.Spaces.CDHBernsteinRecursion
public import TopologyByExample.Spaces.CDHBernsteinStage
import Mathlib.Topology.Algebra.Module.PerfectSpace

/-!
# A pair of complementary CDH Bernstein subspaces under CH

Use countable partial colorings, in the spirit of Baldwin and Beaudoin
and of Medini, Products and countable dense homogeneity, §§2–3. Both
colors are matched by homeomorphisms of the ambient Banach space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal BernsteinRecursion

namespace Position

variable {V : Type} [TopologicalSpace V]

/-- If every pair was processed, no pair contained in the first color
could have been excluded. -/
theorem matched {p : Position V} (h : ∀ d, Match d p) : Matched p.X := by
  intro D E hc hd he hf hD hE
  rcases h (⟨D, hc, hd⟩, ⟨E, he, hf⟩) with ⟨x, hx, hy⟩ | ⟨g, hg, hde⟩
  · exact (disjoint_left.mp p.disjoint (union_subset hD hE hx) hy).elim
  · exact ⟨g, hde, p.stableX g hg⟩

/-- If all points have been assigned, the colors are complementary. -/
theorem complementary {p : Position V} (h : ∀ x, x ∈ p.X ∪ p.Y) : p.Y = p.Xᶜ := by
  ext x
  exact ⟨fun hy hx ↦ disjoint_left.mp p.disjoint hx hy, fun hx ↦ (h x).resolve_left hx⟩

end Position

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] [Nontrivial V]

/-- Under CH a nontrivial separable real Banach space admits a Bernstein
partition with all countable dense matches realized by ambient homeomorphisms. -/
theorem partition (ch : continuum.{0} = ℵ₁) :
    ∃ X : Set V, Bernstein X ∧ Dense X ∧ Dense Xᶜ ∧ Matched X ∧ Matched Xᶜ := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  obtain ⟨p, hp⟩ := initial (V := V)
  obtain ⟨x, hx⟩ := listing (A := V) cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨F, hF⟩ := list_closed (V := V)
  obtain ⟨d, hd⟩ := list_tests (V := V)
  obtain ⟨q, hq⟩ := Position.realize ch hp (fun i ↦ Position.Request (x i) (F i) (d i))
    (fun i ↦ Position.request_mono _ _ _) (fun i _ hc ↦ Position.perform hc _ _ _)
  have he : q.Y = q.Xᶜ := Position.complementary fun z ↦ by
    obtain ⟨i, rfl⟩ := hx z
    exact (hq i).1
  have hm : ∀ a, Position.Match a q ∧ Position.Match a q.swap := fun a ↦ by
    obtain ⟨i, rfl⟩ := hd a
    exact (hq i).2.2
  have hr : Matched q.Y := Position.matched (p := q.swap) (fun a ↦ (hm a).2)
  refine ⟨q.X, ?_, q.denseX, he ▸ q.denseY, Position.matched (fun a ↦ (hm a).1), he ▸ hr⟩
  intro K hk hu
  obtain ⟨i, hi⟩ := hF ⟨K, hk⟩
  have h := (hq i).2.1
  rw [hi, he] at h
  exact h hu

/-- The two complementary spaces are both countable dense homogeneous. -/
theorem cdh_partition (ch : continuum.{0} = ℵ₁) :
    ∃ X : Set V, Bernstein X ∧ CountableDenseHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace (Xᶜ : Set V) := by
  obtain ⟨X, hX, hd, he, hm, hn⟩ := partition (V := V) ch
  exact ⟨X, hX, hm.cdh hd, hn.cdh he⟩

end TopologyByExample.CDHBernstein
