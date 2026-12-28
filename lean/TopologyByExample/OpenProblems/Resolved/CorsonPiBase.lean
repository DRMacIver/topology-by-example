/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonSystem
public import Mathlib.Data.Finsupp.Encodable

/-!
# A point-countable `π`-base for a Corson compact space

Let `X` be a compact subspace of a `Σ`-product of lines. A point `y` of a closed set `Z` is maximal
in `Z` if no other point of `Z` agrees with `y` on the support of `y`. By Zorn's lemma every
nonempty closed set has a maximal point. Two consequences are proved here.

* Every nonempty closed `G_δ`-set of `X` contains a point which is a `G_δ`-set of `X`.
* `X` has a point-countable `π`-base. (Shapirovskiĭ proved this for all compact Hausdorff spaces of
  countable tightness.) It consists of boxes given by finitely many conditions `x γ ≈ a γ` with
  `a γ ≠ 0`, and finitely many conditions `x γ ≈ 0` with `γ` in a countable set which depends only
  on the coordinates of the first kind. A point satisfies conditions of the first kind only on its
  countable support, so it lies in countably many of these boxes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CorsonPiBase

open Retractions

variable {X : Type} [TopologicalSpace X] [CompactSpace X] (K : CorsonCoordinates X)

/-- The point `y` is maximal in `Z`: no other point of `Z` agrees with it on its support. -/
def IsTop (Z : Set X) (y : X) : Prop :=
  y ∈ Z ∧ ∀ x ∈ Z, (∀ γ, K.e γ y ≠ 0 → K.e γ x = K.e γ y) → x = y

omit [CompactSpace X] in
/-- The set of points which agree with `y` on the support of `y` is closed. -/
theorem isClosed_above (y : X) : IsClosed {x | ∀ γ, K.e γ y ≠ 0 → K.e γ x = K.e γ y} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun γ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (K.continuous_e γ) continuous_const

/-- Every nonempty closed set has a maximal point. -/
theorem exists_isTop {Z : Set X} (hZ : IsClosed Z) (hne : Z.Nonempty) : ∃ y, IsTop K Z y := by
  let r : Z → Z → Prop := fun y x ↦ ∀ γ, K.e γ y ≠ 0 → K.e γ x = K.e γ y
  have htrans {a b c : Z} (hab : r a b) (hbc : r b c) : r a c := fun γ hγ ↦
    (hbc γ (by rw [hab γ hγ]; exact hγ)).trans (hab γ hγ)
  have hchain (c : Set Z) (hc : IsChain r c) : ∃ ub, ∀ a ∈ c, r a ub := by
    rcases c.eq_empty_or_nonempty with rfl | hcne
    · exact ⟨⟨hne.some, hne.some_mem⟩, fun a ha ↦ absurd ha (notMem_empty a)⟩
    have : Nonempty c := hcne.to_subtype
    let V : c → Set X := fun y ↦ Z ∩ {x | ∀ γ, K.e γ y ≠ 0 → K.e γ x = K.e γ y}
    have hV (y : c) : IsClosed (V y) := hZ.inter (isClosed_above K _)
    have hdir : Directed (· ⊇ ·) V := by
      have hsub {y z : c} (h : r y z) : V z ⊆ V y := fun x hx ↦
        ⟨hx.1, fun γ hγ ↦ (hx.2 γ (by rw [h γ hγ]; exact hγ)).trans (h γ hγ)⟩
      intro y z
      by_cases hyz : (y : Z) = z
      · exact ⟨y, Subset.rfl, by rw [Subtype.ext hyz]⟩
      · rcases hc y.property z.property hyz with h | h
        · exact ⟨z, hsub h, Subset.rfl⟩
        · exact ⟨y, Subset.rfl, hsub h⟩
    obtain ⟨u, hu⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed V hdir
      (fun y ↦ ⟨y.val, y.val.property, fun _ _ ↦ rfl⟩) (fun y ↦ (hV y).isCompact) hV
    rw [mem_iInter] at hu
    exact ⟨⟨u, (hu ⟨_, hcne.some_mem⟩).1⟩, fun a ha ↦ (hu ⟨a, ha⟩).2⟩
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded hchain htrans
  refine ⟨m, m.property, fun x hx h ↦ K.separates _ _ fun γ ↦ ?_⟩
  by_cases h0 : K.e γ m = 0
  · by_contra hne'
    have h1 : K.e γ x ≠ 0 := fun h2 ↦ hne' (h2.trans h0.symm)
    exact hne' (hm ⟨x, hx⟩ h γ h1).symm
  · exact h γ h0

