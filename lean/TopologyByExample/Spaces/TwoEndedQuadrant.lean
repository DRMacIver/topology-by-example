/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Two-ended quadrant

The first quadrant `[0, ∞)²` with its Euclidean topology, adjoined with two ends: a column end `c`
whose basic neighbourhoods are `{c} ∪ {x > N}` and a row end `r` whose basic neighbourhoods are
`{r} ∪ {y > N}`.

This space is contractible, embedded-arc connected, first countable, locally Hausdorff,
semiregular, and sober, while failing unique sequential limits and closed retracts.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The two-ended quadrant: the closed first quadrant `ℝ≥0 × ℝ≥0` together with a horizontal end
`colEnd` (`x → ∞`) and a vertical end `rowEnd` (`y → ∞`). -/
inductive TwoEndedQuadrant : Type
  /-- A point in the Euclidean quadrant `[0, ∞)²`. -/
  | pt : ℝ≥0 × ℝ≥0 → TwoEndedQuadrant
  /-- The end as the first coordinate tends to `∞`. -/
  | colEnd : TwoEndedQuadrant
  /-- The end as the second coordinate tends to `∞`. -/
  | rowEnd : TwoEndedQuadrant

namespace TwoEndedQuadrant

instance : Nonempty TwoEndedQuadrant := ⟨pt (0, 0)⟩

/-- A set is open if its trace on the quadrant is Euclidean-open and it contains a horizontal
half-plane whenever it contains `colEnd` and a vertical half-plane whenever it contains
`rowEnd`. -/
instance : TopologicalSpace TwoEndedQuadrant where
  IsOpen U :=
    IsOpen (pt ⁻¹' U) ∧
      (colEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.1 → pt p ∈ U) ∧
      (rowEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.2 → pt p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hcU, hcV⟩ ↦ ?_, fun ⟨hrU, hrV⟩ ↦ ?_⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.1 hcU
      obtain ⟨N₂, hN₂⟩ := hV.2.1 hcV
      exact ⟨max N₁ N₂, fun p hp ↦ ⟨hN₁ p (lt_of_le_of_lt (le_max_left _ _) hp),
        hN₂ p (lt_of_le_of_lt (le_max_right _ _) hp)⟩⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2 hrU
      obtain ⟨N₂, hN₂⟩ := hV.2.2 hrV
      exact ⟨max N₁ N₂, fun p hp ↦ ⟨hN₁ p (lt_of_le_of_lt (le_max_left _ _) hp),
        hN₂ p (lt_of_le_of_lt (le_max_right _ _) hp)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hUS, hcU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.1 hcU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩
    · rintro ⟨U, hUS, hrU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.2 hrU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩

theorem isOpen_iff {U : Set TwoEndedQuadrant} :
    IsOpen U ↔
      IsOpen (pt ⁻¹' U) ∧
        (colEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.1 → pt p ∈ U) ∧
        (rowEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.2 → pt p ∈ U) :=
  Iff.rfl

/-- The inclusion of the Euclidean quadrant is injective. -/
theorem pt_injective : Function.Injective pt := fun _ _ h ↦ by injection h

/-- The inclusion of the Euclidean quadrant is an open embedding. -/
theorem isOpenEmbedding_pt : IsOpenEmbedding pt := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ pt_injective ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro V hV
    rw [isOpen_iff]
    refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_, ?_⟩
    · rintro ⟨_, _, h⟩; cases h
    · rintro ⟨_, _, h⟩; cases h

/-- Basic open neighbourhood `{colEnd} ∪ {pt p | N < p.1}` of `colEnd`. -/
def colNbhd (N : ℝ≥0) : Set TwoEndedQuadrant :=
  {x | match x with
    | pt p => N < p.1
    | colEnd => True
    | rowEnd => False}

/-- Basic open neighbourhood `{rowEnd} ∪ {pt p | N < p.2}` of `rowEnd`. -/
def rowNbhd (N : ℝ≥0) : Set TwoEndedQuadrant :=
  {x | match x with
    | pt p => N < p.2
    | colEnd => False
    | rowEnd => True}

theorem isOpen_colNbhd (N : ℝ≥0) : IsOpen (colNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩, fun h ↦ False.elim h⟩
  change IsOpen {p : ℝ≥0 × ℝ≥0 | N < p.1}
  exact isOpen_lt continuous_const continuous_fst

theorem isOpen_rowNbhd (N : ℝ≥0) : IsOpen (rowNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ False.elim h, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩⟩
  change IsOpen {p : ℝ≥0 × ℝ≥0 | N < p.2}
  exact isOpen_lt continuous_const continuous_snd

/-- The coordinate-swap involution of the two-ended quadrant. -/
def swapFun : TwoEndedQuadrant → TwoEndedQuadrant
  | pt p => pt (p.2, p.1)
  | colEnd => rowEnd
  | rowEnd => colEnd

theorem swapFun_involutive : Function.Involutive swapFun := by
  intro x
  cases x with
  | pt p => rfl
  | colEnd => rfl
  | rowEnd => rfl

theorem continuous_swapFun : Continuous swapFun := by
  rw [continuous_def]
  intro U hU
  obtain ⟨hpt, hcol, hrow⟩ := isOpen_iff.mp hU
  rw [isOpen_iff]
  refine ⟨?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
  · have heq : pt ⁻¹' (swapFun ⁻¹' U) = Prod.swap ⁻¹' (pt ⁻¹' U) := rfl
    rw [heq]
    exact hpt.preimage continuous_swap
  · obtain ⟨N, hN⟩ := hrow hc
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩
  · obtain ⟨N, hN⟩ := hcol hr
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩

/-- The coordinate-swap homeomorphism exchanging `colEnd` and `rowEnd`. -/
def swap : TwoEndedQuadrant ≃ₜ TwoEndedQuadrant where
  toFun := swapFun
  invFun := swapFun
  left_inv := swapFun_involutive
  right_inv := swapFun_involutive
  continuous_toFun := continuous_swapFun
  continuous_invFun := continuous_swapFun

/-- Any quadrant point is Hausdorff-separated from every other point of `TwoEndedQuadrant`. -/
theorem t2_separation_pt (p : ℝ≥0 × ℝ≥0) {y : TwoEndedQuadrant} (hy : pt p ≠ y) :
    ∃ U V : Set TwoEndedQuadrant, IsOpen U ∧ IsOpen V ∧ pt p ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | pt q =>
    have hpq : p ≠ q := fun h ↦ hy (congrArg pt h)
    obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hpq
    exact ⟨pt '' U, pt '' V, isOpenEmbedding_pt.isOpenMap _ hU,
      isOpenEmbedding_pt.isOpenMap _ hV, ⟨p, hpU, rfl⟩, ⟨q, hqV, rfl⟩,
      disjoint_image_of_injective pt_injective hUV⟩
  | colEnd =>
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | q.1 < p.1 + 1}
    refine ⟨U, colNbhd (p.1 + 1),
      isOpenEmbedding_pt.isOpenMap _ (isOpen_lt continuous_fst continuous_const),
      isOpen_colNbhd _, ⟨p, lt_add_one p.1, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, hq'⟩
    exact not_lt_of_gt hq hq'
  | rowEnd =>
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | q.2 < p.2 + 1}
    refine ⟨U, rowNbhd (p.2 + 1),
      isOpenEmbedding_pt.isOpenMap _ (isOpen_lt continuous_snd continuous_const),
      isOpen_rowNbhd _, ⟨p, lt_add_one p.2, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, hq'⟩
    exact not_lt_of_gt hq hq'

/-- The two-ended quadrant is T₁. -/
instance t1Space : T1Space TwoEndedQuadrant := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  cases x with
  | pt p =>
    obtain ⟨U, _, hU, _, hpU, hyV, hUV⟩ := t2_separation_pt p hxy
    exact ⟨U, hU, hpU, fun hyU ↦ disjoint_left.mp hUV hyU hyV⟩
  | colEnd =>
    cases y with
    | pt q => exact ⟨colNbhd (q.1 + 1), isOpen_colNbhd _, trivial, not_lt_of_gt (lt_add_one q.1)⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact ⟨colNbhd 0, isOpen_colNbhd 0, trivial, id⟩
  | rowEnd =>
    cases y with
    | pt q => exact ⟨rowNbhd (q.2 + 1), isOpen_rowNbhd _, trivial, not_lt_of_gt (lt_add_one q.2)⟩
    | colEnd => exact ⟨rowNbhd 0, isOpen_rowNbhd 0, trivial, id⟩
    | rowEnd => exact absurd rfl hxy

/-- The sets `colNbhd (n : ℝ≥0)` form a countable neighbourhood basis at `colEnd`. -/
theorem hasBasis_nhds_colEnd :
    (𝓝 colEnd).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ colNbhd (n : ℝ≥0)) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVopen, hcV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hVopen).2.1 hcV
    obtain ⟨n, hn⟩ := exists_nat_gt N
    refine ⟨n, trivial, fun x hx ↦ hVU ?_⟩
    cases x with
    | colEnd => exact hcV
    | rowEnd => exact False.elim hx
    | pt p => exact hN p (lt_trans hn hx)
  · rintro ⟨n, -, hsub⟩
    exact mem_nhds_iff.mpr ⟨colNbhd (n : ℝ≥0), hsub, isOpen_colNbhd _, trivial⟩

/-- The two-ended quadrant is first countable. -/
theorem firstCountableTopology : FirstCountableTopology TwoEndedQuadrant := by
  constructor
  intro x
  cases x with
  | pt p =>
    rw [← isOpenEmbedding_pt.map_nhds_eq p]
    infer_instance
  | colEnd => exact hasBasis_nhds_colEnd.isCountablyGenerated
  | rowEnd =>
    have h := (swap.map_nhds_eq colEnd).symm
    change 𝓝 rowEnd = Filter.map swap (𝓝 colEnd) at h
    rw [h]
    have := hasBasis_nhds_colEnd.isCountablyGenerated
    infer_instance

