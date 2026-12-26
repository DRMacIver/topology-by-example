/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The dimension of symmetric products

A compact metric space `X` *has nets* if for every `ε > 0` and every finite set `C` the complement
of some finite set disjoint from `C` is the disjoint union of open sets of diameter less than `ε`.
For such a space the dimension of the `n`-th symmetric product is at most `n`
(`coveringDimLe_symmetricProduct`). Indeed, take `n + 1` disjoint finite sets of this kind. Every
set with at most `n` points misses one of them, and the sets which miss a given one are divided into
small open classes according to the open sets which they meet.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {n : ℕ} {X : Type} [MetricSpace X]

/-- The complement of a finite set is the disjoint union of small open sets. -/
public structure IsNet (ε : ℝ) (Q : Set X) (𝒱 : Set (Set X)) : Prop where
  /-- The set is finite. -/
  finite : Q.Finite
  /-- The parts are open. -/
  isOpen : ∀ V ∈ 𝒱, IsOpen V
  /-- The parts are small. -/
  small : ∀ V ∈ 𝒱, ∀ x ∈ V, ∀ y ∈ V, dist x y < ε
  /-- The parts are disjoint. -/
  disjoint : ∀ V ∈ 𝒱, ∀ W ∈ 𝒱, ∀ x, x ∈ V → x ∈ W → V = W
  /-- The parts cover the complement of the set. -/
  cover : ∀ x ∉ Q, ∃ V ∈ 𝒱, x ∈ V

variable (X) in
/-- There are arbitrarily fine finite nets which avoid any given finite set. -/
@[expose] public def HasNets : Prop :=
  ∀ ε > 0, ∀ C : Set X, C.Finite → ∃ Q 𝒱, IsNet ε Q 𝒱 ∧ Disjoint Q C

