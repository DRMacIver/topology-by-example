/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.LocalOrderHomology
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Homology of compact spaces locally without circles

Add one member of a finite open cover at a time. The overlap is itself
without circles, so its positive homology vanishes. Mayer–Vietoris then
preserves both torsion-freeness and vanishing above degree one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CurveHomology

variable {X : Type*} [TopologicalSpace X]

/-- The two integral homology conclusions used in the dimension theorem. -/
@[expose] def Conclusion (X : Type*) [TopologicalSpace X] : Prop :=
  TorsionFreeHomologySpace X ∧ ∀ n : ℕ, Subsingleton (SingularHomology ℤ X (n + 2))

private theorem homeo {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : Conclusion Y) : Conclusion X :=
  ⟨(Homeomorph.torsionFreeHomologySpace_iff e).mpr h.1, fun n ↦ by
    have := h.2 n
    exact (Homeomorph.singularHomologyEquiv ℤ e (n + 2)).injective.subsingleton⟩

variable [T2Space X]

private theorem curve_free (h : NoSimpleClosedCurve X) : Conclusion X :=
  ⟨h.torsionFreeHomology, fun n ↦ h.subsingleton_singularHomology ℤ (n + 1)⟩

private theorem union {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (huv : U ∪ V = univ)
    (hU : Conclusion U) (hV : NoSimpleClosedCurve V) : Conclusion X := by
  have hi : NoSimpleClosedCurve (U ∩ V : Set X) := by
    have hs : U ∩ V ⊆ V := inter_subset_right
    let i : C(↥(U ∩ V), V) := ⟨_, continuous_inclusion hs⟩
    exact fun f hf ↦ hV (i.comp f) ((Set.inclusion_injective hs).comp hf)
  refine ⟨LocalOrderHomology.union hu hv huv hU.1 hV.torsionFreeHomology
    (hi.subsingleton_singularHomology ℤ), fun n ↦ ?_⟩
  have hzero (x : SingularHomology ℤ X (n + 2)) : x = 0 := by
    obtain ⟨y, rfl⟩ := (mayerVietoris_exact_right ℤ hu hv huv (n + 1) x).mp
      ((hi.subsingleton_singularHomology ℤ n).elim _ _)
    have h : y = 0 := Prod.ext ((hU.2 n).elim _ _)
      ((hV.subsingleton_singularHomology ℤ (n + 1)).elim _ _)
    rw [h, map_zero]
  exact ⟨fun a b ↦ (hzero a).trans (hzero b).symm⟩

private theorem add_open {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hU : Conclusion U) (hV : NoSimpleClosedCurve V) : Conclusion (U ∪ V : Set X) := by
  let i : (U ∪ V : Set X) → X := Subtype.val
  have hi : IsEmbedding i := IsEmbedding.subtypeVal
  have eu := hi.homeomorphOfSubsetRange (s := U)
    (by rw [show range i = U ∪ V from Subtype.range_val]; exact subset_union_left)
  have ev := hi.homeomorphOfSubsetRange (s := V)
    (by rw [show range i = U ∪ V from Subtype.range_val]; exact subset_union_right)
  exact union (hu.preimage hi.continuous) (hv.preimage hi.continuous)
    (by rw [← preimage_union]; exact eq_univ_of_forall fun x ↦ x.property)
    (homeo eu hU) (fun f hf ↦ hV (ev.toContinuousMap.comp f) (ev.injective.comp hf))

private theorem finite_cover {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hn : ∀ i, NoSimpleClosedCurve (U i)) (s : Finset ι) :
    Conclusion (⋃ i ∈ s, U i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [show (⋃ i ∈ (∅ : Finset ι), U i) = ∅ from by ext x; simp]
    exact curve_free fun f _ ↦ (f 1).property
  | @insert i s _ ih =>
    rw [Finset.set_biUnion_insert, union_comm]
    exact add_open (isOpen_biUnion fun j _ ↦ ho j) (ho i) ih (hn i)

/-- A compact Hausdorff space locally without circles has torsion-free
integral homology and zero homology in all degrees above one. -/
theorem of_local [CompactSpace X] (h : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U) :
    Conclusion X := by
  choose U hu hn using h
  let V (x : X) := interior (U x)
  have hv (x : X) : NoSimpleClosedCurve (V x) := by
    let i : C(↥(V x), ↥(U x)) := ⟨_, continuous_inclusion interior_subset⟩
    exact fun f hf ↦ hn x (i.comp f) ((Set.inclusion_injective interior_subset).comp hf)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V (fun _ ↦ isOpen_interior)
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  have hf := finite_cover V (fun _ ↦ isOpen_interior) hv s
  rw [univ_subset_iff.mp hs] at hf
  exact homeo (Homeomorph.Set.univ X).symm hf

end TopologyByExample.CurveHomology
