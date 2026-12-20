/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotControl
public import Mathlib.Topology.UniformSpace.CompactConvergence
import Mathlib.Tactic.TypeStar

/-!
# Compact-open neighbourhoods of maps into the Hilbert cube

For maps with compact domain we can measure closeness using finitely many
coordinates in the target, uniformly over the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Uniformity

namespace TopologyByExample.Unknot

private theorem uniformity_close : (𝓤 Cube).HasBasis
    (fun b : Finset ℕ × ℝ ↦ 0 < b.2) (fun b ↦ {p | Close b.1 b.2 p.1 p.2}) := by
  rw [← nhdsSet_diagonal_eq_uniformity]
  constructor
  intro W
  constructor
  · intro hW
    obtain ⟨U, ho, hd, hu⟩ := mem_nhdsSet_iff_exists.mp hW
    obtain ⟨D, ε, hε, h⟩ := close_of_diagonal ho fun _ ↦ hd rfl
    exact ⟨(D, ε), hε, fun p hp ↦ hu (h p.1 p.2 hp)⟩
  · rintro ⟨⟨D, ε⟩, hε, h⟩
    apply mem_of_superset _ h
    apply (isOpen_close continuous_fst continuous_snd _ _).mem_nhdsSet.mpr
    rintro ⟨x, y⟩ (he : x = y)
    exact he ▸ Close.refl D hε x

variable {K : Type*} [TopologicalSpace K] [CompactSpace K]

/-- A basis of the compact-open topology for maps to the Hilbert cube. -/
theorem nhds_close (f : C(K, Cube)) : (𝓝 f).HasBasis
    (fun b : Finset ℕ × ℝ ↦ 0 < b.2) (fun b ↦ {g | ∀ x, Close b.1 b.2 (g x) (f x)}) :=
  nhds_basis_uniformity uniformity_close.compactConvergenceUniformity_of_compact

theorem mem_nhds_close {f : C(K, Cube)} {D : Finset ℕ} {δ : ℝ} (hδ : 0 < δ) :
    {g : C(K, Cube) | ∀ x, Close D δ (g x) (f x)} ∈ 𝓝 f :=
  (nhds_close f).mem_of_mem (i := (D, δ)) hδ

theorem exists_close_of_nhds {f : C(K, Cube)} {V : Set C(K, Cube)} (hV : V ∈ 𝓝 f) :
    ∃ D : Finset ℕ, ∃ δ : ℝ, 0 < δ ∧ ∀ g : C(K, Cube),
      (∀ x, Close D δ (g x) (f x)) → g ∈ V := by
  obtain ⟨⟨D, δ⟩, hδ, h⟩ := (nhds_close f).mem_iff.mp hV
  exact ⟨D, δ, hδ, fun _ hg ↦ h hg⟩

end TopologyByExample.Unknot
