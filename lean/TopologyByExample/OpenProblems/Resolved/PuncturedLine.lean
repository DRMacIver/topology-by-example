/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A finite-dimensional refinement of the real line

Call a set `U` of real numbers open if for every `x ∈ U` all points `y ≠ x` near `x` have a
punctured neighbourhood (in the usual sense) contained in `U`. This refines the usual topology, so
the diagonal is a `Gδ` set. A subspace with a base of clopen sets is countable, so the space is not
a countable union of zero-dimensional subspaces. The covering dimension is at most three: a finite
open cover is refined on the union of the usual interiors as in the line, and the remaining points
form the union of two discrete sets, each of which has disjoint neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PuncturedLine

/-- The points near each point of the set have punctured neighbourhoods in the set. -/
private def Good (U : Set ℝ) : Prop := ∀ x ∈ U, ∀ᶠ y in 𝓝[≠] x, U ∈ 𝓝[≠] y

@[implicit_reducible]
private def tau : TopologicalSpace ℝ where
  IsOpen := Good
  isOpen_univ := fun _ _ ↦ Eventually.of_forall fun _ ↦ univ_mem
  isOpen_inter U V hU hV := fun x hx ↦ by
    filter_upwards [hU x hx.1, hV x hx.2] with y h₁ h₂ using inter_mem h₁ h₂
  isOpen_sUnion S hS := fun x ⟨U, hU, hx⟩ ↦ by
    filter_upwards [hS U hU x hx] with y h using mem_of_superset h (subset_sUnion_of_mem hU)

private theorem good_of_isOpen {U : Set ℝ} (hU : IsOpen U) : Good U := fun x hx ↦ by
  filter_upwards [mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hx)] with y hy
  exact mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hy)

private theorem tau_le : tau ≤ (inferInstance : TopologicalSpace ℝ) := fun _ hU ↦ good_of_isOpen hU

/-! ### Zero-dimensional subspaces are countable -/

