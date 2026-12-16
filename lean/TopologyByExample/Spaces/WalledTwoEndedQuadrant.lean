/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Walled two-ended quadrant

The first quadrant `[0, ∞)²` with its Euclidean topology, adjoined with two ends `c` and `r` whose
basic neighbourhoods avoid thick vertical walls `⋃_m [m, m + 1/2] × [0, ∞)` and thick horizontal
walls `⋃_n [0, ∞) × [n, n + 1/2]`, respectively.

This space is semiregular and has closed retracts (hence is T₁ and semi-Hausdorff), while failing
unique sequential limits (hence failing KC, k₁-Hausdorff, k₂-Hausdorff, and KC square) and failing
path connectedness.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The walled two-ended quadrant: the Euclidean quadrant `ℝ≥0 × ℝ≥0` with two ends `colEnd` and
`rowEnd` whose neighbourhoods avoid the vertical and horizontal walls respectively. -/
inductive WalledQuadrant : Type
  /-- A point in the Euclidean quadrant `[0, ∞)²`. -/
  | pt : ℝ≥0 × ℝ≥0 → WalledQuadrant
  /-- The horizontal end avoiding vertical walls. -/
  | colEnd : WalledQuadrant
  /-- The vertical end avoiding horizontal walls. -/
  | rowEnd : WalledQuadrant

namespace WalledQuadrant

instance : Nonempty WalledQuadrant := ⟨pt (0, 0)⟩

/-- Membership in the `m`-th open strip `(m + 1/2, m + 1)`. -/
def inStrip (m : ℕ) (x : ℝ≥0) : Prop :=
  (m : ℝ) + 1 / 2 < (x : ℝ) ∧ (x : ℝ) < (m : ℝ) + 1

private theorem inStrip_inj {m k : ℕ} {x : ℝ≥0} (hm : inStrip m x) (hk : inStrip k x) :
    m = k := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hlt
    linarith [hm.2, hk.1]
  · have hle : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
    linarith [hk.2, hm.1]

/-- A set is open if its trace on the quadrant is Euclidean-open and it contains tails of open
vertical (resp. horizontal) strips whenever it contains `colEnd` (resp. `rowEnd`). -/
instance : TopologicalSpace WalledQuadrant where
  IsOpen U :=
    IsOpen (pt ⁻¹' U) ∧
      (colEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ m ≥ N, inStrip m p.1) → pt p ∈ U) ∧
      (rowEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ n ≥ N, inStrip n p.2) → pt p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hcU, hcV⟩ ↦ ?_, fun ⟨hrU, hrV⟩ ↦ ?_⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.1 hcU
      obtain ⟨N₂, hN₂⟩ := hV.2.1 hcV
      refine ⟨max N₁ N₂, fun p ⟨m, hm, hms⟩ ↦ ⟨hN₁ p ⟨m, le_trans (le_max_left _ _) hm, hms⟩,
        hN₂ p ⟨m, le_trans (le_max_right _ _) hm, hms⟩⟩⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2 hrU
      obtain ⟨N₂, hN₂⟩ := hV.2.2 hrV
      refine ⟨max N₁ N₂, fun p ⟨n, hn, hns⟩ ↦ ⟨hN₁ p ⟨n, le_trans (le_max_left _ _) hn, hns⟩,
        hN₂ p ⟨n, le_trans (le_max_right _ _) hn, hns⟩⟩⟩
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

theorem isOpen_iff {U : Set WalledQuadrant} :
    IsOpen U ↔
      IsOpen (pt ⁻¹' U) ∧
        (colEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ m ≥ N, inStrip m p.1) → pt p ∈ U) ∧
        (rowEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ n ≥ N, inStrip n p.2) → pt p ∈ U) :=
  Iff.rfl

theorem pt_injective : Function.Injective pt := fun _ _ h ↦ by injection h

theorem isOpenEmbedding_pt : IsOpenEmbedding pt := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ pt_injective ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro V hV
    rw [isOpen_iff]
    refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_, ?_⟩
    · rintro ⟨_, _, h⟩; cases h
    · rintro ⟨_, _, h⟩; cases h

/-- Basic open neighbourhood `{colEnd} ∪ ⋃_{m ≥ N} S_m` of `colEnd`. -/
def colNbhd (N : ℕ) : Set WalledQuadrant :=
  {x | match x with
    | pt p => ∃ m ≥ N, inStrip m p.1
    | colEnd => True
    | rowEnd => False}

/-- Basic open neighbourhood `{rowEnd} ∪ ⋃_{n ≥ N} T_n` of `rowEnd`. -/
def rowNbhd (N : ℕ) : Set WalledQuadrant :=
  {x | match x with
    | pt p => ∃ n ≥ N, inStrip n p.2
    | colEnd => False
    | rowEnd => True}

/-- The `m`-th open vertical strip `S_m = (m + 1/2, m + 1) × [0, ∞)`. -/
def vStrip (m : ℕ) : Set WalledQuadrant :=
  pt '' {p : ℝ≥0 × ℝ≥0 | inStrip m p.1}

