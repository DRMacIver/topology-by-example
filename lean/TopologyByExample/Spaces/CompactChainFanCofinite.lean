/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactChainFanCover
public import TopologyByExample.Spaces.CompactChainFanConnected
public import TopologyByExample.Spaces.CompactChainFanLimits
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The fan of chains of cofinite blocks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactChainFan

open Fan

variable {B : Type*} [TopologicalSpace B] [T1Space B] {e : Ends B}

/-- A diagonal choice of an omitted block in each ray defeats any countable basis. -/
theorem not_firstCountable : ¬ FirstCountableTopology (Fan e) := by
  intro _
  obtain ⟨U, hu⟩ := (𝓝 (tip : Fan e)).exists_antitone_basis
  have h (i : ℕ) : ∃ n, block e i n e.L ∈ U i := by
    obtain ⟨V, hs, ho, ht⟩ := mem_nhds_iff.mp (hu.mem i)
    obtain ⟨N, hn⟩ := ho.2 ht i
    exact ⟨N, hs (hn N le_rfl e.L)⟩
  choose N hn using h
  let P := fun i n ↦ n = N i
  have hc := closed_region (P := P) e (fun i ↦ ⟨N i+1, fun _ h ↦ ne_of_gt h⟩)
  obtain ⟨k, _, hk⟩ := hu.toHasBasis.mem_iff.mp
    (hc.isOpen_compl.mem_nhds (tip_not_region e P))
  exact hk (hn k) (block_region (P := P) rfl e.L)

/-- Mark 0 and 1 in each cofinite block. -/
def cofiniteEnds : Ends (_root_.CofiniteTopology ℕ) :=
  ⟨_root_.CofiniteTopology.of 0, _root_.CofiniteTopology.of 1,
    _root_.CofiniteTopology.of.injective.ne (by decide)⟩

instance cofinite_locallyConnected : LocallyConnectedSpace (Fan cofiniteEnds) := by
  have := CofiniteNat.locallyConnectedSpace
  infer_instance

/-- A sequence of distinct elements of the first block converges to both endpoints. -/
theorem cofinite_not_unique : ¬ UniqueSequentialLimitsSpace (Fan cofiniteEnds) := by
  intro h
  have ht (x : _root_.CofiniteTopology ℕ) :=
    ((continuous_block cofiniteEnds 0 0).tendsto x).comp
      (CofiniteNat.tendsto_of_injective _root_.CofiniteTopology.of.injective x)
  exact cofiniteEnds.ne (block_injective _ _ _ (h.eq_of_tendsto
    (ht cofiniteEnds.L) (ht cofiniteEnds.R)))

/-- In the first block, every point except the right endpoint has the block
as a neighbourhood. -/
theorem first_block_mem (e : Ends B) (i : ℕ) (x : {x : B // x ≠ e.R}) :
    range (block e i 0) ∈ 𝓝 (pt i 0 x) := by
  let P := fun j n ↦ j ≠ i ∨ n ≠ 0
  have hc := closed_tip_region e P
  have hx : pt i 0 x ∉ insert tip (region e P) := by
    rintro (h | h)
    · cases h
    rcases pt_region_cases h with h | ⟨_,n,he,_⟩
    · simp [P] at h
    omega
  refine mem_of_superset (hc.isOpen_compl.mem_nhds hx) ?_
  rintro (_ | ⟨j,n,y⟩) h
  · exact (h (mem_insert _ _)).elim
  have hp : ¬ P j n := fun hn ↦ h (.inr (pt_region hn y))
  simp only [P, not_or, not_not] at hp
  obtain ⟨rfl, rfl⟩ := hp
  exact ⟨y.val, block_pt _ _ y⟩

/-- Any regular open neighbourhood of a point of the first block contains
its left endpoint. -/
theorem cofinite_not_semiregular : ¬ SemiregularSpace (Fan cofiniteEnds) := by
  intro _
  let a := block cofiniteEnds 0 0 cofiniteEnds.L
  let b := block cofiniteEnds 0 0 cofiniteEnds.R
  have hb : b ∈ ({a} : Set (Fan cofiniteEnds))ᶜ :=
    (block_injective cofiniteEnds 0 0).ne cofiniteEnds.ne.symm
  obtain ⟨V, hv, h, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    hb isOpen_compl_singleton
  have ho := (show IsRegularOpen V from hv).isOpen
  have hc : range (block cofiniteEnds 0 0) ⊆ closure V := by
    rintro _ ⟨y, rfl⟩
    apply mem_closure_iff.mpr
    intro T ht hy
    obtain ⟨z, hz, hz'⟩ := CofiniteNat.nonempty_inter (ht.1 0 0) (ho.1 0 0)
      ⟨y, hy⟩ ⟨cofiniteEnds.R, h⟩
    exact ⟨_, hz, hz'⟩
  have ha : range (block cofiniteEnds 0 0) ∈ 𝓝 a := by
    simpa only [a, block_left] using first_block_mem cofiniteEnds 0 (left cofiniteEnds)
  have hm : a ∈ interior (closure V) := mem_interior_iff_mem_nhds.mpr (mem_of_superset ha hc)
  rw [show interior (closure V) = V from hv] at hm
  exact hs hm rfl

instance cofinite_coherent : CoherentSpace (_root_.CofiniteTopology ℕ) :=
  ⟨fun _ _ _ _ _ _ ↦ CofiniteNat.isCompact _⟩

end TopologyByExample.CompactChainFan
