/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.UniformSpace.Compact
import Mathlib.Tactic.TypeStar

/-!
# Compact sets of countable outer character

Countable type asks for a cofinal family of compact sets with countably
generated neighbourhood filters. The existence of a single nonempty member
of such a family also makes sense on spaces without any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Every compact subset is contained in a compact set of countable outer character. -/
def CountableTypeSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ K : Set X, IsCompact K → ∃ L : Set X, K ⊆ L ∧ IsCompact L ∧ (𝓝ˢ L).IsCountablyGenerated

/-- Some nonempty compact subset has countable outer character. -/
def HasCompactSetOfCountableCharacter (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ K : Set X, K.Nonempty ∧ IsCompact K ∧ (𝓝ˢ K).IsCountablyGenerated

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CountableTypeSpace

/-- In a compact space we can use the whole space. -/
theorem of_compact [CompactSpace X] : CountableTypeSpace X := by
  intro K _
  exact ⟨univ, subset_univ _, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩

/-- In a pseudometrizable space every compact set has countable outer character. -/
theorem of_pseudoMetrizable [PseudoMetrizableSpace X] : CountableTypeSpace X := by
  let : UniformSpace X := pseudoMetrizableSpaceUniformity X
  have : (uniformity X).IsCountablyGenerated :=
    pseudoMetrizableSpaceUniformity_countably_generated X
  obtain ⟨U, hu⟩ := (uniformity X).exists_antitone_basis
  intro K hk
  exact ⟨K, Subset.rfl, hk, (hk.nhdsSet_basis_uniformity hu.toHasBasis).isCountablyGenerated⟩

/-- Finite unions of elements of a countable base give a countable outer base
at every compact set. -/
theorem of_secondCountable [SecondCountableTopology X] : CountableTypeSpace X := by
  classical
  intro K hk
  let B := countableBasis X
  let V (s : Finset B) : Set X := ⋃ b ∈ s, (b : Set X)
  have : Countable B := (countable_countableBasis X).to_subtype
  have hb : (𝓝ˢ K).HasBasis (fun s ↦ K ⊆ V s) V := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, hu, hku, huw⟩ := mem_nhdsSet_iff_exists.mp hw
      let I := {b : B // (b : Set X) ⊆ U}
      have hcov : K ⊆ ⋃ b : I, (b.val : Set X) := by
        intro x hx
        obtain ⟨A, ha, hxA, hs⟩ :=
          (isBasis_countableBasis X).exists_subset_of_mem_open (hku hx) hu
        exact mem_iUnion.mpr ⟨⟨⟨A, ha⟩, hs⟩, hxA⟩
      obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (fun b : I ↦
        isOpen_of_mem_countableBasis b.val.property) hcov
      refine ⟨s.image Subtype.val, hs.trans ?_, ?_⟩
      · exact iUnion₂_subset fun b h ↦ subset_biUnion_of_mem (Finset.mem_image_of_mem _ h)
      · refine iUnion₂_subset fun b h ↦ ?_
        obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp h
        exact a.property.trans huw
    · rintro ⟨s, hs, ht⟩
      have hv : IsOpen (V s) :=
        isOpen_biUnion fun b _ ↦ isOpen_of_mem_countableBasis b.property
      exact mem_of_superset (hv.mem_nhdsSet.mpr hs) ht
  exact ⟨K, Subset.rfl, hk, hb.isCountablyGenerated⟩

/-- A continuous open map preserving compact covers sends countable type to countable type. -/
theorem image (h : CountableTypeSpace X) {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f)
    (hl : ∀ K : Set Y, IsCompact K → ∃ L : Set X, IsCompact L ∧ K ⊆ f '' L) :
    CountableTypeSpace Y := by
  intro K hk
  obtain ⟨L, hL, hs⟩ := hl K hk
  obtain ⟨M, ht, hm, hb⟩ := h L hL
  refine ⟨_, hs.trans (image_mono ht), hm.image hc, ?_⟩
  rw [← ho.map_nhdsSet_eq hc]
  infer_instance

/-- The compact-covering condition holds if the map has a continuous right inverse. -/
theorem retract (h : CountableTypeSpace X) {f : X → Y} {g : Y → X}
    (hc : Continuous f) (ho : IsOpenMap f) (hg : Continuous g) (he : Function.RightInverse g f) :
    CountableTypeSpace Y :=
  h.image hc ho fun _ hk ↦ ⟨_, hk.image hg, fun y hy ↦
    ⟨_, mem_image_of_mem g hy, he y⟩⟩

/-- Countable type pulls back along proper maps, in particular along closed embeddings. -/
theorem preimage (h : CountableTypeSpace Y) {f : X → Y} (hf : IsProperMap f) :
    CountableTypeSpace X := by
  intro K hk
  obtain ⟨L, hs, hl, hb⟩ := h _ (hk.image hf.continuous)
  refine ⟨_, image_subset_iff.mp hs, hf.isCompact_preimage hl, ?_⟩
  rw [← hf.isClosedMap.comap_nhdsSet_eq hf.continuous]
  infer_instance

/-- Countable type is a topological property. -/
theorem invariant (e : X ≃ₜ Y) : CountableTypeSpace X ↔ CountableTypeSpace Y :=
  ⟨fun h ↦ h.retract e.continuous e.isOpenMap e.symm.continuous e.apply_symm_apply,
   fun h ↦ h.retract e.symm.continuous e.symm.isOpenMap e.continuous e.symm_apply_apply⟩

end CountableTypeSpace

namespace HasCompactSetOfCountableCharacter

/-- The existence property entails nonemptiness, including when no separation axiom holds. -/
theorem nonempty (h : HasCompactSetOfCountableCharacter X) : Nonempty X := by
  obtain ⟨_, ⟨x, -⟩, -⟩ := h
  exact ⟨x⟩

/-- A nonempty compact open set supplies a witness. -/
theorem of_compact_open {K : Set X} (hn : K.Nonempty) (hk : IsCompact K) (ho : IsOpen K) :
    HasCompactSetOfCountableCharacter X :=
  ⟨K, hn, hk, by rw [ho.nhdsSet_eq]; infer_instance⟩

/-- The image of the witness under a continuous open map works even without surjectivity. -/
theorem image (h : HasCompactSetOfCountableCharacter X) {f : X → Y}
    (hc : Continuous f) (ho : IsOpenMap f) : HasCompactSetOfCountableCharacter Y := by
  obtain ⟨K, hn, hk, hb⟩ := h
  refine ⟨_, hn.image f, hk.image hc, ?_⟩
  rw [← ho.map_nhdsSet_eq hc]
  infer_instance

/-- Proper surjections lift compact witnesses of countable outer character. -/
theorem preimage (h : HasCompactSetOfCountableCharacter Y) {f : X → Y}
    (hf : IsProperMap f) (hs : Function.Surjective f) : HasCompactSetOfCountableCharacter X := by
  obtain ⟨K, ⟨y, hy⟩, hk, hb⟩ := h
  obtain ⟨x, rfl⟩ := hs y
  refine ⟨_, ⟨x, hy⟩, hf.isCompact_preimage hk, ?_⟩
  rw [← hf.isClosedMap.comap_nhdsSet_eq hf.continuous]
  infer_instance

/-- Homeomorphisms preserve the existence of a nonempty compact set of countable character. -/
theorem invariant (e : X ≃ₜ Y) :
    HasCompactSetOfCountableCharacter X ↔ HasCompactSetOfCountableCharacter Y :=
  ⟨fun h ↦ h.image e.continuous e.isOpenMap, fun h ↦ h.image e.symm.continuous e.symm.isOpenMap⟩

end HasCompactSetOfCountableCharacter
end TopologyByExample
