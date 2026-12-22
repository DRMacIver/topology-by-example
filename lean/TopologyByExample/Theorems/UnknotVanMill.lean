/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotDenseFamily
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Analysis.Convex.Contractible

/-!
# A dense family of disjoint Hilbert cubes

Jan van Mill constructs a countable dense homogeneous space with a rigid open subspace by first
removing countably many pairwise disjoint Z-sets from the Hilbert cube. This file constructs
the family in Proposition 3.1(a) for copies of the Hilbert cube itself. Finite initial coordinates
approximate each map in a dense sequence of self-maps. The remaining coordinates ensure
injectivity, distinguish the images, and allow maps arbitrarily close to the identity to miss them.

The complement is dense, Polish, contractible, and countable dense homogeneous.
Every compact subset of the complement is a Z-set in the ambient cube, as observed
after Proposition 3.1. This also gives nowhere local compactness.

## Reference

Jan van Mill, *A countable dense homogeneous space with a dense rigid open subspace*,
Fundamenta Mathematicae 201 (2008), 91–98, §3. DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.Unknot (IsZSet DenseFamily)

namespace TopologyByExample.VanMillCubes

/-- The Hilbert cube with its product topology. -/
abbrev Cube := ℕ → unitInterval

private def assemble (F : ℕ → C(Cube, unitInterval)) : C(Cube, Cube) :=
  ⟨fun x i ↦ F i x, continuous_pi fun i ↦ (F i).continuous⟩

private theorem continuous_assemble : Continuous assemble := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  apply continuous_pi
  intro i
  exact continuous_eval.comp (((continuous_apply i).comp continuous_fst).prodMk continuous_snd)

private theorem tendsto_of_eq_prefix (g : ℕ → C(Cube, Cube)) (f : C(Cube, Cube))
    (H : ∀ n j, j < n → ∀ x, g n x j = f x j) : Tendsto g atTop (𝓝 f) := by
  let coord (h : C(Cube, Cube)) (j : ℕ) : C(Cube, unitInterval) :=
    ⟨fun x ↦ h x j, (continuous_apply j).comp h.continuous⟩
  have t : Tendsto (fun n j ↦ coord (g n) j) atTop (𝓝 (coord f)) := by
    apply tendsto_pi_nhds.mpr
    intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with n hn
    exact ContinuousMap.ext (fun x ↦ (H n j hn x).symm)
  exact (continuous_assemble.tendsto _).comp t

/-- Distinct labels in the unit interval for the countable family of embeddings. -/
def tag (p : ℕ × ℕ) : unitInterval :=
  let : Infinite unitInterval := Set.Icc.infinite (show (0 : ℝ) < 1 by norm_num)
  Infinite.natEmbedding unitInterval (Nat.pairEquiv p)

private theorem tag_injective : Injective tag :=
  let : Infinite unitInterval := Set.Icc.infinite (show (0 : ℝ) < 1 by norm_num)
  (Infinite.natEmbedding unitInterval).injective.comp Nat.pairEquiv.injective

/-- A dense sequence in the compact-open space of self-maps of the Hilbert cube. -/
def denseMap (a : ℕ) : C(Cube, Cube) := denseSeq C(Cube, Cube) a

/-- A map which retains a finite prefix of a map in a fixed dense sequence. Its tail repeats
triples consisting of zero, a tag identifying the particular copy, and an input coordinate. -/
def copy (p : ℕ × ℕ) : C(Cube, Cube) :=
  ⟨fun x j ↦
    if j < 3 * p.2 then denseMap p.1 x j
    else if j % 3 = 0 then 0
    else if j % 3 = 1 then tag p
    else x (j / 3 - p.2), continuous_pi fun j ↦ by
    split_ifs
    · exact (continuous_apply j).comp (denseMap p.1).continuous
    · exact continuous_const
    · exact continuous_const
    · exact continuous_apply _⟩

private theorem zero_coord (p : ℕ × ℕ) (x : Cube) (n : ℕ) (hn : p.2 ≤ n) :
    copy p x (3 * n) = 0 := by
  simp only [copy, ContinuousMap.coe_mk, show ¬3 * n < 3 * p.2 by omega, ↓reduceIte,
      Nat.mul_mod_right]

private theorem tag_coord (p : ℕ × ℕ) (x : Cube) (n : ℕ) (hn : p.2 ≤ n) :
    copy p x (3 * n + 1) = tag p := by
  simp only [copy, ContinuousMap.coe_mk, show ¬3 * n + 1 < 3 * p.2 by omega, ↓reduceIte,
      Nat.add_mod, Nat.mul_mod_right, Nat.one_mod, zero_add, one_ne_zero]

/-- The input coordinates in the tail recover the original point. -/
theorem isClosedEmbedding_copy (p : ℕ × ℕ) : IsClosedEmbedding (copy p) := by
  apply (copy p).continuous.isClosedEmbedding
  intro x y h
  funext i
  have hi := congrFun h (3 * (p.2 + i) + 2)
  have htail : ¬ 3 * (p.2 + i) + 2 < 3 * p.2 := by omega
  have hindex : (3 * (p.2 + i) + 2) / 3 - p.2 = i := by omega
  simpa only [copy, ContinuousMap.coe_mk, htail, ↓reduceIte, Nat.add_mod, Nat.mul_mod_right,
      Nat.mod_succ, zero_add, OfNat.ofNat_ne_zero, OfNat.ofNat_ne_one, hindex] using hi

