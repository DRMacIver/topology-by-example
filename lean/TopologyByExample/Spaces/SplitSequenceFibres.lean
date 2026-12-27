/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceTopology
public import Mathlib.Topology.Maps.Basic

/-!
# The cells are clopen copies of the fibre

The inclusion of each fibre is an open and closed embedding. A tail
beyond its level misses the whole fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Topology

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem site_continuous (u : X × ℕ) : Continuous (site (M := M) u) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1 u

theorem site_injective (u : X × ℕ) : Function.Injective (site (M := M) u) :=
  fun _ _ h ↦ (Space.site.inj h).2

theorem site_preimage {u v : X × ℕ} (h : u ≠ v) (B : Set F) :
    site (M := M) u ⁻¹' (site v '' B) = ∅ := by
  ext a
  simp [mem_image, Ne.symm h]

theorem site_open (u : X × ℕ) : IsOpenMap (site (M := M) u) := by
  intro B hb
  rw [isOpen_iff]
  refine ⟨fun v ↦ ?_, ?_, ?_⟩
  · by_cases h : v = u
    · subst v
      rwa [preimage_image_eq _ (M.site_injective u)]
    rw [M.site_preimage h]
    exact isOpen_empty
  · rintro _ ⟨_, _, he⟩
    cases he
  rintro _ ⟨_, _, he⟩
  cases he

theorem site_closed (u : X × ℕ) : IsClosedMap (site (M := M) u) := by
  intro B hb
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨fun v ↦ ?_, fun x _ ↦ ⟨u.2 + 1, ?_⟩, fun d _ ↦ ⟨u.2 + 1, ?_⟩⟩
  · rw [preimage_compl]
    by_cases h : v = u
    · subst v
      rw [preimage_image_eq _ (M.site_injective u)]
      exact hb.isOpen_compl
    rw [M.site_preimage h, compl_empty]
    exact isOpen_univ
  · rintro _ hp ⟨a, _, rfl⟩
    exact Nat.not_succ_le_self _ (site_row.mp hp).2
  rintro _ hp ⟨a, _, rfl⟩
  exact Nat.not_succ_le_self _ (site_ray.mp hp).2.1

theorem site_embedding (u : X × ℕ) : IsOpenEmbedding (site (M := M) u) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap
    (M.site_continuous u) (M.site_injective u) (M.site_open u)

theorem site_clopen (u : X × ℕ) : IsClopen (range (site (M := M) u)) := by
  rw [← image_univ]
  exact ⟨M.site_closed u _ isClosed_univ, M.site_open u _ isOpen_univ⟩

end TopologyByExample.SplitSequences.Data
