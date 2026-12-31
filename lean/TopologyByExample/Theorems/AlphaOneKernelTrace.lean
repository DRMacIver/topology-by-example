/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakCases
public import TopologyByExample.Theorems.RelativeClosedPoints
public import TopologyByExample.Theorems.AlphaOneCoverTests
public import TopologyByExample.Theorems.AlphaTypeOneMeta

/-!
# Countable traces at infinity via closed discrete kernels

In a collectionwise Hausdorff D-space every closed separable subspace is
Lindelöf. Under weak local compactness this gives a countable base on
each countable trace of the neighbourhood filter at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X]

/-- Restrict a closed discrete kernel to the closure of a countable set.
Disjoint open expansions bound the size of the remaining kernel. -/
theorem lindelof_closure_dSpace [hcw : CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (C : Set X) (hc : C.Countable) : IsLindelof (closure C) := by
  classical
  refine isLindelof_of_countable_subcover fun U ho hcov ↦ ?_
  choose f hf using fun x : closure C ↦ mem_iUnion.mp (hcov x.property)
  let N (x : X) := if h : x ∈ closure C then U (f ⟨x, h⟩) else (closure C)ᶜ
  have hN (x : X) : x ∈ N x ∧ IsOpen (N x) := by
    by_cases h : x ∈ closure C
    · rw [show N x = _ from dite_eq_left h]
      exact ⟨hf ⟨x, h⟩, ho _⟩
    rw [show N x = _ from dite_eq_right h]
    exact ⟨h, isClosed_closure.isOpen_compl⟩
  obtain ⟨D, hcl, hdis, he⟩ := hd N hN
  obtain ⟨V, hvo, hp, hv⟩ := hcw.expand _ hcl hdis
  let I := {d : D // d.val ∈ closure C}
  have hhit (d : I) : ∃ y : C, y.val ∈ V d.val := by
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff.mp d.property _ (hvo d.val) (hp d.val)
    exact ⟨⟨y, hyc⟩, hy⟩
  choose g hg using hhit
  have := hc.to_subtype
  have : Countable I := Function.Injective.countable (f := g) (by
    intro d e h
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hv hn) (hg d) (h.symm ▸ hg e))
  let j (d : I) := f ⟨d.val, d.property⟩
  refine ⟨range j, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (he.ge (mem_univ x))
  by_cases h : d ∈ closure C
  · let i : I := ⟨⟨d, hd⟩, h⟩
    refine mem_iUnion₂.mpr ⟨j i, mem_range_self _, ?_⟩
    rwa [show N d = _ from dite_eq_left h] at hxd
  rw [show N d = _ from dite_eq_right h] at hxd
  exact (hxd hx).elim

/-- At infinity every countable trace has a countable base if the
closure of each countable set is Lindelöf and closed compact
neighbourhoods are available. -/
theorem trace_of_lindelof_closure [LocallyRelativelyCompactSpace X]
    (h : ∀ C : Set X, C.Countable → IsLindelof (closure C))
    (S : Set (OnePoint X)) (hs : S.Countable) : (𝓝[S] ∞).IsCountablyGenerated := by
  let j := ((↑) : X → OnePoint X)
  let C := j ⁻¹' S
  let U := {V : Set X | IsOpen V ∧ IsCompact (closure V)}
  have hu : closure C ⊆ ⋃ V ∈ U, V := by
    intro x _
    obtain ⟨V, ho, hx, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    exact mem_iUnion₂.mpr ⟨V, ⟨ho, hk⟩, hx⟩
  obtain ⟨D, hd, hc, he⟩ := (h C (hs.preimage coe_injective)).elim_countable_subcover_image
    (fun V hv ↦ (show V ∈ U from hv).1) hu
  let W (V : Set X) := (j '' closure V)ᶜ
  let A := insert S (W '' D)
  have hA : A.Countable := (hc.image W).insert S
  have heq : 𝓝[S] ∞ = generate A := by
    refine le_antisymm (le_generate_iff.mpr ?_) (le_inf ?_ (le_principal_iff.mpr
      (mem_generate_of_mem (mem_insert S _))))
    · rintro _ (rfl | ⟨V, hv, rfl⟩)
      · exact self_mem_nhdsWithin
      exact mem_nhdsWithin_of_mem_nhds
        ((isOpen_compl_image_coe.mpr ⟨isClosed_closure, (hd hv).2⟩).mem_nhds
          infty_notMem_image_coe)
    refine hasBasis_nhds_infty.ge_iff.mpr fun K hk ↦ ?_
    have hkc : IsCompact (K ∩ closure C) := hk.2.inter_right isClosed_closure
    obtain ⟨F, hf, hfin, hcov⟩ := hkc.elim_finite_subcover_image
      (fun _ hv ↦ (hd hv).1) (inter_subset_right.trans he)
    have hw : (⋂ V ∈ F, W V) ∈ generate A := (biInter_mem hfin).mpr fun V hv ↦
      mem_generate_of_mem (Or.inr (mem_image_of_mem W (hf hv)))
    have hS : S ∈ generate A := mem_generate_of_mem (mem_insert S _)
    refine mem_of_superset (inter_mem hS hw) ?_
    rintro (_ | x) hx
    · exact Or.inr rfl
    refine Or.inl ⟨x, fun hK ↦ ?_, rfl⟩
    obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hcov ⟨hK, subset_closure hx.1⟩)
    exact mem_iInter₂.mp hx.2 V hv (mem_image_of_mem j (subset_closure hxv))
  exact ⟨A, hA, heq⟩

/-- In a collectionwise Hausdorff D-space closed compact neighbourhoods
follow from weak local compactness. -/
theorem trace_dSpace [CollectionwiseHausdorffSpace X] [WeaklyLocallyCompactSpace X]
    (hd : VanDouwenDSpace X) (S : Set (OnePoint X)) (hs : S.Countable) :
    (𝓝[S] ∞).IsCountablyGenerated := by
  have := (CollectionwiseHausdorffSpace.ClosureCriteria.dSpace hd).of_weak
  exact trace_of_lindelof_closure (lindelof_closure_dSpace hd) _ hs

end TopologyByExample.OnePointTests
