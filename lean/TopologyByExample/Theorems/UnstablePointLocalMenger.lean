/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointMenger
public import TopologyByExample.Theorems.UnstablePointComponents
import TopologyByExample.Theorems.FreeSelectionWords
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Removing a point with locally Menger complement

A Menger neighbourhood of each point of the puncture suffices for
the instantaneous deformation criterion. A small push sends the missing
point into a clopen part of the puncture covered by countably many
Menger sets. This part contains all sufficiently close points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- For a cover by Lindelöf neighbourhoods of a paracompact space,
each point lies in a clopen set covered by countably many members.
Take one component of the intersection graph of a locally finite refinement. -/
theorem clopen_subcover_of_lindelof_nhds {Y : Type*} [TopologicalSpace Y]
    [ParacompactSpace Y] (K : Y → Set Y) (hn : ∀ y, K y ∈ 𝓝 y)
    (hl : ∀ y, IsLindelof (K y)) (y : Y) :
    ∃ P : Set Y, IsClopen P ∧ y ∈ P ∧ ∃ J : Set Y, J.Countable ∧ P ⊆ ⋃ i ∈ J, K i := by
  have hu : ⋃ i, interior (K i) = univ :=
    eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨i, mem_interior_iff_mem_nhds.mpr (hn i)⟩
  obtain ⟨V, ho, hc, hf, hs⟩ := precise_refinement (fun i ↦ interior (K i))
    (fun _ ↦ isOpen_interior) hu
  have hsub (i) : V i ⊆ K i := (hs i).trans interior_subset
  choose U hU hfin using hf
  let star (i : Y) := {j | (V j ∩ V i).Nonempty}
  have hcount (i) : (star i).Countable := by
    obtain ⟨A, ha, -, hA⟩ := (hl i).elim_nhds_subcover U fun x _ ↦ hU x
    refine (ha.biUnion (t := fun x _ ↦ {j | (V j ∩ U x).Nonempty})
      fun x _ ↦ (hfin x).countable).mono ?_
    rintro j ⟨z, hzj, hzi⟩
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp (hA (hsub i hzi))
    exact mem_iUnion₂.mpr ⟨x, hx, z, hzj, hzx⟩
  obtain ⟨r, hr⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ y))
  let step (S : Set Y) := ⋃ i ∈ S, star i
  let A (n : ℕ) := step^[n] {r}
  have hstep (n) : A (n + 1) = step (A n) := Function.iterate_succ_apply' _ _ _
  have hA (n) : (A n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih =>
      rw [hstep]
      exact ih.biUnion fun i _ ↦ hcount i
  let J := ⋃ n, A n
  let P := ⋃ i ∈ J, V i
  have hclosed : IsClosed P := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ z))
    refine ⟨V j, fun w hw hp ↦ hz ?_, ho j, hj⟩
    obtain ⟨i, hi, hwi⟩ := mem_iUnion₂.mp hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp hi
    refine mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨n + 1, ?_⟩, hj⟩
    rw [hstep]
    exact mem_iUnion₂.mpr ⟨i, hn, w, hw, hwi⟩
  exact ⟨P, ⟨hclosed, isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i⟩,
    mem_iUnion₂.mpr ⟨r, mem_iUnion.mpr ⟨0, rfl⟩, hr⟩, J, countable_iUnion hA,
    iUnion₂_mono fun i _ ↦ hsub i⟩

namespace UnstablePoint

open CoverGames

variable {X : Type*} [MetricSpace X] {a : X}

