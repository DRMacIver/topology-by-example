/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchCompatible

/-!
# Local conditions for the patch recursion

Each row coordinate acts as a regressive map. Its value together with
the point varies upper semicontinuously in the ordinary ordinal topology.
Each point also has a neighbourhood free of nontrivial edges of this map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

/-- No two distinct points of this set are linked by the given coordinate. -/
def Independent (F : Rows) (i : ℕ) (V : Set OmegaOne) : Prop :=
  ∀ y ∈ V, (F y).val i ∈ V → (F y).val i = y

theorem Independent.mono {F : Rows} {i : ℕ} {V W : Set OmegaOne}
    (h : Independent F i V) (hs : W ⊆ V) : Independent F i W :=
  fun y hy hz ↦ h y (hs hy) (hs hz)

/-- Upper semicontinuity at the apex, tested on the assigned patch. -/
def Upper (F : Rows) (a : OmegaOne) (U : Set OmegaOne) : Prop :=
  ∀ i, ∀ O : Set OmegaOne, IsOpen O → a ∈ O → (F a).val i ∈ O →
    ∀ᶠ y in 𝓝[U] a, (F y).val i ∈ O

/-- The conditions on a new patch at the current stage. -/
structure Valid (F : Rows) (K : OmegaOne → Set OmegaOne) (a : OmegaOne)
    (U : Set OmegaOne) : Prop where
  mem : a ∈ U
  bounded : U ⊆ Iic a
  compact : IsCompact U
  coherent : ∀ x < a, x ∈ U → 𝓝[U] x = 𝓝[K x] x
  upper : Upper F a U
  independent : ∀ i, ∃ V ∈ 𝓝[U] a, Independent F i V

/-- The patch must also contain a ladder from the guess whenever possible. -/
def Step (F : Rows) (D K : OmegaOne → Set OmegaOne) (a : OmegaOne) (U : Set OmegaOne) : Prop :=
  Valid F K a U ∧
    (Possible F a (D a) → ∃ L : Ladder a, range L.seq ⊆ D a ∧ range L.seq ⊆ U)

variable {F : Rows} {K K' D : OmegaOne → Set OmegaOne} {a : OmegaOne} {U : Set OmegaOne}

theorem Step.congr (he : ∀ b < a, K b = K' b) (h : Step F D K a U) :
    Step F D K' a U := by
  refine ⟨{ h.1 with coherent := ?_ }, h.2⟩
  intro b hb hbu
  rw [← he b hb]
  exact h.1.coherent b hb hbu

theorem singleton (F : Rows) (K : OmegaOne → Set OmegaOne) (a : OmegaOne) :
    Valid F K a {a} := by
  refine ⟨mem_singleton a, singleton_subset_iff.mpr (mem_Iic.mpr le_rfl),
    isCompact_singleton, ?_, ?_, ?_⟩
  · intro x hx h
    exact (hx.ne (mem_singleton_iff.mp h)).elim
  · intro i O _ _ h
    exact (eventually_mem_nhdsWithin).mono fun y hy ↦ (mem_singleton_iff.mp hy).symm ▸ h
  intro i
  refine ⟨_, self_mem_nhdsWithin, fun y hy hz ↦ ?_⟩
  exact (mem_singleton_iff.mp hz).trans (mem_singleton_iff.mp hy).symm

end TopologyByExample.OrdinalPatches.Construction