/-- The `n`-th open horizontal strip `T_n = [0, ∞) × (n + 1/2, n + 1)`. -/
def hStrip (n : ℕ) : Set WalledQuadrant :=
  pt '' {p : ℝ≥0 × ℝ≥0 | inStrip n p.2}

private theorem isOpen_inStrip_fst (m : ℕ) : IsOpen {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} :=
  (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
    (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)

private theorem isOpen_inStrip_snd (n : ℕ) : IsOpen {p : ℝ≥0 × ℝ≥0 | inStrip n p.2} :=
  (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)).inter
    (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const)

theorem isOpen_vStrip (m : ℕ) : IsOpen (vStrip m) :=
  isOpenEmbedding_pt.isOpenMap _ (isOpen_inStrip_fst m)

theorem isOpen_hStrip (n : ℕ) : IsOpen (hStrip n) :=
  isOpenEmbedding_pt.isOpenMap _ (isOpen_inStrip_snd n)

theorem isOpen_colNbhd (N : ℕ) : IsOpen (colNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩, fun h ↦ False.elim h⟩
  have heq : pt ⁻¹' colNbhd N = ⋃ m ≥ N, {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} := by
    ext p; simp [colNbhd]
  rw [heq]
  exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ isOpen_inStrip_fst m

theorem isOpen_rowNbhd (N : ℕ) : IsOpen (rowNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ False.elim h, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩⟩
  have heq : pt ⁻¹' rowNbhd N = ⋃ n ≥ N, {p : ℝ≥0 × ℝ≥0 | inStrip n p.2} := by
    ext p; simp [rowNbhd]
  rw [heq]
  exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_inStrip_snd n

/-- The coordinate-swap involution of the walled quadrant. -/
def swapFun : WalledQuadrant → WalledQuadrant
  | pt p => pt (p.2, p.1)
  | colEnd => rowEnd
  | rowEnd => colEnd

theorem swapFun_involutive : Function.Involutive swapFun := by
  intro x; cases x <;> rfl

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
def swap : WalledQuadrant ≃ₜ WalledQuadrant where
  toFun := swapFun
  invFun := swapFun
  left_inv := swapFun_involutive
  right_inv := swapFun_involutive
  continuous_toFun := continuous_swapFun
  continuous_invFun := continuous_swapFun

/-- Any quadrant point is Hausdorff-separated from every other point of `WalledQuadrant`. -/
theorem t2_separation_pt (p : ℝ≥0 × ℝ≥0) {y : WalledQuadrant} (hy : pt p ≠ y) :
    ∃ U V : Set WalledQuadrant, IsOpen U ∧ IsOpen V ∧ pt p ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | pt q =>
    have hpq : p ≠ q := fun h ↦ hy (congrArg pt h)
    obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hpq
    exact ⟨pt '' U, pt '' V, isOpenEmbedding_pt.isOpenMap _ hU,
      isOpenEmbedding_pt.isOpenMap _ hV, ⟨p, hpU, rfl⟩, ⟨q, hqV, rfl⟩,
      disjoint_image_of_injective pt_injective hUV⟩
  | colEnd =>
    obtain ⟨N, hN⟩ := exists_nat_gt (p.1 : ℝ)
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | (q.1 : ℝ) < N}
    refine ⟨U, colNbhd N,
      isOpenEmbedding_pt.isOpenMap _
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const),
      isOpen_colNbhd N, ⟨p, hN, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, ⟨m, hm, hms⟩⟩
    have hmN : (N : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
    have hq' : (q.1 : ℝ) < (N : ℝ) := hq
    linarith [hq', hms.1]
  | rowEnd =>
    obtain ⟨N, hN⟩ := exists_nat_gt (p.2 : ℝ)
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | (q.2 : ℝ) < N}
    refine ⟨U, rowNbhd N,
      isOpenEmbedding_pt.isOpenMap _
        (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const),
      isOpen_rowNbhd N, ⟨p, hN, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, ⟨n, hn, hns⟩⟩
    have hnN : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hq' : (q.2 : ℝ) < (N : ℝ) := hq
    linarith [hq', hns.1]

instance t1Space : T1Space WalledQuadrant := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  cases x with
  | pt p =>
    obtain ⟨U, _, hU, _, hpU, hyV, hUV⟩ := t2_separation_pt p hxy
    exact ⟨U, hU, hpU, fun hyU ↦ disjoint_left.mp hUV hyU hyV⟩
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, _, hV, hqU, hcV, hUV⟩ := t2_separation_pt q hxy.symm
      exact ⟨V, hV, hcV, fun hqV ↦ disjoint_left.mp hUV hqU hqV⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact ⟨colNbhd 0, isOpen_colNbhd 0, trivial, id⟩
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, _, hV, hqU, hrV, hUV⟩ := t2_separation_pt q hxy.symm
      exact ⟨V, hV, hrV, fun hqV ↦ disjoint_left.mp hUV hqU hqV⟩
    | colEnd => exact ⟨rowNbhd 0, isOpen_rowNbhd 0, trivial, id⟩
    | rowEnd => exact absurd rfl hxy

/-- The sets `colNbhd N` form a neighbourhood basis at `colEnd`. -/
theorem hasBasis_nhds_colEnd :
    (𝓝 colEnd).HasBasis (fun _ : ℕ ↦ True) colNbhd := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVopen, hcV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hVopen).2.1 hcV
    refine ⟨N, trivial, fun x hx ↦ hVU ?_⟩
    cases x with
    | colEnd => exact hcV
    | rowEnd => exact False.elim hx
    | pt p => exact hN p hx
  · rintro ⟨N, -, hsub⟩
    exact mem_nhds_iff.mpr ⟨colNbhd N, hsub, isOpen_colNbhd N, trivial⟩

/-! ### Semiregularity -/

/-- Every basic neighbourhood `colNbhd N` is regular open. -/
theorem isRegularOpen_colNbhd (N : ℕ) : IsRegularOpen (colNbhd N) := by
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure (isOpen_colNbhd N))
  let F : Set WalledQuadrant :=
    {x | match x with
      | pt p => ∃ m ≥ N, (m : ℝ) + 1 / 2 ≤ (p.1 : ℝ) ∧ (p.1 : ℝ) ≤ (m : ℝ) + 1
      | colEnd => True
      | rowEnd => True}
  have hFclosed : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun h ↦ False.elim (h trivial), fun h ↦ False.elim (h trivial)⟩
    have heq : pt ⁻¹' Fᶜ = {p : ℝ≥0 × ℝ≥0 | (p.1 : ℝ) < (N : ℝ) + 1 / 2} ∪
        ⋃ m ≥ N, {p : ℝ≥0 × ℝ≥0 | (m : ℝ) + 1 < (p.1 : ℝ) ∧ (p.1 : ℝ) < (m : ℝ) + 3 / 2} := by
      ext p
      simp only [mem_preimage, mem_compl_iff, mem_union, mem_iUnion, mem_ofPred_eq, F]
      constructor
      · intro hnot
        by_cases hlt : (p.1 : ℝ) < (N : ℝ) + 1 / 2
        · exact Or.inl hlt
        · right
          have hge : (N : ℝ) + 1 / 2 ≤ (p.1 : ℝ) := le_of_not_gt hlt
          let m : ℕ := Nat.floor ((p.1 : ℝ) - 1 / 2)
          have hmN : N ≤ m := by
            exact Nat.le_floor (by linarith)
          have hmle : (m : ℝ) ≤ (p.1 : ℝ) - 1 / 2 := Nat.floor_le (by linarith)
          have hmlt : (p.1 : ℝ) - 1 / 2 < (m : ℝ) + 1 := Nat.lt_floor_add_one _
          refine ⟨m, hmN, ?_, by linarith⟩
          by_contra hle
          exact hnot ⟨m, hmN, by linarith, le_of_not_gt hle⟩
      · rintro (hlt | ⟨m, hmN, hgt, hlt⟩) ⟨k, hkN, hkle, hkge⟩
        · have : (N : ℝ) ≤ (k : ℝ) := by exact_mod_cast hkN
          linarith
        · rcases lt_trichotomy k m with hkm | rfl | hmk
          · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
            linarith
          · linarith
          · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
            linarith
    rw [heq]
    refine (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).union ?_
    exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
      (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)
  have hcl : closure (colNbhd N) ⊆ F := by
    refine closure_minimal (fun x hx ↦ ?_) hFclosed
    cases x with
    | colEnd => trivial
    | rowEnd => exact False.elim hx
    | pt p =>
      obtain ⟨m, hmN, hms⟩ := hx
      exact ⟨m, hmN, hms.1.le, hms.2.le⟩
  intro x hx
  cases x with
  | colEnd => trivial
  | rowEnd =>
    obtain ⟨M, hM⟩ := (isOpen_iff.mp isOpen_interior).2.2 hx
    let q : ℝ≥0 × ℝ≥0 := (0, Real.toNNReal ((M : ℝ) + 3 / 4))
    have hq_strip : inStrip M q.2 := by
      have hnn : 0 ≤ (M : ℝ) + 3 / 4 := by positivity
      change (M : ℝ) + 1 / 2 < (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) < (M : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hqF : pt q ∈ F := hcl (interior_subset (hM q ⟨M, le_rfl, hq_strip⟩))
    obtain ⟨m, _, hmle, _⟩ := hqF
    have h0 : (q.1 : ℝ) = 0 := rfl
    linarith [Nat.cast_nonneg (α := ℝ) m]
  | pt p =>
    have hpF : pt p ∈ F := hcl (interior_subset hx)
    obtain ⟨m, hmN, hle1, hle2⟩ := hpF
    have hopen : IsOpen (pt ⁻¹' interior (closure (colNbhd N))) :=
      (isOpen_iff.mp isOpen_interior).1
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen p hx
    let δ : ℝ := min (1 / 4) (ε / 2)
    have hδpos : 0 < δ := lt_min (by norm_num) (half_pos hε)
    have hδlt : δ < ε := lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε)
    have hδ4 : δ ≤ 1 / 4 := min_le_left _ _
    refine ⟨m, hmN, ?_, ?_⟩
    · by_contra hnot
      have heq1 : (p.1 : ℝ) = (m : ℝ) + 1 / 2 := le_antisymm (le_of_not_gt hnot) hle1
      have hqnn : 0 ≤ (p.1 : ℝ) - δ := by linarith [Nat.cast_nonneg (α := ℝ) m]
      let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((p.1 : ℝ) - δ), p.2)
      have hdist : dist q p < ε := by
        rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq]
        change |(Real.toNNReal ((p.1 : ℝ) - δ) : ℝ) - (p.1 : ℝ)| < ε
        rw [Real.coe_toNNReal _ hqnn, sub_sub_cancel_left, abs_neg, abs_of_pos hδpos]
        exact hδlt
      obtain ⟨k, _, hkle, hkge⟩ := hcl (interior_subset (hball hdist))
      have hq1 : (q.1 : ℝ) = (m : ℝ) + 1 / 2 - δ := by
        change (Real.toNNReal ((p.1 : ℝ) - δ) : ℝ) = (m : ℝ) + 1 / 2 - δ
        rw [Real.coe_toNNReal _ hqnn, heq1]
      rcases lt_trichotomy k m with hkm | rfl | hmk
      · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
        linarith
      · linarith
      · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
        linarith
    · by_contra hnot
      have heq2 : (p.1 : ℝ) = (m : ℝ) + 1 := le_antisymm hle2 (le_of_not_gt hnot)
      have hqnn : 0 ≤ (p.1 : ℝ) + δ := by positivity
      let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((p.1 : ℝ) + δ), p.2)
      have hdist : dist q p < ε := by
        rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq]
        change |(Real.toNNReal ((p.1 : ℝ) + δ) : ℝ) - (p.1 : ℝ)| < ε
        rw [Real.coe_toNNReal _ hqnn, add_sub_cancel_left, abs_of_pos hδpos]
        exact hδlt
      obtain ⟨k, _, hkle, hkge⟩ := hcl (interior_subset (hball hdist))
      have hq1 : (q.1 : ℝ) = (m : ℝ) + 1 + δ := by
        change (Real.toNNReal ((p.1 : ℝ) + δ) : ℝ) = (m : ℝ) + 1 + δ
        rw [Real.coe_toNNReal _ hqnn, heq2]
      rcases lt_trichotomy k m with hkm | rfl | hmk
      · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
        linarith
      · linarith
      · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
        linarith