/-- A Lebesgue number for an open cover of a symmetric product. -/
theorem exists_lebesgue [CompactSpace X] [NeZero n] {m : ℕ}
    {U : Fin m → Set (SymmetricProductSpace X n)} (hU : ∀ i, IsOpen (U i))
    (hcov : ⋃ i, U i = univ) : ∃ ε > 0, ∀ A : SymmetricProductSpace X n, ∃ i,
      ∀ B : SymmetricProductSpace X n, (∀ b ∈ pts B, ∃ a ∈ pts A, dist b a < ε) →
        (∀ a ∈ pts A, ∃ b ∈ pts B, dist b a < ε) → B ∈ U i := by
  have h1 : ∀ A : SymmetricProductSpace X n, ∃ i, ∃ ε > 0, ∀ B : SymmetricProductSpace X n,
      (∀ b ∈ pts B, ∃ a ∈ pts A, dist b a < ε) → (∀ a ∈ pts A, ∃ b ∈ pts B, dist b a < ε) →
        B ∈ U i := by
    intro A
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ A)
    obtain ⟨N, hN, h2⟩ := exists_nhds_family ((hU i).mem_nhds hi)
    have : Finite (pts A) := (pts_finite A).to_subtype
    have h3 : ∀ a : pts A, ∀ᶠ ε : ℝ in 𝓝[>] 0, Metric.ball a.val ε ⊆ N a := by
      intro a
      obtain ⟨r, hr, h4⟩ := Metric.mem_nhds_iff.1 (hN a a.property)
      filter_upwards [nhdsWithin_le_nhds (Iio_mem_nhds hr)] with ε hε
      exact (Metric.ball_subset_ball (le_of_lt hε)).trans h4
    obtain ⟨ε, h4, hε⟩ := ((eventually_all.2 h3).and self_mem_nhdsWithin).exists
    refine ⟨i, ε, hε, fun B h5 h6 ↦ h2 B (fun b hb ↦ ?_) fun a ha ↦ ?_⟩
    · obtain ⟨a, ha, hab⟩ := h5 b hb
      exact mem_iUnion₂.2 ⟨a, ha, h4 ⟨a, ha⟩ hab⟩
    · obtain ⟨b, hb, hab⟩ := h6 a ha
      exact ⟨b, hb, h4 ⟨a, ha⟩ hab⟩
  choose i ε hε h2 using h1
  let O : SymmetricProductSpace X n → Set (SymmetricProductSpace X n) := fun A ↦
    {B | pts B ⊆ ⋃₀ ((fun a ↦ Metric.ball a (ε A / 2)) '' pts A) ∧
      ∀ V ∈ (fun a ↦ Metric.ball a (ε A / 2)) '' pts A, (pts B ∩ V).Nonempty}
  have hO : ∀ A, IsOpen (O A) := fun A ↦ isOpen_family ((pts_finite A).image _) (by
    rintro _ ⟨a, -, rfl⟩
    exact Metric.isOpen_ball)
  have hOA : ∀ A, A ∈ O A := fun A ↦ ⟨fun a ha ↦ ⟨_, ⟨a, ha, rfl⟩,
    Metric.mem_ball_self (half_pos (hε A))⟩, by
      rintro _ ⟨a, ha, rfl⟩
      exact ⟨a, ha, Metric.mem_ball_self (half_pos (hε A))⟩⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover O hO fun A _ ↦ mem_iUnion.2 ⟨A, hOA A⟩
  obtain ⟨δ, hδ, hδT⟩ : ∃ δ > 0, ∀ A ∈ T, δ ≤ ε A / 2 := by
    have h3 : ∀ A ∈ T, ∀ᶠ δ : ℝ in 𝓝[>] 0, δ ≤ ε A / 2 := fun A _ ↦
      nhdsWithin_le_nhds (Iic_mem_nhds (half_pos (hε A)))
    obtain ⟨δ, h4, h5⟩ := (((T.eventually_all).2 h3).and self_mem_nhdsWithin).exists
    exact ⟨δ, h5, h4⟩
  refine ⟨δ, hδ, fun A ↦ ?_⟩
  obtain ⟨C, hC, hA1, hA2⟩ := mem_iUnion₂.1 (hT (mem_univ A))
  refine ⟨i C, fun B h3 h4 ↦ h2 C B (fun b hb ↦ ?_) fun c hc ↦ ?_⟩
  · obtain ⟨a, ha, hba⟩ := h3 b hb
    obtain ⟨_, ⟨c, hc, rfl⟩, hac⟩ := hA1 ha
    refine ⟨c, hc, ?_⟩
    have := hδT C hC
    linarith [dist_triangle b a c, Metric.mem_ball.1 hac]
  · obtain ⟨a, ha, hac⟩ := hA2 _ ⟨c, hc, rfl⟩
    obtain ⟨b, hb, hba⟩ := h4 a ha
    refine ⟨b, hb, ?_⟩
    have := hδT C hC
    linarith [dist_triangle b a c, Metric.mem_ball.1 hac]

/-- There are many disjoint nets. -/
theorem exists_disjoint_nets (hX : HasNets X) {ε : ℝ} (hε : 0 < ε) (k : ℕ) :
    ∃ (Q : ℕ → Set X) (𝒱 : ℕ → Set (Set X)), (∀ i < k, IsNet ε (Q i) (𝒱 i)) ∧
      ∀ i < k, ∀ j < i, Disjoint (Q i) (Q j) := by
  induction k with
  | zero => exact ⟨fun _ ↦ ∅, fun _ ↦ ∅, fun i hi ↦ absurd hi i.not_lt_zero,
      fun i hi ↦ absurd hi i.not_lt_zero⟩
  | succ k ih =>
    obtain ⟨Q, 𝒱, h1, h2⟩ := ih
    obtain ⟨R, 𝒲, h3, h4⟩ := hX ε hε (⋃ i ∈ Finset.range k, Q i)
      ((Finset.range k).finite_toSet.biUnion fun i hi ↦ (h1 i (Finset.mem_range.1 hi)).finite)
    refine ⟨Function.update Q k R, Function.update 𝒱 k 𝒲, fun i hi ↦ ?_, fun i hi j hj ↦ ?_⟩
    · rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | h5
      · simpa using h3
      · rw [Function.update_of_ne h5.ne, Function.update_of_ne h5.ne]
        exact h1 i h5
    · have h6 : j < k := hj.trans_le (Nat.lt_succ_iff.1 hi)
      rw [Function.update_of_ne h6.ne]
      rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | h5
      · rw [Function.update_self]
        exact h4.mono_right fun x hx ↦ mem_iUnion₂.2 ⟨j, Finset.mem_range.2 h6, hx⟩
      · rw [Function.update_of_ne h5.ne]
        exact h2 i h5 j hj

