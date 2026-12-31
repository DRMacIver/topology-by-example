/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Constructions
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.TypeStar

/-!
# Bisequential spaces and countable products

Michael's bisequentiality condition supplies a countably
generated filter between any converging ultrafilter and the
neighbourhood filter. It passes to induced topologies and
countable products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

/-- Every ultrafilter converging to x has a countably generated
subfilter still converging to x. -/
def Bisequential (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ u : Ultrafilter X, (u : Filter X) ≤ 𝓝 x →
    ∃ F : Filter X, F.IsCountablyGenerated ∧ (u : Filter X) ≤ F ∧ F ≤ 𝓝 x

namespace Bisequential

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Obtain decreasing members of the ultrafilter which shrink into
every neighbourhood of the limit. -/
theorem decreasing (h : Bisequential X) (x : X) (u : Ultrafilter X)
    (hu : (u : Filter X) ≤ 𝓝 x) :
    ∃ B : ℕ → Set X, (∀ n, B n ∈ u) ∧ Antitone B ∧
      ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
  obtain ⟨F, hf, he, ht⟩ := h _ _ hu
  obtain ⟨B, hb⟩ := F.exists_antitone_basis
  refine ⟨B, fun n ↦ he (hb.mem n), hb.antitone, ?_⟩
  intro V hv
  obtain ⟨n, -, hs⟩ := hb.toHasBasis.mem_iff.mp (ht hv)
  exact ⟨n, hs⟩

theorem first_countable [FirstCountableTopology X] : Bisequential X :=
  fun x _ hu ↦ ⟨𝓝 x, inferInstance, hu, le_rfl⟩

theorem inducing (h : Bisequential Y) {f : X → Y} (hf : IsInducing f) :
    Bisequential X := by
  intro x u hu
  obtain ⟨F, hc, ht, he⟩ := h (f x) (u.map f) ((hf.continuous.tendsto x).mono_left hu)
  rw [hf.nhds_eq_comap]
  exact ⟨comap f F, inferInstance, map_le_iff_le_comap.mp ht, comap_mono he⟩

theorem product {ι : Type*} [Countable ι] {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    (h : ∀ i, Bisequential (Z i)) : Bisequential (∀ i, Z i) := by
  intro x u hu
  choose F hc ht he using fun i ↦ h i (x i) (u.map fun y : ∀ j, Z j ↦ y i)
    (((continuous_apply i).tendsto x).mono_left hu)
  rw [nhds_pi]
  exact ⟨Filter.pi F, inferInstance, le_iInf fun i ↦ map_le_iff_le_comap.mp (ht i),
    iInf_mono fun i ↦ comap_mono (he i)⟩

end Bisequential

end TopologyByExample.BranchHedgehog
