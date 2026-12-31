/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinHeightSeparation
import TopologyByExample.Theorems.ArtinianProductClosed
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Joining the lines over a Luzin Ψ-space

In the product of the Ψ-space and the real line identify the point at
height n on the line over n with the point of the same height on the
line over zero. The resulting quotient is closed with finite fibres.
The horizontal copy at height zero still witnesses failure of
collectionwise Hausdorffness. The joined lines are connected and dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.LuzinHeights

/-- The line label of the nth isolated point in the Ψ-space. -/
abbrev pt := LuzinTraces.exampleFamily.data.pt

/-- The points to be identified with points on the line over zero. -/
def diag (n : ℕ) : LuzinTraces.Space × ℝ := (pt n, n)

open scoped Classical in
/-- Choose the representative on the line over zero for each glued pair. -/
def collapse (z : LuzinTraces.Space × ℝ) : LuzinTraces.Space × ℝ :=
  if z ∈ range diag then (pt 0, z.2) else z

/-- Representatives of the equivalence classes, with the quotient topology. -/
@[ext]
structure Space where
  /-- The chosen representative on one of the lines. -/
  repr : LuzinTraces.Space × ℝ
  /-- This point represents an equivalence class. -/
  mem : repr ∈ range collapse

/-- The quotient map. -/
def q (z : LuzinTraces.Space × ℝ) : Space := ⟨collapse z, mem_range_self z⟩

theorem q_surjective : Surjective q := by
  rintro ⟨_, z, rfl⟩
  exact ⟨z, rfl⟩

instance : TopologicalSpace Space := .coinduced q inferInstance

theorem quotient : IsQuotientMap q := ⟨⟨rfl⟩, q_surjective⟩

theorem continuous_q : Continuous q := quotient.continuous

/-- The second coordinate is unchanged by all identifications. -/
def height (x : Space) : ℝ := x.repr.2

@[simp] theorem height_q (z : LuzinTraces.Space × ℝ) : height (q z) = z.2 := by
  change (collapse z).2 = _
  unfold collapse
  split <;> rfl

theorem continuous_height : Continuous height := by
  apply quotient.continuous_iff.mpr
  have h : height ∘ q = Prod.snd := funext height_q
  rw [h]
  exact continuous_snd

theorem surjective_height : Surjective height :=
  fun r ↦ ⟨q (pt 0, r), height_q _⟩

instance : Nontrivial Space := surjective_height.nontrivial

theorem not_pseudocompact : ¬ PseudocompactSpace Space := by
  intro h
  obtain ⟨r, hr⟩ :=
    (h.bddAbove_and_bddBelow_range ⟨height, continuous_height⟩).1
  exact (lt_add_one r).not_ge (hr (surjective_height (r + 1)))

/-- A line over a natural number meets the line over zero. -/
theorem joint (n : ℕ) : q (pt n, n) = q (pt 0, n) := by
  apply Space.ext
  change collapse (diag n) = collapse (pt 0, n)
  unfold collapse
  rw [ite_eq_left (mem_range_self n)]
  split <;> rfl

private def pair (n : ℕ) : Set (LuzinTraces.Space × ℝ) := {diag n, (pt 0, (n : ℝ))}

private theorem finite_pair (n : ℕ) : (pair n).Finite :=
  (finite_singleton _).insert _

private theorem pair_height {z : LuzinTraces.Space × ℝ} {n : ℕ} (hz : z ∈ pair n) :
    z.2 = n := by
  rcases hz with rfl | h
  · rfl
  obtain rfl : z = (pt 0, (n : ℝ)) := h
  rfl

private theorem locallyFinite_pair : LocallyFinite pair := by
  intro z
  obtain ⟨m, hm⟩ := exists_nat_gt z.2
  refine ⟨_, continuous_snd.continuousAt.preimage_mem_nhds (Iio_mem_nhds hm),
    (finite_Iio m).subset ?_⟩
  rintro n ⟨w, hw, ht⟩
  have h : w.2 < m := ht
  rw [pair_height hw] at h
  exact Nat.cast_lt.mp h

