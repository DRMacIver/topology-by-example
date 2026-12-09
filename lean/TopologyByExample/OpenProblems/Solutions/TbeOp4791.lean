/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Spaces.IrrationalSlope

/-!
# TBE-OP-4791: Constancy of `θ`-irresolute maps into `θ`-`T₂` spaces does not force `θ`-compactness

We disprove `QagtPartQ3.GansterJafariConstantThetaIrresoluteImpliesThetaCompact` (Ganster–Jafari,
QAGT 39(2), Question 3.6, p. 4): there exists a space `X` such that every `θ`-irresolute map from
`X` into any `θ`-`T₂` space `Y` is constant, yet `X` is not `θ`-compact.

## Counterexample

Take `X = TopologyByExample.IrrationalSlope` (Bing's irrational slope space).
1. Every two nonempty open sets of `X` have intersecting closures
   (`IrrationalSlope.closure_inter_closure_nonempty`). Since every nonempty `θ`-open set contains
   the closure of a nonempty open set, any two nonempty open sets in `thetaTop X` intersect.
   Consequently, every continuous map `(X, thetaTop X) → (Y, thetaTop Y)` into a `θ`-`T₂` space
   `Y` must be constant.
2. For each `n : ℕ`, the set `C n = {(k, 0) | k ≥ n}` of integer axis points is `θ`-closed: for
   any `p ∉ C n`, neither projection `p.proj false` nor `p.proj true` equals any `k ≥ n` (by
   `IrrationalSlope.eq_of_proj_eq`), so a small basic neighborhood `nhd p ε` has closure disjoint
   from `C n`. Since `⋂ n, C n = ∅`, the `θ`-open cover `{(C n)ᶜ | n : ℕ}` has no finite subcover,
   so `X` is not `θ`-compact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4791

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.IrrationalSlope
open Set

lemma isThetaOpen_iff {X : Type} [TopologicalSpace X] {U : Set X} :
    IsThetaOpen U ↔ ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  constructor
  · intro hU x hxU
    have hnot : x ∉ thetaClosure Uᶜ := by
      rw [hU]
      exact fun hc ↦ hc hxU
    simp only [thetaClosure, mem_ofPred_eq, not_forall] at hnot
    obtain ⟨V, hVo, hxV, hemp⟩ := hnot
    refine ⟨V, hVo, hxV, fun z hz ↦ ?_⟩
    by_contra hzU
    exact hemp ⟨z, hzU, hz⟩
  · intro h
    ext x
    constructor
    · intro hx
      by_contra hxU
      have hxU' : x ∈ U := not_not.mp hxU
      obtain ⟨V, hVo, hxV, hclV⟩ := h x hxU'
      obtain ⟨z, hzUc, hzcl⟩ := hx V hVo hxV
      exact hzUc (hclV hzcl)
    · intro hxUc V _ hxV
      exact ⟨x, hxUc, subset_closure hxV⟩

lemma isThetaOpen_of_isOpen_thetaTop {X : Type} [TopologicalSpace X] {U : Set X}
    (hU : @IsOpen X (thetaTop X) U) : IsThetaOpen U := by
  induction hU with
  | basic U hU => exact hU
  | univ => exact isThetaOpen_iff.mpr fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  | inter _ _ _ _ ih1 ih2 =>
    rw [isThetaOpen_iff] at ih1 ih2 ⊢
    intro x ⟨hx1, hx2⟩
    obtain ⟨V₁, hV₁o, hxV₁, hcl₁⟩ := ih1 x hx1
    obtain ⟨V₂, hV₂o, hxV₂, hcl₂⟩ := ih2 x hx2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hxV₁, hxV₂⟩,
      closure_inter_subset.trans (inter_subset_inter hcl₁ hcl₂)⟩
  | sUnion S _ ih =>
    rw [isThetaOpen_iff]
    rintro x ⟨U, hU, hxU⟩
    have hUo : IsThetaOpen U := ih U hU
    obtain ⟨V, hVo, hxV, hclV⟩ := isThetaOpen_iff.mp hUo x hxU
    exact ⟨V, hVo, hxV, hclV.trans (subset_sUnion_of_mem hU)⟩

/-- Any two nonempty open sets in `thetaTop IrrationalSlope` intersect. -/
lemma inter_nonempty_of_isOpen_thetaTop {U V : Set IrrationalSlope}
    (hUo : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) U)
    (hVo : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) V)
    (hUne : U.Nonempty) (hVne : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨y, hyV⟩ := hVne
  obtain ⟨U₀, hU₀o, hxU₀, hclU₀⟩ := isThetaOpen_iff.mp (isThetaOpen_of_isOpen_thetaTop hUo) x hxU
  obtain ⟨V₀, hV₀o, hyV₀, hclV₀⟩ := isThetaOpen_iff.mp (isThetaOpen_of_isOpen_thetaTop hVo) y hyV
  obtain ⟨z, hz1, hz2⟩ :=
    IrrationalSlope.closure_inter_closure_nonempty U₀ V₀ hU₀o hV₀o ⟨x, hxU₀⟩ ⟨y, hyV₀⟩
  exact ⟨z, hclU₀ hz1, hclV₀ hz2⟩

/-- Every `θ`-irresolute map from `IrrationalSlope` to a `θ`-`T₂` space is constant. -/
lemma const_of_thetaIrresolute (Y : Type) [TopologicalSpace Y] (f : IrrationalSlope → Y)
    (hT2 : @T2Space Y (thetaTop Y)) (hf : IsThetaIrresolute f) (x₁ x₂ : IrrationalSlope) :
    f x₁ = f x₂ := by
  by_contra hne
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hx₁, hx₂, hdisj⟩ := @t2_separation Y (thetaTop Y) hT2 _ _ hne
  have h1o : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) (f ⁻¹' W₁) :=
    @Continuous.isOpen_preimage IrrationalSlope Y (thetaTop IrrationalSlope) (thetaTop Y)
      f hf W₁ hW₁o
  have h2o : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) (f ⁻¹' W₂) :=
    @Continuous.isOpen_preimage IrrationalSlope Y (thetaTop IrrationalSlope) (thetaTop Y)
      f hf W₂ hW₂o
  obtain ⟨z, hz1, hz2⟩ := inter_nonempty_of_isOpen_thetaTop h1o h2o ⟨x₁, hx₁⟩ ⟨x₂, hx₂⟩
  exact Set.disjoint_left.mp hdisj hz1 hz2

/-- A real number avoiding `{k : ℕ | n ≤ k}` stays at positive distance from `{k : ℕ | n ≤ k}`. -/
lemma exists_pos_lt_abs_sub_nat {n : ℕ} {r : ℝ} (hr : ∀ k : ℕ, n ≤ k → (k : ℝ) ≠ r) :
    ∃ ε > 0, ∀ k : ℕ, n ≤ k → ε < |(k : ℝ) - r| := by
  by_cases hneg : r < 0
  · refine ⟨(-r) / 2, by linarith, fun k _ ↦ ?_⟩
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    rw [abs_of_pos (by linarith)]
    linarith
  · push Not at hneg
    let m : ℕ := Nat.floor r
    have hmle : (m : ℝ) ≤ r := Nat.floor_le hneg
    have hmlt : r < (m : ℝ) + 1 := Nat.lt_floor_add_one r
    let d₁ : ℝ := if n ≤ m then r - (m : ℝ) else 1
    have hd₁ : 0 < d₁ := by
      dsimp only [d₁]
      split_ifs with hnm
      · have hne : (m : ℝ) ≠ r := hr m hnm
        exact lt_of_le_of_ne (sub_nonneg.mpr hmle) (sub_ne_zero.mpr hne.symm).symm
      · exact one_pos
    let d₂ : ℝ := (m : ℝ) + 1 - r
    have hd₂ : 0 < d₂ := sub_pos.mpr hmlt
    refine ⟨min (min d₁ d₂) 1 / 2, by positivity, fun k hnk ↦ ?_⟩
    have hle1 : min (min d₁ d₂) 1 / 2 < d₁ := by
      have h1 : min (min d₁ d₂) 1 ≤ d₁ := (min_le_left _ _).trans (min_le_left _ _)
      linarith
    have hle2 : min (min d₁ d₂) 1 / 2 < d₂ := by
      have h2 : min (min d₁ d₂) 1 ≤ d₂ := (min_le_left _ _).trans (min_le_right _ _)
      linarith
    have hle3 : min (min d₁ d₂) 1 / 2 < 1 := by
      have h3 : min (min d₁ d₂) 1 ≤ 1 := min_le_right _ _
      linarith
    by_cases hkm : k ≤ m
    · rcases eq_or_lt_of_le hkm with rfl | hlt
      · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hmle)]
        simpa [d₁, hnk] using hle1
      · have hkm1 : (k : ℝ) + 1 ≤ (m : ℝ) := by
          have : k + 1 ≤ m := hlt
          exact_mod_cast this
        rw [abs_sub_comm, abs_of_nonneg (by linarith)]
        linarith
    · have hmk : (m : ℝ) + 1 ≤ (k : ℝ) := by
        have : m + 1 ≤ k := Nat.lt_of_not_ge hkm
        exact_mod_cast this
      rw [abs_of_pos (by linarith)]
      linarith

