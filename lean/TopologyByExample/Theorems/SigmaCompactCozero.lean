/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactCozero
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.SigmaDiscreteStars
public import TopologyByExample.Theorems.FunctionallyCountableScattered
import TopologyByExample.Theorems.StarCoverBasics
import TopologyByExample.Spaces.StoneCechNaturals
import all TopologyByExample.Theorems.AbelianClopens
import all TopologyByExample.Theorems.CozeroComponents
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# Cozero sets tested on σ-compact neighbourhoods

In a core-compact F-space with σ-compact neighbourhoods a nonclosed cozero
set produces a continuous surjection from a σ-compact subspace onto βℕ.
Either σ-discreteness or scatteredness rules this out. The same obstruction
works in compactly coherent spaces using a compact subspace. In both cases
the resulting closedness of cozero sets gives open components, and under
star-Lindelöfness it implies functional countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The compact pieces of a σ-discrete space have countable real images. -/
theorem FunctionallyCountable.of_sigmaCompact_sigmaDiscrete
    [SigmaCompactSpace X] [SigmaDiscreteSpace X] : FunctionallyCountable X := by
  refine of_cover (compactCovering X) (fun n ↦ ?_) (fun x ↦ mem_iUnion.mp ?_)
  · have : CompactSpace (compactCovering X n) :=
      isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
    have : SigmaDiscreteSpace (compactCovering X n) :=
      SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
    exact StarCover.StronglyStarCompact.of_compact.functionallyCountable_of_sigmaDiscrete
  rw [iUnion_compactCovering]
  exact mem_univ x

namespace FSpace

open AbelianClopens

/-- On a σ-compact neighbourhood, countably many clopens suffice to cut
out the complement of a quasicomponent. -/
theorem openComponents_of_locallySigmaCompact_closed_cozero [hl : LocallySigmaCompactSpace X]
    (h : ∀ U : Set X, IsCozero U → IsClosed U) : LocalHomotopy.OpenComponents X := by
  refine LocalHomotopy.components_iff.mpr fun x ↦ open_component ?_
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨T, ht, K, hk, he⟩ := hl.out y
  choose C hc hm hs using fun n ↦ clopen_trace h x (hk n)
  have hcl : IsClosed (⋃₀ range C) := h _ (isCozero_sUnion (countable_range _)
    (forall_mem_range.mpr fun n ↦ clopen_zero (hc n).compl))
  have hny : y ∉ ⋃₀ range C := by
    intro hmem
    obtain ⟨_, ⟨n, rfl⟩, hcy⟩ := mem_sUnion.mp hmem
    exact hy _ (hc n).compl (hm n) hcy
  refine mem_of_superset (inter_mem ht (hcl.isOpen_compl.mem_nhds hny)) fun z hz ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset hz.1)
  exact by_contra fun hne ↦ hz.2 (mem_sUnion.mpr ⟨_, mem_range_self n, hs n ⟨hn, hne⟩⟩)

variable [FSpace X]

/-- Either compact tests suffice, or a σ-compact neighbourhood catches
every value of a map on a closed subspace. -/
theorem sigmaCompact_surjection_of_not_closed
    (hl : CompactlyCoherentSpace X ∨ CoreCompactSpace X ∧ LocallySigmaCompactSpace X)
    {C : Set X} (hc : IsCozero C) (hn : ¬ IsClosed C) :
    ∃ L : Set X, IsSigmaCompact L ∧ ∃ f : L → Ultrafilter ℕ, Continuous f ∧
      Function.Surjective f := by
  rcases hl with h | ⟨h, hl⟩
  · obtain ⟨S, hk, hs⟩ := surjection_of_not_closed hc hn
    exact ⟨S, hk.isSigmaCompact, hs⟩
  obtain ⟨x, hx, hx'⟩ := not_subset.mp (mt isClosed_of_closure_subset hn)
  obtain ⟨T, ht, K, hk, he⟩ := hl.out x
  obtain ⟨S, hS, q, hq, hs⟩ := surjection_in_nhds_of_coreCompact hc hx hx' ht
  have hL : IsSigmaCompact (T ∩ S) :=
    ⟨fun n ↦ K n ∩ S, fun n ↦ (hk n).inter_right hS, by rw [← iUnion_inter, he]⟩
  let j : ↥(T ∩ S) → S := Set.inclusion inter_subset_right
  refine ⟨_, hL, q ∘ j, hq.comp (IsEmbedding.inclusion inter_subset_right).continuous, fun p ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := hs p
  exact ⟨⟨z.val, hz, z.property⟩, he⟩

/-- A countable union of compact σ-discrete or scattered pieces cannot
map continuously onto the nonscattered compact Hausdorff space βℕ. -/
theorem closed_of_sigmaDiscrete_or_scattered
    (hl : CompactlyCoherentSpace X ∨ CoreCompactSpace X ∧ LocallySigmaCompactSpace X)
    (hd : SigmaDiscreteSpace X ∨ ScatteredSpace X) {C : Set X} (hc : IsCozero C) :
    IsClosed C := by
  by_contra hn
  obtain ⟨L, hk, f, hf, hs⟩ := sigmaCompact_surjection_of_not_closed hl hc hn
  have : SigmaCompactSpace L := isSigmaCompact_iff_sigmaCompactSpace.mp hk
  have hfc : FunctionallyCountable L := by
    rcases hd with h | h
    · have : SigmaDiscreteSpace L :=
        SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
      exact FunctionallyCountable.of_sigmaCompact_sigmaDiscrete
    have : ScatteredSpace L :=
      ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
    exact FunctionallyCountable.of_sigmaCompact_scattered
  exact StoneCechNaturals.not_scatteredSpace (hfc.image hf hs).scattered

/-- Closed cozero sets give basic disconnectedness. -/
theorem basicallyDisconnected_of_sigmaDiscrete_or_scattered
    (hl : CompactlyCoherentSpace X ∨ CoreCompactSpace X ∧ LocallySigmaCompactSpace X)
    (hd : SigmaDiscreteSpace X ∨ ScatteredSpace X) : BasicallyDisconnectedSpace X := by
  constructor
  intro C hc
  rw [(closed_of_sigmaDiscrete_or_scattered hl hd hc).closure_eq]
  exact hc.isOpen

/-- Under either compactness hypothesis closed cozero sets imply open components. -/
theorem openComponents_of_sigmaDiscrete_or_scattered
    (hl : CompactlyCoherentSpace X ∨ CoreCompactSpace X ∧ LocallySigmaCompactSpace X)
    (hd : SigmaDiscreteSpace X ∨ ScatteredSpace X) : LocalHomotopy.OpenComponents X := by
  have hc := fun (U : Set X) (hu : IsCozero U) ↦ closed_of_sigmaDiscrete_or_scattered hl hd hu
  rcases hl with h | ⟨-, h⟩
  · exact openComponents_of_closed_cozero hc
  exact openComponents_of_locallySigmaCompact_closed_cozero hc

/-- A star-Lindelöf selection leaves only countably many nonempty real fibres. -/
theorem functionallyCountable_of_sigmaDiscrete_or_scattered_starLindelof
    (hl : CompactlyCoherentSpace X ∨ CoreCompactSpace X ∧ LocallySigmaCompactSpace X)
    (hd : SigmaDiscreteSpace X ∨ ScatteredSpace X) (hs : StarCover.StarLindelof X) :
    FunctionallyCountable X :=
  FunctionallyCountable.of_closed_cozero_starLindelof
    (fun _ ↦ closed_of_sigmaDiscrete_or_scattered hl hd) hs

end FSpace

end TopologyByExample
