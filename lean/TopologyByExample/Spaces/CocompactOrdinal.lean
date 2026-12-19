/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# The cocompact topology on the countable ordinals

The extensions of the identity over the one-point compactification give
the cocompact topology. Bounded sets keep their ordinary topology, and
unbounded sets cannot be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.CocompactOrdinal

/-- The countable ordinals, with the cocompact topology. -/
def Space := OmegaOne

/-- Forget the cocompact topology. -/
def ord (x : Space) : OmegaOne := x

/-- Equip an ordinal with the cocompact topology. -/
def mk (x : OmegaOne) : Space := x

/-- Map the point at infinity to an arbitrary ordinal. -/
def extend (x : Space) (z : OnePoint OmegaOne) : Space := z.elim x mk

/-- The final topology for all extensions of the identity. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x, IsOpen (extend x ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hU hV x := (hU x).inter (hV x)
  isOpen_sUnion S hS x := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ hS U hU x

/-- The ordinal zero is a point of this space. -/
theorem nonempty : Nonempty Space := ⟨mk ⊥⟩

private theorem continuous_extend (x : Space) : Continuous (extend x) :=
  continuous_def.mpr fun _ h ↦ h x

/-- Each compact subset for the ordinary topology is closed in the cocompact topology. -/
theorem closed_of_compact {C : Set OmegaOne} (hc : IsCompact C) :
    IsClosed (ord ⁻¹' C) := by
  rw [← isOpen_compl_iff]
  intro x
  refine OnePoint.isOpen_def.mpr ⟨fun _ ↦ ?_, hc.isClosed.isOpen_compl⟩
  change IsCompact Cᶜᶜ
  rwa [compl_compl]

/-- A proper closed subset must be compact in the ordinary topology. -/
theorem compact_of_closed {A : Set Space} (ha : IsClosed A) {x : Space} (hx : x ∉ A) :
    IsCompact (mk ⁻¹' A) :=
  ((OnePoint.isClosed_iff_of_notMem (s := extend x ⁻¹' A) hx).mp
    (ha.preimage (continuous_extend x))).2

/-- The extensions use compact Hausdorff domains, so their final topology
is compactly generated. -/
theorem generated : CompactlyGeneratedSpace Space := by
  refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ ?_
  rw [← isOpen_compl_iff]
  intro x
  exact (ha _ (extend x) (continuous_extend x)).isOpen_compl

private theorem ordinary_limit {u : ℕ → Space} {x : Space} (hu : Tendsto u atTop (𝓝 x)) :
    Tendsto (ord ∘ u) atTop (𝓝 (ord x)) := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range (ord ∘ u))
  refine tendsto_nhds.mpr fun V hv hx ↦ ?_
  have hc := closed_of_compact ((OmegaOne.isCompact_Iic b).inter_right hv.isClosed_compl)
  filter_upwards [hu (hc.isOpen_compl.mem_nhds (fun h ↦ h.2 hx))] with n hn
  exact by_contra fun h ↦ hn ⟨hb (mem_range_self n), h⟩

/-- A sequence lives in a bounded initial segment and retains its ordinary limits. -/
theorem unique : UniqueSequentialLimitsSpace Space :=
  ⟨fun ha hb ↦ congrArg mk (tendsto_nhds_unique (ordinary_limit ha) (ordinary_limit hb))⟩

private theorem bounded_test (K : Set Space) [T2Space K] [Nontrivial K] :
    ∃ C : Set OmegaOne, IsCompact C ∧ ∀ z : K, ord z ∈ C := by
  obtain ⟨x, y, hne⟩ := exists_pair_ne K
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨U', hu', rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V', hv', rfl⟩ := isOpen_induced_iff.mp hv
  refine ⟨_, (compact_of_closed hu'.isClosed_compl (x := x) (not_not.mpr hx)).union
    (compact_of_closed hv'.isClosed_compl (x := y) (not_not.mpr hy)), fun z ↦ ?_⟩
  exact or_iff_not_imp_left.mpr fun h ↦ disjoint_left.mp hd (not_not.mp h)

/-- All Hausdorff subspaces are bounded, so they fail to detect a missing limit of a tail. -/
theorem not_three : ¬CompactTests.KThree Space := by
  intro h
  have hc : IsClosed (ord ⁻¹' (Iic (⊥ : OmegaOne))ᶜ) := by
    refine h.out _ fun K _ ht ↦ ?_
    rcases subsingleton_or_nontrivial K with hs | hn
    · exact Set.Subsingleton.isClosed (fun _ _ _ _ ↦ Subsingleton.elim _ _)
    obtain ⟨C, hC, hK⟩ := bounded_test K
    have hv := closed_of_compact (hC.inter_right (OmegaOne.isOpen_Iic ⊥).isClosed_compl)
    convert hv.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ K)) using 1
    ext z
    exact ⟨fun hz ↦ ⟨hK z, hz⟩, fun hz ↦ hz.2⟩
  have hi : IsCompact (Iic (⊥ : OmegaOne))ᶜ :=
    compact_of_closed hc (x := mk ⊥) (fun h ↦ h (mem_Iic.mpr (le_refl (⊥ : OmegaOne))))
  exact OmegaOne.not_compactSpace ⟨by
    simpa only [union_compl_self] using (OmegaOne.isCompact_Iic ⊥).union hi⟩

end TopologyByExample.CocompactOrdinal