/-- If an axis point `q` lies in `closure (nhd p ε)`, then `q.x` is within `ε` of some projection
of `p`. -/
lemma abs_sub_proj_le_of_mem_closure_nhd {p q : IrrationalSlope} {ε : ℝ} (hε : 0 < ε)
    (hqy : q.y = 0) (hqcl : q ∈ closure (nhd p ε)) :
    ∃ i : Bool, |(q.x : ℝ) - p.proj i| ≤ ε := by
  by_contra h
  push Not at h
  let δ : ℝ := min (|(q.x : ℝ) - p.proj false| - ε) (|(q.x : ℝ) - p.proj true| - ε)
  have hδ : 0 < δ := lt_min (sub_pos.mpr (h false)) (sub_pos.mpr (h true))
  obtain ⟨r, hrq, hrp⟩ :=
    (mem_closure_iff_nhds_basis' (hasBasis_nhds q)).mp hqcl δ hδ
  rw [nhd_of_y_eq_zero hqy δ hδ] at hrq
  rcases hrp with rfl | ⟨_, i, hi⟩
  · have hproj : r.proj false = (r.x : ℝ) := proj_of_y_eq_zero hrq.1 false
    have hlt : |(q.x : ℝ) - r.proj false| < δ := by
      rw [hproj, abs_sub_comm]
      exact hrq.2
    have hle : δ ≤ |(q.x : ℝ) - r.proj false| - ε := min_le_left _ _
    linarith
  · have htri : |(q.x : ℝ) - p.proj i| < δ + ε := by
      calc |(q.x : ℝ) - p.proj i|
          ≤ |(q.x : ℝ) - (r.x : ℝ)| + |(r.x : ℝ) - p.proj i| := abs_sub_le _ _ _
        _ = |(r.x : ℝ) - (q.x : ℝ)| + |(r.x : ℝ) - p.proj i| := by rw [abs_sub_comm]
        _ < δ + ε := add_lt_add hrq.2 hi
    have hle : δ ≤ |(q.x : ℝ) - p.proj i| - ε := by
      cases i
      · exact min_le_left _ _
      · exact min_le_right _ _
    linarith

/-- The integer tail `C n = {(k, 0) | k ≥ n}` on the axis of `IrrationalSlope`. -/
def axisTail (n : ℕ) : Set IrrationalSlope :=
  {q | ∃ k : ℕ, n ≤ k ∧ q = IrrationalSlope.mk (k : ℚ) 0 le_rfl}

lemma isThetaClosed_axisTail (n : ℕ) : IsThetaClosed (axisTail n) := by
  have hopen : IsThetaOpen (axisTail n)ᶜ := by
    rw [isThetaOpen_iff]
    intro p hp
    have havoid : ∀ i : Bool, ∀ k : ℕ, n ≤ k → (k : ℝ) ≠ p.proj i := by
      intro i k hnk heq
      have hproj : (IrrationalSlope.mk (k : ℚ) 0 le_rfl).proj false = p.proj i := by
        rw [proj_of_y_eq_zero rfl false, x_mk]
        exact_mod_cast heq
      have hpq : IrrationalSlope.mk (k : ℚ) 0 le_rfl = p := eq_of_proj_eq hproj
      exact hp ⟨k, hnk, hpq.symm⟩
    obtain ⟨ε₀, hε₀, h0⟩ := exists_pos_lt_abs_sub_nat (havoid false)
    obtain ⟨ε₁, hε₁, h1⟩ := exists_pos_lt_abs_sub_nat (havoid true)
    let ε : ℝ := min ε₀ ε₁
    have hε : 0 < ε := lt_min hε₀ hε₁
    refine ⟨nhd p ε, isOpen_nhd p hε, mem_nhd_self p ε, fun q hqcl hqC ↦ ?_⟩
    obtain ⟨k, hnk, rfl⟩ := hqC
    obtain ⟨i, hi⟩ := abs_sub_proj_le_of_mem_closure_nhd hε rfl hqcl
    have hcast : ((IrrationalSlope.mk (k : ℚ) 0 le_rfl).x : ℝ) = (k : ℝ) := by
      simp [x_mk]
    rw [hcast] at hi
    cases i
    · exact not_lt_of_ge (hi.trans (min_le_left _ _)) (h0 k hnk)
    · exact not_lt_of_ge (hi.trans (min_le_right _ _)) (h1 k hnk)
  simpa [IsThetaOpen] using hopen

/-- `IrrationalSlope` is not `θ`-compact. -/
lemma not_isThetaCompact : ¬ IsThetaCompact IrrationalSlope := by
  let U : ℕ → Set IrrationalSlope := fun n ↦ (axisTail n)ᶜ
  have hUo : ∀ n, @IsOpen IrrationalSlope (thetaTop IrrationalSlope) (U n) := fun n ↦ by
    apply TopologicalSpace.GenerateOpen.basic
    change IsThetaClosed (axisTail n)ᶜᶜ
    rw [compl_compl]
    exact isThetaClosed_axisTail n
  let _ : TopologicalSpace IrrationalSlope := thetaTop IrrationalSlope
  intro hcomp
  have hcov : (univ : Set IrrationalSlope) ⊆ ⋃ n, U n := by
    intro p _
    by_cases h : ∃ k : ℕ, p = IrrationalSlope.mk (k : ℚ) 0 le_rfl
    · obtain ⟨k, rfl⟩ := h
      refine mem_iUnion.mpr ⟨k + 1, ?_⟩
      rintro ⟨m, hmk, hmeq⟩
      have hx : (k : ℚ) = (m : ℚ) := congrArg IrrationalSlope.x hmeq
      have hkm : k = m := by exact_mod_cast hx
      omega
    · refine mem_iUnion.mpr ⟨0, ?_⟩
      rintro ⟨k, _, hk⟩
      exact h ⟨k, hk⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  let q : IrrationalSlope := IrrationalSlope.mk (N : ℚ) 0 le_rfl
  have hmem := ht (mem_univ q)
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨n, hnt, hqU⟩ := hmem
  have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  exact hqU ⟨N, hnle, rfl⟩

/-- **TBE-OP-4791** fails: every `θ`-irresolute map from `IrrationalSlope` into a `θ`-`T₂` space
is constant, yet `IrrationalSlope` is not `θ`-compact. -/
theorem disproved : ¬ QagtPartQ3.GansterJafariConstantThetaIrresoluteImpliesThetaCompact := by
  intro h
  exact not_isThetaCompact (h IrrationalSlope const_of_thetaIrresolute)

end TopologyByExample.OpenProblems.Solutions.TbeOp4791