/-- The open subspace `TwoEndedQuadrant \ {rowEnd}` is Hausdorff. -/
theorem t2Space_ne_rowEnd : T2Space {x : TwoEndedQuadrant // x ≠ rowEnd} := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  cases hx : x.val with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hyV, hUV⟩ := t2_separation_pt p (hx ▸ hval)
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
      hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
      by change x.val ∈ U; rwa [hx], hyV, hUV.preimage Subtype.val⟩
  | colEnd =>
    cases hy : y.val with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hxV, hUV⟩ := t2_separation_pt q (hy ▸ hval.symm)
      exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' U,
        hV.preimage continuous_subtypeVal, hU.preimage continuous_subtypeVal,
        hxV, by change y.val ∈ U; rwa [hy], hUV.symm.preimage Subtype.val⟩
    | colEnd => exact absurd (hx.trans hy.symm) hval
    | rowEnd => exact absurd hy y.property
  | rowEnd => exact absurd hx x.property

/-- The two-ended quadrant is locally Hausdorff. -/
theorem locallyHausdorffSpace : LocallyHausdorffSpace TwoEndedQuadrant := by
  constructor
  intro x
  cases x with
  | pt p =>
    refine ⟨{z | z ≠ rowEnd}, ?_, t2Space_ne_rowEnd⟩
    exact (isClosed_singleton (x := rowEnd)).isOpen_compl.mem_nhds (by simp)
  | colEnd =>
    refine ⟨{z | z ≠ rowEnd}, ?_, t2Space_ne_rowEnd⟩
    exact (isClosed_singleton (x := rowEnd)).isOpen_compl.mem_nhds (by simp)
  | rowEnd =>
    refine ⟨{z | z ≠ colEnd}, (isClosed_singleton (x := colEnd)).isOpen_compl.mem_nhds (by simp),
      ?_⟩
    have e : {z : TwoEndedQuadrant // z ≠ colEnd} ≃ₜ {z : TwoEndedQuadrant // z ≠ rowEnd} :=
      { toFun := fun z ↦ ⟨swap z.val, fun h ↦ z.property (by
          have h' := congrArg swap h
          have h1 : swap (swap z.val) = z.val := swapFun_involutive z.val
          rw [h1] at h'
          exact h')⟩
        invFun := fun z ↦ ⟨swap z.val, fun h ↦ z.property (by
          have h' := congrArg swap h
          have h1 : swap (swap z.val) = z.val := swapFun_involutive z.val
          rw [h1] at h'
          exact h')⟩
        left_inv := fun z ↦ Subtype.ext (swapFun_involutive z.val)
        right_inv := fun z ↦ Subtype.ext (swapFun_involutive z.val)
        continuous_toFun := (swap.continuous.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (swap.continuous.comp continuous_subtypeVal).subtype_mk _ }
    let : T2Space {z : TwoEndedQuadrant // z ≠ rowEnd} := t2Space_ne_rowEnd
    exact e.isEmbedding.t2Space

/-- For `N > 0`, `colNbhd N` is regular open. -/
theorem isRegularOpen_colNbhd {N : ℝ≥0} (hN : 0 < N) : IsRegularOpen (colNbhd N) := by
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure (isOpen_colNbhd N))
  have hcl : closure (colNbhd N) ⊆ {x | match x with
      | pt p => N ≤ p.1
      | colEnd => True
      | rowEnd => True} := by
    refine closure_minimal (fun x hx ↦ ?_) ?_
    · cases x with
      | pt p => exact le_of_lt hx
      | colEnd => trivial
      | rowEnd => trivial
    · rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, fun h ↦ False.elim (h trivial), fun h ↦ False.elim (h trivial)⟩
      have heq : pt ⁻¹' ({x | match x with
          | pt p => N ≤ p.1
          | colEnd => True
          | rowEnd => True}ᶜ) = {p : ℝ≥0 × ℝ≥0 | p.1 < N} := by
        ext p
        simp only [preimage_compl, preimage_ofPred_eq, mem_compl_iff, mem_ofPred_eq, not_le]
      rw [heq]
      exact isOpen_lt continuous_fst continuous_const
  intro x hx
  cases x with
  | colEnd => trivial
  | rowEnd =>
    obtain ⟨M, hM⟩ := (isOpen_iff.mp isOpen_interior).2.2 hx
    have h0 : pt (0, M + 1) ∈ closure (colNbhd N) :=
      interior_subset (hM (0, M + 1) (lt_add_one M))
    have hle : N ≤ (0 : ℝ≥0) := hcl h0
    exact absurd (lt_of_lt_of_le hN hle) (lt_irrefl 0)
  | pt p =>
    have hopen : IsOpen (pt ⁻¹' interior (closure (colNbhd N))) :=
      (isOpen_iff.mp isOpen_interior).1
    have hp : p ∈ pt ⁻¹' interior (closure (colNbhd N)) := hx
    by_contra hnot
    have hple : p.1 ≤ N := le_of_not_gt hnot
    have hge : N ≤ p.1 := hcl (interior_subset hx)
    have hpeq : p.1 = N := le_antisymm hple hge
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen p hp
    let δ : ℝ≥0 := min (N / 2) (Real.toNNReal (ε / 2))
    have hδpos : 0 < δ := lt_min (half_pos hN) (Real.toNNReal_pos.mpr (half_pos hε))
    have hδleN : δ ≤ N := le_trans (min_le_left _ _) (half_le_self zero_le)
    let q : ℝ≥0 × ℝ≥0 := (N - δ, p.2)
    have hdist : dist q p < ε := by
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq, hpeq]
      rw [NNReal.coe_sub hδleN, sub_sub_cancel_left, abs_neg, abs_of_nonneg δ.coe_nonneg]
      have hδle : (δ : ℝ) ≤ ε / 2 := by
        calc (δ : ℝ) ≤ ((Real.toNNReal (ε / 2) : ℝ≥0) : ℝ) := by exact_mod_cast min_le_right _ _
          _ = ε / 2 := Real.coe_toNNReal _ (half_pos hε).le
      linarith
    have hq : pt q ∈ closure (colNbhd N) := interior_subset (hball hdist)
    have hqge : N ≤ N - δ := hcl hq
    have hlt : N - δ < N := tsub_lt_self hN hδpos
    exact not_lt_of_ge hqge hlt

/-- The two-ended quadrant is semiregular. -/
theorem semiregularSpace : SemiregularSpace TwoEndedQuadrant := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  cases x with
  | colEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.1 hx
    refine ⟨colNbhd (max N 1), ?_, trivial, fun y hy ↦ ?_⟩
    · exact isRegularOpen_colNbhd (lt_of_lt_of_le zero_lt_one (le_max_right N 1))
    · cases y with
      | colEnd => exact hx
      | rowEnd => exact False.elim hy
      | pt p => exact hN p (lt_of_le_of_lt (le_max_left N 1) hy)
  | rowEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.2 hx
    have hreg : IsRegularOpen (rowNbhd (max N 1)) := by
      have heq : rowNbhd (max N 1) = swap ⁻¹' colNbhd (max N 1) := by
        ext z; cases z <;> rfl
      rw [heq, isRegularOpen_iff, ← swap.preimage_closure, ← swap.preimage_interior,
        isRegularOpen_iff.mp
          (isRegularOpen_colNbhd (lt_of_lt_of_le zero_lt_one (le_max_right N 1)))]
    refine ⟨rowNbhd (max N 1), hreg, trivial, fun y hy ↦ ?_⟩
    cases y with
    | rowEnd => exact hx
    | colEnd => exact False.elim hy
    | pt p => exact hN p (lt_of_le_of_lt (le_max_left N 1) hy)
  | pt p =>
    have hptU : IsOpen (pt ⁻¹' U) := (isOpen_iff.mp hU).1
    obtain ⟨δ, hδ, hcb⟩ := Metric.mem_nhds_iff.mp (hptU.mem_nhds hx)
    let r := δ / 2
    have hr : 0 < r := half_pos hδ
    have hcbSub : Metric.closedBall p r ⊆ pt ⁻¹' U :=
      Subset.trans (Metric.closedBall_subset_ball (half_lt_self hδ)) hcb
    let W : Set (ℝ≥0 × ℝ≥0) := interior (closure (Metric.ball p r))
    have hpW : p ∈ W := interior_maximal subset_closure Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hWsub : W ⊆ Metric.closedBall p r :=
      Subset.trans interior_subset
        (closure_minimal Metric.ball_subset_closedBall Metric.isClosed_closedBall)
    have hcbClosed : IsClosed (pt '' Metric.closedBall p r) := by
      rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · have heq : pt ⁻¹' (pt '' Metric.closedBall p r)ᶜ = (Metric.closedBall p r)ᶜ := by
          rw [preimage_compl, preimage_image_eq _ pt_injective]
        rw [heq]
        exact Metric.isClosed_closedBall.isOpen_compl
      · intro _
        refine ⟨p.1 + Real.toNNReal r + 1, fun q hq hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        have hqeq : q' = q := pt_injective hEq
        rw [hqeq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h1 : (q.1 : ℝ) - (p.1 : ℝ) ≤ r := by
          calc (q.1 : ℝ) - (p.1 : ℝ) ≤ |(q.1 : ℝ) - (p.1 : ℝ)| := le_abs_self _
            _ = dist q.1 p.1 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_left _ _
            _ ≤ r := hd
        have hq' : (p.1 : ℝ) + r + 1 < (q.1 : ℝ) := by
          have : ((p.1 + Real.toNNReal r + 1 : ℝ≥0) : ℝ) < (q.1 : ℝ) := hq
          simpa only [gt_iff_lt, NNReal.coe_add, Real.coe_toNNReal r hr.le,
              NNReal.coe_one] using this
        linarith
      · intro _
        refine ⟨p.2 + Real.toNNReal r + 1, fun q hq hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        have hqeq : q' = q := pt_injective hEq
        rw [hqeq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h2 : (q.2 : ℝ) - (p.2 : ℝ) ≤ r := by
          calc (q.2 : ℝ) - (p.2 : ℝ) ≤ |(q.2 : ℝ) - (p.2 : ℝ)| := le_abs_self _
            _ = dist q.2 p.2 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_right _ _
            _ ≤ r := hd
        have hq' : (p.2 : ℝ) + r + 1 < (q.2 : ℝ) := by
          have : ((p.2 + Real.toNNReal r + 1 : ℝ≥0) : ℝ) < (q.2 : ℝ) := hq
          simpa only [gt_iff_lt, NNReal.coe_add, Real.coe_toNNReal r hr.le,
              NNReal.coe_one] using this
        linarith
    have hclSub : closure (pt '' W) ⊆ range pt :=
      Subset.trans (closure_minimal (image_mono hWsub) hcbClosed) (image_subset_range _ _)
    have hclEq : closure (pt '' W) = pt '' closure W := by
      refine subset_antisymm ?_ (image_closure_subset_closure_image isOpenEmbedding_pt.continuous)
      intro y hy
      obtain ⟨q, rfl⟩ := hclSub hy
      refine ⟨q, ?_, rfl⟩
      rw [mem_closure_iff]
      intro V hV hqV
      obtain ⟨z, hzV, hzW⟩ := mem_closure_iff.mp hy (pt '' V) (isOpenEmbedding_pt.isOpenMap _ hV)
        ⟨q, hqV, rfl⟩
      obtain ⟨q', hq'V, rfl⟩ := hzV
      obtain ⟨q'', hq''W, hEq⟩ := hzW
      exact ⟨q', hq'V, pt_injective hEq ▸ hq''W⟩
    have hintEq : interior (closure (pt '' W)) = pt '' interior (closure W) := by
      refine subset_antisymm ?_ ?_
      · intro y hy
        obtain ⟨q, rfl⟩ := hclSub (interior_subset hy)
        refine ⟨q, ?_, rfl⟩
        have hopen : IsOpen (pt ⁻¹' interior (closure (pt '' W))) :=
          isOpen_interior.preimage isOpenEmbedding_pt.continuous
        have hsub : pt ⁻¹' interior (closure (pt '' W)) ⊆ closure W := by
          intro q' hq'
          have hmem : pt q' ∈ pt '' closure W := hclEq ▸ interior_subset hq'
          obtain ⟨q'', hq'', hEq⟩ := hmem
          exact pt_injective hEq ▸ hq''
        exact interior_maximal hsub hopen hy
      · rw [hclEq]
        exact interior_maximal (image_mono interior_subset)
          (isOpenEmbedding_pt.isOpenMap _ isOpen_interior)
    refine ⟨pt '' W, ?_, ⟨p, hpW, rfl⟩, image_subset_iff.mpr (Subset.trans hWsub hcbSub)⟩
    rw [mem_ofPred_eq, isRegularOpen_iff, hintEq,
      isRegularOpen_iff.mp (isRegularOpen_interior_closure (Metric.ball p r))]

/-- The diagonal sequence `(n, n)` converges to both `colEnd` and `rowEnd`, so the two-ended
quadrant does not have unique sequential limits. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace TwoEndedQuadrant := by
  intro h
  let u : ℕ → TwoEndedQuadrant := fun n ↦ pt (n, n)
  have hcol : Tendsto u atTop (𝓝 colEnd) := by
    rw [hasBasis_nhds_colEnd.tendsto_right_iff]
    intro N _
    filter_upwards [eventually_gt_atTop N] with n hn
    change (N : ℝ≥0) < (n : ℝ≥0)
    exact_mod_cast hn
  have hrow : Tendsto u atTop (𝓝 rowEnd) := by
    have hsw : swap ∘ u = u := by ext n; rfl
    rw [← hsw]
    exact (swap.continuous.tendsto colEnd).comp hcol
  exact absurd (h.eq_of_tendsto hcol hrow) (by simp only [reduceCtorEq, not_false_eq_true])

/-- The two-ended quadrant does not have closed retracts: projecting `(x, y)` to
`(max x y, max x y)` and sending both ends to `rowEnd` retracts onto a non-closed set. -/
theorem not_closedRetracts : ¬ ClosedRetracts TwoEndedQuadrant := by
  intro h
  let ρ : TwoEndedQuadrant → TwoEndedQuadrant := fun x ↦
    match x with
    | pt p => pt (max p.1 p.2, max p.1 p.2)
    | colEnd => rowEnd
    | rowEnd => rowEnd
  let A : Set TwoEndedQuadrant :=
    {x | match x with
      | pt p => p.1 = p.2
      | colEnd => False
      | rowEnd => True}
  have hρ_cont : Continuous ρ := by
    rw [continuous_def]
    intro U hU
    obtain ⟨hpt, _, hrow⟩ := isOpen_iff.mp hU
    rw [isOpen_iff]
    refine ⟨?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
    · have heq : pt ⁻¹' (ρ ⁻¹' U) =
          (fun p : ℝ≥0 × ℝ≥0 ↦ (max p.1 p.2, max p.1 p.2)) ⁻¹' (pt ⁻¹' U) := rfl
      rw [heq]
      exact hpt.preimage ((continuous_fst.max continuous_snd).prodMk
        (continuous_fst.max continuous_snd))
    · obtain ⟨N, hN⟩ := hrow hc
      exact ⟨N, fun p hp ↦ hN (max p.1 p.2, max p.1 p.2) (lt_of_lt_of_le hp (le_max_left _ _))⟩
    · obtain ⟨N, hN⟩ := hrow hr
      exact ⟨N, fun p hp ↦ hN (max p.1 p.2, max p.1 p.2) (lt_of_lt_of_le hp (le_max_right _ _))⟩
  have hρ_mem : ∀ x, ρ x ∈ A := by
    intro x
    cases x with
    | pt p => exact rfl
    | colEnd => trivial
    | rowEnd => trivial
  have hρ_eqOn : EqOn ρ id A := by
    intro x hx
    cases x with
    | pt p =>
      have hEq : p.1 = p.2 := hx
      change pt (max p.1 p.2, max p.1 p.2) = pt p
      congr 1
      ext
      · simp only [hEq, max_self]
      · simp only [hEq, max_self]
    | colEnd => exact False.elim hx
    | rowEnd => rfl
  have hAclosed : IsClosed A := h.out A ρ hρ_cont hρ_mem hρ_eqOn
  have hcA : colEnd ∈ Aᶜ := id
  obtain ⟨N, hN⟩ := (isOpen_iff.mp hAclosed.isOpen_compl).2.1 hcA
  exact hN (N + 1, N + 1) (lt_add_one N) rfl

/-- The two-ended quadrant is sober. -/
theorem soberSpace : SoberSpace TwoEndedQuadrant := by
  refine { toT0Space := inferInstance, toQuasiSober := ⟨fun {S} hSirr _ ↦ ?_⟩ }
  obtain ⟨x, hxS⟩ := hSirr.nonempty
  refine ⟨x, ?_⟩
  rw [IsGenericPoint, isClosed_singleton.closure_eq]
  refine subset_antisymm (singleton_subset_iff.mpr hxS) ?_
  intro y hyS
  by_contra hyx
  have hne : x ≠ y := fun h ↦ hyx (h.symm)
  cases x with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hyV, hUV⟩ := t2_separation_pt p hne
    obtain ⟨z, _, hzU, hzV⟩ := hSirr.isPreirreducible U V hU hV ⟨pt p, hxS, hpU⟩ ⟨y, hyS, hyV⟩
    exact disjoint_left.mp hUV hzU hzV
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ := t2_separation_pt q hne.symm
      obtain ⟨z, _, hzU, hzV⟩ :=
        hSirr.isPreirreducible U V hU hV ⟨pt q, hyS, hqU⟩ ⟨colEnd, hxS, hcV⟩
      exact disjoint_left.mp hUV hzU hzV
    | colEnd => exact hne rfl
    | rowEnd =>
      obtain ⟨z, hzS, hzU, hzV⟩ := hSirr.isPreirreducible (colNbhd 0) (rowNbhd 0)
        (isOpen_colNbhd 0) (isOpen_rowNbhd 0) ⟨colEnd, hxS, trivial⟩ ⟨rowEnd, hyS, trivial⟩
      cases z with
      | colEnd => exact False.elim hzV
      | rowEnd => exact False.elim hzU
      | pt q =>
        obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ :=
          t2_separation_pt q (y := colEnd) (fun h ↦ by cases h)
        obtain ⟨w, _, hwU, hwV⟩ := hSirr.isPreirreducible U V hU hV ⟨pt q, hzS, hqU⟩
          ⟨colEnd, hxS, hcV⟩
        exact disjoint_left.mp hUV hwU hwV
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ := t2_separation_pt q hne.symm
      obtain ⟨z, _, hzU, hzV⟩ :=
        hSirr.isPreirreducible U V hU hV ⟨pt q, hyS, hqU⟩ ⟨rowEnd, hxS, hrV⟩
      exact disjoint_left.mp hUV hzU hzV
    | rowEnd => exact hne rfl
    | colEnd =>
      obtain ⟨z, hzS, hzU, hzV⟩ := hSirr.isPreirreducible (colNbhd 0) (rowNbhd 0)
        (isOpen_colNbhd 0) (isOpen_rowNbhd 0) ⟨colEnd, hyS, trivial⟩ ⟨rowEnd, hxS, trivial⟩
      cases z with
      | colEnd => exact False.elim hzV
      | rowEnd => exact False.elim hzU
      | pt q =>
        obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ :=
          t2_separation_pt q (y := rowEnd) (fun h ↦ by cases h)
        obtain ⟨w, _, hwU, hwV⟩ := hSirr.isPreirreducible U V hU hV ⟨pt q, hzS, hqU⟩
          ⟨rowEnd, hxS, hrV⟩
        exact disjoint_left.mp hUV hwU hwV

/-! ### Embedded-arc connectedness -/

/-- Embedded arc from a quadrant point `pt p` to `colEnd` along the horizontal ray. -/
private theorem exists_arc_pt_colEnd (p : ℝ≥0 × ℝ≥0) :
    ∃ γ : Path (pt p) colEnd, IsEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) < 1 then
      pt (p.1 + Real.toNNReal ((t : ℝ) / (1 - (t : ℝ))), p.2)
    else colEnd
  have hf0 : f 0 = pt p := by simp only [unitInterval.coe_lt_one, zero_lt_one, ↓reduceIte,
      Icc.coe_zero, sub_zero, div_one, Real.toNNReal_zero, add_zero, Prod.mk.eta, f]
  have hf1 : f 1 = colEnd := by simp only [unitInterval.coe_lt_one, lt_self_iff_false, ↓reduceIte,
      f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : (t : ℝ) < 1
    · have hopen : IsOpen {s : I | (s : ℝ) < 1} := isOpen_lt continuous_subtypeVal continuous_const
      let g : I → TwoEndedQuadrant := fun s ↦
        pt (p.1 + Real.toNNReal ((s : ℝ) / (1 - (s : ℝ))), p.2)
      have hg_cont : ContinuousAt g t := by
        refine (isOpenEmbedding_pt.continuous.continuousAt).comp ?_
        refine ContinuousAt.prodMk ?_ continuousAt_const
        refine continuousAt_const.add ?_
        refine continuous_real_toNNReal.continuousAt.comp ?_
        exact continuous_subtypeVal.continuousAt.div
          (continuousAt_const.sub continuous_subtypeVal.continuousAt) (sub_ne_zero.mpr ht.ne')
      refine hg_cont.congr ?_
      filter_upwards [hopen.mem_nhds ht] with s hs
      have hs' : (s : ℝ) < 1 := hs
      simp only [f, g, hs', ↓reduceIte]
    · have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (le_of_not_gt ht)
      have hft : f t = colEnd := by simp only [f, ht, ↓reduceIte]
      rw [ContinuousAt, hft, hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < 2 * ((N : ℝ) + 1) := by positivity
      let δ : ℝ := 1 / (2 * ((N : ℝ) + 1))
      have hδpos : 0 < δ := div_pos one_pos hpos
      have hopen : IsOpen {s : I | 1 - δ < (s : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      filter_upwards [hopen.mem_nhds (by change 1 - δ < (t : ℝ); linarith)] with s hs
      by_cases hs1 : (s : ℝ) < 1
      · simp only [f, hs1, ↓reduceIte, colNbhd, mem_ofPred_eq]
        have hsub_pos : 0 < 1 - (s : ℝ) := sub_pos.mpr hs1
        have hdiv_nn : 0 ≤ (s : ℝ) / (1 - (s : ℝ)) := div_nonneg s.property.1 hsub_pos.le
        change (N : ℝ) < ((p.1 + Real.toNNReal ((s : ℝ) / (1 - (s : ℝ))) : ℝ≥0) : ℝ)
        rw [NNReal.coe_add, Real.coe_toNNReal _ hdiv_nn]
        have hsub_lt : 1 - (s : ℝ) < δ := by
          have : 1 - δ < (s : ℝ) := hs
          linarith
        have hs_ge : 1 / 2 ≤ (s : ℝ) := by
          have : δ ≤ 1 / 2 := by
            rw [div_le_div_iff₀ hpos two_pos]
            linarith [Nat.cast_nonneg (α := ℝ) N]
          have : 1 - δ < (s : ℝ) := hs
          linarith
        have hdiv : (N : ℝ) < (s : ℝ) / (1 - (s : ℝ)) := by
          rw [lt_div_iff₀ hsub_pos]
          have h1 : (N : ℝ) * (1 - (s : ℝ)) ≤ (N : ℝ) * δ :=
            mul_le_mul_of_nonneg_left hsub_lt.le (Nat.cast_nonneg N)
          have h2 : (N : ℝ) * δ < 1 / 2 := by
            rw [show (N : ℝ) * δ = (N : ℝ) / (2 * ((N : ℝ) + 1)) by ring]
            rw [div_lt_div_iff₀ hpos two_pos]
            linarith [Nat.cast_nonneg (α := ℝ) N]
          linarith
        linarith [p.1.coe_nonneg]
      · simp only [f, hs1, ↓reduceIte]; trivial
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (t : ℝ) < 1
    · simp only [f, hs, ht, ↓reduceIte] at hst
      have h1 : p.1 + Real.toNNReal ((s : ℝ) / (1 - (s : ℝ))) =
          p.1 + Real.toNNReal ((t : ℝ) / (1 - (t : ℝ))) :=
        congrArg Prod.fst (pt_injective hst)
      have h2 := congrArg NNReal.toReal (add_left_cancel h1)
      rw [Real.coe_toNNReal _ (div_nonneg s.property.1 (sub_nonneg.mpr s.property.2)),
        Real.coe_toNNReal _ (div_nonneg t.property.1 (sub_nonneg.mpr t.property.2))] at h2
      have h1s : 1 - (s : ℝ) ≠ 0 := sub_ne_zero.mpr hs.ne'
      have h1t : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr ht.ne'
      rw [div_eq_div_iff h1s h1t] at h2
      exact Subtype.ext (by linarith)
    · simp only [f, hs, ht, ↓reduceIte] at hst; cases hst
    · simp only [f, hs, ht, ↓reduceIte] at hst; cases hst
    · exact Subtype.ext ((le_antisymm s.property.2 (le_of_not_gt hs)).trans
        (le_antisymm t.property.2 (le_of_not_gt ht)).symm)
  have hf_ne : ∀ t, f t ≠ rowEnd := fun t ↦ by
    dsimp only [f]
    split_ifs <;> intro h <;> cases h
  let fSub : I → {x : TwoEndedQuadrant // x ≠ rowEnd} := fun t ↦ ⟨f t, hf_ne t⟩
  have hfSub_emb : IsEmbedding fSub :=
    haveI := t2Space_ne_rowEnd
    ((hf_cont.subtype_mk hf_ne).isClosedEmbedding
      (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, IsEmbedding.subtypeVal.comp hfSub_emb⟩

/-- The axes together with the two ends form a Hausdorff subspace of `TwoEndedQuadrant`. -/
private def axesSubspace : Set TwoEndedQuadrant :=
  {x | match x with
    | pt p => p.1 = 0 ∨ p.2 = 0
    | colEnd => True
    | rowEnd => True}

private theorem t2Space_axesSubspace : T2Space axesSubspace := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  cases hx : x.val with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hyV, hUV⟩ := t2_separation_pt p (hx ▸ hval)
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
      hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
      by change x.val ∈ U; rwa [hx], hyV, hUV.preimage Subtype.val⟩
  | colEnd =>
    cases hy : y.val with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hxV, hUV⟩ := t2_separation_pt q (hy ▸ hval.symm)
      exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' U,
        hV.preimage continuous_subtypeVal, hU.preimage continuous_subtypeVal,
        hxV, by change y.val ∈ U; rwa [hy], hUV.symm.preimage Subtype.val⟩
    | colEnd => exact absurd (hx.trans hy.symm) hval
    | rowEnd =>
      refine ⟨Subtype.val ⁻¹' colNbhd 0, Subtype.val ⁻¹' rowNbhd 0,
        (isOpen_colNbhd 0).preimage continuous_subtypeVal,
        (isOpen_rowNbhd 0).preimage continuous_subtypeVal,
        by change x.val ∈ colNbhd 0; rw [hx]; trivial,
        by change y.val ∈ rowNbhd 0; rw [hy]; trivial, ?_⟩
      rw [Set.disjoint_iff]
      rintro ⟨z, hz⟩ ⟨hzc, hzr⟩
      cases z with
      | colEnd => exact False.elim hzr
      | rowEnd => exact False.elim hzc
      | pt p =>
        rcases hz with h1 | h2
        · exact absurd h1 (ne_of_gt hzc)
        · exact absurd h2 (ne_of_gt hzr)
  | rowEnd =>
    cases hy : y.val with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hxV, hUV⟩ := t2_separation_pt q (hy ▸ hval.symm)
      exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' U,
        hV.preimage continuous_subtypeVal, hU.preimage continuous_subtypeVal,
        hxV, by change y.val ∈ U; rwa [hy], hUV.symm.preimage Subtype.val⟩
    | rowEnd => exact absurd (hx.trans hy.symm) hval
    | colEnd =>
      refine ⟨Subtype.val ⁻¹' rowNbhd 0, Subtype.val ⁻¹' colNbhd 0,
        (isOpen_rowNbhd 0).preimage continuous_subtypeVal,
        (isOpen_colNbhd 0).preimage continuous_subtypeVal,
        by change x.val ∈ rowNbhd 0; rw [hx]; trivial,
        by change y.val ∈ colNbhd 0; rw [hy]; trivial, ?_⟩
      rw [Set.disjoint_iff]
      rintro ⟨z, hz⟩ ⟨hzr, hzc⟩
      cases z with
      | colEnd => exact False.elim hzr
      | rowEnd => exact False.elim hzc
      | pt p =>
        rcases hz with h1 | h2
        · exact absurd h1 (ne_of_gt hzc)
        · exact absurd h2 (ne_of_gt hzr)

/-- Embedded arc from `colEnd` to `rowEnd` along the two coordinate axes. -/
private theorem exists_arc_colEnd_rowEnd : ∃ γ : Path colEnd rowEnd, IsEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) = 0 then colEnd
    else if (t : ℝ) = 1 then rowEnd
    else if (t : ℝ) ≤ 1 / 2 then
      pt (Real.toNNReal ((1 / 2 - (t : ℝ)) / (t : ℝ)), 0)
    else
      pt (0, Real.toNNReal (((t : ℝ) - 1 / 2) / (1 - (t : ℝ))))
  have hf0 : f 0 = colEnd := by simp only [Icc.coe_eq_zero, Icc.coe_eq_one, one_div, ↓reduceIte, f]
  have hf1 : f 1 = rowEnd := by simp only [Icc.coe_eq_zero, Icc.coe_eq_one, one_div, one_ne_zero,
      ↓reduceIte, f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : (t : ℝ) = 0
    · have hft : f t = colEnd := by simp only [f, ht0, ↓reduceIte]
      rw [ContinuousAt, hft, hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < 2 * ((N : ℝ) + 1) := by positivity
      let δ : ℝ := 1 / (2 * ((N : ℝ) + 1))
      have hδpos : 0 < δ := div_pos one_pos hpos
      have hδlt : δ ≤ 1 / 2 := by
        rw [div_le_div_iff₀ hpos two_pos]
        linarith [Nat.cast_nonneg (α := ℝ) N]
      have hopen : IsOpen {s : I | (s : ℝ) < δ} := isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen.mem_nhds (by change (t : ℝ) < δ; linarith)] with s hs
      have hs' : (s : ℝ) < δ := hs
      by_cases hs0 : (s : ℝ) = 0
      · simp only [f, hs0, ↓reduceIte]; trivial
      · have hs1 : (s : ℝ) ≠ 1 := by linarith
        have hshalf : (s : ℝ) ≤ 1 / 2 := by linarith
        simp only [f, hs0, hs1, hshalf, ↓reduceIte, colNbhd, mem_ofPred_eq]
        have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        change (N : ℝ) < (Real.toNNReal ((1 / 2 - (s : ℝ)) / (s : ℝ)) : ℝ)
        rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr hshalf) hspos.le)]
        rw [lt_div_iff₀ hspos]
        have h1 : ((N : ℝ) + 1) * (s : ℝ) < ((N : ℝ) + 1) * δ :=
          mul_lt_mul_of_pos_left hs' (by positivity)
        have h2 : ((N : ℝ) + 1) * δ = 1 / 2 := by
          dsimp only [δ]
          field_simp
        linarith
    · by_cases ht1 : (t : ℝ) = 1
      · have hft : f t = rowEnd := by simp only [f, ht1, one_ne_zero, ↓reduceIte]
        have hswap : ContinuousAt (swap ∘ f) t → ContinuousAt f t := fun h ↦ by
          have h1 : ContinuousAt (swap ∘ (swap ∘ f)) t :=
            (swap.continuous.continuousAt (x := (swap ∘ f) t)).comp h
          refine h1.congr (Eventually.of_forall fun s ↦ ?_)
          exact swapFun_involutive (f s)
        apply hswap
        rw [ContinuousAt, Function.comp_apply, hft, show swap rowEnd = colEnd from rfl,
          hasBasis_nhds_colEnd.tendsto_right_iff]
        intro N _
        have hpos : (0 : ℝ) < 2 * ((N : ℝ) + 1) := by positivity
        let δ : ℝ := 1 / (2 * ((N : ℝ) + 1))
        have hδpos : 0 < δ := div_pos one_pos hpos
        have hδlt : δ ≤ 1 / 2 := by
          rw [div_le_div_iff₀ hpos two_pos]
          linarith [Nat.cast_nonneg (α := ℝ) N]
        have hopen : IsOpen {s : I | 1 - δ < (s : ℝ)} :=
          isOpen_lt continuous_const continuous_subtypeVal
        filter_upwards [hopen.mem_nhds (by change 1 - δ < (t : ℝ); linarith)] with s hs
        have hs' : 1 - δ < (s : ℝ) := hs
        by_cases hs1 : (s : ℝ) = 1
        · change swap (f s) ∈ colNbhd (N : ℝ≥0)
          simp only [f, hs1, one_ne_zero, ↓reduceIte]
          trivial
        · have hs0 : (s : ℝ) ≠ 0 := by linarith
          have hshalf : ¬ ((s : ℝ) ≤ 1 / 2) := by linarith
          change swap (f s) ∈ colNbhd (N : ℝ≥0)
          simp only [f, hs0, hs1, hshalf, ↓reduceIte]
          have hsubpos : 0 < 1 - (s : ℝ) := sub_pos.mpr (lt_of_le_of_ne s.property.2 hs1)
          change (N : ℝ) < (Real.toNNReal (((s : ℝ) - 1 / 2) / (1 - (s : ℝ))) : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg (by linarith) hsubpos.le)]
          rw [lt_div_iff₀ hsubpos]
          have h1 : ((N : ℝ) + 1) * (1 - (s : ℝ)) < ((N : ℝ) + 1) * δ :=
            mul_lt_mul_of_pos_left (by linarith) (by positivity)
          have h2 : ((N : ℝ) + 1) * δ = 1 / 2 := by
            dsimp only [δ]
            field_simp
          linarith
      · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        have htlt1 : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 ht1
        let g : I → TwoEndedQuadrant := fun s ↦
          pt (Real.toNNReal ((1 / 2 - (s : ℝ)) / (s : ℝ)),
              Real.toNNReal (((s : ℝ) - 1 / 2) / (1 - (s : ℝ))))
        have hg_cont : ContinuousAt g t := by
          refine (isOpenEmbedding_pt.continuous.continuousAt).comp ?_
          refine ContinuousAt.prodMk ?_ ?_
          · refine continuous_real_toNNReal.continuousAt.comp ?_
            exact (continuousAt_const.sub continuous_subtypeVal.continuousAt).div
              continuous_subtypeVal.continuousAt ht0
          · refine continuous_real_toNNReal.continuousAt.comp ?_
            exact (continuous_subtypeVal.continuousAt.sub continuousAt_const).div
              (continuousAt_const.sub continuous_subtypeVal.continuousAt)
              (sub_ne_zero.mpr htlt1.ne')
        refine hg_cont.congr ?_
        have hopen : IsOpen {s : I | 0 < (s : ℝ) ∧ (s : ℝ) < 1} :=
          (isOpen_lt continuous_const continuous_subtypeVal).inter
            (isOpen_lt continuous_subtypeVal continuous_const)
        filter_upwards [hopen.mem_nhds ⟨htpos, htlt1⟩] with s ⟨hspos, hslt1⟩
        have hs0 : (s : ℝ) ≠ 0 := hspos.ne'
        have hs1 : (s : ℝ) ≠ 1 := hslt1.ne
        by_cases hshalf : (s : ℝ) ≤ 1 / 2
        · simp only [g, f, hs0, hs1, hshalf, ↓reduceIte]
          congr 1
          refine Prod.ext rfl ?_
          exact Real.toNNReal_of_nonpos
            (div_nonpos_of_nonpos_of_nonneg (by linarith) (sub_nonneg.mpr hslt1.le))
        · simp only [g, f, hs0, hs1, hshalf, ↓reduceIte]
          congr 1
          refine Prod.ext ?_ rfl
          exact Real.toNNReal_of_nonpos
            (div_nonpos_of_nonpos_of_nonneg (by linarith) hspos.le)
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : (s : ℝ) = 0 <;> by_cases ht0 : (t : ℝ) = 0
    · exact Subtype.ext (hs0.trans ht0.symm)
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      split_ifs at hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      split_ifs at hst
    · by_cases hs1 : (s : ℝ) = 1 <;> by_cases ht1 : (t : ℝ) = 1
      · exact Subtype.ext (hs1.trans ht1.symm)
      · simp only [f, hs0, ht0, ht1, ↓reduceIte] at hst
        split_ifs at hst
      · simp only [f, hs0, ht0, hs1, ↓reduceIte] at hst
        split_ifs at hst
      · by_cases hsh : (s : ℝ) ≤ 1 / 2 <;> by_cases hth : (t : ℝ) ≤ 1 / 2
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h1 := congrArg NNReal.toReal (congrArg Prod.fst (pt_injective hst))
          rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr hsh) s.property.1),
            Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr hth) t.property.1)] at h1
          rw [div_eq_div_iff hs0 ht0] at h1
          exact Subtype.ext (by linarith)
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h2 := congrArg NNReal.toReal (congrArg Prod.snd (pt_injective hst))
          rw [NNReal.coe_zero,
            Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr t.property.2))] at h2
          have hpos : 0 < ((t : ℝ) - 1 / 2) / (1 - (t : ℝ)) :=
            div_pos (by linarith) (sub_pos.mpr (lt_of_le_of_ne t.property.2 ht1))
          linarith
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h2 := congrArg NNReal.toReal (congrArg Prod.snd (pt_injective hst))
          rw [NNReal.coe_zero,
            Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr s.property.2))] at h2
          have hpos : 0 < ((s : ℝ) - 1 / 2) / (1 - (s : ℝ)) :=
            div_pos (by linarith) (sub_pos.mpr (lt_of_le_of_ne s.property.2 hs1))
          linarith
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h2 := congrArg NNReal.toReal (congrArg Prod.snd (pt_injective hst))
          rw [Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr s.property.2)),
            Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr t.property.2))] at h2
          have h1s : 1 - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
          have h1t : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht1)
          rw [div_eq_div_iff h1s h1t] at h2
          exact Subtype.ext (by linarith)
  have hf_mem : ∀ t, f t ∈ axesSubspace := fun t ↦ by
    dsimp only [f]
    split_ifs <;> simp [axesSubspace]
  let fSub : I → axesSubspace := fun t ↦ ⟨f t, hf_mem t⟩
  have hfSub_emb : IsEmbedding fSub :=
    haveI := t2Space_axesSubspace
    ((hf_cont.subtype_mk hf_mem).isClosedEmbedding
      (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, IsEmbedding.subtypeVal.comp hfSub_emb⟩

/-- Reversing an embedded arc yields an embedded arc. -/
private theorem isEmbedding_symm {X : Type*} [TopologicalSpace X] {x y : X}
    {γ : Path x y} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : I → I) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let e : I ≃ₜ I :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : I → X) = (γ : I → X) ∘ e := rfl
  rw [heq]
  exact hγ.comp e.isEmbedding