private theorem split {X : Type*} [TopologicalSpace X] {A O : Set X} (h : ZeroDimensionalSpace A)
    (hO : IsOpen O) {x : X} (hx : x ∈ A) (hxO : x ∈ O) : ∃ G H : Set X, IsOpen G ∧ IsOpen H ∧
      x ∈ G ∧ A ∩ G ⊆ O ∧ A ⊆ G ∪ H ∧ ∀ y ∈ A, y ∈ G → y ∉ H := by
  obtain ⟨V, hV, hxV, hVO⟩ := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
    h).exists_subset_of_mem_open
    (show (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' O from hxO) (hO.preimage continuous_subtypeVal)
  obtain ⟨G, hG, hGV⟩ := isOpen_induced_iff.1 hV.isOpen
  obtain ⟨H, hH, hHV⟩ := isOpen_induced_iff.1 hV.compl.isOpen
  have h₁ (y : X) (hy : y ∈ A) : y ∈ G ↔ (⟨y, hy⟩ : A) ∈ V := by
    rw [← hGV]
    rfl
  have h₂ (y : X) (hy : y ∈ A) : y ∈ H ↔ (⟨y, hy⟩ : A) ∉ V := by
    rw [← mem_compl_iff, ← hHV]
    rfl
  refine ⟨G, H, hG, hH, (h₁ x hx).2 hxV, fun y hy ↦ hVO ((h₁ y hy.1).1 hy.2), fun y hy ↦ ?_,
    fun y hy hG hH ↦ (h₂ y hy).1 hH ((h₁ y hy).1 hG)⟩
  by_cases hyV : (⟨y, hy⟩ : A) ∈ V
  · exact Or.inl ((h₁ y hy).2 hyV)
  · exact Or.inr ((h₂ y hy).2 hyV)

/-- An uncountable set of real numbers has a nonempty subset that accumulates at its points. -/
private theorem exists_crowded {A : Set ℝ} (hA : ¬ A.Countable) :
    ∃ B ⊆ A, B.Nonempty ∧ ∀ x ∈ B, ∃ᶠ y in 𝓝[≠] x, y ∈ B := by
  set S : Set (Set ℝ) := {U ∈ countableBasis ℝ | (A ∩ U).Countable}
  have hS : (A ∩ ⋃₀ S).Countable := by
    rw [sUnion_eq_biUnion, inter_iUnion₂]
    exact ((countable_countableBasis ℝ).mono (sep_subset _ _)).biUnion
      fun U (hU : U ∈ countableBasis ℝ ∧ _) ↦ hU.2
  refine ⟨A \ ⋃₀ S, sdiff_subset, ?_, fun x hx ↦ ?_⟩
  · by_contra h
    refine hA (Countable.mono ?_ hS)
    exact fun x hx ↦ ⟨hx, by_contra fun h' ↦ h ⟨x, hx, h'⟩⟩
  · intro h
    obtain ⟨U, hU, hxU, hUs⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.1
      (eventually_nhdsWithin_iff.1 h)
    refine hx.2 ⟨U, ⟨hU, Countable.mono (fun y hy ↦ ?_) (hS.union (countable_singleton x))⟩, hxU⟩
    by_cases hyx : y = x
    · exact Or.inr hyx
    · exact Or.inl ⟨hy.1, by_contra fun h' ↦ hUs hy.2 hyx ⟨hy.1, h'⟩⟩

private theorem countable_of_zero {A : Set ℝ}
    (h : @ZeroDimensionalSpace A (@instTopologicalSpaceSubtype ℝ (· ∈ A) tau)) : A.Countable := by
  by_contra hA
  obtain ⟨B, hBA, ⟨x, hx⟩, hB⟩ := exists_crowded hA
  obtain ⟨a, ha, haB'⟩ := exists_seq_forall_of_frequently (l := 𝓝[≠] x)
    ((hB x hx).and_eventually self_mem_nhdsWithin)
  have haB (n : ℕ) : a n ∈ B := (haB' n).1
  have hax (n : ℕ) : a n ≠ x := (haB' n).2
  have hO : Good (range a)ᶜ := by
    intro w _
    have hw : ∀ᶠ y in 𝓝[≠] w, y ≠ x := by
      by_cases h : w = x
      · exact h ▸ self_mem_nhdsWithin
      · exact mem_nhdsWithin_of_mem_nhds (isOpen_compl_singleton.mem_nhds h)
    filter_upwards [hw] with y hy
    obtain ⟨V, W, hV, hW, hyV, hxW, hVW⟩ := t2_separation hy
    obtain ⟨N, hN⟩ := eventually_atTop.1
      ((ha.mono_right nhdsWithin_le_nhds).eventually (hW.mem_nhds hxW))
    have hT : ((a '' Iio N) \ {y}).Finite := ((finite_Iio N).image a).subset sdiff_subset
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hyV), mem_nhdsWithin_of_mem_nhds
      (hT.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl), self_mem_nhdsWithin] with z hz hz' hzy
    rintro ⟨n, rfl⟩
    by_cases hn : n < N
    · exact hz' ⟨mem_image_of_mem _ hn, hzy⟩
    · exact disjoint_left.1 hVW hz (hN n (not_lt.1 hn))
  obtain ⟨G, H, hG, hH, hxG, hGO, hGH, hd⟩ := @split ℝ tau A _ h hO x (hBA hx)
    (by rintro ⟨n, hn⟩; exact hax n hn)
  obtain ⟨n, hn⟩ := (ha.eventually (hG x hxG)).exists
  have haA := hBA (haB n)
  have hnH : a n ∈ H := (hGH haA).resolve_left fun h ↦ hGO ⟨haA, h⟩ (mem_range_self n)
  obtain ⟨y, hyB, hy₁, hy₂, hyn⟩ := ((hB _ (haB n)).and_eventually
    ((eventually_eventually_nhdsWithin.2 hn).and ((hH _ hnH).and self_mem_nhdsWithin))).exists
  rw [(isOpen_compl_singleton (x := a n)).nhdsWithin_eq hyn] at hy₁
  obtain ⟨z, hz, h₁, h₂⟩ := ((hB y hyB).and_eventually
    (Filter.Eventually.and (mem_nhdsWithin_of_mem_nhds hy₁) hy₂)).exists
  exact hd z (hBA hz) h₁ h₂

/-! ### The covering dimension -/

/-- The points of a discrete set have disjoint neighbourhoods. -/
private theorem exists_disjoint {D : Set ℝ} (hD : ∀ x ∈ D, ∀ᶠ y in 𝓝[≠] x, y ∉ D) :
    ∃ J : ℝ → Set ℝ, (∀ x, IsOpen (J x)) ∧ (∀ x, x ∈ J x) ∧
      ∀ x ∈ D, ∀ y ∈ D, ∀ z, z ∈ J x → z ∈ J y → x = y := by
  have h (x : ℝ) : ∃ ε > 0, x ∈ D → ∀ y ∈ D, y ≠ x → ε ≤ dist y x := by
    by_cases hx : x ∈ D
    · obtain ⟨ε, hε, h⟩ := Metric.mem_nhdsWithin_iff.1 (hD x hx)
      exact ⟨ε, hε, fun _ y hy hyx ↦ not_lt.1 fun hd ↦ h ⟨hd, hyx⟩ hy⟩
    · exact ⟨1, one_pos, fun h ↦ (hx h).elim⟩
  choose ε hε h using h
  refine ⟨fun x ↦ Metric.ball x (ε x / 2), fun x ↦ Metric.isOpen_ball,
    fun x ↦ Metric.mem_ball_self (half_pos (hε x)), fun x hx y hy z hzx hzy ↦ ?_⟩
  by_contra hne
  have h₁ := h x hx y hy (Ne.symm hne)
  have h₂ := h y hy x hx hne
  rw [Metric.mem_ball] at hzx hzy
  have h₃ := dist_triangle_left x y z
  rw [dist_comm y x] at h₁
  linarith

/-- An open family with the points of a discrete set in one member each. -/
private theorem exists_family {D : Set ℝ} (hD : ∀ x ∈ D, ∀ᶠ y in 𝓝[≠] x, y ∉ D) {m : ℕ}
    {U : Fin m → Set ℝ} (hU : ∀ i, Good (U i)) (hc : ⋃ i, U i = univ) :
    ∃ V : Fin m → Set ℝ, (∀ i, Good (V i)) ∧ (∀ i, V i ⊆ U i) ∧ D ⊆ ⋃ i, V i ∧
      ∀ x, {i | x ∈ V i}.ncard ≤ 1 := by
  obtain ⟨J, hJ, hJx, hd⟩ := exists_disjoint hD
  choose i hi using fun x ↦ mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, U i)
  refine ⟨fun j ↦ ⋃ x ∈ {x ∈ D | i x = j}, J x ∩ U j, fun j ↦ ?_, fun j ↦ ?_, fun x hx ↦ ?_,
    fun x ↦ ?_⟩
  · exact @isOpen_biUnion _ _ tau _ _ fun x _ ↦
      @IsOpen.inter _ tau _ _ (good_of_isOpen (hJ x)) (hU j)
  · exact iUnion₂_subset fun x _ ↦ inter_subset_right
  · exact mem_iUnion.2 ⟨i x, mem_iUnion₂.2 ⟨x, ⟨hx, rfl⟩, hJx x, hi x⟩⟩
  · refine (ncard_le_one (toFinite _)).2 fun j hj k hk ↦ ?_
    obtain ⟨y, ⟨hy, rfl⟩, hxy, -⟩ := mem_iUnion₂.1 hj
    obtain ⟨z, ⟨hz, rfl⟩, hxz, -⟩ := mem_iUnion₂.1 hk
    rw [hd y hy z hz x hxy hxz]

private theorem dimension : @TopologyByExample.CoveringDimLe ℝ tau 3 := by
  intro m U hU hc
  replace hU : ∀ i, Good (U i) := hU
  set G : Set ℝ := ⋃ i, interior (U i) with hGdef
  have hd : TopologyByExample.CoveringDimLe G 1 := by
    have : EmbeddableInRealLine G := ⟨⟨_, IsEmbedding.subtypeVal⟩⟩
    exact (PolishSpaces.embeddableInRealLine_dimAtMostOne (X := G)).out
  obtain ⟨V, hVo, hVU, hVc, hVn⟩ := hd m (fun i ↦ Subtype.val ⁻¹' interior (U i))
    (fun i ↦ isOpen_interior.preimage continuous_subtypeVal) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 x.property
      exact mem_iUnion.2 ⟨i, hi⟩)
  have hGo : IsOpen G := isOpen_iUnion fun _ ↦ isOpen_interior
  set R' : Set ℝ := {x | ∃ᶠ y in 𝓝[≠] x, y ∉ G}
  have hR' (x : ℝ) : ∀ᶠ y in 𝓝[≠] x, y ∉ R' := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, U i)
    filter_upwards [hU i x hi] with y hy h
    refine h ?_
    filter_upwards [eventually_eventually_nhdsWithin.2 hy, self_mem_nhdsWithin] with z hz hzy
    have : U i ∈ 𝓝 z := by
      rwa [← (isOpen_compl_singleton (x := y)).nhdsWithin_eq hzy]
    exact not_not.2 (mem_iUnion.2 ⟨i, mem_interior_iff_mem_nhds.2 this⟩)
  obtain ⟨P, hPo, hPU, hPc, hPn⟩ := exists_family (D := R') (fun x _ ↦ hR' x) hU hc
  obtain ⟨Q, hQo, hQU, hQc, hQn⟩ := exists_family (D := Gᶜ \ R') (fun x hx ↦ by
    filter_upwards [not_frequently.1 hx.2] with y hy h using hy h.1) hU hc
  refine ⟨fun i ↦ (Subtype.val '' V i ∪ P i) ∪ Q i, fun i ↦ ?_, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
  · exact @IsOpen.union _ _ _ tau (@IsOpen.union _ _ _ tau
      (good_of_isOpen (hGo.isOpenMap_subtypeVal _ (hVo i))) (hPo i)) (hQo i)
  · refine union_subset (union_subset ?_ (hPU i)) (hQU i)
    rintro _ ⟨x, hx, rfl⟩
    exact interior_subset (hVU i hx)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ G
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hVc ▸ mem_univ (⟨x, hx⟩ : G) : _ ∈ ⋃ i, V i)
      exact mem_iUnion.2 ⟨i, Or.inl (Or.inl ⟨_, hi, rfl⟩)⟩
    · by_cases hx' : x ∈ R'
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hPc hx')
        exact mem_iUnion.2 ⟨i, Or.inl (Or.inr hi)⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hQc ⟨hx, hx'⟩)
        exact mem_iUnion.2 ⟨i, Or.inr hi⟩
  · have h₁ : {i | x ∈ Subtype.val '' V i}.ncard ≤ 2 := by
      by_cases hx : x ∈ G
      · refine (ncard_le_ncard (fun i hi ↦ ?_) (toFinite _)).trans (hVn ⟨x, hx⟩)
        obtain ⟨y, hy, rfl⟩ := hi
        exact hy
      · rw [show {i | x ∈ Subtype.val '' V i} = ∅ from eq_empty_of_forall_notMem fun i ⟨y, _, h⟩ ↦
          hx (h ▸ y.property), ncard_empty]
        exact Nat.zero_le _
    have h₂ := ncard_union_le ({i | x ∈ Subtype.val '' V i} ∪ {i | x ∈ P i}) {i | x ∈ Q i}
    have h₃ := ncard_union_le {i | x ∈ Subtype.val '' V i} {i | x ∈ P i}
    have h₄ := hPn x
    have h₅ := hQn x
    exact h₂.trans (by omega)

open FrontierMined in
/-- A space of finite covering dimension with a `Gδ` diagonal need not be a countable union of
zero-dimensional subspaces. -/
theorem op11278 : RankedTriple0082 := by
  refine ⟨ℝ, tau, fun h ↦ ?_, @FiniteDimensionalSpace.mk _ tau ⟨3, dimension⟩, ?_⟩
  · obtain ⟨A, hA, hz⟩ := h.out
    exact not_countable_univ (hA ▸ countable_iUnion fun n ↦ countable_of_zero (hz n))
  · obtain ⟨T, hT, hTc, h⟩ := (isClosed_diagonal (X := ℝ)).isGδ
    refine ⟨T, fun U hU ↦ ?_, hTc, h⟩
    have hc := @continuous_id_of_le ℝ tau _ tau_le
    exact @IsOpen.preimage _ _ (@instTopologicalSpaceProd ℝ ℝ tau tau) _ _
      (@Continuous.prodMap _ _ _ _ _ _ tau tau _ _ hc hc) _ (hT U hU)

end TopologyByExample.OpenProblems.Resolved.PuncturedLine
