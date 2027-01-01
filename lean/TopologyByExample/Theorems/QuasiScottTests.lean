/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiScottSupports
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Compact Hausdorff probes on the countable supports with an adjoined top

At a point mapped to the top, shrink the inverse images of ℵ₁ coordinate
conditions to closed neighbourhoods. At any other coordinate compactness
makes a finite intersection of these neighbourhoods suffice to enforce
that coordinate. If every such intersection contains a point mapped away
from the top, at most ℵ₁ countable supports cover the entire index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Filter Set TopologicalSpace Cardinal

namespace TopologyByExample.CountableSupportTop

private theorem missing {A : Set Index} (ha : A.Countable) : ∃ i : OmegaOne, {i} ∉ A := by
  by_contra! h
  exact not_countable_univ
    ((ha.preimage (singleton_injective (α := OmegaOne))).mono fun i _ ↦ h i)

private theorem no_cover (A : Finset OmegaOne → Set Index) (h : ∀ s, (A s).Countable) :
    ⋃ s, A s ≠ Set.univ := by
  have hm : #(⋃ s, A s) ≤ #OmegaOne := by
    refine (mk_iUnion_le A).trans ?_
    rw [mk_finset_of_infinite]
    refine (mul_le_mul' le_rfl ?_).trans_eq (mul_eq_self (aleph0_le_mk _))
    exact ciSup_le' fun s ↦
      (mk_le_aleph0_iff.mpr (countable_coe_iff.mpr (h s))).trans (aleph0_le_mk _)
  intro he
  rw [he, mk_univ, Index, mk_set] at hm
  exact (cantor _).not_ge hm

/-- Every compact Hausdorff probe has open inverse image of the full support. -/
theorem open_probe {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → Space} (hf : Continuous f) :
    IsOpen (f ⁻¹' {x : Space | ∀ i, x.val i}) := by
  let U (i : Index) := {t : K | (f t).val i}
  have ho (i) : IsOpen (U i) :=
    continuous_Prop.mp ((continuous_apply i).comp (continuous_subtypeVal.comp hf))
  refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
  change ∀ i, (f p).val i at hp
  choose L hl hc hs using fun a : OmegaOne ↦
    exists_mem_nhds_isClosed_subset ((ho {a}).mem_nhds (hp {a}))
  by_contra hn
  have choose_point (s : Finset OmegaOne) :
      ∃ t, (∀ a ∈ s, t ∈ L a) ∧ (support (f t)).Countable := by
    by_contra! h
    have hmem : (⋂ a ∈ s, L a) ∈ 𝓝 p := (biInter_mem s.finite_toSet).mpr fun a _ ↦ hl a
    exact hn (mem_of_superset hmem fun t ht ↦
      (f t).property.resolve_left (h t (mem_iInter₂.mp ht)))
  choose t ht hsmall using choose_point
  apply no_cover (fun s ↦ support (f (t s))) hsmall
  refine eq_univ_of_forall fun i ↦ ?_
  have cov : (U i)ᶜ ⊆ ⋃ a, (L a)ᶜ := by
    intro y hy
    obtain ⟨a, ha⟩ := missing (show (support (f y)).Countable from
      (f y).property.resolve_right fun hall ↦ hy (hall i))
    exact mem_iUnion.mpr ⟨a, fun h ↦ ha (hs a h)⟩
  obtain ⟨s, hsub⟩ := (ho i).isClosed_compl.isCompact.elim_finite_subcover _
    (fun a ↦ (hc a).isOpen_compl) cov
  refine mem_iUnion.mpr ⟨s, ?_⟩
  by_contra h
  obtain ⟨a, ha, hm⟩ := mem_iUnion₂.mp (hsub (show t s ∈ (U i)ᶜ from h))
  exact hm (ht s a ha)

/-- Finite supports converge to the full support although no compact
Hausdorff probe detects this failure of openness. -/
theorem not_compactlyGenerated : ¬ CompactlyGeneratedSpace Space := by
  classical
  intro h
  let p : Space := ⟨fun _ ↦ True, .inr fun _ ↦ trivial⟩
  let D := {x : Space | ∀ i, x.val i}
  have ho : IsOpen D := CompactlyGeneratedSpace.isOpen' fun _ _ _ _ _ hf ↦ open_probe hf
  let u (s : Finset Index) : Space := ⟨fun i ↦ i ∈ s, .inl s.finite_toSet.countable⟩
  have hu : Tendsto u atTop (𝓝 p) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun _ ↦ ?_)
    filter_upwards [eventually_ge_atTop ({i} : Finset Index)] with s hs
    exact hs (Finset.mem_singleton_self _)
  obtain ⟨s, hs⟩ := (hu.eventually (ho.eventually_mem (show p ∈ D from fun _ ↦ trivial))).exists
  obtain ⟨a, ha⟩ := missing s.finite_toSet.countable
  exact ha (hs {a})

end TopologyByExample.CountableSupportTop
