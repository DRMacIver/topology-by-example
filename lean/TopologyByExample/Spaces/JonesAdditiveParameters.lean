/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveCritical
public import TopologyByExample.Spaces.JonesAdditiveDirections
public import TopologyByExample.Spaces.JonesGraphBasic

/-!
# Regular parameter values on an arbitrary incidence set

Choose the parameters successively, excluding countably many
critical values at each step. Tangents obtained by fixing a prefix
of the parameter tuple give triangular elimination.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open JonesGraph

namespace Parameters

variable {n : ℕ}

/-- One coordinate of the original tuple. -/
noncomputable def input (i : Fin n) : (Vec n × Vec n) →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.fst ℝ (Vec n) (Vec n))

/-- One coordinate of the parameter tuple. -/
noncomputable def param (i : Fin n) : (Vec n × Vec n) →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.snd ℝ (Vec n) (Vec n))

variable (S : Set (Vec n × Vec n))

private def fixed (t : Vec n) (i : Fin n) : Set (Vec n × Vec n) :=
  {p ∈ S | ∀ j < i, p.2 j = t j}

private theorem varies_at (t : Vec n) (i : Fin n) :
    {x : ℝ | ∃ p ∈ fixed S t i, p.2 i = x ∧ ¬Varies S p i}.Countable := by
  apply (regular_values (fixed S t i) (param i).contDiff).mono
  rintro _ ⟨p, hp, rfl, hn⟩
  refine ⟨p, hp, rfl, fun v hv ↦ ?_⟩
  rw [(param i).fderiv]
  by_contra h
  refine hn ⟨v, hv.mono (fun _ hy ↦ hy.1), ?_, h⟩
  intro j hj
  have hz := hv.kill ((param j).contDiff.contDiffAt.sub contDiffAt_const)
    ((param j).hasFDerivAt.sub (hasFDerivAt_const (t j) p))
    (fun _ hy ↦ sub_eq_zero.mpr (hy.2 j hj))
  simpa [param] using hz

private theorem partial_choice {U : Set (Vec n)} (hu : U ∈ 𝓝 0)
    (k : ℕ) (hk : k ≤ n) :
    ∃ t ∈ interior U, ∀ p ∈ S, ∀ i : Fin n, i.val < k →
      (∀ j ≤ i, p.2 j = t j) → Varies S p i := by
  induction k with
  | zero =>
    exact ⟨0, mem_interior_iff_mem_nhds.mpr hu, fun _ _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ k ih =>
    obtain ⟨t, ht, hv⟩ := ih (Nat.le_of_succ_le hk)
    let i : Fin n := ⟨k, hk⟩
    have hc : Continuous (fun x : ℝ ↦ Function.update t i x) :=
      continuous_const.update _ continuous_id
    have hm : ∀ᶠ x in 𝓝 (t i), Function.update t i x ∈ interior U :=
      (hc.tendsto _).eventually (isOpen_interior.eventually_mem (by simpa using ht))
    obtain ⟨U', hu', ho, ht'⟩ := mem_nhds_iff.mp hm
    obtain ⟨a, b, hab, hi⟩ := closed_interval ho ⟨_, ht'⟩
    obtain ⟨x, hx', hx⟩ := not_subset.mp
      (show ¬Icc a b ⊆ _ from fun hi' ↦
        interval_uncountable hab ((varies_at S t i).mono hi'))
    refine ⟨_, hu' (hi hx'), ?_⟩
    intro p hp j hj he
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hj) with h₁ | h₁
    · refine hv p hp j h₁ fun l hl ↦ (he l hl).trans ?_
      exact Function.update_of_ne (ne_of_lt (show l < i from hl.trans_lt h₁)) _ _
    have hj' : j = i := Fin.ext h₁
    subst j
    by_contra hn
    refine hx ⟨p, ⟨hp, ?_⟩, (he i le_rfl).trans (Function.update_self _ _ _), hn⟩
    exact fun l hl ↦ (he l hl.le).trans (Function.update_of_ne hl.ne _ _)

/-- Arbitrarily near zero, all parameter directions lift at every point
of the chosen fibre of the incidence set. -/
theorem choose {U : Set (Vec n)} (hu : U ∈ 𝓝 0) :
    ∃ t ∈ U, ∀ z, (z, t) ∈ S → ∀ u, ∃ v, Tangent S (z, t) (v, u) := by
  obtain ⟨t, ht, hv⟩ := partial_choice S hu n le_rfl
  exact ⟨t, interior_subset ht, fun z hz ↦
    lift (fun i ↦ hv (z, t) hz i i.isLt (fun _ _ ↦ rfl))⟩

end Parameters

end TopologyByExample.JonesAdditive