/-- A tag in a common tail distinguishes each pair of images. -/
theorem pairwiseDisjoint_range_copy :
    Pairwise (fun p q : ℕ × ℕ ↦ Disjoint (range (copy p)) (range (copy q))) := by
  intro p q hpq
  apply Set.disjoint_left.mpr
  rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
  have h := congrFun hy (3 * (max p.2 q.2) + 1)
  rw [tag_coord _ _ _ (le_max_right ..), tag_coord _ _ _ (le_max_left ..)] at h
  exact hpq (tag_injective h.symm)

/-- The embeddings are dense in the compact-open topology on the space of self-maps of the cube. -/
theorem denseRange_copy : DenseRange copy := by
  have hb : DenseRange denseMap := denseRange_denseSeq _
  intro f
  have imb : range denseMap ⊆ closure (range copy) := by
    rintro _ ⟨a, rfl⟩
    apply mem_closure_of_tendsto (f := fun n ↦ copy (a, n)) (tendsto_of_eq_prefix _ _ ?_)
    · exact Eventually.of_forall fun n ↦ mem_range_self (a, n)
    · intro n j hj x
      simp only [copy, ContinuousMap.coe_mk, show j < 3 * n by omega, ↓reduceIte]
  exact closure_minimal imb isClosed_closure (hb f)

private def setTailOne (n : ℕ) : C(Cube, Cube) :=
  ⟨fun x j ↦ if j < n then x j else 1, continuous_pi fun j ↦ by
    split_ifs
    · exact continuous_apply _
    · exact continuous_const⟩

private theorem setTailOne_notMem_range (n : ℕ) (x : Cube) (p : ℕ × ℕ) :
    setTailOne n x ∉ range (copy p) := by
  rintro ⟨y, hy⟩
  let m := max n p.2
  have h := congrFun hy (3 * m)
  rw [zero_coord _ _ _ (le_max_right ..)] at h
  have hm : n ≤ m := le_max_left ..
  simp only [setTailOne, ContinuousMap.coe_mk, show ¬3 * m < n by omega, ↓reduceIte,
      zero_ne_one] at h

/-- Uniform convergence to the identity on the compact cube gives approximations subordinate
to each open cover. -/
private theorem exists_close_to_id {g : ℕ → C(Cube, Cube)}
    (ht : Tendsto g atTop (𝓝 (ContinuousMap.id Cube))) {U : Set (Set Cube)}
    (hU : ∀ s ∈ U, IsOpen s) (hc : ⋃₀ U = univ) :
    ∃ n, ∀ x, ∃ s ∈ U, x ∈ s ∧ g n x ∈ s := by
  obtain ⟨V, hV, hs⟩ := lebesgue_number_lemma_sUnion
    (isCompact_univ : IsCompact (univ : Set Cube)) hU hc.ge
  have hu := ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn.mp ht
    univ isCompact_univ (SetRel.symmetrize V) (symmetrize_mem_uniformity hV)
  obtain ⟨n, hn⟩ := hu.exists
  refine ⟨n, fun x ↦ ?_⟩
  obtain ⟨s, hsU, hsub⟩ := hs x (mem_univ _)
  exact ⟨s, hsU, hsub (refl_mem_uniformity hV), hsub (hn x (mem_univ _)).2⟩

/-- Replacing a sufficiently remote tail by ones avoids the image of each embedding. -/
theorem isZSet_range_copy (p : ℕ × ℕ) : IsZSet (range (copy p)) := by
  refine ⟨(isClosedEmbedding_copy p).isClosed_range, ?_⟩
  intro U hU hc
  have ht : Tendsto setTailOne atTop (𝓝 (ContinuousMap.id Cube)) :=
    tendsto_of_eq_prefix _ _ fun n j hj x ↦ by simp only [setTailOne, ContinuousMap.coe_mk, hj,
        ↓reduceIte, ContinuousMap.id_apply]
  obtain ⟨n, hn⟩ := exists_close_to_id ht hU hc
  exact ⟨setTailOne n, (setTailOne n).continuous, fun x ↦ setTailOne_notMem_range n x p, hn⟩

/-- The subspace left after removing the countably many embedded cubes. -/
def remainder : Set Cube := ⋂ p, (range (copy p))ᶜ

/-- The remainder is Polish as a countable intersection of open subsets of the Hilbert cube. -/
theorem polishSpace_remainder : PolishSpace remainder := (IsGδ.iInter_of_isOpen fun p ↦
  (isClosedEmbedding_copy p).isClosed_range.isOpen_compl).polishSpace

