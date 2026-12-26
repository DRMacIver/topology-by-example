/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterLift
public import TopologyByExample.Operators.DuplicateTransfers
import all TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.FiniteLeafExtension
import Mathlib.Tactic.TypeStar

/-!
# Compact witnesses on duplicates and private extensions

The finite-exception lemma handles arbitrary bases, including spaces
in which finite sets need not be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace AlexandroffDuplicate

private theorem finite_exceptions (x : X) (W : Set (AlexandroffDuplicate X))
    (ho : IsOpen W) (hs : fst ⁻¹' {x} ⊆ W) : ∃ U ∈ 𝓝 x, (fst ⁻¹' U \ W).Finite := by
  obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block ho (hs (show inner x ∈ fst ⁻¹' {x} from rfl))
  refine ⟨U, hu.mem_nhds hx, (hf.image outer).subset fun y hy ↦ ?_⟩
  exact Classical.byContradiction fun hn ↦ hy.2 (hb ⟨hy.1, hn⟩)

/-- Countable type is unchanged by the Alexandroff duplicate. -/
theorem countableType_iff :
    CountableTypeSpace (AlexandroffDuplicate X) ↔ CountableTypeSpace X :=
  ⟨fun h ↦ h.preimage closedInnerEmbedding.isProperMap,
    fun h ↦ h.preimage_finite_exceptions continuous_fst (fun _ ↦ compact_preimage)
      finite_exceptions⟩

/-- Pointwise countable type is unchanged by the Alexandroff duplicate. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (AlexandroffDuplicate X) ↔ PointwiseCountableType X :=
  ⟨fun h ↦ h.preimage closedInnerEmbedding.isProperMap,
    fun h ↦ h.preimage_finite_exceptions continuous_fst (fun _ ↦ compact_preimage)
      finite_exceptions⟩

/-- An outer point supplies a nonempty compact open set precisely for a nonempty base. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (AlexandroffDuplicate X) ↔ ¬ IsEmpty X := by
  rw [not_isEmpty_iff]
  refine ⟨fun h ↦ h.nonempty.map fst, ?_⟩
  rintro ⟨x⟩
  exact .of_compact_open (singleton_nonempty _) isCompact_singleton (isOpen_singleton_outer x)

end AlexandroffDuplicate

namespace FiniteLeafExtension

private theorem finite_exceptions (x : X) (W : Set (FiniteLeafExtension X))
    (ho : IsOpen W) (hs : proj ⁻¹' {x} ⊆ W) : ∃ U ∈ 𝓝 x, (proj ⁻¹' U \ W).Finite := by
  obtain ⟨U, F, hu, hx, hf, hb⟩ := ho x (hs (show base x ∈ proj ⁻¹' {x} from rfl))
  refine ⟨U, hu.mem_nhds hx, (hf.image leaf).subset fun y hy ↦ ?_⟩
  exact Classical.byContradiction fun hn ↦ hy.2 (hb ⟨hy.1, hn⟩)

/-- Private sequence extensions preserve and reflect countable type. -/
theorem countableType_iff : CountableTypeSpace (FiniteLeafExtension X) ↔ CountableTypeSpace X :=
  ⟨fun h ↦ h.preimage embedding.isProperMap,
    fun h ↦ h.preimage_finite_exceptions continuous_proj (fun _ ↦ compact_expand)
      finite_exceptions⟩

/-- Private sequence extensions preserve and reflect pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (FiniteLeafExtension X) ↔ PointwiseCountableType X :=
  ⟨fun h ↦ h.preimage embedding.isProperMap,
    fun h ↦ h.preimage_finite_exceptions continuous_proj (fun _ ↦ compact_expand)
      finite_exceptions⟩

/-- A leaf supplies a nonempty compact open set precisely for a nonempty base. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (FiniteLeafExtension X) ↔ ¬ IsEmpty X := by
  rw [not_isEmpty_iff]
  refine ⟨fun h ↦ h.nonempty.map proj, ?_⟩
  rintro ⟨x⟩
  exact .of_compact_open (singleton_nonempty _) isCompact_singleton (clopen_leaf (x, 0)).2

end FiniteLeafExtension

namespace PrivateExtension

private theorem compact_preimage (K : Set X) (hk : IsCompact K) : IsCompact (proj ⁻¹' K) := by
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨s, hs⟩ := (hk.image embedding.continuous).elim_finite_subcover U ho
    ((image_subset_iff.mpr fun _ h ↦ h).trans hc)
  exact ⟨s, fun y hy ↦ expand_subset (isOpen_biUnion fun i _ ↦ ho i)
    (show y ∈ expand _ from hs ⟨proj y, hy, rfl⟩)⟩

private theorem finite_exceptions (x : X) (W : Set (PrivateExtension X))
    (ho : IsOpen W) (hs : proj ⁻¹' {x} ⊆ W) : ∃ U ∈ 𝓝 x, (proj ⁻¹' U \ W).Finite := by
  refine ⟨base ⁻¹' W, ho.1.mem_nhds (hs (show base x ∈ proj ⁻¹' {x} from rfl)), ?_⟩
  exact finite_empty.subset fun _ hy ↦ (hy.2 (expand_subset ho hy.1)).elim

/-- Private extensions preserve and reflect countable type. -/
theorem countableType_iff : CountableTypeSpace (PrivateExtension X) ↔ CountableTypeSpace X :=
  ⟨fun h ↦ h.preimage embedding.isProperMap,
    fun h ↦ h.preimage_finite_exceptions continuous_proj compact_preimage finite_exceptions⟩

/-- Private extensions preserve and reflect pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (PrivateExtension X) ↔ PointwiseCountableType X :=
  ⟨fun h ↦ h.preimage embedding.isProperMap,
    fun h ↦ h.preimage_finite_exceptions continuous_proj compact_preimage finite_exceptions⟩

/-- A private leaf supplies a nonempty compact open set precisely for a nonempty base. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (PrivateExtension X) ↔ ¬ IsEmpty X := by
  rw [not_isEmpty_iff]
  refine ⟨fun h ↦ h.nonempty.map proj, ?_⟩
  rintro ⟨x⟩
  exact .of_compact_open (singleton_nonempty _) isCompact_singleton (open_leaf x false)

end PrivateExtension

end TopologyByExample