/-- The two-ended quadrant is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace TwoEndedQuadrant := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | pt p =>
    cases y with
    | pt q =>
      have hpq : p ≠ q := fun h ↦ hxy (congrArg pt h)
      let seg : I → ℝ≥0 × ℝ≥0 := fun t ↦
        (Real.toNNReal ((1 - (t : ℝ)) * (p.1 : ℝ) + (t : ℝ) * (q.1 : ℝ)),
         Real.toNNReal ((1 - (t : ℝ)) * (p.2 : ℝ) + (t : ℝ) * (q.2 : ℝ)))
      have hseg_cont : Continuous seg := by
        refine Continuous.prodMk ?_ ?_
        · exact continuous_real_toNNReal.comp
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const))
        · exact continuous_real_toNNReal.comp
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const))
      have hseg_inj : Function.Injective seg := by
        intro s t hst
        have h1 := congrArg NNReal.toReal (congrArg Prod.fst hst)
        have h2 := congrArg NNReal.toReal (congrArg Prod.snd hst)
        have hs0 : 0 ≤ (s : ℝ) := s.property.1
        have ht0 : 0 ≤ (t : ℝ) := t.property.1
        have hs1 : 0 ≤ 1 - (s : ℝ) := sub_nonneg.mpr s.property.2
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (by positivity), Real.coe_toNNReal _ (by positivity)] at h1
        rw [Real.coe_toNNReal _ (by positivity), Real.coe_toNNReal _ (by positivity)] at h2
        have h1' : ((s : ℝ) - (t : ℝ)) * ((q.1 : ℝ) - (p.1 : ℝ)) = 0 := by linarith
        have h2' : ((s : ℝ) - (t : ℝ)) * ((q.2 : ℝ) - (p.2 : ℝ)) = 0 := by linarith
        by_contra hne
        have hst' : (s : ℝ) - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hne (Subtype.ext h))
        have hq1 : (q.1 : ℝ) = (p.1 : ℝ) := sub_eq_zero.mp ((mul_eq_zero.mp h1').resolve_left hst')
        have hq2 : (q.2 : ℝ) = (p.2 : ℝ) := sub_eq_zero.mp ((mul_eq_zero.mp h2').resolve_left hst')
        exact hpq (Prod.ext (Subtype.ext hq1.symm) (Subtype.ext hq2.symm))
      have hseg_emb : IsEmbedding seg := (hseg_cont.isClosedEmbedding hseg_inj).isEmbedding
      refine ⟨⟨⟨pt ∘ seg, isOpenEmbedding_pt.continuous.comp hseg_cont⟩, ?_, ?_⟩,
        isOpenEmbedding_pt.isEmbedding.comp hseg_emb⟩
      · apply congrArg pt; ext <;> simp [seg]
      · apply congrArg pt; ext <;> simp [seg]
    | colEnd => exact exists_arc_pt_colEnd p
    | rowEnd =>
      obtain ⟨γ, hγ⟩ := exists_arc_pt_colEnd (p.2, p.1)
      exact ⟨γ.map swap.continuous, swap.isEmbedding.comp hγ⟩
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨γ, hγ⟩ := exists_arc_pt_colEnd q
      exact ⟨γ.symm, isEmbedding_symm hγ⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact exists_arc_colEnd_rowEnd
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨γ, hγ⟩ := exists_arc_pt_colEnd (q.2, q.1)
      exact ⟨(γ.map swap.continuous).symm, isEmbedding_symm (swap.isEmbedding.comp hγ)⟩
    | colEnd =>
      obtain ⟨γ, hγ⟩ := exists_arc_colEnd_rowEnd
      exact ⟨γ.symm, isEmbedding_symm hγ⟩
    | rowEnd => exact absurd rfl hxy

/-! ### Contractibility -/

/-- Auxiliary contraction map `ψ_s` on the quadrant for `s ≥ 1`. -/
noncomputable def psi (s : ℝ≥0) (p : ℝ≥0 × ℝ≥0) : ℝ≥0 × ℝ≥0 :=
  let m := max p.1 p.2
  let d := max m s
  let lam : ℝ≥0 := (s / d) ^ 2
  ((1 - lam) * s + lam * p.1, (1 - lam) * s + lam * p.2)

private theorem psi_eq_self {s : ℝ≥0} {p : ℝ≥0 × ℝ≥0} (hs : 0 < s) (h : max p.1 p.2 ≤ s) :
    psi s p = p := by
  have hd : max (max p.1 p.2) s = s := max_eq_right h
  have hlam : (s / max (max p.1 p.2) s) ^ 2 = 1 := by
    rw [hd, div_self hs.ne', one_pow]
  ext <;> simp [psi, hlam]

private theorem psi_coord_sub {s : ℝ≥0} (p : ℝ≥0 × ℝ≥0) :
    ((psi s p).1 : ℝ) - (s : ℝ) =
      (((s / max (max p.1 p.2) s) ^ 2 : ℝ≥0) : ℝ) * ((p.1 : ℝ) - (s : ℝ)) ∧
    ((psi s p).2 : ℝ) - (s : ℝ) =
      (((s / max (max p.1 p.2) s) ^ 2 : ℝ≥0) : ℝ) * ((p.2 : ℝ) - (s : ℝ)) := by
  set d := max (max p.1 p.2) s
  set lam : ℝ≥0 := (s / d) ^ 2
  have hsd : s / d ≤ 1 := div_le_one_of_le₀ (le_max_right _ _) zero_le
  have hlam1 : lam ≤ 1 := by
    simpa only using pow_le_one₀ zero_le hsd
  constructor
  · change (((1 - lam) * s + lam * p.1 : ℝ≥0) : ℝ) - (s : ℝ) = (lam : ℝ) * ((p.1 : ℝ) - (s : ℝ))
    push_cast [NNReal.coe_sub hlam1]
    ring
  · change (((1 - lam) * s + lam * p.2 : ℝ≥0) : ℝ) - (s : ℝ) = (lam : ℝ) * ((p.2 : ℝ) - (s : ℝ))
    push_cast [NNReal.coe_sub hlam1]
    ring

private theorem psi_fst_gt {s N : ℝ≥0} {p : ℝ≥0 × ℝ≥0} (hs : N < s) (hp : N < p.1) :
    N < (psi s p).1 := by
  set d := max (max p.1 p.2) s
  set lam : ℝ≥0 := (s / d) ^ 2
  have hsd : s / d ≤ 1 := div_le_one_of_le₀ (le_max_right _ _) zero_le
  have hlam1 : lam ≤ 1 := by simpa only using pow_le_one₀ zero_le hsd
  change (N : ℝ) < (((1 - lam) * s + lam * p.1 : ℝ≥0) : ℝ)
  push_cast [NNReal.coe_sub hlam1]
  have h1 : (N : ℝ) < (s : ℝ) := hs
  have h2 : (N : ℝ) < (p.1 : ℝ) := hp
  have hlam0 : (0 : ℝ) ≤ (lam : ℝ) := lam.coe_nonneg
  have hlam1' : (lam : ℝ) ≤ 1 := hlam1
  by_cases h0 : (lam : ℝ) = 0
  · rw [h0]; linarith
  · have hpos : (0 : ℝ) < (lam : ℝ) := lt_of_le_of_ne hlam0 (Ne.symm h0)
    nlinarith

private theorem psi_swap (s : ℝ≥0) (p : ℝ≥0 × ℝ≥0) :
    psi s (p.2, p.1) = ((psi s p).2, (psi s p).1) := by
  simp only [psi, max_comm p.2 p.1]

/-- First stage of the contraction: deforms the identity on `TwoEndedQuadrant` into `range pt`. -/
noncomputable def contractStage1Fun (z : I × TwoEndedQuadrant) : TwoEndedQuadrant :=
  if (z.1 : ℝ) = 0 then z.2
  else
    let s : ℝ≥0 := Real.toNNReal (1 / (z.1 : ℝ))
    match z.2 with
    | pt p => pt (psi s p)
    | colEnd => pt (s, s)
    | rowEnd => pt (s, s)

private theorem contractStage1_swap (t : I) (x : TwoEndedQuadrant) :
    contractStage1Fun (t, swap x) = swap (contractStage1Fun (t, x)) := by
  by_cases ht : (t : ℝ) = 0
  · simp only [contractStage1Fun, ht, ↓reduceIte]
  · cases x with
    | pt p =>
      simp only [contractStage1Fun, ht, ↓reduceIte]
      change pt (psi _ (p.2, p.1)) = pt ((psi _ p).2, (psi _ p).1)
      rw [psi_swap]
    | colEnd => simp only [contractStage1Fun, ht, ↓reduceIte]; rfl
    | rowEnd => simp only [contractStage1Fun, ht, ↓reduceIte]; rfl

private theorem continuousAt_contractStage1_colEnd_pos {t₀ : I} (ht₀ : (t₀ : ℝ) ≠ 0) :
    ContinuousAt contractStage1Fun (t₀, colEnd) := by
  have ht₀pos : 0 < (t₀ : ℝ) := lt_of_le_of_ne t₀.property.1 (Ne.symm ht₀)
  let s₀ : ℝ≥0 := Real.toNNReal (1 / (t₀ : ℝ))
  have hs₀_coe : (s₀ : ℝ) = 1 / (t₀ : ℝ) :=
    Real.coe_toNNReal _ (div_nonneg zero_le_one t₀.property.1)
  have hval : contractStage1Fun (t₀, colEnd) = pt (s₀, s₀) := by
    simp only [contractStage1Fun, ht₀, ↓reduceIte, one_div, s₀]
  rw [ContinuousAt, hval, ← isOpenEmbedding_pt.map_nhds_eq (s₀, s₀)]
  rw [nhds_prod_eq, (Metric.nhds_basis_ball.map pt).tendsto_right_iff]
  intro ε hε
  have hinv : ContinuousAt (fun t : I ↦ (1 : ℝ) / (t : ℝ)) t₀ :=
    continuousAt_const.div continuous_subtypeVal.continuousAt ht₀
  have h1 : ∀ᶠ t : I in 𝓝 t₀, |(1 : ℝ) / (t : ℝ) - (s₀ : ℝ)| < ε / 2 :=
    hinv.eventually (Metric.isOpen_ball.mem_nhds (by simp [hs₀_coe, half_pos hε]))
  have h2 : ∀ᶠ t : I in 𝓝 t₀, (1 : ℝ) / (t : ℝ) ≤ (s₀ : ℝ) + 1 :=
    (hinv.eventually ((isOpen_lt continuous_id continuous_const).mem_nhds
      (by simp [hs₀_coe] : (1 : ℝ) / (t₀ : ℝ) < (s₀ : ℝ) + 1))).mono fun _ h ↦ le_of_lt h
  have h3 : ∀ᶠ t : I in 𝓝 t₀, 0 < (t : ℝ) :=
    (isOpen_lt continuous_const continuous_subtypeVal).mem_nhds ht₀pos
  let S : ℝ := (s₀ : ℝ) + 1
  have hSpos : 0 < S := by positivity
  let M : ℝ≥0 := Real.toNNReal (max S (4 * S ^ 2 / ε))
  have hM_coe : (M : ℝ) = max S (4 * S ^ 2 / ε) :=
    Real.coe_toNNReal _ (le_trans hSpos.le (le_max_left _ _))
  have hM_nbhd : colNbhd M ∈ 𝓝 colEnd := (isOpen_colNbhd M).mem_nhds trivial
  filter_upwards [(h1.and (h2.and h3)).prod_mk hM_nbhd] with ⟨t, x⟩ ⟨⟨htε, htS, htpos⟩, hxM⟩
  have htne : (t : ℝ) ≠ 0 := htpos.ne'
  let s : ℝ≥0 := Real.toNNReal (1 / (t : ℝ))
  have hs_coe : (s : ℝ) = 1 / (t : ℝ) := Real.coe_toNNReal _ (div_nonneg zero_le_one t.property.1)
  cases x with
  | rowEnd => exact False.elim hxM
  | colEnd =>
    refine ⟨(s, s), ?_, by simp only [one_div, contractStage1Fun, htne, ↓reduceIte, s]⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_self, NNReal.dist_eq, hs_coe]
    exact lt_trans htε (half_lt_self hε)
  | pt p =>
    refine ⟨psi s p, ?_, by simp only [one_div, contractStage1Fun, htne, ↓reduceIte, s]⟩
    have hm : (M : ℝ) < ((max p.1 p.2 : ℝ≥0) : ℝ) := by
      have hp1 : (M : ℝ) < (p.1 : ℝ) := hxM
      exact lt_of_lt_of_le hp1 (by exact_mod_cast le_max_left p.1 p.2)
    have hms : (s : ℝ) < ((max p.1 p.2 : ℝ≥0) : ℝ) := by
      have : S ≤ (M : ℝ) := hM_coe ▸ le_max_left _ _
      linarith
    have hM4 : 4 * S ^ 2 / ε ≤ (M : ℝ) := hM_coe ▸ le_max_right _ _
    have hmpos : (0 : ℝ) < ((max p.1 p.2 : ℝ≥0) : ℝ) := lt_trans (by positivity) hm
    have hmax_eq : max (max p.1 p.2) s = max p.1 p.2 := max_eq_left (le_of_lt hms)
    have hbound : ∀ a : ℝ≥0, a ≤ max p.1 p.2 →
        |(((s / max (max p.1 p.2) s) ^ 2 : ℝ≥0) : ℝ) * ((a : ℝ) - (s : ℝ))| < ε / 2 := by
      intro a ha
      rw [hmax_eq]
      have hlam_eq : (((s / max p.1 p.2) ^ 2 : ℝ≥0) : ℝ) =
          ((s : ℝ) / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 := by push_cast; rfl
      rw [abs_mul, abs_of_nonneg (NNReal.coe_nonneg _), hlam_eq]
      have habs : |(a : ℝ) - (s : ℝ)| ≤ 2 * ((max p.1 p.2 : ℝ≥0) : ℝ) := by
        have ha' : (a : ℝ) ≤ ((max p.1 p.2 : ℝ≥0) : ℝ) := ha
        rw [abs_le]
        constructor <;> linarith [a.coe_nonneg, s.coe_nonneg]
      have hsq : ((s : ℝ) / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 ≤
          (S / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 :=
        pow_le_pow_left₀ (div_nonneg s.coe_nonneg hmpos.le)
          (div_le_div_of_nonneg_right (hs_coe ▸ htS) hmpos.le) 2
      calc ((s : ℝ) / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 * |(a : ℝ) - (s : ℝ)|
          ≤ (S / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 * (2 * ((max p.1 p.2 : ℝ≥0) : ℝ)) :=
            mul_le_mul hsq habs (abs_nonneg _) (by positivity)
        _ = 2 * S ^ 2 / ((max p.1 p.2 : ℝ≥0) : ℝ) := by field_simp
        _ < ε / 2 := by
          rw [div_lt_div_iff₀ hmpos two_pos]
          have h4 : 4 * S ^ 2 / ε < ((max p.1 p.2 : ℝ≥0) : ℝ) := lt_of_le_of_lt hM4 hm
          have h4' : 4 * S ^ 2 < ((max p.1 p.2 : ℝ≥0) : ℝ) * ε := (div_lt_iff₀ hε).mp h4
          linarith
    obtain ⟨hc1, hc2⟩ := psi_coord_sub (s := s) p
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    constructor
    · rw [NNReal.dist_eq]
      calc |((psi s p).1 : ℝ) - (s₀ : ℝ)|
          = |(((psi s p).1 : ℝ) - (s : ℝ)) + ((s : ℝ) - (s₀ : ℝ))| := by ring_nf
        _ ≤ |((psi s p).1 : ℝ) - (s : ℝ)| + |(s : ℝ) - (s₀ : ℝ)| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add (hc1 ▸ hbound p.1 (le_max_left _ _)) (hs_coe ▸ htε)
        _ = ε := add_halves ε
    · rw [NNReal.dist_eq]
      calc |((psi s p).2 : ℝ) - (s₀ : ℝ)|
          = |(((psi s p).2 : ℝ) - (s : ℝ)) + ((s : ℝ) - (s₀ : ℝ))| := by ring_nf
        _ ≤ |((psi s p).2 : ℝ) - (s : ℝ)| + |(s : ℝ) - (s₀ : ℝ)| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add (hc2 ▸ hbound p.2 (le_max_right _ _)) (hs_coe ▸ htε)
        _ = ε := add_halves ε

private theorem continuousAt_contractStage1_colEnd_zero {t : I} (ht : (t : ℝ) = 0) :
    ContinuousAt contractStage1Fun (t, colEnd) := by
  have hval : contractStage1Fun (t, colEnd) = colEnd := by simp only [contractStage1Fun, ht,
      ↓reduceIte]
  rw [ContinuousAt, hval, nhds_prod_eq, hasBasis_nhds_colEnd.tendsto_right_iff]
  intro N _
  have hpos : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  have hU_t : ∀ᶠ s : I in 𝓝 t, (s : ℝ) < 1 / ((N : ℝ) + 1) :=
    (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
      (by change (t : ℝ) < 1 / ((N : ℝ) + 1); rw [ht]; exact div_pos one_pos hpos)
  have hU_x : ∀ᶠ y in 𝓝 colEnd, y ∈ colNbhd (N : ℝ≥0) := (isOpen_colNbhd _).mem_nhds trivial
  filter_upwards [hU_t.prod_mk hU_x] with ⟨s, y⟩ ⟨hsN, hyN⟩
  by_cases hs0 : (s : ℝ) = 0
  · simpa only [contractStage1Fun, hs0, ↓reduceIte] using hyN
  · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
    let s' : ℝ≥0 := Real.toNNReal (1 / (s : ℝ))
    have hNs' : (N : ℝ≥0) < s' := by
      change (N : ℝ) < (Real.toNNReal (1 / (s : ℝ)) : ℝ)
      rw [Real.coe_toNNReal _ (div_nonneg zero_le_one s.property.1), lt_div_iff₀ hspos]
      have := (lt_div_iff₀ hpos).mp hsN
      linarith
    cases y with
    | rowEnd => exact False.elim hyN
    | colEnd => simpa only [colNbhd, contractStage1Fun, hs0, ↓reduceIte, one_div, mem_ofPred_eq,
        Real.natCast_lt_toNNReal, gt_iff_lt, s'] using hNs'
    | pt q =>
      simp only [contractStage1Fun, hs0, colNbhd, mem_ofPred_eq, ↓reduceIte]
      exact psi_fst_gt hNs' hyN

private theorem continuous_contractStage1 : Continuous contractStage1Fun := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  by_cases ht : (t : ℝ) = 0
  · cases x with
    | pt p =>
      let B : ℝ≥0 := max p.1 p.2 + 1
      have hBpos : (0 : ℝ) < (B : ℝ) := by exact_mod_cast lt_of_le_of_lt zero_le (lt_add_one _)
      have hU_t : ∀ᶠ s : I in 𝓝 t, (s : ℝ) < 1 / (B : ℝ) :=
        (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
          (by change (t : ℝ) < 1 / (B : ℝ); rw [ht]; exact div_pos one_pos hBpos)
      have hU_x : ∀ᶠ y in 𝓝 (pt p), y ∈ pt '' {q : ℝ≥0 × ℝ≥0 | max q.1 q.2 < B} :=
        (isOpenEmbedding_pt.isOpenMap _
          (isOpen_lt (continuous_fst.max continuous_snd) continuous_const)).mem_nhds
          ⟨p, lt_add_one (max p.1 p.2), rfl⟩
      refine continuous_snd.continuousAt.congr ?_
      rw [nhds_prod_eq]
      filter_upwards [hU_t.prod_mk hU_x] with ⟨s, y⟩ ⟨hsB, q, hqB, hqy⟩
      change pt q = y at hqy
      subst hqy
      by_cases hs0 : (s : ℝ) = 0
      · simp only [contractStage1Fun, hs0, ↓reduceIte]
      · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        let s' : ℝ≥0 := Real.toNNReal (1 / (s : ℝ))
        have hs'pos : 0 < s' := Real.toNNReal_pos.mpr (div_pos one_pos hspos)
        have hBs' : (B : ℝ) < (s' : ℝ) := by
          change (B : ℝ) < (Real.toNNReal (1 / (s : ℝ)) : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg zero_le_one s.property.1), lt_div_iff₀ hspos]
          have := (lt_div_iff₀ hBpos).mp hsB
          linarith
        have hle : max q.1 q.2 ≤ s' := le_of_lt (lt_trans hqB (by exact_mod_cast hBs'))
        simp only [contractStage1Fun, hs0, ↓reduceIte]
        exact (congrArg pt (psi_eq_self hs'pos hle)).symm
    | colEnd => exact continuousAt_contractStage1_colEnd_zero ht
    | rowEnd =>
      have h1 : ContinuousAt contractStage1Fun ((fun z : I × TwoEndedQuadrant ↦
          (z.1, swap z.2)) (t, rowEnd)) :=
        continuousAt_contractStage1_colEnd_zero ht
      have h2 : ContinuousAt (fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) (t, rowEnd) :=
        continuous_fst.continuousAt.prodMk
          (swap.continuous.continuousAt.comp continuous_snd.continuousAt)
      have hcomp : ContinuousAt (fun z : I × TwoEndedQuadrant ↦
          swap (contractStage1Fun (z.1, swap z.2))) (t, rowEnd) :=
        swap.continuous.continuousAt.comp
          (ContinuousAt.comp (g := contractStage1Fun)
            (f := fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) h1 h2)
      refine hcomp.congr (Eventually.of_forall fun ⟨s, y⟩ ↦ ?_)
      change swap (contractStage1Fun (s, swap y)) = contractStage1Fun (s, y)
      rw [contractStage1_swap]
      exact swapFun_involutive _
  · cases x with
    | pt p =>
      have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
      let g : I × (ℝ≥0 × ℝ≥0) → TwoEndedQuadrant := fun ⟨s, q⟩ ↦
        pt (psi (Real.toNNReal (1 / (s : ℝ))) q)
      have hpsi_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
          psi (Real.toNNReal (1 / (z.1 : ℝ))) z.2) (t, p) := by
        have hs_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
            Real.toNNReal (1 / (z.1 : ℝ))) (t, p) :=
          continuous_real_toNNReal.continuousAt.comp
            (continuousAt_const.div
              (continuous_subtypeVal.continuousAt.comp continuous_fst.continuousAt) ht)
        have hm_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦ max z.2.1 z.2.2) (t, p) :=
          (continuous_fst.comp continuous_snd).continuousAt.max
            (continuous_snd.comp continuous_snd).continuousAt
        have hd_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
            max (max z.2.1 z.2.2) (Real.toNNReal (1 / (z.1 : ℝ)))) (t, p) :=
          hm_cont.max hs_cont
        have hd_ne : max (max p.1 p.2) (Real.toNNReal (1 / (t : ℝ))) ≠ 0 := by
          have : (0 : ℝ≥0) < Real.toNNReal (1 / (t : ℝ)) :=
            Real.toNNReal_pos.mpr (div_pos one_pos htpos)
          exact (lt_of_lt_of_le this (le_max_right _ _)).ne'
        have hlam_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
            (Real.toNNReal (1 / (z.1 : ℝ)) /
              max (max z.2.1 z.2.2) (Real.toNNReal (1 / (z.1 : ℝ)))) ^ 2) (t, p) :=
          (hs_cont.div hd_cont hd_ne).pow 2
        refine ContinuousAt.prodMk ?_ ?_
        · exact ((continuousAt_const.sub hlam_cont).mul hs_cont).add
            (hlam_cont.mul (continuous_fst.comp continuous_snd).continuousAt)
        · exact ((continuousAt_const.sub hlam_cont).mul hs_cont).add
            (hlam_cont.mul (continuous_snd.comp continuous_snd).continuousAt)
      have hg_cont : ContinuousAt g (t, p) :=
        isOpenEmbedding_pt.continuous.continuousAt.comp hpsi_cont
      have hopenEmb : IsOpenEmbedding (fun z : I × (ℝ≥0 × ℝ≥0) ↦ (z.1, pt z.2)) :=
        IsOpenEmbedding.id.prodMap isOpenEmbedding_pt
      rw [ContinuousAt, ← hopenEmb.map_nhds_eq (t, p)]
      have hmem : {z : I × (ℝ≥0 × ℝ≥0) | 0 < (z.1 : ℝ)} ∈ 𝓝 (t, p) :=
        (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).mem_nhds htpos
      have hEq : contractStage1Fun ∘ (fun z : I × (ℝ≥0 × ℝ≥0) ↦ (z.1, pt z.2)) =ᶠ[𝓝 (t, p)] g := by
        filter_upwards [hmem] with ⟨s, q⟩ hs
        have hs' : (s : ℝ) ≠ 0 := ne_of_gt hs
        simp only [Function.comp_apply, contractStage1Fun, hs', ↓reduceIte, one_div, g]
      have hval : contractStage1Fun (t, pt p) = g (t, p) := by simp only [contractStage1Fun, ht,
          ↓reduceIte, one_div, g]
      rw [hval, Filter.tendsto_map'_iff]
      exact hg_cont.tendsto.congr' hEq.symm
    | colEnd => exact continuousAt_contractStage1_colEnd_pos ht
    | rowEnd =>
      have h1 : ContinuousAt contractStage1Fun ((fun z : I × TwoEndedQuadrant ↦
          (z.1, swap z.2)) (t, rowEnd)) :=
        continuousAt_contractStage1_colEnd_pos ht
      have h2 : ContinuousAt (fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) (t, rowEnd) :=
        continuous_fst.continuousAt.prodMk
          (swap.continuous.continuousAt.comp continuous_snd.continuousAt)
      have hcomp : ContinuousAt (fun z : I × TwoEndedQuadrant ↦
          swap (contractStage1Fun (z.1, swap z.2))) (t, rowEnd) :=
        swap.continuous.continuousAt.comp
          (ContinuousAt.comp (g := contractStage1Fun)
            (f := fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) h1 h2)
      refine hcomp.congr (Eventually.of_forall fun ⟨s, y⟩ ↦ ?_)
      change swap (contractStage1Fun (s, swap y)) = contractStage1Fun (s, y)
      rw [contractStage1_swap]
      exact swapFun_involutive _

/-- The two-ended quadrant is contractible. -/
theorem contractibleSpace : ContractibleSpace TwoEndedQuadrant := by
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨pt (0, 0), Nonempty.intro ?_⟩
  let f1 : C(TwoEndedQuadrant, TwoEndedQuadrant) :=
    ⟨fun x ↦ contractStage1Fun (1, x),
      continuous_contractStage1.comp (continuous_const.prodMk continuous_id)⟩
  let H1 : ContinuousMap.Homotopy (ContinuousMap.id TwoEndedQuadrant) f1 :=
    { toFun := contractStage1Fun
      continuous_toFun := continuous_contractStage1
      map_zero_left := fun x ↦ by simp only [contractStage1Fun, Icc.coe_zero, ↓reduceIte,
          ContinuousMap.id_apply]
      map_one_left := fun x ↦ rfl }
  let g : TwoEndedQuadrant → ℝ≥0 × ℝ≥0 := fun x ↦
    match x with
    | pt p => psi 1 p
    | colEnd => (1, 1)
    | rowEnd => (1, 1)
  have hf1_eq : ∀ x, f1 x = pt (g x) := fun x ↦ by
    cases x <;> simp [f1, g, contractStage1Fun]
  have hg_cont : Continuous g := by
    have : Continuous (pt ∘ g) := by
      have hEq : pt ∘ g = f1 := funext fun x ↦ (hf1_eq x).symm
      rw [hEq]
      exact f1.continuous
    exact isOpenEmbedding_pt.isInducing.continuous_iff.mpr this
  let H2 : ContinuousMap.Homotopy f1 (ContinuousMap.const TwoEndedQuadrant (pt (0, 0))) :=
    { toFun := fun ⟨t, x⟩ ↦
        pt (Real.toNNReal ((1 - (t : ℝ)) * ((g x).1 : ℝ)),
            Real.toNNReal ((1 - (t : ℝ)) * ((g x).2 : ℝ)))
      continuous_toFun := by
        refine isOpenEmbedding_pt.continuous.comp (Continuous.prodMk ?_ ?_)
        · exact continuous_real_toNNReal.comp
            ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
              (continuous_subtypeVal.comp (continuous_fst.comp (hg_cont.comp continuous_snd))))
        · exact continuous_real_toNNReal.comp
            ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
              (continuous_subtypeVal.comp (continuous_snd.comp (hg_cont.comp continuous_snd))))
      map_zero_left := fun x ↦ by
        rw [hf1_eq x]
        apply congrArg pt
        ext <;> simp
      map_one_left := fun x ↦ by
        apply congrArg pt
        ext <;> simp }
  exact H1.trans H2

end TwoEndedQuadrant

end TopologyByExample
