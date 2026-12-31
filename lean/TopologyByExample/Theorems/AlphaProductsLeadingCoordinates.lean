/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingTransfer
public import TopologyByExample.Theorems.CpFan
import Mathlib.Topology.Piecewise

/-!
# Reading the neighbourhood filter in arbitrary powers of leading-index groups

Send each downward step to a fixed nonroot label. Then a neighbourhood
of the root avoiding this label permits only upward steps and staying
put. The resulting continuous label map recovers the full neighbourhood
filter, even after taking arbitrary powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {I : Type*}

/-- A downward step gets a fixed nonroot label. -/
noncomputable def marked (x : Group e) : Group e → X := by
  classical
  exact (basic x univ).piecewise (label x) (fun _ ↦ (e 0).val)

omit [TopologicalSpace X] [T1Space X] in
theorem marked_self (x : Group e) : marked x x = r := by
  classical
  unfold marked
  rw [piecewise_eq_of_mem _ _ _ (self_mem x univ), label_self]

theorem marked_continuous (x : Group e) : Continuous (marked x) := by
  classical
  unfold marked
  exact continuous_piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp (basic_clopen x univ_mem)])
    (label_continuous x).continuousOn continuousOn_const

/-- The inverse images of root neighbourhoods are a local base. -/
theorem marked_nhds (x : Group e) : 𝓝 x = comap (marked x) (𝓝 (marked x x)) := by
  classical
  refine le_antisymm (tendsto_iff_comap.mp ((marked_continuous x).tendsto x)) ?_
  rw [marked_self]
  intro V hv
  obtain ⟨U, hu, hs⟩ := basic_inside hv
  have hm : ({(e 0).val}ᶜ : Set X) ∈ 𝓝 r :=
    isClosed_singleton.isOpen_compl.mem_nhds (e 0).property.symm
  refine mem_comap.mpr ⟨_, inter_mem hu hm, fun y hy ↦ hs (positive_subset x U ?_)⟩
  change marked x y ∈ U ∩ _ at hy
  by_cases h : y ∈ basic x univ
  · rw [marked, piecewise_eq_of_mem _ _ _ h] at hy
    exact ⟨h, hy.1⟩
  rw [marked, piecewise_eq_of_notMem _ _ _ h] at hy
  exact (hy.2 rfl).elim

/-- At any fixed point in the power a single continuous map to the
corresponding power of labels induces the entire neighbourhood filter. -/
theorem power_coordinates (x : I → Group e) :
    ∃ f : (I → Group e) → (I → X), Continuous f ∧ f x = (fun _ ↦ r) ∧
      𝓝 x = comap f (𝓝 (f x)) := by
  let f := Pi.map fun i ↦ marked (x i)
  refine ⟨f, continuous_pi fun i ↦ (marked_continuous (x i)).comp (continuous_apply i),
    funext fun i ↦ marked_self (x i), ?_⟩
  rw [nhds_pi, nhds_pi, ← Filter.pi_comap]
  exact congrArg Filter.pi (funext fun i ↦ marked_nhds (x i))

/-- Four α-properties transfer to arbitrary powers. -/
theorem power_alpha {k : Kind} (hk : k ≠ .half) (h : Space k (I → X))
    (e : ℕ ≃ {x : X // x ≠ r}) : Space k (I → Group e) := by
  refine of_local_coordinate hk h fun x ↦ ?_
  obtain ⟨f, hf, _, he⟩ := power_coordinates x
  refine ⟨f, hf, fun _ ↦ univ, antitone_const, fun _ ↦ univ_mem, fun V hv ↦ ?_⟩
  rw [he] at hv
  obtain ⟨U, hu, hs⟩ := mem_comap.mp hv
  exact ⟨0, U, hu, inter_subset_right.trans hs⟩

/-- The same maps transfer both countable fan tightness properties. -/
theorem power_fan {k : CoverGames.Size} (h : FanTightness k (I → X))
    (e : ℕ ≃ {x : X // x ≠ r}) : FanTightness k (I → Group e) := by
  constructor
  intro x S hS
  obtain ⟨f, hf, _, he⟩ := power_coordinates x
  have ht (n : ℕ) : f x ∈ closure (f '' S n) :=
    mem_closure_image hf.continuousAt (hS n)
  obtain ⟨B, hb, hk, hx⟩ := h.out (f x) _ ht
  choose g hg hg' using fun n (y : B n) ↦ hb n y.property
  refine ⟨fun n ↦ range (g n), fun n ↦ range_subset_iff.mpr (hg n),
    fun n ↦ CoverGames.Size.allows_range (hk n) _, mem_closure_iff_nhds.mpr fun V hv ↦ ?_⟩
  rw [he] at hv
  obtain ⟨U, hu, hUV⟩ := mem_comap.mp hv
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx U hu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
  exact ⟨g n ⟨y, hn⟩, hUV (by rw [mem_preimage, hg']; exact hy),
    mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩

end TopologyByExample.Alpha.Leading
