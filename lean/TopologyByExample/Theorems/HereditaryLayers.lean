/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContactWeight
public import TopologyByExample.Theorems.LayerRefinement
import Mathlib.Topology.Compactness.Paracompact

/-!
# Subparacompactness from hereditary paracompactness and Gδ points

In a hereditarily paracompact space, one can shrink an open neighbourhood
so that its closure overshoots the original set by a Noetherian subspace.
When points are Gδ, the excess is compact and countable, hence itself Gδ.
Removing it from the closure gives a countable union of closed sets.
This yields a σ-locally finite closed refinement and settles TBE-OP-11483.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HereditarilyParacompactSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A compact countable set of Gδ points is Gδ. The finite unions of the
chosen open sets that cover the compact set suffice to exclude every outsider. -/
private theorem gdelta_of_compact_countable {K : Set X} [Countable K] (hk : IsCompact K)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : IsGδ K := by
  classical
  choose B ho he using fun x : K ↦ (hg x.val).eq_iInter_nat
  let W (i : K × ℕ) := B i.1 i.2
  let C := {s : Finset (K × ℕ) // K ⊆ ⋃ i ∈ s, W i}
  have h : K = ⋂ s : C, ⋃ i ∈ s.val, W i := by
    refine Subset.antisymm (subset_iInter fun s ↦ s.property) ?_
    intro y hy
    by_contra hn
    have hcov : K ⊆ ⋃ i ∈ {i | y ∉ W i}, W i := by
      intro x hx
      let a : K := ⟨x, hx⟩
      have hm : y ∉ ⋂ n, B a n := by
        rw [← he]
        exact fun h ↦ hn ((mem_singleton_iff.mp h).symm ▸ hx)
      obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hm)
      have ha : x ∈ ⋂ n, B a n := (he a) ▸ mem_singleton a.val
      exact mem_iUnion₂.mpr ⟨(a, n), hn, mem_iInter.mp ha n⟩
    obtain ⟨s, hs, hf, hsub⟩ := hk.elim_finite_subcover_image
      (fun i _ ↦ ho i.1 i.2) hcov
    let c : C := ⟨hf.toFinset, by simpa using hsub⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (mem_iInter.mp hy c)
    exact hs (hf.mem_toFinset.mp hi) hyi
  rw [h]
  exact IsGδ.iInter_of_isOpen fun _ ↦ isOpen_biUnion fun i _ ↦ ho i.1 i.2

variable [HereditarilyParacompactSpace X]

private theorem shrink_gdelta (hg : ∀ x : X, IsGδ ({x} : Set X))
    {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsGδ (closure V \ U) := by
  obtain ⟨W, hw, hxw, hN⟩ := shrink hu hx
  let K := closure (W ∩ U) \ U
  have : NoetherianSpace K := NoetherianSpace.of_subset (W := closure W \ U)
    fun _ h ↦ ⟨closure_mono inter_subset_left h.1, h.2⟩
  have : Countable K := countable_of_gdelta fun y ↦ by
    have he : ({y} : Set K) = Subtype.val ⁻¹' ({y.val} : Set X) :=
      Set.ext fun _ ↦ Subtype.val_injective.eq_iff.symm
    rw [he]
    exact (hg y.val).preimage continuous_subtypeVal
  exact ⟨W ∩ U, hw.inter hu, ⟨hxw, hx⟩, inter_subset_right,
    gdelta_of_compact_countable (K := K) (isCompact_iff_compactSpace.mpr inferInstance) hg⟩

/-- Hereditary paracompactness and Gδ points imply subparacompactness. -/
theorem subparacompact_of_gdelta_points (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    SubparacompactSpace X := by
  have : ParacompactSpace X := (Homeomorph.Set.univ X).paracompactSpace_iff.mp
    (HereditarilyParacompactSpace.out _)
  apply Burke.subparacompact_of_layers
  intro ι U ho hc
  choose p hp using hc
  choose V hv hx hs hgV using fun x ↦ shrink_gdelta hg (ho (p x)) (hp x)
  choose H hH he using fun x ↦ (hgV x).eq_iInter_nat
  obtain ⟨W, _, hw, hl, hr⟩ := precise_refinement V hv
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩)
  let A (n : ℕ) (x : X) := closure (W x) \ H x n
  have hlf (n : ℕ) : LocallyFinite (A n) := hl.closure.subset fun _ ↦ sdiff_subset
  refine ⟨fun n i ↦ ⋃ x : {x // p x = i}, A n x.val, ?_, ?_, ?_, ?_⟩
  · intro n i
    exact ((hlf n).comp_injective (g := fun x : {x // p x = i} ↦ x.val)
      Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure.sdiff (hH _ _)
  · intro n i
    refine iUnion_subset fun x ↦ Subset.trans ?_ (subset_of_eq (congrArg U x.property))
    intro y hy
    by_contra hn
    apply hy.2
    exact mem_iInter.mp ((he x.val) ▸
      (show y ∈ closure (V x.val) \ U (p x.val) from ⟨closure_mono (hr _) hy.1, hn⟩)) n
  · intro n x
    obtain ⟨t, ht, hf⟩ := hlf n x
    refine ⟨t, ht, (hf.image p).subset ?_⟩
    rintro i ⟨y, hy, hyt⟩
    obtain ⟨z, hz⟩ := mem_iUnion.mp hy
    exact ⟨z.val, ⟨y, hz, hyt⟩, z.property⟩
  · intro y
    obtain ⟨x, hxy⟩ := iUnion_eq_univ_iff.mp hw y
    have hn : y ∉ ⋂ n, H x n := by
      rw [← he]
      exact fun h ↦ h.2 (hs _ (hr _ hxy))
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact ⟨n, p x, mem_iUnion.mpr ⟨⟨x, rfl⟩, subset_closure hxy, hn⟩⟩

end TopologyByExample.HereditarilyParacompactSpace