private theorem eq_or_pair {z w : LuzinTraces.Space × ℝ} (h : q z = q w) :
    z = w ∨ ∃ n, z ∈ pair n := by
  have e : collapse z = collapse w := congrArg Space.repr h
  by_cases hz : z ∈ range diag
  · obtain ⟨n, rfl⟩ := hz
    exact Or.inr ⟨n, Or.inl rfl⟩
  unfold collapse at e
  rw [ite_eq_right hz] at e
  split at e
  · rename_i hw
    obtain ⟨n, rfl⟩ := hw
    exact Or.inr ⟨n, Or.inr e⟩
  exact Or.inl e

/-- Saturating a closed set adds only a subset of a closed discrete set. -/
theorem closed_q : IsClosedMap q := by
  intro F hf
  apply quotient.isCoinducing.isClosed_preimage.mp
  let S := q ⁻¹' (q '' F)
  have h : S = F ∪ ⋃ n, pair n ∩ S := by
    refine Subset.antisymm (fun z hz ↦ ?_) (union_subset (subset_preimage_image _ _)
      (iUnion_subset fun _ ↦ inter_subset_right))
    obtain ⟨w, hw, he⟩ := hz
    rcases eq_or_pair he.symm with rfl | ⟨n, hn⟩
    · exact Or.inl hw
    exact Or.inr (mem_iUnion.mpr ⟨n, hn, w, hw, he⟩)
  change IsClosed S
  rw [h]
  exact hf.union ((locallyFinite_pair.subset fun _ ↦ inter_subset_left).isClosed_iUnion
    fun n ↦ ((finite_pair n).subset inter_subset_left).isClosed)

