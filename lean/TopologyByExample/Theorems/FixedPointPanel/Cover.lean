/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Switch
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic.Linarith

/-!
# Cutting the moving set into finitely many intervals

A finite family of stationary intervals covers every parameter
where the two-panel argument need not apply. Induction on that
family leaves only intervals wholly inside the available region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

variable {X T : Type} [TopologicalSpace X] {O : Set X}
  {σ : ℝ → X} {τ : T → ℝ → X} {f : Filter T} {U V : Set ℝ}

private theorem split_cover {ι : Type} (p q : ι → ℝ)
    (hi : ∀ i, p i < q i) (hv : ∀ i, Icc (p i) (q i) ⊆ V)
    (hfix : ∀ t, EqOn σ (τ t) V)
    (hstep : ∀ a b, a < b → a ∈ V → b ∈ V → Icc a b ⊆ U →
      ∀ᶠ t in f, Switch O σ (τ t) a b) (s : Finset ι) :
    ∀ a b, a ∈ V → b ∈ V → Icc a b ⊆ U ∪ ⋃ i ∈ s, Ioo (p i) (q i) →
      ∀ᶠ t in f, Switch O σ (τ t) a b := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro a b ha hb h
    rcases lt_or_ge a b with hl | hl
    · exact hstep a b hl ha hb (by simpa using h)
    exact Eventually.of_forall fun _ ↦ .empty hl
  | @insert i s _ ih =>
    intro a b ha hb h
    have hrest {x} (hx : x ∈ Icc a b) (hh : x ∉ Ioo (p i) (q i)) :
        x ∈ U ∪ ⋃ j ∈ s, Ioo (p j) (q j) := by
      rcases h hx with hu | hu
      · exact Or.inl hu
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hu
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hh hxj).elim
      exact Or.inr (mem_iUnion₂.mpr ⟨j, hj, hxj⟩)
    by_cases hp : p i < b
    · by_cases hq : a < q i
      · have hl := ih a (p i) ha (hv i (left_mem_Icc.mpr (hi i).le))
          (fun x hx ↦ hrest ⟨hx.1, hx.2.trans hp.le⟩ (fun hh ↦ hx.2.not_gt hh.1))
        have hr := ih (q i) b (hv i (right_mem_Icc.mpr (hi i).le)) hb
          (fun x hx ↦ hrest ⟨hq.le.trans hx.1, hx.2⟩ (fun hh ↦ hx.1.not_gt hh.2))
        filter_upwards [hl, hr] with t h₁ h₂
        exact .split hp hq (hi i).le ((hfix t).mono (hv i)) h₁ h₂
      exact ih a b ha hb fun x hx ↦ hrest hx fun hh ↦ hq (hx.1.trans_lt hh.2)
    exact ih a b ha hb fun x hx ↦ hrest hx fun hh ↦ hp (hh.1.trans_le hx.2)

/-- Factor a small change whose active parameters are covered by
an open set of permissible intervals. -/
theorem switch_cover (hu : IsOpen U) (hv : IsOpen V) (h₀ : 0 ∈ V) (h₁ : 1 ∈ V)
    (hc : Icc (0 : ℝ) 1 ⊆ U ∪ V) (hfix : ∀ t, EqOn σ (τ t) V)
    (hstep : ∀ a b, a < b → a ∈ V → b ∈ V → Icc a b ⊆ U →
      ∀ᶠ t in f, Switch O σ (τ t) a b) :
    ∀ᶠ t in f, Switch O σ (τ t) 0 1 := by
  let K := Icc (0 : ℝ) 1 \ U
  have hK : IsCompact K := isCompact_Icc.diff hu
  have hs (x : K) : ∃ a b : ℝ, (x : ℝ) ∈ Ioo a b ∧ Icc a b ⊆ V := by
    have hx : (x : ℝ) ∈ V := (hc x.property.1).resolve_left x.property.2
    obtain ⟨a, b, _, h, hs⟩ := exists_Icc_mem_subset_of_mem_nhds (hv.mem_nhds hx)
    exact ⟨a, b, Icc_mem_nhds_iff.mp h, hs⟩
  choose p q hp hq using hs
  obtain ⟨s, hcov⟩ := hK.elim_finite_subcover (fun i : K ↦ Ioo (p i) (q i))
    (fun _ ↦ isOpen_Ioo) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hp _⟩
  refine split_cover p q (fun i ↦ (hp i).1.trans (hp i).2) hq hfix hstep s 0 1 h₀ h₁ ?_
  intro x hx
  exact or_iff_not_imp_left.mpr fun h ↦ hcov ⟨hx, h⟩

end TopologyByExample.FixedPointIndex.Panel
