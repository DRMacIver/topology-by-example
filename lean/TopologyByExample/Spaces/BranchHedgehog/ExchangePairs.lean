/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.LongSegments
public import TopologyByExample.Spaces.BranchHedgehog.TipTails
public import TopologyByExample.Theorems.BranchHedgehog.Outer
import Mathlib.Order.Filter.Curry

/-!
# Two convergent families of exchanges

Use three successive choices of indices. The source tips
converge to the root. The intermediate tips also converge but
they can avoid any given compact set. The final tips follow
one fixed branch and stay away from the root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The compact-open topology on the homeomorphism group of the hedgehog. -/
local instance exchangePairsTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

namespace Exchanges

/-- Triples of indices for the three moving arms. -/
abbrev Indices := ℕ × ℕ × ℕ

/-- First take i large, then k large depending on i, finally n large
depending on i and k. -/
def F : Filter Indices := atTop.curry (atTop.curry atTop)

/-- The word with the single digit `i + 1`. -/
def source (j : Indices) : Word := [j.1 + 1]

/-- The first `k` digits of the branch with constant digit `i`. -/
def via (j : Indices) : Word := cut (fun _ ↦ j.1) j.2.1

/-- The first `n` digits of the branch `0, 1, 2, …`. -/
def target (j : Indices) : Word := cut id j.2.2

theorem source_leaves : Tendsto source F cofinite := by
  have h : Injective (fun i : ℕ ↦ [i + 1]) := by intro i k he; simpa using he
  rw [tendsto_iff_forall_eventually_mem]
  intro U hu
  simp only [F, eventually_curry_iff]
  have h' := h.tendsto_cofinite.eventually (eventually_mem_set.mpr hu)
  rw [Nat.cofinite_eq_atTop] at h'
  exact Eventually.mono h' fun _ hi ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ hi

theorem via_leaves : Tendsto via F cofinite := by
  rw [tendsto_iff_forall_eventually_mem]
  intro U hu
  simp only [F, eventually_curry_iff]
  refine Eventually.of_forall fun i ↦ ?_
  have h := (cut_injective (fun _ ↦ i)).tendsto_cofinite.eventually (eventually_mem_set.mpr hu)
  rw [Nat.cofinite_eq_atTop] at h
  exact Eventually.mono h fun _ hk ↦ Eventually.of_forall fun _ ↦ hk

theorem target_leaves : Tendsto target F cofinite := by
  rw [tendsto_iff_forall_eventually_mem]
  intro U hu
  simp only [F, eventually_curry_iff]
  have h := (cut_injective id).tendsto_cofinite.eventually (eventually_mem_set.mpr hu)
  rw [Nat.cofinite_eq_atTop] at h
  exact Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ h

theorem source_tips : Tendsto (tip ∘ source) F (𝓝 root) := by
  rw [tendsto_iff_forall_eventually_mem]
  intro U hu
  simp only [F, eventually_curry_iff]
  have h := ((children_converge []).comp (tendsto_add_atTop_nat 1)).eventually
    (eventually_mem_set.mpr hu)
  exact h.mono fun _ hi ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ hi

theorem via_tips : Tendsto (tip ∘ via) F (𝓝 root) := by
  rw [tendsto_iff_forall_eventually_mem]
  intro U hu
  simp only [F, eventually_curry_iff]
  have hi : Injective (fun i : ℕ ↦ fun _ : ℕ ↦ i) := fun _ _ he ↦ congrFun he 0
  have hh := hi.tendsto_cofinite.eventually (tails U hu)
  rw [Nat.cofinite_eq_atTop] at hh
  exact hh.mono fun _ h ↦ h.mono fun _ hk ↦ Eventually.of_forall fun _ ↦ hk

theorem to_target : Transfers F via target := by
  apply transfer_near via_leaves
  intro K hk U hu
  simp only [F, eventually_curry_iff]
  refine Eventually.of_forall fun i ↦ ?_
  obtain ⟨V, -, hv, ha⟩ := escape_compact (escape (fun _ ↦ i)) hk
  filter_upwards [ha] with k h
  obtain ⟨t, ht, hm⟩ := height_bound hk
    (v := cut (fun _ ↦ i) k) (fun hx ↦ h (hv hx))
  filter_upwards [long_segments ht hu] with n hn s hs
  exact hn s (hm s hs)

/-- Exchange the source and intermediate arms. -/
def first (j : Indices) := exchange (source j) (via j)

/-- Exchange the intermediate and target arms. -/
def second (j : Indices) := exchange (via j) (target j)

theorem first_limit : Tendsto first F (𝓝 (Homeomorph.refl Space)) :=
  exchange_converges (transfer_tips source_leaves via_tips) (transfer_tips via_leaves source_tips)

theorem second_limit : Tendsto second F (𝓝 (Homeomorph.refl Space)) :=
  exchange_converges to_target (transfer_tips target_leaves via_tips)

theorem final_tip (j : Indices) :
    ((first j).trans (second j)) (tip (source j)) = tip (target j) := by
  simp [first, second, tip, exchange_arm]

end Exchanges

end TopologyByExample.BranchHedgehog