/-- The remainder is dense in the cube. -/
theorem dense_remainder : Dense remainder := by
  intro x
  apply mem_closure_of_tendsto (b := atTop) (f := fun n ↦ setTailOne n x) (tendsto_pi_nhds.mpr ?_)
  · exact Eventually.of_forall fun n ↦ mem_iInter.mpr (setTailOne_notMem_range n x)
  · intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with n hn
    simp only [setTailOne, ContinuousMap.coe_mk, hn, ↓reduceIte]

private def ones : remainder := ⟨fun _ ↦ 1, mem_iInter.mpr fun p ↦ by
  rintro ⟨x, hx⟩
  have h := congrFun hx (3 * p.2)
  simp only [zero_coord p x p.2 le_rfl, zero_ne_one] at h⟩

/-- Taking the coordinatewise maximum with the homotopy parameter contracts the remainder
to the point with all coordinates equal to one. -/
theorem contractibleSpace_remainder : ContractibleSpace remainder := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨ones, ⟨{
    toFun := fun (z : unitInterval × remainder) ↦ (⟨fun j ↦ max z.1 (z.2.val j), ?_⟩ : remainder)
    continuous_toFun := ?_
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · by_cases ht : z.1 = 0
    · simp only [ht, zero_le, sup_of_le_right, Subtype.coe_prop]
    · apply mem_iInter.mpr
      intro p
      rintro ⟨x, hx⟩
      have h := congrFun hx (3 * p.2)
      rw [zero_coord p x p.2 le_rfl] at h
      exact ht (le_antisymm (le_max_left _ _ |>.trans h.symm.le) (unitInterval.nonneg _))
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    exact continuous_fst.max ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_snd))
  · intro x
    apply Subtype.ext
    funext j
    exact max_eq_right (unitInterval.nonneg _)
  · intro x
    apply Subtype.ext
    funext j
    exact max_eq_left (unitInterval.le_one _)

/-- Every compact subset of the remainder is a Z-set in the ambient Hilbert cube. -/
theorem isZSet_of_isCompact_subset_remainder {K : Set Cube} (hc : IsCompact K)
    (hKY : K ⊆ remainder) : IsZSet K := by
  refine ⟨hc.isClosed, ?_⟩
  intro U hU hcover
  obtain ⟨g, hg, ht⟩ := mem_closure_iff_seq_limit.mp (denseRange_copy (ContinuousMap.id Cube))
  obtain ⟨n, hn⟩ := exists_close_to_id ht hU hcover
  obtain ⟨p, hp⟩ := hg n
  exact ⟨g n, (g n).continuous, fun x hx ↦ mem_iInter.mp (hKY hx) p (hp ▸ mem_range_self x), hn⟩

/-- The collection of images of the copies. -/
def family : Set (Set Cube) := range fun p ↦ range (copy p)

/-- The constructed collection satisfies the map approximation hypothesis. -/
theorem denseFamily_copy : DenseFamily Cube family := by
  refine ⟨countable_range _, ?_, ?_, (show Dense (range copy) from denseRange_copy).mono ?_⟩
  · rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne
    exact pairwiseDisjoint_range_copy fun he ↦ hne (by rw [he])
  · rintro _ ⟨p, rfl⟩
    exact ⟨copy p, ⟨isClosedEmbedding_copy p, isZSet_range_copy p⟩, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨⟨isClosedEmbedding_copy p, isZSet_range_copy p⟩, mem_range_self p⟩

theorem remainder_eq_compl : remainder = (⋃₀ family)ᶜ := by
  rw [family, sUnion_range, compl_iUnion]
  rfl

/-- The complement is countable dense homogeneous. -/
theorem countableDenseHomogeneous_remainder :
    CountableDenseHomogeneousSpace remainder := by
  rw [remainder_eq_compl]
  exact denseFamily_copy.countableDenseHomogeneous

/-- The subspace obtained by deleting all the copies. -/
abbrev Space := ↥remainder

theorem nontrivial : Nontrivial Space := by
  let : Infinite unitInterval := Set.Icc.infinite (show (0 : ℝ) < 1 by norm_num)
  have : Infinite Space := dense_remainder.infinite.to_subtype
  infer_instance

/-- Compact subsets of the remainder have empty relative interior. -/
theorem nowhereLocallyCompactSpace_remainder : NowhereLocallyCompactSpace Space := by
  constructor
  intro K hK
  let L : Set Cube := Subtype.val '' K
  have hL : IsZSet L := isZSet_of_isCompact_subset_remainder
    (hK.image continuous_subtypeVal) (by rintro _ ⟨x, -, rfl⟩; exact x.property)
  obtain ⟨U, ho, hu⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  rw [← hu] at hx
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hL.dense_compl x.val) U ho hx
  obtain ⟨z, ⟨hz, hz'⟩, hzr⟩ := mem_closure_iff.mp (dense_remainder y) _
    (ho.inter hL.1.isOpen_compl) ⟨hy,hy'⟩
  have hzK : (⟨z, hzr⟩ : Space) ∈ interior K := hu ▸ hz
  exact hz' ⟨_, interior_subset hzK, rfl⟩

end TopologyByExample.VanMillCubes

end
