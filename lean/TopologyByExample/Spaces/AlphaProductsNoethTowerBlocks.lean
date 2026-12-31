/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethTowerTraces
import all TopologyByExample.Theorems.ClosedBlockTests

/-!
# The closed blocks of the ordinal rows

Use the enlarged traces and all singletons as a closed subbasis.
Maximality off the endpoint keeps the complement of the endpoint
sequentially closed. Projecting the graph to its ordinal or Cantor
coordinates gives compact sets for both auxiliary tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NoethTower

/-- The ordinal rows and one endpoint. -/
def Point := Option Node

/-- The endpoint. -/
def apex : Point := none

/-- A node as a point in the space. -/
def cell (x : Node) : Point := some x

theorem cell_inj : Injective cell := fun _ _ h ↦ Option.some.inj h

theorem cell_ne (x : Node) : cell x ≠ apex := by
  intro h
  change some x = (none : Option Node) at h
  contradiction

theorem cases_point (z : Point) : z = apex ∨ ∃ x, z = cell x := by
  change Option Node at z
  cases z with
  | none => exact .inl rfl
  | some x => exact .inr ⟨x, rfl⟩

instance : Nonempty Point := ⟨apex⟩
instance : Infinite Point := Infinite.of_injective cell cell_inj

/-- The indices for the labelled and singleton blocks. -/
abbrev Index := Key ⊕ Point

/-- The closed subbasis. -/
def piece : Index → Set Point
  | .inl i => cell '' body i
  | .inr z => {z}

instance : TopologicalSpace Point := ClosedBlocks.topology piece

theorem presentation : ClosedBlocks.Presentation piece := by
  refine ⟨rfl, ?_⟩
  rintro (i | p) (j | q) hn
  · rw [piece, piece, ← image_inter cell_inj]
    exact (body_ad (fun h ↦ hn (congrArg Sum.inl h))).image _
  · exact (finite_singleton _).subset inter_subset_right
  · exact (finite_singleton _).subset inter_subset_left
  exact (finite_singleton _).subset inter_subset_left

instance : T1Space Point where
  t1 z := presentation.closed (.inr z)

instance : NoetherianSpace Point := presentation.noetherian

theorem body_countable (i : Key) : (body i).Countable :=
  (allowed_countable _).mono (body_allowed i)

theorem nodes_infinite {S : Set Point} (hs : S.Infinite) : (cell ⁻¹' S).Infinite := by
  intro hf
  refine hs (((hf.image cell).insert apex).subset ?_)
  intro z hz
  rcases cases_point z with rfl | ⟨x, rfl⟩
  · exact .inl rfl
  exact .inr ⟨x, hz, rfl⟩

theorem trace_infinite {S : Set Point} {i : Key} :
    (S ∩ piece (.inl i)).Infinite ↔ (cell ⁻¹' S ∩ body i).Infinite := by
  rw [piece, inter_comm (cell ⁻¹' S), inter_comm S, ← image_inter_preimage]
  exact ⟨Infinite.of_image cell, fun h ↦ h.image cell_inj.injOn⟩

/-- Every infinite set of nodes has an infinite trace on a block. -/
theorem hits {S : Set Point} (hs : S.Infinite) :
    ∃ i : Key, (cell ⁻¹' S ∩ body i).Infinite := by
  obtain ⟨p, a, hi⟩ := meets_trace (nodes_infinite hs)
  exact ⟨(p, a), hi.mono (inter_subset_inter Subset.rfl subset_union_left)⟩

theorem maximal : ClosedBlocks.MaximalOff piece apex := by
  intro S _ hs
  obtain ⟨i, hi⟩ := hits hs
  refine ⟨.inl i, ?_, trace_infinite.mpr hi⟩
  rintro ⟨x, -, he⟩
  exact cell_ne x he

theorem complement_seqClosed : IsSeqClosed ({apex}ᶜ : Set Point) :=
  presentation.complement_seqClosed maximal

/-- A compact subset of the auxiliary second-countable space. -/
theorem palette_compact (i : Key) : IsCompact (insert i.1.2 (paint '' body i)) := by
  have ht : Tendsto (paint ∘ (Subtype.val : body i → Node)) cofinite (𝓝 i.1.2) := by
    intro U hu
    have hf := body_limit i _ (continuous_snd.continuousAt hu)
    exact mem_cofinite.mpr ((hf.preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  rw [← Subtype.range_coe (s := body i), ← range_comp]
  exact ht.isCompact_insert_range_of_cofinite

/-- The auxiliary Cantor coordinates recover block membership. -/
theorem palette_iff (i : Key) (x : Node) :
    x ∈ body i ↔ paint x ∈ insert i.1.2 (paint '' body i) := by
  refine ⟨fun h ↦ .inr (mem_image_of_mem _ h), ?_⟩
  rintro (he | ⟨y, hy, he⟩)
  · exact .inr (.inr (.inr he))
  exact paint_inj he ▸ hy

/-- The trace on the anchors is compact in the ordinal topology. -/
theorem ordinal_compact (i : Key) : IsCompact (anchor ⁻¹' body i) := by
  let A := anchor ⁻¹' body i
  have ht : Tendsto (Subtype.val : A → OmegaOne) cofinite (𝓝 i.1.1) := by
    intro U hu
    have hf := body_limit i _ (continuous_fst.continuousAt hu)
    have hi : Injective (anchor ∘ (Subtype.val : A → OmegaOne)) :=
      anchor_inj.comp Subtype.val_injective
    exact mem_cofinite.mpr ((hf.preimage hi.injOn).subset fun z hz ↦ ⟨z.property, hz⟩)
  have h : i.1.1 ∈ A := .inr (.inl rfl)
  simpa only [Subtype.range_coe, insert_eq_of_mem h] using ht.isCompact_insert_range_of_cofinite

end TopologyByExample.Alpha.NoethTower