private theorem menger_insert_image {Y : Type*} [TopologicalSpace Y] (y : Y)
    {K : Y → Set Y} (hn : ∀ i, K i ∈ 𝓝 i) (hw : ∀ i, Wins .point .fin .sequence (K i))
    (f : Y → X) (hf : Continuous f) {J : Set Y} (hc : J.Countable) (a : X) :
    Wins .point .fin .sequence (↥(insert a (f '' (⋃ i ∈ J, K i)))) := by
  let _ : Countable J := hc.to_subtype
  let A := insert a (f '' (⋃ i ∈ J, K i))
  let D (i : Option J) := K (i.elim y Subtype.val)
  let g : ∀ i : Option J, D i → A
    | none => fun _ ↦ ⟨a, mem_insert _ _⟩
    | some i => fun x ↦ ⟨f x, mem_insert_of_mem _
        (mem_image_of_mem f (mem_iUnion₂.mpr ⟨i, i.property, x.property⟩))⟩
  refine point_selection_of_iUnion_range g ?_ ?_ (fun _ ↦ hw _)
  · rintro (_ | i)
    · exact continuous_const
    exact (hf.comp continuous_subtypeVal).subtype_mk _
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  rcases x.property with hx | ⟨z, hz, he⟩
  · exact ⟨none, ⟨y, mem_of_mem_nhds (hn y)⟩, Subtype.ext hx.symm⟩
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz
  exact ⟨some ⟨i, hi⟩, ⟨z, hzi⟩, Subtype.ext he⟩

/-- If the puncture is locally Menger, arbitrarily small deformations
give a Menger neighbourhood of the point itself. -/
theorem SmallPushes.menger_nhds (h : SmallPushes a)
    (hl : ∀ y : ↥({a}ᶜ : Set X), ∃ K ∈ 𝓝 y, Wins .point .fin .sequence (↥K)) :
    ∃ K ∈ 𝓝 a, Wins .point .fin .sequence (↥K) := by
  choose K hn hw using hl
  obtain ⟨g, -, hg⟩ := h.pathReturn
  obtain ⟨P, hp, ha, J, hj, hs⟩ := clopen_subcover_of_lindelof_nhds K hn
    (fun i ↦ isLindelof_iff_lindelofSpace.mpr (menger_lindelof (hw i))) (g a)
  refine ⟨_, ?_, menger_insert_image (g a) hn hw Subtype.val continuous_subtypeVal hj a⟩
  refine Filter.mem_of_superset (g.continuous.continuousAt (hp.isOpen.mem_nhds ha)) ?_
  intro x hx
  by_cases hxa : x = a
  · exact Or.inl hxa
  let y : ↥({a}ᶜ : Set X) := ⟨x, hxa⟩
  let p := (hg y).somePath
  have he : p ⁻¹' P = univ := by
    refine (hp.preimage p.continuous).eq_univ ⟨1, ?_⟩
    change p 1 ∈ P
    rw [p.target]
    exact hx
  have hy : p 0 ∈ P := he.symm.subset (mem_univ 0)
  rw [p.source] at hy
  exact mem_insert_of_mem _ ⟨y, hs hy, rfl⟩

/-- The instantaneous deformation criterion remains valid when only
the punctured space is assumed locally Menger. -/
theorem smallPushes_iff_instantPush_of_locallyMenger_compl
    (hl : ∀ y : ↥({a}ᶜ : Set X), ∃ K ∈ 𝓝 y, Wins .point .fin .sequence (↥K)) :
    SmallPushes a ↔ InstantPush a := by
  refine ⟨fun h ↦ ?_, InstantPush.smallPushes⟩
  obtain ⟨K, hk, hw⟩ := h.menger_nhds hl
  exact (smallPushes_iff_instantPush_of_menger hk hw).mp h

/-- In particular local compactness everywhere except at the missing
point suffices, without any countability assumption. -/
theorem smallPushes_iff_instantPush_of_locallyCompact_compl
    [LocallyCompactSpace ↥({a}ᶜ : Set X)] : SmallPushes a ↔ InstantPush a := by
  apply smallPushes_iff_instantPush_of_locallyMenger_compl
  intro y
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds y
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let _ : SigmaRelative K := sigmaRelative_of_sigmaCompact
  exact ⟨K, hk, markov_of_sigmaRelative.strategic.selection⟩

end UnstablePoint

end TopologyByExample
