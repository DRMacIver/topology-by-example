/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParacompactClosedPoints
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.TinyBundle057
import all TopologyByExample.Theorems.CollectionwisePairs
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Countable covers with finitely many exceptional points

Suppose a collectionwise Hausdorff paracompact space becomes T₀ on removing
a finite set. For a countable open cover, remove an open neighbourhood of
the exceptional points whose closure is covered by finitely many members.
The remaining closed subspace is normal. Functions from Urysohn's lemma
there extend over the exceptional region with constant value one. These
functions prove compactness under pseudocompactness, and strong
paracompactness under the Lindelöf hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ExceptionalClosedPoints

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X] [CollectionwiseHausdorffSpace X]

private theorem function_on_normal_part {Y F V : Set X}
    (hc : IsClosed Y) (ht : T0Space Y) (hf : IsClosed F) (hv : IsOpen V)
    (hu : Y ∪ F = univ) (hs : F ⊆ V) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧
      (∀ x ∈ F, f x = 1) ∧ (∀ x ∉ V, f x = 0) := by
  classical
  have : ParacompactSpace Y := hc.isClosedEmbedding_subtypeVal.paracompactSpace
  have : CollectionwiseHausdorffSpace Y :=
    CollectionwiseHausdorffSpace.of_closed hc.isClosedEmbedding_subtypeVal
  have : NormalSpace Y := CollectionwiseHausdorffSpace.normal_of_t0
  obtain ⟨g, hzero, hone, hb⟩ := exists_continuous_zero_one_of_isClosed
    (hv.isClosed_compl.preimage (continuous_subtypeVal (p := (· ∈ Y))))
    (hf.preimage continuous_subtypeVal)
    (disjoint_left.mpr fun _ hx hy ↦ hx (hs hy))
  let f (x : X) := if hx : x ∈ Y then g ⟨x, hx⟩ else 1
  have hf1 (x : X) (hx : x ∈ F) : f x = 1 := by
    unfold f
    split
    · exact hone hx
    rfl
  refine ⟨f, ?_, ?_, hf1, ?_⟩
  · rw [← continuousOn_univ, ← hu, continuousOn_union_iff_of_isClosed hc hf]
    refine ⟨continuousOn_iff_continuous_domRestrict.mpr ?_, continuousOn_const.congr hf1⟩
    refine g.continuous.congr fun y ↦ ?_
    change g y = f y
    unfold f
    rw [dite_eq_left y.property]
  · intro x
    unfold f
    split
    · exact hb _
    exact ⟨zero_le_one, le_rfl⟩
  · intro x hx
    have hy : x ∈ Y := (show x ∈ Y ∪ F by rw [hu]; trivial).resolve_right (mt (@hs x) hx)
    exact (dite_eq_left hy).trans (hzero hx)