/-- The `n`-th symmetric product of a compact space with nets has dimension at most `n`. -/
public theorem coveringDimLe_symmetricProduct [CompactSpace X] [NeZero n] (hX : HasNets X) :
    TopologyByExample.CoveringDimLe (SymmetricProductSpace X n) n := by
  classical
  intro m U hU hcov
  rcases isEmpty_or_nonempty (SymmetricProductSpace X n) with h0 | ⟨⟨A₀⟩⟩
  · exact ⟨U, hU, fun _ ↦ subset_rfl, hcov, fun A ↦ h0.elim A⟩
  have : Nonempty (Fin m) := ⟨(mem_iUnion.1 (hcov ▸ mem_univ A₀)).choose⟩
  obtain ⟨ε, hε, hleb⟩ := exists_lebesgue hU hcov
  obtain ⟨Q, 𝒱, hnet, hdisj⟩ := exists_disjoint_nets hX hε (n + 1)
  -- the class of the sets which meet exactly the members of `S`
  let N : Set (Set X) → Set (SymmetricProductSpace X n) := fun S ↦
    {A | pts A ⊆ ⋃₀ S ∧ ∀ V ∈ S, (pts A ∩ V).Nonempty}
  have hN : ∀ S, ∃ c : Fin m, ∀ i < n + 1, S ⊆ 𝒱 i → (N S).Nonempty → N S ⊆ U c := by
    intro S
    by_cases h : ∃ i < n + 1, S ⊆ 𝒱 i ∧ (N S).Nonempty
    · obtain ⟨i, hi, hS, A, hA⟩ := h
      obtain ⟨c, hc⟩ := hleb A
      refine ⟨c, fun _ _ _ _ B hB ↦ hc B (fun b hb ↦ ?_) fun a ha ↦ ?_⟩
      · obtain ⟨V, hV, hbV⟩ := hB.1 hb
        obtain ⟨a, ha, haV⟩ := hA.2 V hV
        exact ⟨a, ha, (hnet i hi).small V (hS hV) b hbV a haV⟩
      · obtain ⟨V, hV, haV⟩ := hA.1 ha
        obtain ⟨b, hb, hbV⟩ := hB.2 V hV
        exact ⟨b, hb, (hnet i hi).small V (hS hV) b hbV a haV⟩
    · exact ⟨Classical.arbitrary _, fun i hi hS hne ↦ absurd ⟨i, hi, hS, hne⟩ h⟩
  choose c hc using hN
  -- the members of the `i`-th net which meet `A`
  let T : ℕ → SymmetricProductSpace X n → Set (Set X) := fun i A ↦
    {V | V ∈ 𝒱 i ∧ (pts A ∩ V).Nonempty}
  have hTfin : ∀ i < n + 1, ∀ A, (T i A).Finite := by
    intro i hi A
    refine ((pts_finite A).image fun a ↦ if h : ∃ V ∈ 𝒱 i, a ∈ V then h.choose else ∅).subset ?_
    rintro V ⟨hV, a, ha, haV⟩
    have h : ∃ V ∈ 𝒱 i, a ∈ V := ⟨V, hV, haV⟩
    refine ⟨a, ha, ?_⟩
    dsimp only
    rw [dite_eq_left h]
    exact (hnet i hi).disjoint _ h.choose_spec.1 V hV a h.choose_spec.2 haV
  have hTN : ∀ i < n + 1, ∀ A, Disjoint (Q i) (pts A) → A ∈ N (T i A) := by
    intro i hi A hA
    refine ⟨fun a ha ↦ ?_, fun V hV ↦ hV.2⟩
    obtain ⟨V, hV, haV⟩ := (hnet i hi).cover a fun h ↦ disjoint_left.1 hA h ha
    exact ⟨V, ⟨hV, a, ha, haV⟩, haV⟩
  have hTeq : ∀ i < n + 1, ∀ A S, S ⊆ 𝒱 i → A ∈ N S → S = T i A := by
    intro i hi A S hS hA
    ext V
    refine ⟨fun hV ↦ ⟨hS hV, hA.2 V hV⟩, ?_⟩
    rintro ⟨hV, a, ha, haV⟩
    obtain ⟨W, hW, haW⟩ := hA.1 ha
    rwa [(hnet i hi).disjoint V hV W (hS hW) a haV haW]
  refine ⟨fun l ↦ ⋃ i ∈ Finset.range (n + 1), ⋃ S ∈ {S | S ⊆ 𝒱 i ∧ S.Finite ∧ c S = l}, N S,
    fun l ↦ ?_, fun l ↦ ?_, ?_, fun A ↦ ?_⟩
  · refine isOpen_biUnion fun i hi ↦ isOpen_biUnion fun S hS ↦ isOpen_family hS.2.1 fun V hV ↦ ?_
    exact (hnet i (Finset.mem_range.1 hi)).isOpen V (hS.1 hV)
  · refine iUnion₂_subset fun i hi ↦ iUnion₂_subset fun S hS A hA ↦ ?_
    rw [← hS.2.2]
    exact hc S i (Finset.mem_range.1 hi) hS.1 ⟨A, hA⟩ hA
  · refine eq_univ_of_forall fun A ↦ ?_
    obtain ⟨i, hi, hA⟩ : ∃ i < n + 1, Disjoint (Q i) (pts A) := by
      by_contra hcon
      push Not at hcon
      have : Nonempty X := (pts_nonempty A).to_type
      choose! a ha using fun i hi ↦ not_disjoint_iff.1 (hcon i hi)
      have h1 : (Finset.range (n + 1)).card ≤ (pts_finite A).toFinset.card :=
        Finset.card_le_card_of_injOn a
          (fun i hi ↦ (pts_finite A).mem_toFinset.2 (ha i (Finset.mem_range.1 hi)).2)
          fun i hi j hj hij ↦ by
            have hi' := Finset.mem_range.1 hi
            have hj' := Finset.mem_range.1 hj
            rcases lt_trichotomy i j with h | h | h
            · exact absurd (ha i hi').1 (disjoint_left.1 (hdisj j hj' i h) (hij ▸ (ha j hj').1))
            · exact h
            · exact absurd (ha j hj').1 (disjoint_left.1 (hdisj i hi' j h) (hij ▸ (ha i hi').1))
      rw [Finset.card_range, ← ncard_eq_toFinset_card _ (pts_finite A)] at h1
      exact absurd (pts_ncard A) (by omega)
    exact mem_iUnion.2 ⟨c (T i A), mem_iUnion₂.2 ⟨i, Finset.mem_range.2 hi, mem_iUnion₂.2
      ⟨T i A, ⟨fun V hV ↦ hV.1, hTfin i hi A, rfl⟩, hTN i hi A hA⟩⟩⟩
  · have h1 : {l | A ∈ ⋃ i ∈ Finset.range (n + 1), ⋃ S ∈ {S | S ⊆ 𝒱 i ∧ S.Finite ∧ c S = l}, N S} ⊆
        (fun i ↦ c (T i A)) '' (Finset.range (n + 1) : Set ℕ) := by
      intro l hl
      obtain ⟨i, hi, h2⟩ := mem_iUnion₂.1 hl
      obtain ⟨S, hS, hA⟩ := mem_iUnion₂.1 h2
      refine ⟨i, hi, ?_⟩
      dsimp only
      rw [← hTeq i (Finset.mem_range.1 hi) A S hS.1 hA]
      exact hS.2.2
    refine (ncard_le_ncard h1 ((Finset.finite_toSet _).image _)).trans
      ((ncard_image_le (Finset.finite_toSet _)).trans ?_)
    rw [ncard_coe_finset, Finset.card_range]

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