/-- The walled two-ended quadrant is semiregular. -/
theorem semiregularSpace : SemiregularSpace WalledQuadrant := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  cases x with
  | colEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.1 hx
    refine ⟨colNbhd N, isRegularOpen_colNbhd N, trivial, fun y hy ↦ ?_⟩
    cases y with
    | colEnd => exact hx
    | rowEnd => exact False.elim hy
    | pt p => exact hN p hy
  | rowEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.2 hx
    have hreg : IsRegularOpen (rowNbhd N) := by
      have heq : rowNbhd N = swap ⁻¹' colNbhd N := by ext z; cases z <;> rfl
      rw [heq, isRegularOpen_iff, ← swap.preimage_closure, ← swap.preimage_interior,
        isRegularOpen_iff.mp (isRegularOpen_colNbhd N)]
    refine ⟨rowNbhd N, hreg, trivial, fun y hy ↦ ?_⟩
    cases y with
    | rowEnd => exact hx
    | colEnd => exact False.elim hy
    | pt p => exact hN p hy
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
        obtain ⟨N, hN⟩ := exists_nat_gt ((p.1 : ℝ) + r + 1)
        refine ⟨N, fun q ⟨m, hm, hms⟩ hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        rw [pt_injective hEq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h1 : (q.1 : ℝ) - (p.1 : ℝ) ≤ r := by
          calc (q.1 : ℝ) - (p.1 : ℝ) ≤ |(q.1 : ℝ) - (p.1 : ℝ)| := le_abs_self _
            _ = dist q.1 p.1 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_left _ _
            _ ≤ r := hd
        have hmN : (N : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
        linarith [hms.1]
      · intro _
        obtain ⟨N, hN⟩ := exists_nat_gt ((p.2 : ℝ) + r + 1)
        refine ⟨N, fun q ⟨n, hn, hns⟩ hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        rw [pt_injective hEq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h2 : (q.2 : ℝ) - (p.2 : ℝ) ≤ r := by
          calc (q.2 : ℝ) - (p.2 : ℝ) ≤ |(q.2 : ℝ) - (p.2 : ℝ)| := le_abs_self _
            _ = dist q.2 p.2 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_right _ _
            _ ≤ r := hd
        have hnN : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
        linarith [hns.1]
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

/-! ### Failure of unique sequential limits -/

/-- The sequence `(n + 3/4, n + 3/4)` converges to both `colEnd` and `rowEnd`. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace WalledQuadrant := by
  intro h
  let u : ℕ → WalledQuadrant := fun n ↦
    pt (Real.toNNReal ((n : ℝ) + 3 / 4), Real.toNNReal ((n : ℝ) + 3 / 4))
  have hcol : Tendsto u atTop (𝓝 colEnd) := by
    rw [hasBasis_nhds_colEnd.tendsto_right_iff]
    intro N _
    filter_upwards [eventually_ge_atTop N] with n hn
    refine ⟨n, hn, ?_⟩
    have hnn : 0 ≤ (n : ℝ) + 3 / 4 := by positivity
    change (n : ℝ) + 1 / 2 < (Real.toNNReal ((n : ℝ) + 3 / 4) : ℝ) ∧
      (Real.toNNReal ((n : ℝ) + 3 / 4) : ℝ) < (n : ℝ) + 1
    rw [Real.coe_toNNReal _ hnn]
    constructor <;> linarith
  have hrow : Tendsto u atTop (𝓝 rowEnd) := by
    have hsw : swap ∘ u = u := by ext n; rfl
    rw [← hsw]
    exact (swap.continuous.tendsto colEnd).comp hcol
  exact absurd (h.eq_of_tendsto hcol hrow) (by simp)

/-! ### Failure of path connectedness -/

/-- The complement of `hStrip n` inside `rowNbhd 0` is open in `WalledQuadrant`. -/
private theorem isOpen_rowNbhd_diff_hStrip (n : ℕ) :
    IsOpen (rowNbhd 0 \ hStrip n) := by
  have heq : rowNbhd 0 \ hStrip n = rowNbhd (n + 1) ∪ ⋃ k < n, hStrip k := by
    ext x
    cases x with
    | colEnd => simp [rowNbhd, hStrip]
    | rowEnd => simp [rowNbhd, hStrip]
    | pt p =>
      simp only [Set.mem_sdiff, mem_union, mem_iUnion, rowNbhd, hStrip, mem_image, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨k, -, hks⟩, hnot⟩
        rcases lt_trichotomy k n with hlt | rfl | hgt
        · exact Or.inr ⟨k, hlt, p, hks, rfl⟩
        · exact absurd ⟨p, hks, rfl⟩ hnot
        · exact Or.inl ⟨k, hgt, hks⟩
      · rintro (⟨k, hk, hks⟩ | ⟨k, hk, q, hqs, hEq⟩)
        · refine ⟨⟨k, Nat.zero_le k, hks⟩, ?_⟩
          rintro ⟨q, hqs, hEq⟩
          have hqn := pt_injective hEq ▸ hqs
          have hkn := inStrip_inj hks hqn
          omega
        · have hpk := pt_injective hEq ▸ hqs
          refine ⟨⟨k, Nat.zero_le k, hpk⟩, ?_⟩
          rintro ⟨q', hq's, hEq'⟩
          have hpn := pt_injective hEq' ▸ hq's
          have hkn := inStrip_inj hpk hpn
          omega
  rw [heq]
  exact (isOpen_rowNbhd (n + 1)).union (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ isOpen_hStrip k)

/-- No path joins `rowEnd` to `pt (0, 0)`, so the walled quadrant is not path connected. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace WalledQuadrant := by
  intro h
  obtain ⟨γ⟩ := h.joined rowEnd (pt (0, 0))
  let S : Set ℝ := {r : ℝ | ∃ hr : r ∈ I, γ ⟨r, hr⟩ = rowEnd}
  have hS0 : (0 : ℝ) ∈ S := ⟨unitInterval.zero_mem, γ.source⟩
  have hSsub : S ⊆ I := fun _ hr ↦ hr.1
  have hSbdd : BddAbove S := ⟨1, fun _ hr ↦ hr.1.2⟩
  have hSclosed : IsClosed S := by
    have heq : S = Subtype.val '' (γ ⁻¹' ({rowEnd} : Set WalledQuadrant)) := by
      ext r
      simp only [S, mem_ofPred_eq, mem_image, mem_preimage, mem_singleton_iff]
      exact ⟨fun ⟨hr, hγ⟩ ↦ ⟨⟨r, hr⟩, hγ, rfl⟩, fun ⟨t, ht, hEq⟩ ↦ ⟨hEq ▸ t.property, by
        subst hEq; exact ht⟩⟩
    rw [heq]
    have hcl : IsClosed (γ ⁻¹' ({rowEnd} : Set WalledQuadrant)) :=
      isClosed_singleton.preimage γ.continuous
    exact (isClosed_Icc.isClosedEmbedding_subtypeVal.isClosedMap _ hcl)
  let r₀ : ℝ := sSup S
  have hr₀S : r₀ ∈ S := hSclosed.csSup_mem ⟨0, hS0⟩ hSbdd
  let t₀ : I := ⟨r₀, hr₀S.1⟩
  have hγt₀ : γ t₀ = rowEnd := hr₀S.2
  have ht₀_lt1 : (t₀ : ℝ) < 1 := by
    refine lt_of_le_of_ne t₀.property.2 fun h1 ↦ ?_
    have ht1 : t₀ = 1 := Subtype.ext h1
    rw [ht1, γ.target] at hγt₀
    cases hγt₀
  have hopen : IsOpen (γ ⁻¹' rowNbhd 0) := (isOpen_rowNbhd 0).preimage γ.continuous
  have ht₀_mem : t₀ ∈ γ ⁻¹' rowNbhd 0 := by change γ t₀ ∈ rowNbhd 0; rw [hγt₀]; trivial
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen t₀ ht₀_mem
  let r₁ : ℝ := min 1 ((t₀ : ℝ) + ε / 2)
  have hr₀_lt_r₁ : (t₀ : ℝ) < r₁ := lt_min ht₀_lt1 (by linarith)
  have hr₁_le1 : r₁ ≤ 1 := min_le_left _ _
  have hr₁_mem : r₁ ∈ I := ⟨le_trans t₀.property.1 hr₀_lt_r₁.le, hr₁_le1⟩
  let t₁ : I := ⟨r₁, hr₁_mem⟩
  have hIoc_sub : ∀ s : I, (t₀ : ℝ) < (s : ℝ) → (s : ℝ) ≤ r₁ → γ s ∈ rowNbhd 0 ∧ γ s ≠ rowEnd := by
    intro s hs1 hs2
    have hdist : dist s t₀ < ε := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hs1)]
      have : r₁ ≤ (t₀ : ℝ) + ε / 2 := min_le_right _ _
      linarith
    refine ⟨hball hdist, fun hEq ↦ ?_⟩
    have hsS : (s : ℝ) ∈ S := ⟨s.property, hEq⟩
    exact not_le_of_gt hs1 (le_csSup hSbdd hsS)
  obtain ⟨ht₁_row, ht₁_ne⟩ := hIoc_sub t₁ hr₀_lt_r₁ le_rfl
  cases hγt₁ : γ t₁ with
  | colEnd => rw [hγt₁] at ht₁_row; exact False.elim ht₁_row
  | rowEnd => exact ht₁_ne hγt₁
  | pt p =>
    rw [hγt₁] at ht₁_row
    obtain ⟨n, -, hpn⟩ := ht₁_row
    let J : Set I := {s : I | (t₀ : ℝ) < (s : ℝ) ∧ (s : ℝ) ≤ r₁}
    have hJconn : IsPreconnected J := by
      let clamp : ℝ → I := fun x ↦ ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hclamp_cont : Continuous clamp :=
        (continuous_const.max (continuous_const.min continuous_id)).subtype_mk _
      have himg : clamp '' Ioc (t₀ : ℝ) r₁ = J := by
        ext s
        simp only [J, mem_image, mem_Ioc, mem_ofPred_eq]
        constructor
        · rintro ⟨x, ⟨hx1, hx2⟩, rfl⟩
          have hx0 : 0 ≤ x := le_trans t₀.property.1 hx1.le
          have hxle1 : x ≤ 1 := le_trans hx2 hr₁_le1
          have hceq : (clamp x : ℝ) = x := by
            dsimp [clamp]
            rw [min_eq_right hxle1, max_eq_right hx0]
          rw [hceq]
          exact ⟨hx1, hx2⟩
        · rintro ⟨hs1, hs2⟩
          refine ⟨(s : ℝ), ⟨hs1, hs2⟩, Subtype.ext ?_⟩
          dsimp [clamp]
          rw [min_eq_right s.property.2, max_eq_right s.property.1]
      exact himg ▸ isPreconnected_Ioc.image clamp hclamp_cont.continuousOn
    have hγJ_conn : IsPreconnected (γ '' J) := hJconn.image γ γ.continuous.continuousOn
    have hγJ_sub : γ '' J ⊆ hStrip n ∪ (rowNbhd 0 \ hStrip n) := by
      rintro _ ⟨s, ⟨hs1, hs2⟩, rfl⟩
      by_cases hmem : γ s ∈ hStrip n
      · exact Or.inl hmem
      · exact Or.inr ⟨(hIoc_sub s hs1 hs2).1, hmem⟩
    have hdisj : Disjoint (hStrip n) (rowNbhd 0 \ hStrip n) := disjoint_sdiff_self_right
    have hmeet : (γ '' J ∩ hStrip n).Nonempty :=
      ⟨γ t₁, ⟨t₁, ⟨hr₀_lt_r₁, le_rfl⟩, rfl⟩, hγt₁ ▸ ⟨p, hpn, rfl⟩⟩
    have hnot_meet : ¬ (γ '' J ∩ (rowNbhd 0 \ hStrip n)).Nonempty := by
      intro hmeet2
      obtain ⟨z, hzJ, hz1, hz2⟩ :=
        hγJ_conn (hStrip n) (rowNbhd 0 \ hStrip n) (isOpen_hStrip n) (isOpen_rowNbhd_diff_hStrip n)
          hγJ_sub hmeet hmeet2
      exact disjoint_left.mp hdisj hz1 hz2
    have hopen2 : IsOpen (γ ⁻¹' rowNbhd (n + 1)) := (isOpen_rowNbhd (n + 1)).preimage γ.continuous
    have ht₀_mem2 : t₀ ∈ γ ⁻¹' rowNbhd (n + 1) := by
      change γ t₀ ∈ rowNbhd (n + 1); rw [hγt₀]; trivial
    obtain ⟨δ, hδ, hball2⟩ := Metric.isOpen_iff.mp hopen2 t₀ ht₀_mem2
    let r₂ : ℝ := min r₁ ((t₀ : ℝ) + δ / 2)
    have hr₀_lt_r₂ : (t₀ : ℝ) < r₂ := lt_min hr₀_lt_r₁ (by linarith)
    have hr₂_le_r₁ : r₂ ≤ r₁ := min_le_left _ _
    let t₂ : I := ⟨r₂, le_trans t₀.property.1 hr₀_lt_r₂.le, le_trans hr₂_le_r₁ hr₁_le1⟩
    have hdist2 : dist t₂ t₀ < δ := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hr₀_lt_r₂)]
      have : r₂ ≤ (t₀ : ℝ) + δ / 2 := min_le_right _ _
      linarith
    have hγt₂_n1 : γ t₂ ∈ rowNbhd (n + 1) := hball2 hdist2
    have hγt₂_not_hn : γ t₂ ∉ hStrip n := by
      rintro ⟨q, hqn, hEq⟩
      rw [← hEq] at hγt₂_n1
      obtain ⟨k, hk, hkq⟩ := hγt₂_n1
      have hkn := inStrip_inj hkq hqn
      omega
    exact hnot_meet ⟨γ t₂, ⟨t₂, ⟨hr₀_lt_r₂, hr₂_le_r₁⟩, rfl⟩,
      (hIoc_sub t₂ hr₀_lt_r₂ hr₂_le_r₁).1, hγt₂_not_hn⟩

/-! ### Closed retracts -/

/-- Every vertical strip `vStrip m` is preconnected. -/
private theorem isPreconnected_vStrip (m : ℕ) : IsPreconnected (vStrip m) := by
  have heq : {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} =
      {x : ℝ≥0 | inStrip m x} ×ˢ (univ : Set ℝ≥0) := by
    ext p; simp
  have h1 : IsPreconnected {x : ℝ≥0 | inStrip m x} := by
    have himg : Real.toNNReal '' Ioo ((m : ℝ) + 1 / 2) ((m : ℝ) + 1) = {x : ℝ≥0 | inStrip m x} := by
      ext x
      simp only [mem_image, mem_Ioo, mem_ofPred_eq, inStrip]
      constructor
      · rintro ⟨r, ⟨hr1, hr2⟩, rfl⟩
        have hr0 : 0 ≤ r := by linarith [Nat.cast_nonneg (α := ℝ) m]
        rw [Real.coe_toNNReal r hr0]
        exact ⟨hr1, hr2⟩
      · rintro ⟨hx1, hx2⟩
        exact ⟨(x : ℝ), ⟨hx1, hx2⟩, Real.toNNReal_coe⟩
    exact himg ▸ isPreconnected_Ioo.image Real.toNNReal continuous_real_toNNReal.continuousOn
  have hprod : IsPreconnected {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} :=
    heq ▸ h1.prod isPreconnected_univ
  exact hprod.image pt isOpenEmbedding_pt.continuous.continuousOn

/-- Key step for `ClosedRetracts`: no retraction can have `colEnd ∈ closure A \ A` with
`ρ colEnd = rowEnd`. -/
private theorem not_colEnd_closure_diff {A : Set WalledQuadrant}
    {ρ : WalledQuadrant → WalledQuadrant} (hρ : Continuous ρ)
    (hA : ∀ x, ρ x ∈ A) (hEq : EqOn ρ id A)
    (hc_cl : colEnd ∈ closure A) (hc_not : colEnd ∉ A) (hρc : ρ colEnd = rowEnd) : False := by
  have hrA : rowEnd ∈ A := hρc ▸ hA colEnd
  have hρr : ρ rowEnd = rowEnd := hEq hrA
  have hopen1 : IsOpen (ρ ⁻¹' rowNbhd 0) := (isOpen_rowNbhd 0).preimage hρ
  obtain ⟨N, hN⟩ := (isOpen_iff.mp hopen1).2.1 (by change ρ colEnd ∈ rowNbhd 0; rw [hρc]; trivial)
  obtain ⟨a, haN, haA⟩ := mem_closure_iff.mp hc_cl (colNbhd N) (isOpen_colNbhd N) trivial
  cases a with
  | colEnd => exact hc_not haA
  | rowEnd => exact False.elim haN
  | pt p =>
    obtain ⟨m, hmN, hpm⟩ := haN
    have hρp : ρ (pt p) = pt p := hEq haA
    have hp_row : pt p ∈ rowNbhd 0 := hρp ▸ hN p ⟨m, hmN, hpm⟩
    obtain ⟨n, -, hpn⟩ := hp_row
    have hρSm_sub : ρ '' vStrip m ⊆ hStrip n ∪ (rowNbhd 0 \ hStrip n) := by
      rintro _ ⟨_, ⟨q, hqm, rfl⟩, rfl⟩
      have hq_row : ρ (pt q) ∈ rowNbhd 0 := hN q ⟨m, hmN, hqm⟩
      by_cases hmem : ρ (pt q) ∈ hStrip n
      · exact Or.inl hmem
      · exact Or.inr ⟨hq_row, hmem⟩
    have hρSm_conn : IsPreconnected (ρ '' vStrip m) :=
      (isPreconnected_vStrip m).image ρ hρ.continuousOn
    have hmeet : (ρ '' vStrip m ∩ hStrip n).Nonempty :=
      ⟨pt p, ⟨pt p, ⟨p, hpm, rfl⟩, hρp⟩, ⟨p, hpn, rfl⟩⟩
    have hnot_meet : ¬ (ρ '' vStrip m ∩ (rowNbhd 0 \ hStrip n)).Nonempty := by
      intro hmeet2
      obtain ⟨z, _, hz1, hz2⟩ :=
        hρSm_conn (hStrip n) (rowNbhd 0 \ hStrip n) (isOpen_hStrip n) (isOpen_rowNbhd_diff_hStrip n)
          hρSm_sub hmeet hmeet2
      exact hz2.2 hz1
    have hopen2 : IsOpen (ρ ⁻¹' rowNbhd (n + 1)) := (isOpen_rowNbhd (n + 1)).preimage hρ
    obtain ⟨M, hM⟩ := (isOpen_iff.mp hopen2).2.2
      (by change ρ rowEnd ∈ rowNbhd (n + 1); rw [hρr]; trivial)
    let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((m : ℝ) + 3 / 4), Real.toNNReal ((M : ℝ) + 3 / 4))
    have hqm : inStrip m q.1 := by
      have hnn : 0 ≤ (m : ℝ) + 3 / 4 := by positivity
      change (m : ℝ) + 1 / 2 < (Real.toNNReal ((m : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((m : ℝ) + 3 / 4) : ℝ) < (m : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hqM : inStrip M q.2 := by
      have hnn : 0 ≤ (M : ℝ) + 3 / 4 := by positivity
      change (M : ℝ) + 1 / 2 < (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) < (M : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hρq_n1 : ρ (pt q) ∈ rowNbhd (n + 1) := hM q ⟨M, le_rfl, hqM⟩
    have hρq_not_hn : ρ (pt q) ∉ hStrip n := by
      rintro ⟨r, hrn, hEqr⟩
      rw [← hEqr] at hρq_n1
      obtain ⟨k, hk, hkr⟩ := hρq_n1
      have hkn := inStrip_inj hkr hrn
      omega
    exact hnot_meet ⟨ρ (pt q), ⟨pt q, ⟨q, hqm, rfl⟩, rfl⟩, hN q ⟨m, hmN, hqm⟩, hρq_not_hn⟩

/-- Every retract of the walled two-ended quadrant is closed. -/
theorem closedRetracts : ClosedRetracts WalledQuadrant := by
  constructor
  intro A ρ hρ hA hEq
  rw [← closure_subset_iff_isClosed]
  intro z hz
  by_contra hzA
  have hnot_t2 : ∀ U V : Set WalledQuadrant, IsOpen U → IsOpen V →
      z ∈ U → ρ z ∈ V → ¬ Disjoint U V := by
    intro U V hU hV hzU hρzV hdisj
    have hopen : IsOpen (U ∩ ρ ⁻¹' V) := hU.inter (hV.preimage hρ)
    obtain ⟨a, ⟨haU, haV⟩, haA⟩ := mem_closure_iff.mp hz (U ∩ ρ ⁻¹' V) hopen ⟨hzU, hρzV⟩
    have hρa : ρ a = a := hEq haA
    exact disjoint_left.mp hdisj haU (hρa ▸ haV)
  have hne : z ≠ ρ z := fun h ↦ hzA (h ▸ hA z)
  cases z with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hρV, hUV⟩ := t2_separation_pt p hne
    exact hnot_t2 U V hU hV hpU hρV hUV
  | colEnd =>
    cases hρc : ρ colEnd with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ := t2_separation_pt q (hρc ▸ hne.symm)
      exact hnot_t2 V U hV hU hcV (hρc ▸ hqU) hUV.symm
    | colEnd => exact hne hρc.symm
    | rowEnd => exact not_colEnd_closure_diff hρ hA hEq hz hzA hρc
  | rowEnd =>
    cases hρr : ρ rowEnd with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ := t2_separation_pt q (hρr ▸ hne.symm)
      exact hnot_t2 V U hV hU hrV (hρr ▸ hqU) hUV.symm
    | rowEnd => exact hne hρr.symm
    | colEnd =>
      have hρ' : Continuous (swap ∘ ρ ∘ swap) :=
        swap.continuous.comp (hρ.comp swap.continuous)
      have hA' : ∀ x, (swap ∘ ρ ∘ swap) x ∈ swap ⁻¹' A := fun x ↦ by
        change swapFun (swapFun (ρ (swap x))) ∈ A
        rw [swapFun_involutive]
        exact hA (swap x)
      have hEq' : EqOn (swap ∘ ρ ∘ swap) id (swap ⁻¹' A) := fun x hx ↦ by
        change swapFun (ρ (swap x)) = x
        rw [hEq hx]
        exact swapFun_involutive x
      have hc_cl' : colEnd ∈ closure (swap ⁻¹' A) := by
        rw [← swap.preimage_closure]
        exact hz
      have hc_not' : colEnd ∉ swap ⁻¹' A := hzA
      have hρc' : (swap ∘ ρ ∘ swap) colEnd = rowEnd := by
        change swap (ρ rowEnd) = rowEnd
        rw [hρr]
        rfl
      exact not_colEnd_closure_diff hρ' hA' hEq' hc_cl' hc_not' hρc'

end WalledQuadrant

end TopologyByExample
