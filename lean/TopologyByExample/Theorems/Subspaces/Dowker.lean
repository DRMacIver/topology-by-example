/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import Mathlib.Topology.GDelta.Basic

/-!
# Two inclusions from the Dow–van Mill construction

The lift of a regular T₀ P-space is an embedding into the nonprincipal ultrafilters.
Adding all principal points gives the intermediate space in which the copy is closed.
In particular, Rudin's Dowker space is a closed nowhere dense subspace of the
extremally disconnected Dowker space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Subspaces

open OpenProblems.Solutions.TbeOp0265

variable (R : Type*) [TopologicalSpace R]

/-- The ultrafilter lift is an embedding since the clopen sets are traces of open sets. -/
theorem pSpace_embedding [T3Space R] [PSpace R] : IsEmbedding (emb R) := by
  refine IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦
    le_antisymm (map_le_iff_le_comap.mp (continuous_emb R).continuousAt) ?_)
  intro U hu
  obtain ⟨C, hc, hx, hsub⟩ := PSpace.exists_isClopen_subset hu
  obtain ⟨V, W, hv, -, hd, hi, hj⟩ := exists_separating_open R hc
  refine mem_comap.mpr ⟨V, hv.mem_nhds (hi x hx), fun y hy ↦ hsub ?_⟩
  exact by_contra fun h ↦ disjoint_left.mp hd hy (hj y h)

private theorem open_principals (D : Type*) :
    IsOpen (range (pure : D → Ultrafilter D)) := by
  rw [← biUnion_of_singleton (range pure)]
  exact isOpen_biUnion fun _ ⟨d, hd⟩ ↦ hd ▸ isOpen_singleton_pure d

/-- The lifted points avoid every principal ultrafilter. -/
theorem pSpace_nowhereDense : IsNowhereDense (range (emb R)) := by
  apply IsNowhereDense.mono _ (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨open_principals (Stone R × ℕ), denseRange_pure⟩).2
  rintro _ ⟨x, rfl⟩ ⟨d, hd⟩
  exact emb_ne_pure R x d hd.symm

/-- The copy in the intermediate space is closed and nowhere dense. -/
theorem pSpace_intermediate [T3Space R] [PSpace R] :
    IsClosedEmbedding (iota R) ∧ IsNowhereDense (range (iota R)) := by
  let P : Set (EDSpace R) := Subtype.val ⁻¹' range (pure : Stone R × ℕ → Ultrafilter (Stone R × ℕ))
  have he : range (iota R) = Pᶜ := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩ ⟨d, hd⟩
      exact emb_ne_pure R x d hd.symm
    · intro h
      obtain ⟨x, hx⟩ := eq_iota_of_not_pure R y fun ⟨d, hd⟩ ↦ h ⟨d, hd.symm⟩
      exact ⟨x, hx.symm⟩
  have ho : IsOpen P := (open_principals _).preimage continuous_subtypeVal
  have hd : Dense P := by
    intro x
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact closure_mono (show range pure ⊆ Subtype.val '' P by
      rintro _ ⟨d, rfl⟩
      exact ⟨⟨pure d, Or.inl ⟨d, rfl⟩⟩, ⟨d, rfl⟩, rfl⟩) (denseRange_pure x.val)
  obtain ⟨hc, hn⟩ := isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hd⟩
  rw [← he] at hc hn
  exact ⟨⟨IsEmbedding.of_comp (continuous_iota R) continuous_subtypeVal
    (pSpace_embedding R), hc⟩, hn⟩

/-- Rudin's Dowker space in the Dow–van Mill Dowker space. -/
theorem rudin_in_dowVanMill :
    ∃ f : RudinDowker.Space → OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker,
      IsClosedEmbedding f ∧ IsNowhereDense (range f) :=
  ⟨iota _, pSpace_intermediate _⟩

end TopologyByExample.Subspaces
