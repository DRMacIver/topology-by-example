/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Connectors

/-!
# A line chart at every point

Supply one real chart at each centre. The remaining open subspace is covered
by two compact open circles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The space obtained by adjoining the compact open union of the two circles. -/
def Space := Carrier X T.leaf

instance : TopologicalSpace (Space T) := TopologicalSpace.mkOfNhds (atlas (supply T).atCentre)

/-- The copy of the scattered space. -/
def embed (x : X) : Space T := hub x

/-- The circle carrying all half blocks. -/
def blocks (v : Loop) : Space T := north v

/-- The circle carrying all junctions. -/
def bridges (v : Loop) : Space T := south v

theorem nhds_eq (y : Space T) : 𝓝 y = atlas (supply T).atCentre y :=
  ChartAt.nhds_eq (charted T) y

theorem line_charts : LocalModels.Charts (Space T) ℝ := ChartAt.charts (charted T)

theorem open_blocks : IsOpenEmbedding (blocks T) := by
  refine ChartAt.embed north_injective fun v ↦ ?_
  rw [nhds_eq]
  exact north_chart _ v

theorem open_bridges : IsOpenEmbedding (bridges T) := by
  refine ChartAt.embed south_injective fun v ↦ ?_
  rw [nhds_eq]
  exact south_chart _ v

instance nonempty : Nonempty (Space T) := ⟨blocks T 0⟩

theorem complement :
    (range (embed T))ᶜ = range (blocks T) ∪ range (bridges T) := by
  ext y
  constructor
  · intro hy
    change Carrier X T.leaf at y
    rcases y with x | (v | u)
    · exact (hy ⟨x, rfl⟩).elim
    · exact Or.inl ⟨v, rfl⟩
    exact Or.inr ⟨u.val, south_free u.property⟩
  rintro (⟨v, rfl⟩ | ⟨v, rfl⟩) ⟨x, h⟩
  · cases h
  change hub x = (south v : Carrier X T.leaf) at h
  unfold south at h
  split at h <;> cases h

theorem compact_complement : IsCompact (range (embed T))ᶜ := by
  have := Circles.compact
  rw [complement]
  exact (isCompact_range (open_blocks T).continuous).union
    (isCompact_range (open_bridges T).continuous)

theorem closed_centres : IsClosed (range (embed T)) := by
  rw [← isOpen_compl_iff, complement]
  exact (open_blocks T).isOpen_range.union (open_bridges T).isOpen_range

variable [TopologicalSpace X]

/-- The supplied basis is the original neighbourhood basis. -/
def Realizes (T : Layout X) : Prop :=
  ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (T.K x)

theorem embedding (h : Realizes T) : IsClosedEmbedding (embed T) := by
  let : TopologicalSpace (Carrier X T.leaf) := instTopologicalSpaceSpace T
  exact ⟨(supply T).embedding (fits T) (nhds_eq T) h, closed_centres T⟩

end TopologyByExample.HalfLineBridges