/-- For a fixed height, only pairs at this height can enter the fibre. -/
theorem finite_fibre (x : Space) : (q ⁻¹' {x}).Finite := by
  obtain ⟨z, rfl⟩ := q_surjective x
  obtain ⟨m, hm⟩ := exists_nat_gt z.2
  apply (((finite_Iio m).biUnion fun n _ ↦ finite_pair n).insert z).subset
  intro w hw
  have h : q w = q z := hw
  rcases eq_or_pair h with rfl | ⟨n, hn⟩
  · exact Or.inl rfl
  have e : (n : ℝ) = z.2 := by rw [← pair_height hn, ← height_q w, h, height_q]
  exact Or.inr (mem_iUnion₂.mpr ⟨n, Nat.cast_lt.mp (e.trans_lt hm), hn⟩)

private theorem map_fibre_nhds (x : Space) : map q (𝓝ˢ (q ⁻¹' {x})) = 𝓝 x := by
  rw [← closed_q.comap_nhds_eq continuous_q, map_comap_of_surjective q_surjective]

instance : FirstCountableTopology Space where
  nhds_generated_countable x := by
    have h (F : Set (LuzinTraces.Space × ℝ)) (hf : F.Finite) : (𝓝ˢ F).IsCountablyGenerated := by
      induction F, hf using Set.Finite.induction_on with
      | empty => rw [nhdsSet_empty]; infer_instance
      | insert _ _ ih => rw [nhdsSet_insert]; infer_instance
    have := h _ (finite_fibre x)
    rw [← map_fibre_nhds]
    infer_instance

instance : SeparableSpace Space := by
  have : SeparableSpace LuzinTraces.Space := LuzinTraces.exampleFamily.data.separableSpace
  exact q_surjective.denseRange.separableSpace continuous_q

instance : PseudonormalSpace Space where
  out := by
    intro F G hc hf hg hd
    have : PseudonormalSpace LuzinTraces.Space := LuzinTraces.exampleFamily.pseudonormal
    have : RegularSpace LuzinTraces.Space := PseudonormalSpace.regular
    have h : PseudonormalSpace (LuzinTraces.Space × ℝ) := pseudonormal_prod countable_clopen
    have hp : (q ⁻¹' F).Countable := by
      apply (hc.biUnion fun x _ ↦ (finite_fibre x).countable).mono
      exact fun z hz ↦ mem_iUnion₂.mpr ⟨q z, hz, rfl⟩
    rw [separatedNhds_iff_disjoint, ← disjoint_comap_iff q_surjective,
      closed_q.comap_nhdsSet_eq continuous_q, closed_q.comap_nhdsSet_eq continuous_q]
    exact (h.out hp (hf.preimage continuous_q) (hg.preimage continuous_q)
      (hd.preimage _)).disjoint_nhdsSet

instance : T2Space Space := by
  have : T1Space Space := by
    constructor
    intro x
    obtain ⟨z, rfl⟩ := q_surjective x
    simpa only [image_singleton] using closed_q {z} isClosed_singleton
  have : RegularSpace Space := PseudonormalSpace.regular
  infer_instance

theorem t0Space : T0Space Space := inferInstance

instance : LocallyCompactSpace Space := by
  have : WeaklyLocallyCompactSpace Space := by
    constructor
    intro x
    obtain ⟨K, hk, hs⟩ := exists_compact_superset (finite_fibre x).isCompact
    refine ⟨q '' K, hk.image continuous_q, ?_⟩
    rw [← map_fibre_nhds, mem_map]
    exact mem_of_superset (subset_interior_iff_mem_nhdsSet.mp hs) (subset_preimage_image _ _)
  infer_instance

/-- All the vertical lines above natural points have the same clopen
membership, and those lines are dense. -/
private theorem clopen_full {S : Set Space} (hs : IsClopen S) (h : q (pt 0, 0) ∈ S) :
    S = univ := by
  have line (n : ℕ) (r : ℝ) (hr : q (pt n, r) ∈ S) (s : ℝ) : q (pt n, s) ∈ S := by
    let f : ℝ → Space := fun t ↦ q (pt n, t)
    have hf : Continuous f := continuous_q.comp (continuous_const.prodMk continuous_id)
    have he : f ⁻¹' S = univ := (hs.preimage hf).eq_univ ⟨r, hr⟩
    exact (show s ∈ f ⁻¹' S by rw [he]; exact mem_univ s)
  apply eq_univ_of_forall
  intro z
  obtain ⟨⟨x, t⟩, rfl⟩ := q_surjective z
  let g : LuzinTraces.Space → Space := fun y ↦ q (y, t)
  have hg : Continuous g := continuous_q.comp (continuous_id.prodMk continuous_const)
  have ht : range pt ⊆ g ⁻¹' S := by
    rintro _ ⟨n, rfl⟩
    apply line n n _ t
    rw [joint n]
    exact line 0 0 h n
  exact closure_minimal ht (hs.isClosed.preimage hg) (LuzinTraces.exampleFamily.data.dense x)

instance : ConnectedSpace Space := by
  refine connectedSpace_iff_clopen.mpr ⟨inferInstance, fun S hs ↦ ?_⟩
  by_cases h : q (pt 0, 0) ∈ S
  · exact Or.inr (clopen_full hs h)
  left
  have hc := congrArg (fun T : Set Space ↦ Tᶜ) (clopen_full hs.compl h)
  simpa only [compl_compl, compl_univ] using hc

private theorem collapse_zero (x : LuzinTraces.Space) : collapse (x, 0) = (x, 0) := by
  unfold collapse
  split
  · rename_i h
    obtain ⟨n, hn⟩ := h
    have he : (n : ℝ) = 0 := congrArg Prod.snd hn
    obtain rfl : n = 0 := Nat.cast_eq_zero.mp he
    simpa only [diag, Nat.cast_zero] using hn
  rfl

/-- At height zero the quotient retains a closed copy of the original Ψ-space. -/
theorem closed_zero : IsClosedEmbedding (fun x : LuzinTraces.Space ↦ q (x, 0)) := by
  let i : LuzinTraces.Space → LuzinTraces.Space × ℝ := fun x ↦ (x, 0)
  have hi : IsClosedEmbedding i := by
    refine ⟨isEmbedding_prodMkLeft 0, ?_⟩
    have h : range i = Prod.snd ⁻¹' {0} := by
      ext ⟨x, r⟩
      simp [i, eq_comm]
    rw [h]
    exact isClosed_singleton.preimage continuous_snd
  refine .of_continuous_injective_isClosedMap (continuous_q.comp hi.continuous) ?_
    (closed_q.comp hi.isClosedMap)
  intro x y h
  have he : collapse (x, 0) = collapse (y, 0) := congrArg Space.repr h
  rw [collapse_zero, collapse_zero] at he
  exact congrArg Prod.fst he

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  exact LuzinTraces.exampleFamily.not_collectionwiseHausdorff
    (CollectionwiseHausdorffSpace.of_closedEmbedding closed_zero)

end TopologyByExample.LuzinHeights
