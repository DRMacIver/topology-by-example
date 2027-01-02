/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Static
public import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Passing static rules to open subspaces

An embedding preserves obstructions. When its range is open, every
row converging to a point in that range is almost contained in it, so
obstructions also reflect. In particular a topological sum intersects
the global timing spectra of its summands.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.Timing

open Choice

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  {x : X} {P : Set ℕ → Prop}

/-- A successful rule is inherited by every embedded subspace. -/
theorem static_of_embedding (hp : P univ) (hf : IsEmbedding f) (h : Static (f x) P) :
    Static x P := by
  refine (Choice.static_iff hp).mpr fun s hs _ ↦ ?_
  have ht : Rows (f x) (fun n ↦ f '' s n) := fun n ↦
    ⟨(hs n).1.image f, (hs n).2.1.image hf.injective.injOn, (hs n).2.2.map hf.continuous⟩
  obtain ⟨H, ⟨A, ha, hm⟩, hh⟩ := hits h ht
  refine ⟨H, ⟨_, ha.trace hf, fun i hi ↦ ?_⟩, hh⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, he⟩ := hm i hi
  exact ⟨z, hz, he⟩

/-- Restriction to an open neighbourhood does not change a timing rule. -/
theorem static_open_iff (hp : P univ) (hf : IsOpenEmbedding f) :
    Static (f x) P ↔ Static x P := by
  refine ⟨static_of_embedding hp hf.toIsEmbedding, fun h ↦ ?_⟩
  refine (Choice.static_iff hp).mpr fun s hs _ ↦ ?_
  have ht : Rows x (fun n ↦ f ⁻¹' s n) := by
    intro n
    refine ⟨(hs n).1.preimage hf.injective, fun h ↦ ?_, (hs n).2.2.trace hf.toIsEmbedding⟩
    have hm := (hs n).2.2 _ (hf.isOpen_range.mem_nhds (mem_range_self x))
    apply (hs n).2.1
    apply (hm.union (h.image f)).subset
    intro y hy
    by_cases hm : y ∈ range f
    · obtain ⟨z, rfl⟩ := hm
      exact .inr ⟨z, hy, rfl⟩
    exact .inl ⟨hy, hm⟩
  obtain ⟨H, ⟨A, ha, hm⟩, hh⟩ := hits h ht
  refine ⟨H, ⟨_, ha.map hf.continuous, fun i hi ↦ ?_⟩, hh⟩
  obtain ⟨z, hz, he⟩ := hm i hi
  exact ⟨f z, hz, mem_image_of_mem f he⟩

/-- A rule succeeds on a topological sum precisely when it succeeds
on all summands. -/
theorem static_sum {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] (hp : P univ) :
    (∀ z : Σ i, Z i, Static z P) ↔ ∀ i, ∀ z : Z i, Static z P := by
  constructor
  · intro h i z
    exact (static_open_iff hp IsOpenEmbedding.sigmaMk).mp (h ⟨i, z⟩)
  rintro h ⟨i, z⟩
  exact (static_open_iff hp IsOpenEmbedding.sigmaMk).mpr (h i z)

end TopologyByExample.Alpha.Timing