private theorem cover_functions {E : Set X} (he : E.Finite)
    (ht : ∀ x y : X, x ∉ E → y ∉ E → Inseparable x y → x = y)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hc : univ ⊆ ⋃ n, U n) :
    ∃ (N : ℕ) (f : ℕ → X → ℝ), (∀ n, Continuous (f n)) ∧ (∀ n x, 0 ≤ f n x ∧ f n x ≤ 1) ∧
      (∀ n x, 0 < f n x → x ∈ ⋃ i ∈ Finset.range (n + N), U i) ∧
      (∀ x, ∃ W ∈ 𝓝 x, ∃ m, ∀ n ≥ m, ∀ y ∈ W, f n y = 1) := by
  classical
  let V (n : ℕ) := ⋃ i ∈ Finset.range n, U i
  have hv (n : ℕ) : IsOpen (V n) := isOpen_biUnion fun i _ ↦ ho i
  have hm : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (Finset.range_mono h)
  have hemt : ⋂ n, (V n)ᶜ = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
    exact mem_iInter.mp hx (i + 1)
      (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_self i), hi⟩)
  obtain ⟨G, hg, hsub, hanti, hem⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      (fun n ↦ (hv n).isClosed_compl) (fun _ _ h ↦ compl_subset_compl.mpr (hm h)) hemt
  have heach (x : X) : ∃ n, x ∉ closure (G n) := by
    by_contra! h
    exact notMem_empty x (hem ▸ mem_iInter.mpr h)
  choose k hk using heach
  obtain ⟨N, hN⟩ := (he.image k).bddAbove
  let Y := closure (G N)
  have hav (x : Y) : x.val ∉ E := fun hx ↦
    hk x.val (closure_mono (hanti (hN (mem_image_of_mem k hx))) x.property)
  have hy : T0Space Y := (t0Space_iff_inseparable Y).mpr fun x y h ↦
    Subtype.ext (ht _ _ (hav x) (hav y) (h.map continuous_subtypeVal))
  have hcov (n : ℕ) : Y ∪ (G (n + N))ᶜ = univ :=
    eq_univ_of_forall fun x ↦ or_iff_not_imp_right.mpr fun h ↦
      subset_closure (hanti (Nat.le_add_left N n) (not_not.mp h))
  have hgv (n : ℕ) : (G n)ᶜ ⊆ V n := fun _ h ↦ by_contra fun hn ↦ h (hsub n hn)
  choose f hfc hfb hf1 hf0 using fun n ↦ function_on_normal_part isClosed_closure hy
    (hg _).isClosed_compl (hv _) (hcov n) (hgv _)
  refine ⟨N, f, hfc, hfb, fun n x h ↦ by_contra fun hn ↦ h.ne' (hf0 n x hn), fun x ↦ ?_⟩
  refine ⟨(closure (G (k x)))ᶜ, isClosed_closure.isOpen_compl.mem_nhds (hk x), k x,
    fun n hn y hy' ↦ hf1 n y fun h ↦ ?_⟩
  exact hy' (subset_closure (hanti (hn.trans (Nat.le_add_right n N)) h))

/-- Finite exceptions to T₀ suffice for compactness in the pseudocompact case. -/
theorem compact_of_finite_exceptions [PseudocompactSpace X] {E : Set X} (he : E.Finite)
    (ht : ∀ x y : X, x ∉ E → y ∉ E → Inseparable x y → x = y) : CompactSpace X := by
  classical
  suffices CountablyCompactSpace X from
    compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨N, f, hf, hb, hsub, hevent⟩ := cover_functions he ht U ho hc
  let g (n : ℕ) (x : X) := (n : ℝ) * (1 - f n x)
  have hg (n : ℕ) : Continuous (g n) :=
    continuous_const.mul (continuous_const.sub (hf n))
  have hl : LocallyFinite fun n ↦ Function.support (g n) := by
    intro x
    obtain ⟨W, hw, m, hm⟩ := hevent x
    refine ⟨W, hw, (finite_Iio m).subset ?_⟩
    rintro n ⟨y, hy, hyw⟩
    exact show n < m from lt_of_not_ge fun h ↦ hy (by simp [g, hm n h y hyw])
  let F : C(X, ℝ) := ⟨fun x ↦ ∑ᶠ n, g n x, continuous_finsum hg hl⟩
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range F
  obtain ⟨n, hn⟩ := exists_nat_gt M
  refine ⟨Finset.range (n + N), fun x _ ↦ hsub n x ?_⟩
  by_contra h
  have hle : g n x ≤ F x := single_le_finsum n (hl.point_finite x) fun k ↦
    mul_nonneg (Nat.cast_nonneg k) (sub_nonneg.mpr (hb k x).2)
  have hzero := le_antisymm (not_lt.mp h) (hb n x).1
  apply hn.not_ge
  simpa only [g, hzero, sub_zero, mul_one] using hle.trans (hM (mem_range_self x))

/-- A countable homeomorphism group leaves only finitely many exceptional points. -/
theorem compact_of_paracompact_pseudocompact [CountableHomeomorphismGroup X]
    [PseudocompactSpace X] : CompactSpace X :=
  compact_of_finite_exceptions HomeoGroups.finite_inseparable_points fun _ y hx _ h ↦
    by_contra fun hn ↦ hx ⟨y, Ne.symm hn, h⟩