include K in
/-- Every nonempty closed `G_δ`-set contains a point which is a `G_δ`-set. -/
theorem exists_isGδ_singleton {Z : Set X} (hZ : IsClosed Z) (hG : IsGδ Z) (hne : Z.Nonempty) :
    ∃ y ∈ Z, IsGδ ({y} : Set X) := by
  obtain ⟨y, hy, h⟩ := exists_isTop K hZ hne
  refine ⟨y, hy, ?_⟩
  have h1 : ({y} : Set X) = Z ∩ ⋂ γ ∈ {γ | K.e γ y ≠ 0}, {x | K.e γ x = K.e γ y} := by
    ext x
    simp only [mem_singleton_iff, mem_inter_iff, mem_iInter, mem_ofPred_eq]
    refine ⟨?_, fun hx ↦ h x hx.1 hx.2⟩
    rintro rfl
    exact ⟨hy, fun _ _ ↦ rfl⟩
  rw [h1]
  refine hG.inter (IsGδ.biInter (K.countable y) fun γ _ ↦ ?_)
  exact ((isClosed_singleton (x := K.e γ y)).isGδ).preimage (K.continuous_e γ)

/-- The open box given by finitely many nonzero rational values and finitely many zeros. -/
def box (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ) : Set X :=
  {x | (∀ γ ∈ a.support, |K.e γ x - a γ| < |(a γ : ℝ)| / 2 ∧ |K.e γ x - a γ| < 1 / (k + 1)) ∧
    ∀ γ ∈ N, |K.e γ x| < 1 / (k + 1)}

/-- The closed box given by finitely many nonzero rational values and finitely many zeros. -/
def closedBox (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ) : Set X :=
  {x | (∀ γ ∈ a.support, |K.e γ x - a γ| ≤ |(a γ : ℝ)| / 2 ∧ |K.e γ x - a γ| ≤ 1 / (k + 1)) ∧
    ∀ γ ∈ N, |K.e γ x| ≤ 1 / (k + 1)}

omit [CompactSpace X] in
theorem box_subset_closedBox (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ) :
    box K a N k ⊆ closedBox K a N k :=
  fun _ hx ↦ ⟨fun γ hγ ↦ ⟨(hx.1 γ hγ).1.le, (hx.1 γ hγ).2.le⟩, fun γ hγ ↦ (hx.2 γ hγ).le⟩

omit [CompactSpace X] in
theorem isOpen_box (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ) : IsOpen (box K a N k) := by
  have h1 (γ : K.Γ) : Continuous fun x ↦ |K.e γ x - a γ| :=
    ((K.continuous_e γ).sub continuous_const).abs
  have h2 : box K a N k = (⋂ γ ∈ a.support, {x | |K.e γ x - a γ| < |(a γ : ℝ)| / 2} ∩
      {x | |K.e γ x - a γ| < 1 / (k + 1)}) ∩ ⋂ γ ∈ N, {x | |K.e γ x| < 1 / (k + 1)} := by
    ext x
    simp only [box, mem_inter_iff, mem_iInter, mem_ofPred_eq]
  rw [h2]
  refine (isOpen_biInter_finset fun γ _ ↦ ?_).inter (isOpen_biInter_finset fun γ _ ↦ ?_)
  · exact (isOpen_lt (h1 γ) continuous_const).inter (isOpen_lt (h1 γ) continuous_const)
  · exact isOpen_lt (K.continuous_e γ).abs continuous_const

