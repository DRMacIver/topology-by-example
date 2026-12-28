/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.SeparatedMap
import Mathlib.Order.Zorn

/-!
# Finite sets supporting lifts on compact scattered spaces

Suppose a compact space Z maps continuously and locally injectively
into K and also maps continuously onto I × K. If K is compact
scattered Hausdorff, some nonempty finite subset A of K suffices to
lift I × A inside the preimage of A. The argument passes to a minimal
closed set supporting the lifts and then takes its derived set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample.ScatteredSpace

variable {K I Z : Type*}

/-- Every point of I × A has a preimage projecting into A. -/
def LiftsOver (p : Z → I × K) (r : Z → K) (A : Set K) : Prop :=
  ∀ i : I, ∀ x ∈ A, ∃ z, p z = (i, x) ∧ r z ∈ A

variable [TopologicalSpace K] [T2Space K] [TopologicalSpace I] [T2Space I]
  [TopologicalSpace Z] [CompactSpace Z] {p : Z → I × K} {r : Z → K}

/-- Accumulation points still have lifts over accumulation points. -/
theorem LiftsOver.derived {A : Set K} (h : LiftsOver p r A)
    (hp : Continuous p) (hr : Continuous r) (hi : IsLocallyInjective r) :
    LiftsOver p r (derivedSet A) := by
  intro i x hx
  let D := {z | p z ≠ (i, x) ∧ r z ∈ A}
  have hy : (i, x) ∈ closure (p '' D) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    have he : Continuous fun t : K ↦ (i, t) := continuous_const.prodMk continuous_id
    obtain ⟨t, ⟨ht, ht'⟩, hn⟩ := accPt_iff_nhds.mp hx _ (he.continuousAt hu)
    obtain ⟨z, hz, hrz⟩ := h i t ht'
    exact ⟨(i, t), ht, z, ⟨fun hh ↦ hn (congrArg Prod.snd (hz.symm.trans hh)), hrz⟩, hz⟩
  obtain ⟨z, hz, he⟩ := closure_minimal (image_mono (subset_closure (s := D)))
    (isClosed_closure.isCompact.image hp).isClosed hy
  refine ⟨z, he, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hzV, hinj⟩ := hi z
  obtain ⟨w, ⟨hwV, hwU⟩, hw, hwA⟩ := mem_closure_iff_nhds.mp hz _
    (inter_mem (hv.mem_nhds hzV) (hr.continuousAt hu))
  exact ⟨r w, ⟨hwU, hwA⟩, fun hwe ↦ hw ((congrArg p (hinj hwV hzV hwe)).trans he)⟩

variable [CompactSpace K] [Nonempty K]

/-- Compactness gives a minimal nonempty closed set supporting the lifts. -/
theorem exists_minimal_closed_liftsOver (hp : Continuous p) (hs : Surjective p)
    (hr : Continuous r) :
    ∃ A : Set K, Minimal (fun A ↦ IsClosed A ∧ A.Nonempty ∧ LiftsOver p r A) A := by
  let S := {A : Set K | IsClosed A ∧ A.Nonempty ∧ LiftsOver p r A}
  have hu : univ ∈ S := ⟨isClosed_univ, univ_nonempty, fun i x _ ↦
    (hs (i, x)).imp fun _ h ↦ ⟨h, mem_univ _⟩⟩
  refine (zorn_superset_nonempty S ?_ univ hu).imp fun _ h ↦ h.2
  intro C hCS hchain hne
  have : Nonempty C := hne.to_subtype
  have hd := (show IsChain (· ⊇ ·) C from hchain.symm).directedOn.directed_val
  have hc (c : C) := (hCS c.property).1
  have hn := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun c : C ↦ c.val) hd (fun c ↦ (hCS c.property).2.1) (fun c ↦ (hc c).isCompact) hc
  refine ⟨⋂ c : C, c.val, ⟨isClosed_iInter hc, hn, ?_⟩,
    fun c h ↦ iInter_subset (fun d : C ↦ d.val) ⟨c, h⟩⟩
  intro i x hx
  let B (c : C) := p ⁻¹' {(i, x)} ∩ r ⁻¹' c.val
  have hb (c : C) : IsClosed (B c) :=
    (isClosed_singleton.preimage hp).inter ((hc c).preimage hr)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed B
    (fun a b ↦ by
      obtain ⟨c, hca, hcb⟩ := hd a b
      exact ⟨c, inter_subset_inter_right _ (preimage_mono hca),
        inter_subset_inter_right _ (preimage_mono hcb)⟩)
    (fun c ↦ (hCS c.property).2.2 i x (mem_iInter.mp hx c)) (fun c ↦ (hb c).isCompact) hb
  exact ⟨z, (mem_iInter.mp hz ⟨hne.some, hne.some_mem⟩).1,
    mem_iInter.mpr fun c ↦ (mem_iInter.mp hz c).2⟩

/-- A minimal closed set supporting the lifts must be finite on a scattered base. -/
theorem exists_finite_liftsOver [ScatteredSpace K] (hp : Continuous p) (hs : Surjective p)
    (hr : Continuous r) (hi : IsLocallyInjective r) :
    ∃ A : Set K, A.Nonempty ∧ A.Finite ∧ LiftsOver p r A := by
  obtain ⟨A, hA⟩ := exists_minimal_closed_liftsOver hp hs hr
  obtain ⟨hc, hn, hl⟩ := hA.prop
  refine ⟨A, hn, ?_, hl⟩
  by_contra h
  have hd : (derivedSet A).Nonempty := (show A.Infinite from h).exists_accPt_principal
  have he := hA.2 ⟨isClosed_derivedSet A, hd, hl.derived hp hr hi⟩
    ((isClosed_iff_derivedSet_subset A).mp hc)
  exact hn.ne_empty (ScatteredSpace.eq_empty_of_preperfect A
    (preperfect_iff_subset_derivedSet.mpr he))

end TopologyByExample.ScatteredSpace