open SatV1 in
/-- The Lindelöf case admits a star-finite refinement by splitting each cell
of the functional cover among the finitely many members supporting it. -/
theorem stronglyParacompact_of_finite_exceptions [LindelofSpace X] {E : Set X}
    (he : E.Finite) (ht : ∀ x y : X, x ∉ E → y ∉ E → Inseparable x y → x = y) :
    StronglyParacompactSpace X := by
  classical
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · refine ⟨fun _ ↦ ∅, fun n ↦ ⟨by simp, ?_, by simp⟩, by simp⟩
    simp only [sUnion_empty, eq_empty_of_isEmpty (univ : Set X)]
  obtain ⟨S, hs, hct, hcov⟩ := isLindelof_univ.elim_countable_subcover_image ho
    (by simpa only [sUnion_eq_biUnion] using hc.ge)
  obtain ⟨u, hu⟩ := hct.exists_eq_range (by
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp (hcov (mem_univ x₀))
    exact ⟨i, hi⟩)
  have hmem (n : ℕ) : u n ∈ U := hs (hu.symm ▸ mem_range_self n)
  rw [hu, biUnion_range] at hcov
  obtain ⟨N, f, hf, hb, hsub, hevent⟩ := cover_functions he ht u (fun n ↦ ho _ (hmem n)) hcov
  have h0 (n : ℕ) (x : X) := (hb n x).1
  have h1 (n : ℕ) (x : X) := (hb n x).2
  have hcover : ⋃ n, {x | f n x = 1} = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨W, hw, m, hm⟩ := hevent x
    exact mem_iUnion.mpr ⟨m, hm m le_rfl x (mem_of_mem_nhds hw)⟩
  have hall := iUnion_starCell h0 h1 _ (fun _ _ h ↦ h) hcover
  let V := {v | ∃ j n, ∃ i ∈ Finset.range (n + N), v = starCell f j n ∩ u i}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨j, n, i, -, rfl⟩
    exact (isOpen_starCell hf j n).inter (ho _ (hmem i))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, n, hx⟩ := mem_iUnion₂.mp (hall.ge (mem_univ x))
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub n x (starCell_subset h0 j n hx))
    exact mem_sUnion.mpr ⟨_, ⟨j, n, i, hi, rfl⟩, hx, hxi⟩
  · rintro _ ⟨_, _, i, -, rfl⟩
    exact ⟨_, hmem i, inter_subset_right⟩
  · rintro _ ⟨j, n, i, -, rfl⟩
    refine (Set.Finite.biUnion (finite_Iio (j + 2)) fun k _ ↦
      Set.Finite.biUnion (finite_Iic k) fun m _ ↦
        (Finset.range (m + N)).finite_toSet.image fun l ↦ starCell f k m ∩ u l).subset ?_
    rintro _ ⟨⟨k, m, l, hl, rfl⟩, x, ⟨hx, -⟩, ⟨hy, -⟩⟩
    have hk : k < j + 2 := lt_of_not_ge fun h ↦
      disjoint_left.mp (disjoint_starCell h0 h1 h n m) hy hx
    exact mem_iUnion₂.mpr ⟨k, hk, mem_iUnion₂.mpr
      ⟨m, starCell_index_le h1 hx, mem_image_of_mem _ hl⟩⟩

/-- A countable homeomorphism group suffices for strong paracompactness here. -/
theorem stronglyParacompact_of_paracompact_lindelof [CountableHomeomorphismGroup X]
    [LindelofSpace X] : StronglyParacompactSpace X :=
  stronglyParacompact_of_finite_exceptions HomeoGroups.finite_inseparable_points
    fun _ y hx _ h ↦ by_contra fun hn ↦ hx ⟨y, Ne.symm hn, h⟩

end TopologyByExample.ExceptionalClosedPoints