omit [CompactSpace X] in
theorem isClosed_closedBox (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ) :
    IsClosed (closedBox K a N k) := by
  have h1 (γ : K.Γ) : Continuous fun x ↦ |K.e γ x - a γ| :=
    ((K.continuous_e γ).sub continuous_const).abs
  have h2 : closedBox K a N k = (⋂ γ ∈ a.support, {x | |K.e γ x - a γ| ≤ |(a γ : ℝ)| / 2} ∩
      {x | |K.e γ x - a γ| ≤ 1 / (k + 1)}) ∩ ⋂ γ ∈ N, {x | |K.e γ x| ≤ 1 / (k + 1)} := by
    ext x
    simp only [closedBox, mem_inter_iff, mem_iInter, mem_ofPred_eq]
  rw [h2]
  refine (isClosed_biInter fun γ _ ↦ ?_).inter (isClosed_biInter fun γ _ ↦ ?_)
  · exact (isClosed_le (h1 γ) continuous_const).inter (isClosed_le (h1 γ) continuous_const)
  · exact isClosed_le (K.continuous_e γ).abs continuous_const

omit [CompactSpace X] in
/-- The nonzero values of a box are taken on the supports of its points. -/
theorem ne_zero_of_mem_closedBox {a : K.Γ →₀ ℚ} {N : Finset K.Γ} {k : ℕ} {x : X}
    (hx : x ∈ closedBox K a N k) {γ : K.Γ} (hγ : γ ∈ a.support) : K.e γ x ≠ 0 := by
  intro h
  have h1 := (hx.1 γ hγ).1
  have h2 : (0 : ℝ) < |(a γ : ℝ)| := abs_pos.2 (by exact_mod_cast Finsupp.mem_support_iff.1 hγ)
  rw [h, zero_sub, abs_neg] at h1
  linarith

