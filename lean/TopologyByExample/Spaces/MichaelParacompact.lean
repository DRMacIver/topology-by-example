/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Paracompactness transferred at nonisolated points

A map to a hereditarily paracompact space suffices if neighbourhoods
pull back to a neighbourhood base at every nonisolated point. Apply this
criterion to each subspace of a Michael modification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A neighbourhood base need only pull back at points that are not isolated. -/
theorem paracompact_of_pullback [HereditarilyParacompactSpace X] {f : Y → X}
    (hf : Continuous f) (hb : ∀ p, ¬IsOpen {p} → 𝓝 p = comap f (𝓝 (f p))) :
    ParacompactSpace Y := by
  classical
  refine ⟨fun ι U hu he ↦ ?_⟩
  choose i hi using iUnion_eq_univ_iff.mp he
  let W (j : ι) := interior {x | ∀ p, f p = x → p ∈ U j}
  let G := ⋃ j, W j
  have hg : IsOpen G := isOpen_iUnion fun _ ↦ isOpen_interior
  have isolated (p : Y) (hp : f p ∉ G) : IsOpen {p} := by
    by_contra hn
    have hm := (hu (i p)).mem_nhds (hi p)
    rw [hb p hn] at hm
    obtain ⟨A, ha, hs⟩ := mem_comap.mp hm
    refine hp (mem_iUnion.mpr ⟨i p, mem_interior_iff_mem_nhds.mpr (mem_of_superset ha ?_)⟩)
    exact fun _ hx q hq ↦ hs (show f q ∈ A from hq ▸ hx)
  have : ParacompactSpace G := HereditarilyParacompactSpace.out _
  obtain ⟨V, hv, hc, hl, hs⟩ := precise_refinement
    (fun j ↦ (Subtype.val : G → X) ⁻¹' W j)
    (fun _ ↦ isOpen_interior.preimage continuous_subtypeVal)
    (iUnion_eq_univ_iff.mpr fun x ↦ by
      obtain ⟨j, hj⟩ := mem_iUnion.mp x.property
      exact ⟨j, hj⟩)
  let A (j : ι) := f ⁻¹' (Subtype.val '' V j)
  let B (j : ι) := {p | f p ∉ G ∧ i p = j}
  have hgA {j p} (h : p ∈ A j) : f p ∈ G := by
    obtain ⟨x, _, hx⟩ := h
    exact hx ▸ x.property
  refine ⟨ι, fun j ↦ A j ∪ B j, fun j ↦ ?_, iUnion_eq_univ_iff.mpr fun p ↦ ?_,
    fun p ↦ ?_, fun j ↦ ⟨j, ?_⟩⟩
  · apply ((hg.isOpenMap_subtypeVal _ (hv j)).preimage hf).union
    exact isOpen_iff_mem_nhds.mpr fun p hp ↦
      mem_of_superset ((isolated p hp.1).mem_nhds rfl) (singleton_subset_iff.mpr hp)
  · by_cases hp : f p ∈ G
    · obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hc (⟨f p, hp⟩ : G)
      exact ⟨j, .inl ⟨_, hj, rfl⟩⟩
    exact ⟨i p, .inr ⟨hp, rfl⟩⟩
  · by_cases hp : f p ∈ G
    · obtain ⟨N, hn, hfin⟩ := hl ⟨f p, hp⟩
      obtain ⟨O, ho, hop, hx⟩ := mem_nhds_iff.mp hn
      have h := (hg.isOpenMap_subtypeVal _ hop).preimage hf
      refine ⟨_, h.mem_nhds ⟨_, hx, rfl⟩, hfin.subset ?_⟩
      rintro j ⟨p, ha | hb, q, hq, hqp⟩
      · obtain ⟨r, hr, hrp⟩ := ha
        exact ⟨r, hr, (show q = r from Subtype.ext (hqp.trans hrp.symm)) ▸ ho hq⟩
      exact (hb.1 (hqp ▸ q.property)).elim
    refine ⟨{p}, (isolated p hp).mem_nhds rfl, (finite_singleton (i p)).subset ?_⟩
    rintro j ⟨q, hq, rfl⟩
    exact (hq.resolve_left (fun h ↦ hp (hgA h))).2.symm
  rintro p (⟨q, hq, heq⟩ | hp)
  · exact interior_subset (hs j hq) _ heq.symm
  exact hp.2 ▸ hi p

/-- The Michael modification preserves hereditary paracompactness. -/
theorem hereditarilyParacompact [HereditarilyParacompactSpace X] {D L : Set X} :
    HereditarilyParacompactSpace (Space D L) := by
  refine ⟨fun S ↦ paracompact_of_pullback
    (continuous_out.comp (continuous_subtypeVal (p := (· ∈ S)))) fun p hp ↦ ?_⟩
  have hd : out p.val ∈ D := by
    by_contra hn
    have he : {p} = (Subtype.val : S → _) ⁻¹' {p.val} :=
      Set.ext fun _ ↦ Subtype.val_injective.eq_iff.symm
    exact hp (he.symm ▸ (open_singleton hn).preimage continuous_subtypeVal)
  rw [nhds_subtype_eq_comap, nhds_keep hd, comap_comap]
  rfl

end TopologyByExample.MichaelModification
