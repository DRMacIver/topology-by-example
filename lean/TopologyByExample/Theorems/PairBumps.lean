/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HilbertCubePairs
import all TopologyByExample.Theorems.PolishSpacesKeller
import TopologyByExample.Theorems.SparseTwin010
import Mathlib.Topology.OpenPartialHomeomorph.Composition

/-!
# Compactly supported motions of unordered pairs

Each point of the unordered configuration space has a chart in the Hilbert
cube. Motions supported in a compact subset of a chart extend by the identity.
The resulting orbits are open, so connectedness gives transitivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology

namespace TopologyByExample.HilbertPairs

open PolishSpaces BrownMonotone

private def interleave : Cube × Cube ≃ₜ Cube :=
  Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ unitInterval) Equiv.natSumNatEquivNat)

private theorem chart (x : Space) :
    ∃ e : OpenPartialHomeomorph Space Cube, x ∈ e.source ∧ e x = PolishSpaces.cubeCenter := by
  obtain ⟨p, rfl⟩ := quotient_covering.surjective x
  obtain ⟨u, hu, hu'⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph p
  have ho : IsOpen {p : Cube × Cube | p.1 ≠ p.2} := isOpen_ne_fun continuous_fst continuous_snd
  have hi : IsOpenEmbedding (Subtype.val : Total → Cube × Cube) := ho.isOpenEmbedding_subtypeVal
  obtain ⟨v, hv, -⟩ := (interleave.isLocalHomeomorph.comp hi.isLocalHomeomorph) p
  obtain ⟨g, hg⟩ := hilbertCube_homogeneous.out (v p) PolishSpaces.cubeCenter
  rw [congrFun hu' p]
  refine ⟨u.symm.trans (v.trans g.toOpenPartialHomeomorph), ⟨u.map_source hu, ?_⟩, ?_⟩
  · change u.symm (u p) ∈ (v.trans g.toOpenPartialHomeomorph).source
    rw [u.left_inv hu]
    exact ⟨hv, trivial⟩
  · change g (v (u.symm (u p))) = PolishSpaces.cubeCenter
    rwa [u.left_inv hu]

private def Reach (x y : Space) : Prop :=
  ∃ (e : Space ≃ₜ Space) (K : Set Space), IsCompact K ∧ (∀ z ∉ K, e z = z) ∧ e x = y

private theorem local_motion (x : Space) : ∀ᶠ y in 𝓝 x, Reach x y := by
  have := hausdorff
  obtain ⟨e, hx, he⟩ := chart x
  have hc : PolishSpaces.cubeCenter ∈ e.target := he ▸ e.map_source hx
  obtain ⟨K, hk, hn, ht⟩ := exists_compact_subset e.open_target hc
  obtain ⟨V, ho, hv, hVK, hb⟩ := hilbertCube_local_bump_center (interior K) isOpen_interior hn
  have hV := hVK.trans (interior_subset.trans ht)
  have hopen : IsOpen (e.symm '' V) := e.symm.isOpen_image_of_subset_source ho hV
  have hmem : x ∈ e.symm '' V := ⟨e x, he.symm ▸ hv, e.left_inv hx⟩
  apply Filter.mem_of_superset (hopen.mem_nhds hmem)
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨g, hg, hfix⟩ := hb y hy
  have keep (z : Cube) : z ∈ e.target ↔ g z ∈ e.target := by
    constructor
    · intro hz
      by_contra h
      have hgz := hfix (g z) (fun h' ↦ h (ht (interior_subset h')))
      exact h ((g.injective hgz).symm ▸ hz)
    · intro hz
      by_contra h
      rw [hfix z (fun h' ↦ h (ht (interior_subset h')))] at hz
      exact h hz
  let f := e.toHomeomorphSourceTarget
  let b := f.trans ((g.subtype keep).trans f.symm)
  have hk' : IsCompact (e.symm '' K) :=
    hk.image_of_continuousOn (e.continuousOn_symm.mono ht)
  have hs : e.symm '' K ⊆ e.source := by
    rintro _ ⟨z, hz, rfl⟩
    exact e.map_target (ht hz)
  have hf (z : e.source) (hz : z.val ∉ e.symm '' K) : b z = z := by
    apply Subtype.ext
    change e.symm (g (e z.val)) = z.val
    rw [hfix _ (fun h ↦ hz ⟨_, interior_subset h, e.left_inv z.property⟩), e.left_inv z.property]
  refine ⟨extendHomeomorph e.open_source hk'.isClosed hs b hf, _, hk',
    fun _ hz ↦ extendHomeomorph_eq_of_notMem _ _ _ _ _ hz, ?_⟩
  refine (extendHomeomorph_apply_mem _ _ _ _ _ ⟨x, hx⟩).trans ?_
  change e.symm (g (e x)) = e.symm y
  rw [he, hg]

private theorem Reach.symm {x y : Space} (h : Reach x y) : Reach y x := by
  obtain ⟨e, K, hk, hf, rfl⟩ := h
  exact ⟨e.symm, K, hk, fun z hz ↦ e.symm_apply_eq.mpr (hf z hz).symm, e.symm_apply_apply _⟩

private theorem Reach.trans {x y z : Space} (h : Reach x y) (h' : Reach y z) : Reach x z := by
  obtain ⟨e, K, hk, hf, rfl⟩ := h
  obtain ⟨g, L, hl, hg, rfl⟩ := h'
  refine ⟨e.trans g, K ∪ L, hk.union hl, fun w hw ↦ ?_, rfl⟩
  rw [Homeomorph.trans_apply, hf w (fun hw' ↦ hw (.inl hw'))]
  exact hg w (fun hw' ↦ hw (.inr hw'))

/-- A homeomorphism supported in a compact set can move any unordered pair to any other. -/
public theorem compact_motion (x y : Space) :
    ∃ (e : Space ≃ₜ Space) (K : Set Space), IsCompact K ∧ (∀ z ∉ K, e z = z) ∧ e x = y := by
  have := pathConnected
  have hc : IsClopen {z | Reach x z} := by
    constructor
    · apply isOpen_compl_iff.mp
      exact isOpen_iff_mem_nhds.mpr fun z hz ↦
        (local_motion z).mono fun _ hw h ↦ hz (Reach.trans h hw.symm)
    · exact isOpen_iff_mem_nhds.mpr fun z hz ↦
        (local_motion z).mono fun _ hw ↦ Reach.trans hz hw
  have hx : Reach x x := ⟨Homeomorph.refl _, ∅, isCompact_empty, fun _ _ ↦ rfl, rfl⟩
  change y ∈ {z | Reach x z}
  rw [hc.eq_univ ⟨x, hx⟩]
  exact mem_univ y

end TopologyByExample.HilbertPairs
