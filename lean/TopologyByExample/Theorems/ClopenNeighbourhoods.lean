/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClopens
public import TopologyByExample.Theorems.SigmaDiscreteStars
public import TopologyByExample.Theorems.StarCoverBasics
public import TopologyByExample.Theorems.StarCoverFeeble
import Mathlib.Tactic.TypeStar

/-!
# Clopen neighbourhoods in σ-discrete spaces

A compact clopen neighbourhood which is a σ-discrete F-space in the zero-set
sense has only finitely many clopen sets. It therefore contains the smallest clopen neighbourhood
of each of its points, even when there are infinitely many clopen sets
in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty clopen subspace is a retract. -/
theorem clopen_retraction {H : Set X} (ho : IsClopen H) (hn : H.Nonempty) :
    ∃ r : X → H, Continuous r ∧ LeftInverse r Subtype.val := by
  classical
  let p : H := hn.to_subtype.some
  let r (y : X) : H := if hy : y ∈ H then ⟨y, hy⟩ else p
  have h : LeftInverse r (Subtype.val : H → X) := fun y ↦ dite_eq_left y.property
  refine ⟨r, ?_, h⟩
  rw [← continuousOn_univ, ← union_compl_self H,
    continuousOn_union_iff_of_isClosed ho.1 ho.2.isClosed_compl]
  exact ⟨continuousOn_iff_continuous_domRestrict.mpr
    (continuous_id.congr fun y ↦ (h y).symm), continuousOn_const.congr fun _ hy ↦ dite_eq_right hy⟩

/-- Disjoint cozero sets in a clopen subspace still have disjoint closures. -/
theorem FSpace.of_isClopen [FSpace X] {H : Set X} (ho : IsClopen H) (hn : H.Nonempty) :
    FSpace H := by
  obtain ⟨r, hr, h⟩ := clopen_retraction ho hn
  refine ⟨fun f g hd ↦ ?_⟩
  have hs (s : Set H) : closure s ⊆ (Subtype.val : H → X) ⁻¹' closure (r ⁻¹' s) := by
    refine Subset.trans (closure_mono ?_) (continuous_subtypeVal.closure_preimage_subset _)
    intro x hx
    exact show r x ∈ s by rw [h]; exact hx
  exact ((FSpace.out (f.comp ⟨r, hr⟩) (g.comp ⟨r, hr⟩) (hd.preimage r)).preimage
    (Subtype.val : H → X)).mono (hs _) (hs _)

namespace ZeroSetFSpace

/-- Pull disjoint cozero sets back along the retraction, then restrict the
separating zero sets to the section. -/
theorem of_isClopen [ZeroSetFSpace X] {H : Set X} (ho : IsClopen H) (hn : H.Nonempty) :
    ZeroSetFSpace H := by
  obtain ⟨r, hr, h⟩ := clopen_retraction ho hn
  constructor
  intro U V hu hv hd
  obtain ⟨A, B, ha, hb, hua, hvb, hd'⟩ :=
    out _ _ (hu.preimage hr) (hv.preimage hr) (hd.preimage r)
  refine ⟨Subtype.val ⁻¹' A, Subtype.val ⁻¹' B,
    ZeroSets.IsZeroSet.preimage continuous_subtypeVal ha,
    ZeroSets.IsZeroSet.preimage continuous_subtypeVal hb,
    fun x hx ↦ hua ?_, fun x hx ↦ hvb ?_, hd'.preimage _⟩
  · exact show r x ∈ U by rw [h]; exact hx
  · exact show r x ∈ V by rw [h]; exact hx

end ZeroSetFSpace

/-- One clopen neighbourhood with a finite clopen algebra gives a least
clopen neighbourhood of the point in the ambient space. -/
theorem isOpen_iInter_clopen_nhds_of_finite {H : Set X} (hf : {V : Set H | IsClopen V}.Finite)
    (ho : IsClopen H) {x : X} (hx : x ∈ H) :
    IsOpen (⋂ V : Set X, ⋂ (_ : IsClopen V ∧ x ∈ V), V) := by
  let p : H := ⟨x, hx⟩
  let S := {V : Set H | IsClopen V ∧ p ∈ V}
  have hs : S.Finite := hf.subset fun _ h ↦ h.1
  have hi : IsClopen (⋂ V ∈ S, V) := hs.isClopen_biInter fun _ h ↦ h.1
  convert ho.2.isOpenMap_subtypeVal _ hi.2 using 1
  ext y
  constructor
  · intro hy
    have hyH := mem_iInter₂.mp hy H ⟨ho, hx⟩
    refine ⟨⟨y, hyH⟩, mem_iInter₂.mpr fun V hV ↦ ?_, rfl⟩
    have hv : IsClopen (Subtype.val '' V : Set X) :=
      ⟨ho.1.isClosedMap_subtypeVal V hV.1.1, ho.2.isOpenMap_subtypeVal V hV.1.2⟩
    exact (Subtype.val_injective.mem_set_image).mp
      (mem_iInter₂.mp hy _ ⟨hv, p, hV.2, rfl⟩)
  · rintro ⟨z, hz, rfl⟩
    exact mem_iInter₂.mpr fun V hV ↦
      mem_iInter₂.mp hz (Subtype.val ⁻¹' V) ⟨hV.1.preimage continuous_subtypeVal, hV.2⟩

namespace ZeroSetFSpace

variable [SigmaDiscreteSpace X]

/-- A compact subspace which is itself an F-space in the zero-set sense
has only finitely many clopen subsets. -/
theorem finite_clopens_of_isCompact {H : Set X} (hc : IsCompact H)
    [ZeroSetFSpace H] : {V : Set H | IsClopen V}.Finite := by
  have : SigmaDiscreteSpace H := SigmaDiscreteSpace.of_injective continuous_subtypeVal
    Subtype.val_injective
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have hs : StarCover.StronglyStarCompact H := StarCover.StronglyStarCompact.of_compact
  have := hs.starCompact.pseudocompact
  exact hs.functionallyCountable_of_sigmaDiscrete.finite_clopens_of_zeroSetF

/-- The intersection of all the clopen neighbourhoods of a point is open
if just one of them is compact. -/
theorem isOpen_iInter_clopen_nhds_of_subspace {H : Set X} [ZeroSetFSpace H] (hc : IsCompact H)
    (ho : IsClopen H) {x : X} (hx : x ∈ H) :
    IsOpen (⋂ V : Set X, ⋂ (_ : IsClopen V ∧ x ∈ V), V) :=
  isOpen_iInter_clopen_nhds_of_finite (finite_clopens_of_isCompact hc) ho hx

/-- An ambient zero-set F-space has a least clopen neighbourhood at a
point with a compact clopen neighbourhood. -/
theorem isOpen_iInter_clopen_nhds [ZeroSetFSpace X] {H : Set X} (hc : IsCompact H)
    (ho : IsClopen H) {x : X} (hx : x ∈ H) :
    IsOpen (⋂ V : Set X, ⋂ (_ : IsClopen V ∧ x ∈ V), V) := by
  have := of_isClopen ho ⟨x, hx⟩
  exact isOpen_iInter_clopen_nhds_of_subspace hc ho hx

end ZeroSetFSpace

end TopologyByExample
