/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupConstruction
public import TopologyByExample.Spaces.CDHBernsteinDefs
public import Mathlib.Algebra.Group.Subgroup.Defs

/-!
# A countable dense homogeneous Bernstein subgroup of the real line

A pair of countable dense subsets of the final subgroup cannot have
been excluded. Both directions of its analytic match were registered,
so its ambient homeomorphism preserves the final subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open Cardinal

/-- Ambient matches with real analytic direct and inverse maps. -/
def AnalyticMatches (X : Set ℝ) : Prop :=
  ∀ D E : Set ℝ, D.Countable → Dense D → E.Countable → Dense E → D ⊆ X → E ⊆ X →
    ∃ h : ℝ ≃ₜ ℝ, AnalyticOnNhd ℝ h univ ∧ AnalyticOnNhd ℝ h.symm univ ∧
      h '' D = E ∧ ∀ x, h x ∈ X ↔ x ∈ X

theorem AnalyticMatches.matched {X : Set ℝ} (h : AnalyticMatches X) :
    CDHBernstein.Matched X := by
  intro D E hc hd hh he hs ht
  obtain ⟨g, -, -, hm⟩ := h D E hc hd hh he hs ht
  exact ⟨g, hm⟩

namespace Position

/-- Each partial position has an underlying additive subgroup. -/
noncomputable def subgroup (p : Position) : AddSubgroup ℝ where
  carrier := p.X
  zero_mem' := p.stable.zero
  neg_mem' := fun {x} hx ↦ by simpa using p.stable.sub 0 p.stable.zero x hx
  add_mem' := fun {x y} hx hy ↦ by
    simpa using p.stable.sub x hx (0 - y) (p.stable.sub 0 p.stable.zero y hy)

theorem analytic {p : Position} (hm : ∀ d, Match d p) : AnalyticMatches p.X := by
  intro D E hc hd hh he hs ht
  rcases hm (⟨D, hc, hd⟩, ⟨E, hh, he⟩) with ⟨x, hx, ho⟩ | ⟨g, hg, hi, hde⟩
  · exact (disjoint_left.mp p.disjoint (union_subset hs ht hx) ho).elim
  refine ⟨g, p.stable.analytic _ hg, p.stable.analytic _ hi, hde, fun x ↦ ?_⟩
  refine ⟨fun hx ↦ ?_, fun hx ↦ p.stable.maps _ hg hx⟩
  simpa using p.stable.maps _ hi hx

end Position

/-- Under CH there is a Bernstein subgroup of the additive real line
with all countable dense matches realised by real analytic diffeomorphisms. -/
theorem extends_group (ch : continuum.{0} = ℵ₁) {B : Set ℝ} (hc : B.Countable) :
    ∃ H : AddSubgroup ℝ, B ⊆ H ∧ CDHBernstein.Bernstein (H : Set ℝ) ∧
      AnalyticMatches (H : Set ℝ) := by
  obtain ⟨F, hf⟩ := CDHBernstein.list_closed (V := ℝ)
  obtain ⟨d, hd⟩ := CDHBernstein.list_tests (V := ℝ)
  obtain ⟨p, hb, hp⟩ := Position.realize F d ch hc
  refine ⟨p.subgroup, hb, ?_, Position.analytic (p := p) ?_⟩
  · intro K hk hu
    obtain ⟨i, hi⟩ := hf ⟨K, hk⟩
    have hs := (hp i).1
    rw [hi] at hs
    obtain ⟨hx, y, hy, ho⟩ := hs hu
    exact ⟨hx, y, hy, fun he ↦ disjoint_left.mp p.disjoint he ho⟩
  · intro a
    obtain ⟨i, rfl⟩ := hd a
    exact (hp i).2

/-- In particular a Bernstein subgroup with analytic matches exists under CH. -/
theorem exists_group (ch : continuum.{0} = ℵ₁) :
    ∃ H : AddSubgroup ℝ, CDHBernstein.Bernstein (H : Set ℝ) ∧
      AnalyticMatches (H : Set ℝ) := by
  obtain ⟨H, -, hH⟩ := extends_group ch countable_empty
  exact ⟨H, hH⟩

end TopologyByExample.BernsteinGroup
