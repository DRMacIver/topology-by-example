/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Capture
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Avoiding translates of lower rank

At a point of bounded rank, the rank of nearby distinct points is
strictly below the bound. If every null sequence frequently entered one
of a countable family of such translates, they would give a capturing
set of smaller rank.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {α β : Ordinal.{0}} (P : Trap G α)

/-- Right multiplication at the identity carries the neighborhood filter to
the neighborhood filter at the multiplier. -/
theorem right_tendsto (a : G) : Tendsto (· * a) (𝓝 1) (𝓝 a) := by
  have h : Tendsto (· * a) (𝓝 1) (𝓝 (1 * a)) := (continuous_id'.mul continuous_const).tendsto 1
  rwa [one_mul] at h

/-- A local rank bound at any translate, vacuous outside the closed set. -/
theorem Trap.local_rank (a : G) (ha : a ∈ P.carrier → P.rank a ≤ β) :
    ∀ᶠ x in 𝓝 (1 : G), x * a ∈ P.carrier → x ≠ 1 → P.rank (x * a) < β := by
  by_cases h : a ∈ P.carrier
  · filter_upwards [(right_tendsto a).eventually (P.ranked a h)] with x hx hxa hne
    exact (hx hxa (fun e ↦ hne (mul_right_cancel (e.trans (one_mul a).symm)))).trans_le (ha h)
  · filter_upwards [(right_tendsto a).eventually
      (eventually_mem_set.mpr (P.closed.isOpen_compl.mem_nhds h))] with x hx hxa
    exact (hx hxa).elim

/-- Minimality gives one sequence eventually avoiding every translate
whose center has rank at most a fixed smaller ordinal. -/
theorem Trap.avoid [Countable G] [T2Space G] (hm : ∀ γ < α, ¬ Nonempty (Trap G γ))
    {A : Set G} (hβ : β < α) (hb : ∀ a ∈ A, a ∈ P.carrier → P.rank a ≤ β) :
    ∃ s : ℕ → G, Tendsto s atTop (𝓝 1) ∧
      ∀ a ∈ A, ∀ᶠ n in atTop, s n * a ∉ P.carrier := by
  by_cases hne : A.Nonempty
  swap
  · exact ⟨fun _ ↦ 1, tendsto_const_nhds, fun a ha ↦ (hne ⟨a, ha⟩).elim⟩
  obtain ⟨d, hd⟩ := (Set.to_countable A).exists_eq_range hne
  have ha (i : ℕ) : d i ∈ A := hd.symm ▸ mem_range_self i
  choose W hw hc hU using fun i ↦ exists_mem_nhds_isClosed_subset
    (show {x | x * d i ∈ P.carrier → x ≠ 1 → P.rank (x * d i) < β} ∈ 𝓝 (1 : G) from
      P.local_rank _ (hb (d i) (ha i)))
  let Q (i : ℕ) := W i ∩ (· * d i) ⁻¹' P.carrier
  let r (i : ℕ) (x : G) := P.rank (x * d i)
  have hq (i) : IsClosed (Q i) := (hc i).inter
    (P.closed.preimage (continuous_id'.mul continuous_const))
  have hr (i) : Ranked (Q i) (r i) := by
    intro x hx
    filter_upwards [((continuous_id'.mul (continuous_const (y := d i))).tendsto x).eventually
      (P.ranked _ hx.2)] with y hy hy' hne
    exact hy hy'.2 (fun he ↦ hne (mul_right_cancel he))
  by_contra hn
  apply hm β hβ
  refine trap_of_list Q hq r hr β (fun i x hx ↦ hU i hx.1 hx.2) ?_
  intro t ht
  by_contra h
  refine hn ⟨t, ht, fun a haa ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hd.subset haa
  have havoid := not_frequently.mp (not_exists.mp h i)
  filter_upwards [ht.eventually (eventually_mem_set.mpr (hw i)), havoid] with n hn h' hmem
  exact h' ⟨hn, hmem⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