/-- If a point is determined by its coordinates in `T`, then its neighbourhoods contain boxes
around it with zeros in `T`. The nonzero coordinates may be prescribed in part. -/
theorem exists_box {W : Set X} (hW : IsOpen W) {x : X} (hx : x ∈ W) (T : Set K.Γ)
    (hT : ∀ x', (∀ γ ∈ T, K.e γ x' = K.e γ x) → x' = x) (A : Finset K.Γ)
    (hA : ∀ γ ∈ A, K.e γ x ≠ 0) :
    ∃ (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ), x ∈ box K a N k ∧ closedBox K a N k ⊆ W ∧
      A ⊆ a.support ∧ ∀ γ ∈ N, γ ∈ T ∧ K.e γ x = 0 := by
  classical
  let D : Finset T × ℕ → Set X := fun p ↦
    ⋂ γ ∈ p.1, {x' | |K.e (γ : K.Γ) x' - K.e (γ : K.Γ) x| ≤ 1 / (p.2 + 1)}
  have hDcl (p : Finset T × ℕ) : IsClosed (D p) := isClosed_biInter fun γ _ ↦
    isClosed_le ((K.continuous_e _).sub continuous_const).abs continuous_const
  have hDdir : Directed (· ⊇ ·) D := by
    have hsub {p q : Finset T × ℕ} (h1 : p.1 ⊆ q.1) (h2 : p.2 ≤ q.2) : D q ⊆ D p := by
      intro x' hx'
      simp only [D, mem_iInter, mem_ofPred_eq] at hx' ⊢
      exact fun γ hγ ↦ (hx' γ (h1 hγ)).trans (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.succ_le_succ h2))
    exact fun p q ↦ ⟨(p.1 ∪ q.1, max p.2 q.2),
      hsub Finset.subset_union_left (le_max_left _ _),
      hsub Finset.subset_union_right (le_max_right _ _)⟩
  have hDW : ∀ x' ∈ ⋂ p, D p, W ∈ 𝓝 x' := by
    intro x' hx'
    have h1 : x' = x := by
      refine hT x' fun γ hγ ↦ ?_
      refine sub_eq_zero.1 (abs_eq_zero.1 (le_antisymm ?_ (abs_nonneg _)))
      refine ge_of_tendsto' (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) fun k ↦ ?_
      have h2 := mem_iInter.1 hx' ({⟨γ, hγ⟩}, k)
      simp only [D, Finset.mem_singleton, iInter_iInter_eq_left, mem_ofPred_eq] at h2
      exact h2
    rw [h1]
    exact hW.mem_nhds hx
  obtain ⟨⟨F, k⟩, hF⟩ := exists_subset_nhds_of_compactSpace hDdir hDcl
    (mem_nhdsSet_iff_forall.2 hDW)
  have hpos : (0 : ℝ) < 1 / (2 * k + 1 + 1) := by positivity
  have hq (γ : K.Γ) : ∃ q : ℚ, K.e γ x ≠ 0 →
      q ≠ 0 ∧ |K.e γ x - q| < |(q : ℝ)| / 2 ∧ |K.e γ x - q| < 1 / (2 * k + 1 + 1) := by
    by_cases h0 : K.e γ x = 0
    · exact ⟨0, fun h ↦ absurd h0 h⟩
    have h1 : 0 < |K.e γ x| := abs_pos.2 h0
    obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_dist_lt (K.e γ x)
      (lt_min (show (0 : ℝ) < |K.e γ x| / 4 by linarith) hpos)
    rw [Real.dist_eq, lt_min_iff] at hq
    have h2 : |K.e γ x| ≤ |K.e γ x - q| + |(q : ℝ)| := by
      simpa using abs_add_le (K.e γ x - q) q
    refine ⟨q, fun _ ↦ ⟨?_, by linarith [hq.1], hq.2⟩⟩
    rintro rfl
    simp only [Rat.cast_zero, abs_zero, add_zero, sub_zero] at h2 hq
    linarith [hq.1]
  choose q hq using hq
  let F' : Finset K.Γ := F.image Subtype.val
  let S : Finset K.Γ := F'.filter (fun γ ↦ K.e γ x ≠ 0) ∪ A
  have hS (γ : K.Γ) (hγ : γ ∈ S) : K.e γ x ≠ 0 := by
    rcases Finset.mem_union.1 hγ with h | h
    · exact (Finset.mem_filter.1 h).2
    · exact hA γ h
  let a : K.Γ →₀ ℚ := Finsupp.onFinset S (fun γ ↦ if γ ∈ S then q γ else 0) fun γ h ↦ by
    by_contra h1
    exact h (ite_eq_right h1)
  have ha (γ : K.Γ) (hγ : γ ∈ S) : a γ = q γ := by simp [a, hγ]
  have hsupp : a.support = S := by
    ext γ
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · by_contra h1
      exact Finsupp.mem_support_iff.1 h (by simp [a, h1])
    · rw [Finsupp.mem_support_iff, ha γ h]
      exact (hq γ (hS γ h)).1
  have hcast : ((2 * k + 1 : ℕ) : ℝ) + 1 = 2 * k + 1 + 1 := by push_cast; ring
  refine ⟨a, F'.filter fun γ ↦ K.e γ x = 0, 2 * k + 1, ⟨fun γ hγ ↦ ?_, fun γ hγ ↦ ?_⟩, ?_, ?_, ?_⟩
  · rw [hsupp] at hγ
    rw [ha γ hγ, hcast]
    exact (hq γ (hS γ hγ)).2
  · rw [(Finset.mem_filter.1 hγ).2, abs_zero, hcast]
    exact hpos
  · refine Subset.trans (fun x' hx' ↦ ?_) hF
    have hhalf : (1 : ℝ) / (2 * k + 1 + 1) + 1 / (2 * k + 1 + 1) = 1 / (k + 1) := by
      field_simp
      ring
    simp only [D, mem_iInter, mem_ofPred_eq]
    intro γ hγ
    have hγ' : (γ : K.Γ) ∈ F' := Finset.mem_image_of_mem _ hγ
    by_cases h0 : K.e γ x = 0
    · have h1 := hx'.2 γ (Finset.mem_filter.2 ⟨hγ', h0⟩)
      rw [hcast] at h1
      rw [h0, sub_zero, ← hhalf]
      linarith
    · have h1 : (γ : K.Γ) ∈ S := Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hγ', h0⟩)
      have h2 := (hx'.1 γ (hsupp ▸ h1)).2
      rw [ha γ h1, hcast] at h2
      have h3 := (hq γ h0).2.2
      rw [abs_sub_comm] at h3
      calc |K.e γ x' - K.e γ x| ≤ |K.e γ x' - q γ| + |q γ - K.e γ x| := abs_sub_le _ _ _
        _ ≤ 1 / (k + 1) := by linarith
  · rw [hsupp]
    exact Finset.subset_union_right
  · intro γ hγ
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hγ
    obtain ⟨g, -, rfl⟩ := Finset.mem_image.1 h1
    exact ⟨g.property, h2⟩

/-! ### Countable sets of coordinates -/

/-- The finite subsets of a countable set form a countable set. -/
theorem countable_finsets {Γ : Type} {C : Set Γ} (hC : C.Countable) :
    {N : Finset Γ | ↑N ⊆ C}.Countable :=
  ((countable_ofPred_finite_subset hC).preimage_of_injOn
    (f := fun N : Finset Γ ↦ (N : Set Γ)) Finset.coe_injective.injOn).mono fun N hN ↦ by
      exact ⟨N.finite_toSet, hN⟩

/-- The finitely supported functions with support in a countable set form a countable set. -/
theorem countable_finsupp {Γ : Type} {C : Set Γ} (hC : C.Countable) :
    {a : Γ →₀ ℚ | ↑a.support ⊆ C}.Countable := by
  have := hC.to_subtype
  classical
  refine (countable_range fun b : {γ // γ ∈ C} →₀ ℚ ↦ b.extendDomain).mono fun a ha ↦ ?_
  exact ⟨a.subtypeDomain (· ∈ C), Finsupp.extendDomain_subtypeDomain a fun γ hγ ↦ ha hγ⟩

variable (pt : (K.Γ →₀ ℚ) → Finset K.Γ → ℕ → X)

/-- The coordinates which are used in the first `n` steps, starting with the finite set `S`. -/
def stage (S : Finset K.Γ) : ℕ → Set K.Γ
  | 0 => ∅
  | n + 1 => stage S n ∪ ⋃ a ∈ {a : K.Γ →₀ ℚ | ↑a.support ⊆ (S : Set K.Γ)},
      ⋃ N ∈ {N : Finset K.Γ | ↑N ⊆ stage S n}, ⋃ k : ℕ, {γ | K.e γ (pt a N k) ≠ 0}

/-- The coordinates which are used for the finite set `S`. -/
def used (S : Finset K.Γ) : Set K.Γ := ⋃ n, stage K pt S n

omit [CompactSpace X] in
theorem countable_used (S : Finset K.Γ) : (used K pt S).Countable := by
  refine countable_iUnion fun n ↦ ?_
  induction n with
  | zero => exact countable_empty
  | succ n ih =>
    refine ih.union ((countable_finsupp S.countable_toSet).biUnion fun a _ ↦ ?_)
    exact (countable_finsets ih).biUnion fun N _ ↦
      countable_iUnion fun k ↦ K.countable _

omit [CompactSpace X] in
theorem used_mono {S S' : Finset K.Γ} (h : S ⊆ S') : used K pt S ⊆ used K pt S' := by
  refine iUnion_mono fun n ↦ ?_
  induction n with
  | zero => exact Subset.rfl
  | succ n ih =>
    refine union_subset_union ih ?_
    refine biUnion_mono (fun a ha ↦ Subset.trans ha (by exact_mod_cast h)) fun a _ ↦ ?_
    exact biUnion_mono (fun N hN ↦ Subset.trans hN ih) fun N _ ↦ Subset.rfl

omit [CompactSpace X] in
theorem mem_used {S N : Finset K.Γ} {a : K.Γ →₀ ℚ} (ha : a.support ⊆ S)
    (hN : ↑N ⊆ used K pt S) (k : ℕ) {γ : K.Γ} (hγ : K.e γ (pt a N k) ≠ 0) :
    γ ∈ used K pt S := by
  have hmono : Monotone (stage K pt S) := monotone_nat_of_le_succ fun n ↦ subset_union_left
  obtain ⟨n, hn⟩ : ∃ n, ↑N ⊆ stage K pt S n :=
    Directed.exists_mem_subset_of_finset_subset_biUnion hmono.directed_le hN
  refine mem_iUnion.2 ⟨n + 1, Or.inr ?_⟩
  simp only [mem_iUnion]
  exact ⟨a, by exact_mod_cast ha, N, hn, k, hγ⟩

include K in
/-- Every Corson compact space has a point-countable `π`-base. -/
theorem exists_pointCountable_piBase :
    ∃ P : Set (Set X), (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧
      ∀ x : X, {U ∈ P | x ∈ U}.Countable := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, by simp, fun V _ hV ↦ (hX.false hV.some).elim, fun x ↦ (hX.false x).elim⟩
  have hpt (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ) : ∃ y, (closedBox K a N k).Nonempty →
      IsTop K (closedBox K a N k) y := by
    by_cases h : (closedBox K a N k).Nonempty
    · obtain ⟨y, hy⟩ := exists_isTop K (isClosed_closedBox K a N k) h
      exact ⟨y, fun _ ↦ hy⟩
    · exact ⟨Classical.arbitrary X, fun h' ↦ absurd h' h⟩
  choose pt hpt using hpt
  refine ⟨{U | U.Nonempty ∧ ∃ (a : K.Γ →₀ ℚ) (N : Finset K.Γ) (k : ℕ),
    ↑N ⊆ used K pt a.support ∧ U = box K a N k}, ?_, ?_, ?_⟩
  · rintro U ⟨hU, a, N, k, -, rfl⟩
    exact ⟨isOpen_box K a N k, hU⟩
  · rintro W hW ⟨x, hx⟩
    obtain ⟨a, N, k, hxB, hBW, -, -⟩ := exists_box K hW hx univ
      (fun x' h ↦ K.separates _ _ fun γ ↦ h γ (mem_univ γ)) ∅ (by simp)
    let N₁ := N.filter (· ∈ used K pt a.support)
    have hN₁ : ↑N₁ ⊆ used K pt a.support := fun γ hγ ↦
      (Finset.mem_filter.1 (Finset.mem_coe.1 hγ)).2
    have hne : (closedBox K a N₁ k).Nonempty := ⟨x, (box_subset_closedBox K a N k hxB).1,
      fun γ hγ ↦ (box_subset_closedBox K a N k hxB).2 γ (Finset.mem_filter.1 hγ).1⟩
    have hy := hpt a N₁ k hne
    set y := pt a N₁ k with hydef
    have hyW : y ∈ W := by
      refine hBW ⟨hy.1.1, fun γ hγ ↦ ?_⟩
      by_cases h1 : K.e γ y = 0
      · rw [h1, abs_zero]
        positivity
      · exact hy.1.2 γ (Finset.mem_filter.2 ⟨hγ, mem_used K pt Finset.Subset.rfl hN₁ k h1⟩)
    have huniq (x' : X) (h : ∀ γ ∈ {γ | K.e γ y ≠ 0} ∪ ↑N₁, K.e γ x' = K.e γ y) : x' = y := by
      refine hy.2 x' ⟨fun γ hγ ↦ ?_, fun γ hγ ↦ ?_⟩ fun γ hγ ↦ h γ (Or.inl hγ)
      · rw [h γ (Or.inl (ne_zero_of_mem_closedBox K hy.1 hγ))]
        exact hy.1.1 γ hγ
      · rw [h γ (Or.inr hγ)]
        exact hy.1.2 γ hγ
    obtain ⟨a', N', k', hyB, hBW', haa, hN'⟩ := exists_box K hW hyW
      ({γ | K.e γ y ≠ 0} ∪ ↑N₁) huniq a.support
      (fun γ hγ ↦ ne_zero_of_mem_closedBox K hy.1 hγ)
    refine ⟨box K a' N' k', ⟨⟨y, hyB⟩, a', N', k', fun γ hγ ↦ ?_, rfl⟩,
      (box_subset_closedBox K a' N' k').trans hBW'⟩
    obtain ⟨h1 | h1, h2⟩ := hN' γ hγ
    · exact absurd h2 h1
    · exact used_mono K pt haa (hN₁ h1)
  · intro x
    refine ((countable_finsupp (K.countable x)).biUnion fun a _ ↦
      (countable_finsets (countable_used K pt a.support)).biUnion fun N _ ↦
        countable_range fun k ↦ box K a N k).mono ?_
    rintro U ⟨⟨-, a, N, k, hN, rfl⟩, hxU⟩
    simp only [mem_iUnion]
    exact ⟨a, fun γ hγ ↦ ne_zero_of_mem_closedBox K (box_subset_closedBox K a N k hxU) hγ,
      N, hN, k, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CorsonPiBase
