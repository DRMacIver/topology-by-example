/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Countable closed partitions of locally connected spaces

Suppose every closed subspace is Baire. Remove the interiors of the parts of a
countable closed partition. If the closed remainder is nonempty, one part has
nonempty relative interior in it. Choose a connected open set meeting the
remainder only in that part. In this open set all other parts are clopen, hence
empty. The open set must lie in the first part, contrary to meeting the remainder.
Thus every part is clopen, so on a connected space the partition is trivial.

Closed subspaces of locally compact well-filtered spaces are Baire by local
compactness and quasi-sobriety. The same partition argument also applies to
Čech-complete spaces and to countably compact regular spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BaireClosedPartitions

open RadialMore

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]

/-- In a locally connected space all of whose closed subspaces are Baire,
every countable closed partition consists of clopen sets. -/
theorem clopen (hb : ∀ C : Set X, IsClosed C → BaireSpace C)
    (f : X → ℕ) (hf : ∀ n, IsClosed {x | f x = n}) :
    ∀ n, IsClopen {x | f x = n} := by
  let F (i : ℕ) := {x | f x = i}
  let R := (⋃ i, interior (F i))ᶜ
  have hr : IsClosed R := (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have good (z : X) (hz : z ∉ R) : z ∈ interior (F (f z)) := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (notMem_compl_iff.mp hz)
    have he : f z = j := interior_subset hj
    rwa [he]
  suffices h : ¬R.Nonempty by
    intro n
    refine ⟨hf n, isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_⟩
    exact ⟨_, interior_subset, isOpen_interior,
      (show f z = n from hz) ▸ good z (fun hmem ↦ h ⟨z, hmem⟩)⟩
  intro hne
  have : Nonempty R := hne.to_subtype
  have := hb R hr
  let A (i : ℕ) := (Subtype.val : R → X) ⁻¹' F i
  have hc (i : ℕ) : IsClosed (A i) := (hf i).preimage continuous_subtypeVal
  have hcov : ⋃ i, A i = univ :=
    eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨f y.val, rfl⟩
  obtain ⟨i, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp (isOpen_interior : IsOpen (interior (A i)))
  have hyU : y.val ∈ U := he.symm.subset hy
  obtain ⟨V, hVU, hv, hyV, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace X) y.val U (ho.mem_nhds hyU)
  have hpart (w : X) (hw : w ∈ V) (hR : w ∈ R) : f w = i := by
    have hu : (⟨w, hR⟩ : R) ∈ (Subtype.val : R → X) ⁻¹' U := hVU hw
    exact interior_subset (he.subset hu)
  have hsub : V ⊆ F i := by
    intro z hz
    by_contra hzi
    have split : V ⊆ (F (f z))ᶜ ∪ interior (F (f z)) := by
      intro w hw
      by_cases hwz : f w = f z
      · right
        rw [← hwz]
        exact good w fun hR ↦ hzi (hwz.symm.trans (hpart w hw hR))
      exact Or.inl hwz
    have hyz : y.val ∈ (F (f z))ᶜ :=
      fun h ↦ hzi ((show f y.val = f z from h).symm.trans (hpart _ hyV y.property))
    have hdis := hconn.isPreconnected.subset_left_of_subset_union
      (hf (f z)).isOpen_compl isOpen_interior (disjoint_compl_left.mono_right interior_subset)
      split ⟨y.val, hyV, hyz⟩
    exact hdis hz rfl
  exact y.property (mem_iUnion.mpr ⟨i, interior_maximal hsub hv hyV⟩)

variable [PreconnectedSpace X]

/-- A connected, locally connected space is σ-connected if every closed
subspace is Baire. -/
theorem sigma (hb : ∀ C : Set X, IsClosed C → BaireSpace C) : SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have huniv := (clopen hb f hf (f y)).eq_univ ⟨y, rfl⟩
  exact huniv.symm.subset (mem_univ x)

/-- Local compactness and well-filteredness give the closed-subspace Baire
property via quasi-sobriety. -/
theorem wellFiltered [LocallyCompactSpace X] [WellFilteredSpace X] : SigmaConnected X := by
  have := quasiSober_of_wellFiltered_of_locallyCompact (X := X)
  apply sigma
  intro C hC
  have := hC.locallyCompactSpace
  have := hC.isClosedEmbedding_subtypeVal.quasiSober
  have := SatF.wellFilteredSpace_of_quasiSober (X := C)
  exact baireSpace_of_locallyCompact_of_wellFiltered

/-- Closed subspaces of a Čech-complete space remain Čech-complete and are Baire. -/
theorem cech [CechCompleteSpace X] : SigmaConnected X := by
  apply sigma
  intro C hC
  have := CechCompleteSpace.of_closedEmbedding hC.isClosedEmbedding_subtypeVal
  have := StronglyChoquetSpace.cech (X := C)
  exact StronglyChoquetSpace.baire

/-- Regularity and countable compactness make all closed subspaces Baire. -/
theorem countablyCompact [CountablyCompactSpace X] [RegularSpace X] : SigmaConnected X := by
  apply sigma
  intro C hC
  have := isCountablyCompact_iff_countablyCompactSpace.mp hC.isCountablyCompact
  exact baireSpace_of_countablyCompactSpace_of_regularSpace

end TopologyByExample.BaireClosedPartitions
