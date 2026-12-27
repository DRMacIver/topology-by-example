/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinScale

/-!
# Exceptional fibres of old motions

A horizontal complex line detects nonidentity.
Two such lines detect nonconstant first coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Motion

variable {f : Motion}

theorem countable_fixed_fibres (hf : f ≠ 1) :
    {a : ℂ | ¬∃ x ∈ Region.carrier (some a), f x ≠ x}.Countable := by
  obtain ⟨x, hx⟩ := not_forall.mp (mt ext hf)
  let γ := fun a : ℂ ↦ (a, x.2)
  have hd : Differentiable ℂ γ := differentiable_id.prodMk (differentiable_const _)
  have h : (f ∘ γ) x.1 ≠ γ x.1 := hx
  refine (countable_eq (f.direct _ hd) hd h).mono ?_
  intro a ha
  exact not_not.mp fun hn ↦ ha ⟨γ a, rfl, hn⟩

theorem countable_constant_fibres (hf : Varies f) :
    {a : ℂ | ¬Region.Varies (some a) f}.Countable := by
  obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, he⟩ := hf
  let γ := fun (x : V) (a : ℂ) ↦ (a, x.2)
  let k := fun (x : V) (a : ℂ) ↦ (f (γ x a)).1
  have hd (x : V) : Differentiable ℂ (k x) :=
    (f.direct (γ x) (differentiable_id.prodMk (differentiable_const _))).fst
  have ex : γ x 0 = x := Prod.ext (Eq.symm hx) rfl
  have ey : γ y 0 = y := Prod.ext (Eq.symm hy) rfl
  have hh : k x 0 ≠ k y 0 := by simpa only [k, ex, ey] using he
  refine (countable_eq (hd x) (hd y) hh).mono ?_
  intro a ha
  exact not_not.mp fun hn ↦ ha
    ⟨_, ⟨γ x a, rfl, rfl⟩, _, ⟨γ y a, rfl, rfl⟩, hn⟩

end Motion

end TopologyByExample.VerticalBernstein
