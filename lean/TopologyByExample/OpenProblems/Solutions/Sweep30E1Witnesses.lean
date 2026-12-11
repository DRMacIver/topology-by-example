/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation

/-!
# Shared witness constructions for SWEEP30 worker E1

This module provides four shared witness constructions used across multiple E1 open-row proofs:

1. `Sweep30E1.KPlane`: the two-dimensional K-topology on `ℝ × ℝ`, refining the Euclidean plane by
   declaring `K = {(1 / (n + 1), 0) | n : ℕ}` closed. It is Urysohn, locally connected, second
   countable, and σ-compact, but not regular (used for TBE-OP-5174 and TBE-OP-5222).
2. `Sweep30E1.seqCompactSpace_onePoint_openLongRay` and
   `Sweep30E1.not_normalSpace_longRay_prod_onePoint_openLongRay`: the long circle is sequentially
   compact and `LongRay × OnePoint OpenLongRay` contains `OmegaOne × OnePoint OmegaOne` as a closed
   subspace, hence is not normal (used for TBE-OP-5228 and TBE-OP-5232).
3. `Sweep30E1.PCompactConvex`: a `p`-compact convex subspace of `ContinuumCube` built by
   transfinite recursion of length `ω₁` from a countable dense subset. It is completely regular,
   locally connected, separable, countably compact, and of cardinality at most `𝔠 < 2 ^ 𝔠`, hence
   neither compact nor Lindelöf (used for TBE-OP-5159 and TBE-OP-5203).
4. `Sweep30E1.PruferHalf`: the Prüfer half-plane manifold obtained by blowing up each boundary
   point `(a, 0)` of the upper half-plane into a line of slopes. It is Hausdorff, regular,
   connected, locally connected, first countable, weakly locally compact, and separable, with a
   closed discrete set of cardinality `𝔠`, hence not normal (used for TBE-OP-5176 and TBE-OP-5204).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E1

open TopologyByExample

/-! ### 1. The two-dimensional K-topology `KPlane` -/

/-- The sequence `{(1 / (n + 1), 0) | n : ℕ}` in the Euclidean plane. -/
noncomputable def kSet : Set (ℝ × ℝ) := Set.range fun n : ℕ ↦ ((1 : ℝ) / ((n : ℝ) + 1), (0 : ℝ))

/-- The two-dimensional K-topology carrier `ℝ × ℝ`. -/
structure KPlane : Type where
  /-- The underlying point of the Euclidean plane. -/
  toPlane : ℝ × ℝ

namespace KPlane

/-- Construct a point of `KPlane` from a point of `ℝ × ℝ`. -/
def ofPlane (p : ℝ × ℝ) : KPlane := ⟨p⟩

/-- Equivalence between `KPlane` and `ℝ × ℝ`. -/
def equivPlane : KPlane ≃ ℝ × ℝ where
  toFun := toPlane
  invFun := ofPlane
  left_inv := fun ⟨_⟩ ↦ rfl
  right_inv := fun _ ↦ rfl

private theorem toPlane_injective : Function.Injective toPlane := equivPlane.injective

/-- The 2D K-topology: open sets are `V ∪ (W \ kSet)` for Euclidean-open `V, W ⊆ ℝ × ℝ`. -/
instance : TopologicalSpace KPlane where
  IsOpen U := ∃ V W : Set (ℝ × ℝ), IsOpen V ∧ IsOpen W ∧ toPlane ⁻¹' (toPlane '' U) =
    toPlane ⁻¹' (V ∪ (W \ kSet))
  isOpen_univ := ⟨Set.univ, ∅, isOpen_univ, isOpen_empty, by ext p; simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    obtain ⟨V₁, W₁, hV₁, hW₁, heq₁⟩ := h₁
    obtain ⟨V₂, W₂, hV₂, hW₂, heq₂⟩ := h₂
    refine ⟨V₁ ∩ V₂, (V₁ ∩ W₂) ∪ (W₁ ∩ V₂) ∪ (W₁ ∩ W₂),
      hV₁.inter hV₂, ((hV₁.inter hW₂).union (hW₁.inter hV₂)).union (hW₁.inter hW₂), ?_⟩
    ext p
    have hp1 : p ∈ U₁ ↔ p.toPlane ∈ V₁ ∨ (p.toPlane ∈ W₁ ∧ p.toPlane ∉ kSet) := by
      have := Set.ext_iff.1 heq₁ p
      simpa [toPlane_injective.mem_set_image] using this
    have hp2 : p ∈ U₂ ↔ p.toPlane ∈ V₂ ∨ (p.toPlane ∈ W₂ ∧ p.toPlane ∉ kSet) := by
      have := Set.ext_iff.1 heq₂ p
      simpa [toPlane_injective.mem_set_image] using this
    simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_inter_iff,
      Set.mem_union, Set.mem_sdiff, hp1, hp2]
    tauto
  isOpen_sUnion S hS := by
    choose V W hVo hWo hEq using fun U : S ↦ hS U.val U.property
    refine ⟨⋃ U : S, V U, ⋃ U : S, W U, isOpen_iUnion hVo, isOpen_iUnion hWo, ?_⟩
    ext p
    simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_sUnion,
      Set.mem_union, Set.mem_sdiff, Set.mem_iUnion]
    constructor
    · rintro ⟨U, hUS, hpU⟩
      have := Set.ext_iff.1 (hEq ⟨U, hUS⟩) p
      simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_union,
        Set.mem_sdiff] at this
      rcases this.1 hpU with hV | ⟨hW, hK⟩
      · exact Or.inl ⟨⟨U, hUS⟩, hV⟩
      · exact Or.inr ⟨⟨⟨U, hUS⟩, hW⟩, hK⟩
    · rintro (⟨⟨U, hUS⟩, hV⟩ | ⟨⟨⟨U, hUS⟩, hW⟩, hK⟩)
      · have := Set.ext_iff.1 (hEq ⟨U, hUS⟩) p
        simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_union,
          Set.mem_sdiff] at this
        exact ⟨U, hUS, this.2 (Or.inl hV)⟩
      · have := Set.ext_iff.1 (hEq ⟨U, hUS⟩) p
        simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_union,
          Set.mem_sdiff] at this
        exact ⟨U, hUS, this.2 (Or.inr ⟨hW, hK⟩)⟩

/-- Characterization of open sets in `KPlane`. -/
theorem isOpen_iff {U : Set KPlane} :
    IsOpen U ↔ ∃ V W : Set (ℝ × ℝ), IsOpen V ∧ IsOpen W ∧ U = toPlane ⁻¹' (V ∪ (W \ kSet)) := by
  constructor
  · rintro ⟨V, W, hV, hW, heq⟩
    refine ⟨V, W, hV, hW, ?_⟩
    ext p
    have := Set.ext_iff.1 heq p
    simpa [toPlane_injective.mem_set_image] using this
  · rintro ⟨V, W, hV, hW, rfl⟩
    refine ⟨V, W, hV, hW, ?_⟩
    ext p
    simp [toPlane_injective.mem_set_image]

/-- The identity map `KPlane → ℝ × ℝ` is continuous. -/
theorem continuous_toPlane : Continuous toPlane := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact ⟨V, ∅, hV, isOpen_empty, by ext p; simp⟩

/-- `KPlane` is Urysohn (`T₂.₅`), as it admits a continuous injection to `ℝ × ℝ`. -/
theorem t25Space : T25Space KPlane := by
  refine t25Space_of_exists_nhds_disjoint_closure fun x y hxy ↦ ?_
  have hd : 0 < dist x.toPlane y.toPlane := dist_pos.2 fun h ↦ hxy (toPlane_injective h)
  let r : ℝ := dist x.toPlane y.toPlane / 3
  have hr : 0 < r := by positivity
  refine ⟨toPlane ⁻¹' Metric.ball x.toPlane r,
    (Metric.isOpen_ball.preimage continuous_toPlane).mem_nhds (Metric.mem_ball_self hr),
    toPlane ⁻¹' Metric.ball y.toPlane r,
    (Metric.isOpen_ball.preimage continuous_toPlane).mem_nhds (Metric.mem_ball_self hr), ?_⟩
  refine Set.disjoint_left.2 fun z hzx hzy ↦ ?_
  have h1 : z.toPlane ∈ Metric.closedBall x.toPlane r :=
    (Metric.isClosed_closedBall.preimage continuous_toPlane).closure_subset_iff.2
      (Set.preimage_mono Metric.ball_subset_closedBall) hzx
  have h2 : z.toPlane ∈ Metric.closedBall y.toPlane r :=
    (Metric.isClosed_closedBall.preimage continuous_toPlane).closure_subset_iff.2
      (Set.preimage_mono Metric.ball_subset_closedBall) hzy
  have htri : dist x.toPlane y.toPlane ≤
      dist x.toPlane z.toPlane + dist z.toPlane y.toPlane := dist_triangle _ _ _
  have h1' : dist x.toPlane z.toPlane ≤ r := by
    rw [dist_comm]; exact Metric.mem_closedBall.1 h1
  have h2' : dist z.toPlane y.toPlane ≤ r := Metric.mem_closedBall.1 h2
  dsimp only [r] at h1' h2'
  linarith

/-- `KPlane` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology KPlane := by
  obtain ⟨B, hBcnt, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis (ℝ × ℝ)
  let B' : Set (Set KPlane) :=
    (fun V ↦ toPlane ⁻¹' V) '' B ∪ (fun W ↦ toPlane ⁻¹' (W \ kSet)) '' B
  refine ⟨⟨B', (hBcnt.image _).union (hBcnt.image _), ?_⟩⟩
  refine TopologicalSpace.ext_iff.2 fun U ↦ ?_
  constructor
  · intro hU
    rw [isOpen_iff] at hU
    obtain ⟨V, W, hVo, hWo, rfl⟩ := hU
    have hVgen : TopologicalSpace.GenerateOpen B' (toPlane ⁻¹' V) := by
      rw [hBbasis.open_iff_eq_sUnion] at hVo
      obtain ⟨S, hSB, rfl⟩ := hVo
      have heq : toPlane ⁻¹' (⋃₀ S) = ⋃₀ ((fun A ↦ toPlane ⁻¹' A) '' S) := by ext p; simp
      rw [heq]
      refine .sUnion _ ?_
      rintro _ ⟨A, hAS, rfl⟩
      exact .basic _ (Or.inl ⟨A, hSB hAS, rfl⟩)
    have hWgen : TopologicalSpace.GenerateOpen B' (toPlane ⁻¹' (W \ kSet)) := by
      rw [hBbasis.open_iff_eq_sUnion] at hWo
      obtain ⟨S, hSB, rfl⟩ := hWo
      have heq : toPlane ⁻¹' ((⋃₀ S) \ kSet) = ⋃₀ ((fun A ↦ toPlane ⁻¹' (A \ kSet)) '' S) := by
        ext p; simp; tauto
      rw [heq]
      refine .sUnion _ ?_
      rintro _ ⟨A, hAS, rfl⟩
      exact .basic _ (Or.inr ⟨A, hSB hAS, rfl⟩)
    have hunion : toPlane ⁻¹' (V ∪ (W \ kSet)) =
        ⋃₀ ({toPlane ⁻¹' V, toPlane ⁻¹' (W \ kSet)} : Set (Set KPlane)) := by
      ext p; simp
    rw [hunion]
    refine .sUnion _ ?_
    rintro _ (rfl | rfl)
    · exact hVgen
    · exact hWgen
  · intro hU
    induction hU with
    | basic S hS =>
      rcases hS with ⟨V, hVB, rfl⟩ | ⟨W, hWB, rfl⟩
      · exact (hBbasis.isOpen hVB).preimage continuous_toPlane
      · exact isOpen_iff.2 ⟨∅, W, isOpen_empty, hBbasis.isOpen hWB, by ext p; simp⟩
    | univ => exact isOpen_univ
    | inter _ _ _ _ h1 h2 => exact h1.inter h2
    | sUnion _ _ ih => exact isOpen_sUnion ih

private theorem isClosed_kSet_union_zero : IsClosed (kSet ∪ {(0, 0)}) := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  rintro ⟨x, y⟩ hxy
  have hnot0 : (x, y) ≠ (0, 0) := fun h ↦ hxy (Or.inr h)
  have hnotK : (x, y) ∉ kSet := fun h ↦ hxy (Or.inl h)
  by_cases hy : y ≠ 0
  · refine ⟨|y|, abs_pos.2 hy, ?_⟩
    rintro ⟨a, b⟩ hab (⟨n, hkn⟩ | h0)
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hab
      have hb0 : b = 0 := (Prod.ext_iff.1 hkn).2.symm
      rw [hb0, zero_sub, abs_neg] at hab
      exact (lt_irrefl |y|) (lt_of_le_of_lt (le_max_right _ _) hab)
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hab
      have hb0 : b = 0 := (Prod.ext_iff.1 h0).2
      rw [hb0, zero_sub, abs_neg] at hab
      exact (lt_irrefl |y|) (lt_of_le_of_lt (le_max_right _ _) hab)
  · push Not at hy
    subst hy
    have hx0 : x ≠ 0 := fun h ↦ hnot0 (Prod.ext h rfl)
    by_cases hneg : x < 0
    · refine ⟨-x, neg_pos.2 hneg, ?_⟩
      rintro ⟨a, b⟩ hab (⟨n, hkn⟩ | h0)
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hab
        have ha : a = 1 / ((n : ℝ) + 1) := (Prod.ext_iff.1 hkn).1.symm
        have hpos : (0 : ℝ) < a := by rw [ha]; positivity
        have hlt : |a - x| < -x := lt_of_le_of_lt (le_max_left _ _) hab
        rw [abs_of_pos (by linarith)] at hlt
        linarith
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hab
        have ha : a = 0 := (Prod.ext_iff.1 h0).1
        have hlt : |a - x| < -x := lt_of_le_of_lt (le_max_left _ _) hab
        rw [ha, zero_sub, abs_neg, abs_of_neg hneg] at hlt
        exact lt_irrefl _ hlt
    · have hxpos : 0 < x := lt_of_le_of_ne (not_lt.1 hneg) hx0.symm
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hxpos)
      let F : Set (ℝ × ℝ) :=
        ((fun n : ℕ ↦ ((1 : ℝ) / ((n : ℝ) + 1), (0 : ℝ))) '' (Finset.range (N + 1) : Set ℕ)) ∪
          {(0, 0)}
      have hFcl : IsClosed F :=
        (((Finset.range (N + 1)).finite_toSet.image _).union (Set.finite_singleton _)).isClosed
      have hnotF : (x, (0 : ℝ)) ∉ F := by
        rintro (⟨n, _, hn⟩ | h0)
        · exact hnotK ⟨n, hn⟩
        · exact hnot0 h0
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hFcl.isOpen_compl (x, 0) hnotF
      refine ⟨min δ (x / 2), lt_min hδ (half_pos hxpos), ?_⟩
      rintro ⟨a, b⟩ hab (⟨n, hkn⟩ | h0)
      · have hδball : (a, b) ∈ Metric.ball (x, (0 : ℝ)) δ :=
          Metric.ball_subset_ball (min_le_left _ _) hab
        by_cases hn : n < N + 1
        · exact hball hδball (Or.inl ⟨n, Finset.mem_range.2 hn, hkn⟩)
        · have hn' : N + 1 ≤ n := not_lt.1 hn
          have ha : a = 1 / ((n : ℝ) + 1) := (Prod.ext_iff.1 hkn).1.symm
          have hle1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
            one_div_le_one_div_of_le (by positivity) (by exact_mod_cast (by omega : N + 1 ≤ n + 1))
          have ha_lt : a < x / 2 := ha ▸ lt_of_le_of_lt hle1 hN
          have hab2 : (a, b) ∈ Metric.ball (x, (0 : ℝ)) (x / 2) :=
            Metric.ball_subset_ball (min_le_right _ _) hab
          rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hab2
          have hlt : |a - x| < x / 2 := lt_of_le_of_lt (le_max_left _ _) hab2
          rw [abs_of_neg (by linarith)] at hlt
          linarith
      · exact hball (Metric.ball_subset_ball (min_le_left _ _) hab) (Or.inr h0)

/-- `KPlane` is σ-compact: `kSet ∪ {(0, 0)}` is countable, and its complement is a countable union
of closed rational balls disjoint from `kSet`, on which the K-topology agrees with the Euclidean
topology. -/
theorem sigmaCompactSpace : SigmaCompactSpace KPlane := by
  let U₀ : Set (ℝ × ℝ) := (kSet ∪ {(0, 0)})ᶜ
  have hU₀open : IsOpen U₀ := isClosed_kSet_union_zero.isOpen_compl
  have hU₀comp : ∀ q : ℚ × ℚ, ∀ r : ℚ,
      0 < (r : ℝ) → Metric.closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ) ⊆ U₀ →
      IsCompact (toPlane ⁻¹' Metric.closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ)) := by
    intro q r _ hsub
    let C : Set (ℝ × ℝ) := Metric.closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ)
    rw [isCompact_iff_finite_subcover]
    intro ι S hSo hcov
    have hSo' : ∀ i : ι, ∃ W : Set (ℝ × ℝ), IsOpen W ∧
        (toPlane ⁻¹' C) ∩ S i = toPlane ⁻¹' (C ∩ W) := fun i ↦ by
      obtain ⟨V, W, hVo, hWo, hEq⟩ := isOpen_iff.1 (hSo i)
      refine ⟨V ∪ W, hVo.union hWo, ?_⟩
      ext p
      rw [hEq]
      simp only [Set.mem_inter_iff, Set.mem_preimage, Set.mem_union, Set.mem_sdiff]
      constructor
      · rintro ⟨hpC, hV | ⟨hW, _⟩⟩
        · exact ⟨hpC, Or.inl hV⟩
        · exact ⟨hpC, Or.inr hW⟩
      · rintro ⟨hpC, hV | hW⟩
        · exact ⟨hpC, Or.inl hV⟩
        · exact ⟨hpC, Or.inr ⟨hW, fun hK ↦ hsub hpC (Or.inl hK)⟩⟩
    choose W hWo hWeq using hSo'
    have hCcov : C ⊆ ⋃ i : ι, W i := fun x hxC ↦ by
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov (show ofPlane x ∈ toPlane ⁻¹' C from hxC))
      have hmem : ofPlane x ∈ toPlane ⁻¹' C ∩ S i := ⟨hxC, hi⟩
      rw [hWeq i] at hmem
      exact Set.mem_iUnion.2 ⟨i, hmem.2⟩
    obtain ⟨F, hF⟩ := (isCompact_closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ)).elim_finite_subcover
      W hWo hCcov
    refine ⟨F, fun p hpC ↦ ?_⟩
    obtain ⟨i, hiF, hpW⟩ := Set.mem_iUnion₂.1 (hF hpC)
    have hmem : p ∈ toPlane ⁻¹' (C ∩ W i) := ⟨hpC, hpW⟩
    rw [← hWeq i] at hmem
    exact Set.mem_iUnion₂.2 ⟨i, hiF, hmem.2⟩
  let A : Set KPlane := toPlane ⁻¹' (kSet ∪ {(0, 0)})
  have hAcnt : A.Countable :=
    ((Set.countable_range _).union (Set.countable_singleton _)).preimage toPlane_injective
  let idx := {t : (ℚ × ℚ) × ℚ // 0 < (t.2 : ℝ) ∧
    Metric.closedBall ((t.1.1 : ℝ), (t.1.2 : ℝ)) (t.2 : ℝ) ⊆ U₀}
  let fam : Option (A ⊕ idx) → Set KPlane
    | none => ∅
    | some (Sum.inl a) => {a.val}
    | some (Sum.inr t) => toPlane ⁻¹' Metric.closedBall ((t.val.1.1 : ℝ), (t.val.1.2 : ℝ)) t.val.2
  have : Countable A := hAcnt.to_subtype
  have : Countable (Option (A ⊕ idx)) := inferInstance
  have hfamComp : ∀ k, IsCompact (fam k) := by
    rintro (_ | (⟨a, _⟩ | ⟨⟨q, r⟩, hr, hsub⟩))
    · exact isCompact_empty
    · exact isCompact_singleton
    · exact hU₀comp q r hr hsub
  have hfamCov : (Set.univ : Set KPlane) = ⋃ k, fam k := by
    ext p
    simp only [Set.mem_univ, Set.mem_iUnion, true_iff]
    by_cases hp : p ∈ A
    · exact ⟨some (Sum.inl ⟨p, hp⟩), rfl⟩
    · have hpU : p.toPlane ∈ U₀ := hp
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU₀open p.toPlane hpU
      obtain ⟨q₁, hq₁1, hq₁2⟩ :=
        exists_rat_btwn (show p.toPlane.1 - ε / 4 < p.toPlane.1 by linarith)
      obtain ⟨q₂, hq₂1, hq₂2⟩ :=
        exists_rat_btwn (show p.toPlane.2 - ε / 4 < p.toPlane.2 by linarith)
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show ε / 3 < ε / 2 by linarith)
      have hrpos : 0 < (r : ℝ) := by linarith
      have hsub : Metric.closedBall ((q₁ : ℝ), (q₂ : ℝ)) (r : ℝ) ⊆ U₀ := by
        intro z hz
        apply hball
        rw [Metric.mem_closedBall, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hz
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        have h1 : |z.1 - q₁| ≤ r := (le_max_left _ _).trans hz
        have h2 : |z.2 - q₂| ≤ r := (le_max_right _ _).trans hz
        rw [abs_le] at h1 h2
        exact max_lt (abs_lt.2 ⟨by linarith, by linarith⟩) (abs_lt.2 ⟨by linarith, by linarith⟩)
      refine ⟨some (Sum.inr ⟨((q₁, q₂), r), hrpos, hsub⟩), ?_⟩
      change dist p.toPlane ((q₁ : ℝ), (q₂ : ℝ)) ≤ (r : ℝ)
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      exact max_le (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option (A ⊕ idx))
  refine ⟨⟨fun n ↦ fam (e n), fun n ↦ hfamComp (e n), ?_⟩⟩
  ext p
  simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
  have hp : p ∈ ⋃ k, fam k := hfamCov ▸ Set.mem_univ p
  obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
  obtain ⟨n, rfl⟩ := he k
  exact ⟨n, hk⟩

/-- `KPlane` is not regular: `(0, 0)` cannot be separated from the closed set `kSet`. -/
theorem not_regularSpace : ¬RegularSpace KPlane := by
  intro hReg
  have hKclosed : IsClosed (toPlane ⁻¹' kSet) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, by ext p; simp⟩
  have h0notK : ofPlane (0, 0) ∉ toPlane ⁻¹' kSet := by
    rintro ⟨n, hn⟩
    have h1 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := (Prod.ext_iff.1 hn).1
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    linarith
  obtain ⟨F, ⟨hFnhd, hFcl⟩, hFsub⟩ :=
    (closed_nhds_basis (ofPlane (0, 0))).mem_iff.1 (hKclosed.isOpen_compl.mem_nhds h0notK)
  let U : Set KPlane := interior F
  let V : Set KPlane := Fᶜ
  have hUo : IsOpen U := isOpen_interior
  have hVo : IsOpen V := hFcl.isOpen_compl
  have h0U : ofPlane (0, 0) ∈ U := mem_interior_iff_mem_nhds.2 hFnhd
  have hKV : toPlane ⁻¹' kSet ⊆ V := fun p hpK hpF ↦ hFsub hpF hpK
  have hUV : Disjoint U V :=
    Set.disjoint_left.2 fun p hpU hpV ↦ hpV (interior_subset hpU)
  obtain ⟨V₁, W₁, hV₁o, hW₁o, hUeq⟩ := isOpen_iff.1 hUo
  have h0in : (0, (0 : ℝ)) ∈ V₁ ∪ W₁ := by
    rw [hUeq] at h0U
    rcases h0U with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  obtain ⟨ε, hε, hεball⟩ := Metric.isOpen_iff.1 (hV₁o.union hW₁o) (0, 0) h0in
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  let kn : ℝ × ℝ := ((1 : ℝ) / ((n : ℝ) + 1), 0)
  have hknV : ofPlane kn ∈ V := hKV ⟨n, rfl⟩
  obtain ⟨V₂, _, hV₂o, _, hVeq⟩ := isOpen_iff.1 hVo
  have hknV₂ : kn ∈ V₂ := by
    rw [hVeq] at hknV
    rcases hknV with h | ⟨_, hnot⟩
    · exact h
    · exact (hnot ⟨n, rfl⟩).elim
  obtain ⟨δ, hδ, hδball⟩ := Metric.isOpen_iff.1 hV₂o kn hknV₂
  let t : ℝ := min (δ / 2) (ε / 2)
  have htpos : 0 < t := lt_min (half_pos hδ) (half_pos hε)
  let pt : ℝ × ℝ := (kn.1, t)
  have hptNotK : pt ∉ kSet := by
    rintro ⟨m, hm⟩
    have : t = 0 := (Prod.ext_iff.1 hm).2.symm
    linarith
  have hptU : ofPlane pt ∈ U := by
    rw [hUeq]
    have hball : pt ∈ Metric.ball (0, (0 : ℝ)) ε := by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [pt, kn, sub_zero, abs_of_pos (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1)),
        abs_of_pos htpos]
      exact max_lt (lt_trans hn (half_lt_self hε))
        (lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε))
    rcases hεball hball with h1 | h2
    · exact Or.inl h1
    · exact Or.inr ⟨h2, hptNotK⟩
  have hptV : ofPlane pt ∈ V := by
    rw [hVeq]
    refine Or.inl (hδball ?_)
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    change max |kn.1 - kn.1| |t - 0| < δ
    rw [sub_self, abs_zero, sub_zero, abs_of_pos htpos]
    exact max_lt hδ (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ))
  exact Set.disjoint_left.1 hUV hptU hptV

private theorem continuousOn_ofPlane_of_disjoint_kSet {S : Set (ℝ × ℝ)}
    (hS : Disjoint S kSet) : ContinuousOn ofPlane S := by
  rw [continuousOn_iff]
  intro x _ U hUo hxU
  obtain ⟨V, W, hVo, hWo, rfl⟩ := isOpen_iff.1 hUo
  have hxVW : x ∈ V ∪ W := by
    rcases hxU with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  refine ⟨V ∪ W, hVo.union hWo, hxVW, fun y ⟨hyVW, hyS⟩ ↦ ?_⟩
  rcases hyVW with hV | hW
  · exact Or.inl hV
  · exact Or.inr ⟨hW, Set.disjoint_left.1 hS hyS⟩

private theorem isPreconnected_ball_half (ε : ℝ) (P : ℝ × ℝ → Prop)
    (hP : Convex ℝ {p : ℝ × ℝ | P p}) :
    IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ P p} :=
  ((convex_ball (0, (0 : ℝ)) ε).inter hP).isPreconnected

private theorem isPreconnected_puncturedBall (ε : ℝ) (hε : 0 < ε) :
    IsPreconnected (toPlane ⁻¹' (Metric.ball (0, (0 : ℝ)) ε \ kSet)) := by
  let S : Set (ℝ × ℝ) := Metric.ball (0, (0 : ℝ)) ε \ (kSet ∪ {(0, 0)})
  have hSdisj : Disjoint S kSet :=
    Set.disjoint_left.2 fun x hx hK ↦ hx.2 (Or.inl hK)
  have hHpos : IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ 0 < p.2} := by
    refine isPreconnected_ball_half ε (fun p ↦ 0 < p.2) fun x hx y hy a b ha hb hab ↦ ?_
    change 0 < a * x.2 + b * y.2
    have hx' : 0 < x.2 := hx
    have hy' : 0 < y.2 := hy
    rcases eq_or_lt_of_le ha with rfl | ha'
    · have hb1 : b = 1 := by linarith
      rw [hb1]; simpa using hy'
    · nlinarith
  have hHneg : IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.2 < 0} := by
    refine isPreconnected_ball_half ε (fun p ↦ p.2 < 0) fun x hx y hy a b ha hb hab ↦ ?_
    change a * x.2 + b * y.2 < 0
    have hx' : x.2 < 0 := hx
    have hy' : y.2 < 0 := hy
    rcases eq_or_lt_of_le ha with rfl | ha'
    · have hb1 : b = 1 := by linarith
      rw [hb1]; simpa using hy'
    · nlinarith
  have hHleft : IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} := by
    refine isPreconnected_ball_half ε (fun p ↦ p.1 < 0) fun x hx y hy a b ha hb hab ↦ ?_
    change a * x.1 + b * y.1 < 0
    have hx' : x.1 < 0 := hx
    have hy' : y.1 < 0 := hy
    rcases eq_or_lt_of_le ha with rfl | ha'
    · have hb1 : b = 1 := by linarith
      rw [hb1]; simpa using hy'
    · nlinarith
  let q₁ : ℝ × ℝ := (-ε / 2, ε / 2)
  let q₂ : ℝ × ℝ := (-ε / 2, -ε / 2)
  have hq₁ball : q₁ ∈ Metric.ball (0, (0 : ℝ)) ε := by
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    have h1 : |-ε / 2 - 0| = ε / 2 := by
      rw [sub_zero, neg_div, abs_neg, abs_of_pos (half_pos hε)]
    have h2 : |ε / 2 - 0| = ε / 2 := by rw [sub_zero, abs_of_pos (half_pos hε)]
    rw [show q₁.1 = -ε / 2 from rfl, show q₁.2 = ε / 2 from rfl, h1, h2]
    exact max_lt (half_lt_self hε) (half_lt_self hε)
  have hq₂ball : q₂ ∈ Metric.ball (0, (0 : ℝ)) ε := by
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq]
    change max |-ε / 2 - 0| |-ε / 2 - 0| < ε
    have h1 : |-ε / 2 - 0| = ε / 2 := by
      rw [sub_zero, neg_div, abs_neg, abs_of_pos (half_pos hε)]
    rw [h1]
    exact max_lt (half_lt_self hε) (half_lt_self hε)
  let C₀ : Set (ℝ × ℝ) :=
    {p | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ 0 < p.2} ∪
    {p | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} ∪
    {p | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.2 < 0}
  have hq₁pos : q₁ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ 0 < p.2} :=
    ⟨hq₁ball, half_pos hε⟩
  have hq₁left : q₁ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} :=
    ⟨hq₁ball, by change -ε / 2 < 0; linarith⟩
  have hq₂left : q₂ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} :=
    ⟨hq₂ball, by change -ε / 2 < 0; linarith⟩
  have hq₂neg : q₂ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.2 < 0} :=
    ⟨hq₂ball, by change -ε / 2 < 0; linarith⟩
  have hC₀conn : IsPreconnected C₀ :=
    (hHpos.union q₁ hq₁pos hq₁left hHleft).union q₂ (Or.inr hq₂left) hq₂neg hHneg
  have hC₀sub : C₀ ⊆ S := by
    rintro ⟨a, b⟩ ((⟨hb, h2⟩ | ⟨hb, h1⟩) | ⟨hb, h2⟩)
    · refine ⟨hb, ?_⟩
      rintro (⟨n, hn⟩ | h0)
      · have := (Prod.ext_iff.1 hn).2; linarith
      · have := (Prod.ext_iff.1 h0).2; linarith
    · refine ⟨hb, ?_⟩
      rintro (⟨n, hn⟩ | h0)
      · have h1' : (1 : ℝ) / ((n : ℝ) + 1) = a := (Prod.ext_iff.1 hn).1
        have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        linarith
      · have := (Prod.ext_iff.1 h0).1; linarith
    · refine ⟨hb, ?_⟩
      rintro (⟨n, hn⟩ | h0)
      · have := (Prod.ext_iff.1 hn).2; linarith
      · have := (Prod.ext_iff.1 h0).2; linarith
  have hSconn : IsPreconnected S := by
    have hcl : S ⊆ closure C₀ := by
      rintro ⟨a, b⟩ ⟨hball, _⟩
      rw [Metric.mem_closure_iff]
      intro r hr
      have hb_lt : |b| < ε := by
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hball
        exact lt_of_le_of_lt (le_max_right _ _) (by simpa using hball)
      let t : ℝ := min (r / 2) ((ε - |b|) / 2)
      have htpos : 0 < t := lt_min (half_pos hr) (half_pos (sub_pos.2 hb_lt))
      by_cases hb0 : b = 0
      · subst hb0
        refine ⟨(a, t), Or.inl (Or.inl ⟨?_, htpos⟩), ?_⟩
        · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hball ⊢
          simp only [sub_zero, abs_of_pos htpos] at hball ⊢
          exact max_lt (lt_of_le_of_lt (le_max_left _ _) hball)
            (lt_of_le_of_lt (min_le_right _ _) (by simpa using half_lt_self hε))
        · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
          simp only [sub_self, abs_zero, zero_sub, abs_neg, abs_of_pos htpos]
          exact max_lt hr (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr))
      · refine ⟨(a, b), ?_, by simp [hr]⟩
        rcases lt_or_gt_of_ne hb0 with hlt | hgt
        · exact Or.inr ⟨hball, hlt⟩
        · exact Or.inl (Or.inl ⟨hball, hgt⟩)
    exact hC₀conn.subset_closure hC₀sub hcl
  have hImgConn : IsPreconnected (ofPlane '' S) :=
    hSconn.image ofPlane (continuousOn_ofPlane_of_disjoint_kSet hSdisj)
  have hzeroCl : ofPlane (0, 0) ∈ closure (ofPlane '' S) := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨V, W, hVo, hWo, rfl⟩ := isOpen_iff.1 hUo
    have h0in : (0, (0 : ℝ)) ∈ V ∪ W := by
      rcases h0U with h | ⟨h, _⟩
      · exact Or.inl h
      · exact Or.inr h
    obtain ⟨δ, hδ, hδball⟩ := Metric.isOpen_iff.1 (hVo.union hWo) (0, 0) h0in
    let t : ℝ := min (δ / 2) (ε / 2)
    have htpos : 0 < t := lt_min (half_pos hδ) (half_pos hε)
    have htS : ((0 : ℝ), t) ∈ S := by
      refine ⟨?_, ?_⟩
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [sub_zero, abs_zero, abs_of_pos htpos]
        exact max_lt hε (lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε))
      · rintro (⟨n, hn⟩ | h0)
        · have := (Prod.ext_iff.1 hn).2; linarith
        · have := (Prod.ext_iff.1 h0).2; linarith
    have htU : ofPlane ((0 : ℝ), t) ∈ toPlane ⁻¹' (V ∪ (W \ kSet)) := by
      have hball : ((0 : ℝ), t) ∈ Metric.ball (0, (0 : ℝ)) δ := by
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [sub_zero, abs_zero, abs_of_pos htpos]
        exact max_lt hδ (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ))
      rcases hδball hball with h1 | h2
      · exact Or.inl h1
      · exact Or.inr ⟨h2, fun hK ↦ htS.2 (Or.inl hK)⟩
    exact ⟨ofPlane (0, t), htU, ⟨(0, t), htS, rfl⟩⟩
  have heq : toPlane ⁻¹' (Metric.ball (0, (0 : ℝ)) ε \ kSet) =
      insert (ofPlane (0, 0)) (ofPlane '' S) := by
    ext ⟨x⟩
    simp only [Set.mem_preimage, Set.mem_sdiff, Set.mem_insert_iff, Set.mem_image]
    constructor
    · rintro ⟨hb, hnotK⟩
      by_cases hx0 : x = (0, 0)
      · exact Or.inl (congrArg ofPlane hx0)
      · exact Or.inr ⟨x, ⟨hb, fun h ↦ h.elim hnotK hx0⟩, rfl⟩
    · rintro (h | ⟨y, ⟨hb, hnot⟩, hy⟩)
      · have hx0 : x = (0, 0) := congrArg toPlane h
        subst hx0
        refine ⟨Metric.mem_ball_self hε, fun ⟨n, hn⟩ ↦ ?_⟩
        have h1 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := (Prod.ext_iff.1 hn).1
        have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        linarith
      · have hyx : y = x := congrArg toPlane hy
        subst hyx
        exact ⟨hb, fun hK ↦ hnot (Or.inl hK)⟩
  rw [heq]
  exact hImgConn.subset_closure (Set.subset_insert _ _)
    (Set.insert_subset hzeroCl subset_closure)

private theorem continuousOn_ofPlane_compl_zero :
    ContinuousOn ofPlane ({((0 : ℝ), (0 : ℝ))}ᶜ : Set (ℝ × ℝ)) := by
  rw [continuousOn_iff]
  intro x hx U hUo hxU
  obtain ⟨V, W, hVo, hWo, rfl⟩ := isOpen_iff.1 hUo
  rcases hxU with hV | ⟨hW, hnotK⟩
  · exact ⟨V, hVo, hV, fun y ⟨hyV, _⟩ ↦ Or.inl hyV⟩
  · refine ⟨W \ (kSet ∪ {(0, 0)}), hWo.sdiff isClosed_kSet_union_zero,
      ⟨hW, fun h ↦ h.elim hnotK hx⟩, fun y ⟨⟨hyW, hyNot⟩, _⟩ ↦
        Or.inr ⟨hyW, fun hK ↦ hyNot (Or.inl hK)⟩⟩

/-- `KPlane` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace KPlane := by
  refine ⟨fun p ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨S, ⟨hSo, hpS, _⟩, hSU⟩ ↦
    Filter.mem_of_superset (hSo.mem_nhds hpS) hSU⟩⟩⟩
  obtain ⟨O, hOU, hOo, hpO⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, W, hVo, hWo, hOeq⟩ := isOpen_iff.1 hOo
  by_cases hp0 : p.toPlane = (0, 0)
  · have h0in : (0, (0 : ℝ)) ∈ V ∪ W := by
      rw [hOeq, Set.mem_preimage, hp0] at hpO
      rcases hpO with h | ⟨h, _⟩
      · exact Or.inl h
      · exact Or.inr h
    obtain ⟨ε, hε, hεball⟩ := Metric.isOpen_iff.1 (hVo.union hWo) (0, 0) h0in
    let B : Set KPlane := toPlane ⁻¹' (Metric.ball (0, (0 : ℝ)) ε \ kSet)
    have hBo : IsOpen B := isOpen_iff.2 ⟨∅, Metric.ball (0, 0) ε, isOpen_empty,
      Metric.isOpen_ball, by ext q; simp [B]⟩
    have hpB : p ∈ B := by
      refine ⟨hp0 ▸ Metric.mem_ball_self hε, fun ⟨n, hn⟩ ↦ ?_⟩
      have h1 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := (Prod.ext_iff.1 (hp0 ▸ hn)).1
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    have hBO : B ⊆ O := fun q ⟨hqball, hqnotK⟩ ↦ by
      rw [hOeq]
      rcases hεball hqball with h1 | h2
      · exact Or.inl h1
      · exact Or.inr ⟨h2, hqnotK⟩
    exact ⟨B, ⟨hBo, hpB, ⟨⟨p, hpB⟩, isPreconnected_puncturedBall ε hε⟩⟩, hBO.trans hOU⟩
  · have hOpenOnCompl : ∃ G : Set (ℝ × ℝ), IsOpen G ∧ p.toPlane ∈ G ∧
        (0, (0 : ℝ)) ∉ G ∧ toPlane ⁻¹' G ⊆ O := by
      rw [hOeq] at hpO
      rcases hpO with hV | ⟨hW, hnotK⟩
      · exact ⟨V \ {(0, 0)}, hVo.sdiff isClosed_singleton, ⟨hV, hp0⟩, fun h ↦ h.2 rfl,
          fun q hq ↦ hOeq ▸ Or.inl hq.1⟩
      · exact ⟨W \ (kSet ∪ {(0, 0)}), hWo.sdiff isClosed_kSet_union_zero,
          ⟨hW, fun h ↦ h.elim hnotK hp0⟩, fun h ↦ h.2 (Or.inr rfl),
          fun q hq ↦ hOeq ▸ Or.inr ⟨hq.1, fun hK ↦ hq.2 (Or.inl hK)⟩⟩
    obtain ⟨G, hGo, hpG, h0notG, hGO⟩ := hOpenOnCompl
    obtain ⟨ε, hε, hεball⟩ := Metric.isOpen_iff.1 hGo p.toPlane hpG
    let B : Set KPlane := toPlane ⁻¹' Metric.ball p.toPlane ε
    have hBo : IsOpen B := Metric.isOpen_ball.preimage continuous_toPlane
    have hpB : p ∈ B := Metric.mem_ball_self hε
    have hBsub : Metric.ball p.toPlane ε ⊆ ({((0 : ℝ), (0 : ℝ))}ᶜ : Set (ℝ × ℝ)) :=
      fun x hx hx0 ↦ h0notG (hx0 ▸ hεball hx)
    have hBimg : B = ofPlane '' Metric.ball p.toPlane ε := by
      ext ⟨q⟩
      simp [B, ofPlane]
    have hBconn : IsPreconnected B := by
      rw [hBimg]
      exact (convex_ball p.toPlane ε).isPreconnected.image ofPlane
        (continuousOn_ofPlane_compl_zero.mono hBsub)
    exact ⟨B, ⟨hBo, hpB, ⟨⟨p, hpB⟩, hBconn⟩⟩, fun q hq ↦ hOU (hGO (hεball hq))⟩

end KPlane

/-! ### 2. Long circle sequential compactness and `LongRay × OnePoint OpenLongRay` non-normality -/

/-- The closed long ray `OnePoint LongRay` is sequentially compact. -/
theorem seqCompactSpace_onePoint_longRay : SeqCompactSpace (OnePoint LongRay) := by
  rw [seqCompactSpace_iff]
  intro u _
  by_cases hinf : Set.Infinite {n : ℕ | u n = ∞}
  · let step : ℕ → ℕ := fun m ↦ (hinf.exists_gt m).choose
    have hstep_gt : ∀ m, m < step m := fun m ↦ (hinf.exists_gt m).choose_spec.2
    have hstep_mem : ∀ m, u (step m) = ∞ := fun m ↦ (hinf.exists_gt m).choose_spec.1
    let φ : ℕ → ℕ := Nat.rec (hinf.nonempty.choose) (fun _ prev ↦ step prev)
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ hstep_gt (φ k)
    have hφ_mem : ∀ k, u (φ k) = ∞ := by
      intro k
      cases k with
      | zero => exact hinf.nonempty.choose_spec
      | succ k => exact hstep_mem (φ k)
    refine ⟨∞, Set.mem_univ _, φ, hφ_mono, ?_⟩
    have heq : (u ∘ φ) = fun _ ↦ (∞ : OnePoint LongRay) := funext hφ_mem
    rw [heq]
    exact tendsto_const_nhds
  · have hfin : {n : ℕ | u n = ∞}.Finite := Set.not_infinite.1 hinf
    obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ n ≥ N, u n ≠ ∞ := by
      let F := hfin.toFinset
      exact ⟨F.sup id + 1, fun n hn h ↦ by
        have : n ≤ F.sup id := Finset.le_sup (f := id) (hfin.mem_toFinset.2 h)
        omega⟩
    have hval : ∀ k : ℕ, ∃ x : LongRay, u (N + k) = x := fun k ↦ by
      rcases h : u (N + k) with _ | x
      · exact (hN (N + k) (Nat.le_add_right N k) h).elim
      · exact ⟨x, rfl⟩
    choose x hx using hval
    obtain ⟨y, -, ψ, hψ, hlim⟩ :=
      (SeqCompactSpace.isSeqCompact_univ (X := LongRay)) (x := x) (fun _ ↦ Set.mem_univ _)
    refine ⟨(y : OnePoint LongRay), Set.mem_univ _, fun k ↦ N + ψ k,
      fun a b hab ↦ Nat.add_lt_add_left (hψ hab) N, ?_⟩
    have heq : (fun k ↦ u (N + ψ k)) = fun k ↦ (x (ψ k) : OnePoint LongRay) :=
      funext fun k ↦ hx (ψ k)
    change Filter.Tendsto (fun k ↦ u (N + ψ k)) Filter.atTop (nhds (y : OnePoint LongRay))
    rw [heq]
    exact (OnePoint.continuous_coe.tendsto y).comp hlim

/-- The long circle `OnePoint OpenLongRay` is sequentially compact, being a continuous surjective
image of the sequentially compact closed long ray `OnePoint LongRay`. -/
theorem seqCompactSpace_onePoint_openLongRay : SeqCompactSpace (OnePoint OpenLongRay) := by
  have : SeqCompactSpace (OnePoint LongRay) := seqCompactSpace_onePoint_longRay
  have hsurj : Function.Surjective LongCircle.ofClosedLongRay := fun z ↦ by
    induction z using OnePoint.rec with
    | infty => exact ⟨∞, rfl⟩
    | coe x =>
      exact ⟨(x.val : OnePoint LongRay), by
        have hxne : x.val ≠ ⊥ := ne_of_gt x.property
        simp [LongCircle.ofClosedLongRay, LongCircle.ofLongRay, hxne]⟩
  have hcomp : IsSeqCompact (Set.range LongCircle.ofClosedLongRay) := by
    simpa using isSeqCompact_univ.image LongCircle.continuous_ofClosedLongRay.seqContinuous
  rw [seqCompactSpace_iff, ← hsurj.range_eq]
  exact hcomp

private theorem isClosedEmbedding_longRay_ofOmegaOne :
    Topology.IsClosedEmbedding LongRay.ofOmegaOne := by
  refine ⟨⟨LongRay.isInducing_ofOmegaOne, LongRay.strictMono_ofOmegaOne.injective⟩, ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  rcases x with ⟨α, t⟩
  have htpos : (0 : ℝ) < (t : ℝ) := by
    have hne : t ≠ (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1) := fun h ↦ hx ⟨α, by
      change toLex (α, (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1)) = toLex (α, t)
      rw [h]⟩
    exact lt_of_le_of_ne t.property.1 (fun h ↦ hne (Subtype.ext h.symm))
  let a : LongRay := LongRay.ofOmegaOne α
  let b : LongRay := LongRay.ofOmegaOne (Order.succ α)
  have hlt1 : a < toLex (α, t) := Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, htpos⟩)
  have hlt2 : toLex (α, t) < b := Prod.Lex.toLex_lt_toLex.2 (Or.inl (Order.lt_succ α))
  refine Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hlt1, hlt2⟩) ?_
  rintro y ⟨h1, h2⟩ ⟨β, rfl⟩
  have hαβ : α < β := LongRay.strictMono_ofOmegaOne.lt_iff_lt.1 h1
  have hβα : β < Order.succ α := LongRay.strictMono_ofOmegaOne.lt_iff_lt.1 h2
  exact not_le_of_gt hβα (Order.succ_le_of_lt hαβ)

private noncomputable def halfPt : OpenLongRay :=
  ⟨toLex ((⊥ : OmegaOne), (⟨1 / 2, by norm_num, by norm_num⟩ : Set.Ico (0 : ℝ) 1)),
    Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, by change (0 : ℝ) < 1 / 2; norm_num⟩)⟩

private noncomputable def omegaOneToOpenLongRay (α : OmegaOne) : OpenLongRay := by
  classical
  exact if h : α = ⊥ then halfPt
    else ⟨LongRay.ofOmegaOne α, LongRay.strictMono_ofOmegaOne (bot_lt_iff_ne_bot.2 h)⟩

private noncomputable def omegaOneToLongCircle : OnePoint OmegaOne → OnePoint OpenLongRay
  | ∞ => ∞
  | (α : OmegaOne) => (omegaOneToOpenLongRay α : OnePoint OpenLongRay)

private theorem omegaOneToOpenLongRay_of_ne_bot {α : OmegaOne} (h : α ≠ ⊥) :
    omegaOneToOpenLongRay α =
      ⟨LongRay.ofOmegaOne α, LongRay.strictMono_ofOmegaOne (bot_lt_iff_ne_bot.2 h)⟩ := by
  classical
  simp [omegaOneToOpenLongRay, h]

private theorem omegaOneToOpenLongRay_bot : omegaOneToOpenLongRay ⊥ = halfPt := by
  classical
  simp [omegaOneToOpenLongRay]

private theorem isClosedEmbedding_omegaOneToLongCircle :
    Topology.IsClosedEmbedding omegaOneToLongCircle := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have hinj : Function.Injective omegaOneToLongCircle := by
    intro a b hab
    induction a using OnePoint.rec with
    | infty =>
      induction b using OnePoint.rec with
      | infty => rfl
      | coe β => exact (OnePoint.infty_ne_coe _ hab).elim
    | coe α =>
      induction b using OnePoint.rec with
      | infty => exact (OnePoint.coe_ne_infty _ hab).elim
      | coe β =>
        have h1 : omegaOneToOpenLongRay α = omegaOneToOpenLongRay β := OnePoint.coe_injective hab
        by_cases hα : α = ⊥
        · by_cases hβ : β = ⊥
          · rw [hα, hβ]
          · rw [hα, omegaOneToOpenLongRay_bot, omegaOneToOpenLongRay_of_ne_bot hβ] at h1
            have hfst : (⊥ : OmegaOne) = β :=
              congrArg (fun p : OpenLongRay ↦ (ofLex p.val).1) h1
            exact (hβ hfst.symm).elim
        · by_cases hβ : β = ⊥
          · rw [hβ, omegaOneToOpenLongRay_bot, omegaOneToOpenLongRay_of_ne_bot hα] at h1
            have hfst : α = ⊥ :=
              congrArg (fun p : OpenLongRay ↦ (ofLex p.val).1) h1
            exact (hα hfst).elim
          · rw [omegaOneToOpenLongRay_of_ne_bot hα, omegaOneToOpenLongRay_of_ne_bot hβ] at h1
            have h2 : LongRay.ofOmegaOne α = LongRay.ofOmegaOne β := congrArg Subtype.val h1
            exact congrArg OnePoint.some (LongRay.strictMono_ofOmegaOne.injective h2)
  have hcont : Continuous omegaOneToLongCircle := by
    rw [continuous_iff_continuousAt]
    intro p
    induction p using OnePoint.rec with
    | coe α =>
      by_cases hα : α = ⊥
      · subst hα
        have hopen : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
          have hbot : IsOpen ({(⊥ : OmegaOne)} : Set OmegaOne) := by
            have heq : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iio (Order.succ ⊥) := by
              ext x; simp
            rw [heq]
            exact isOpen_Iio
          simpa [Set.image_singleton] using OnePoint.isOpen_image_coe.2 hbot
        rw [ContinuousAt, Filter.tendsto_def]
        intro U hU
        exact Filter.mem_of_superset (hopen.mem_nhds rfl) fun x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst hx
          exact Set.mem_preimage.2 (mem_of_mem_nhds hU)
      · rw [← OnePoint.isOpenEmbedding_coe.continuousAt_iff]
        have hlt : ⊥ < α := bot_lt_iff_ne_bot.2 hα
        have hEq : (omegaOneToLongCircle ∘ ((↑) : OmegaOne → OnePoint OmegaOne)) =ᶠ[nhds α]
            (fun β : OmegaOne ↦
              if h : ⊥ < LongRay.ofOmegaOne β then
                ((⟨LongRay.ofOmegaOne β, h⟩ : OpenLongRay) : OnePoint OpenLongRay)
              else ∞) := by
          filter_upwards [isOpen_Ioi.mem_nhds hlt] with β hβ
          have hβne : β ≠ ⊥ := ne_of_gt hβ
          have hβpos : ⊥ < LongRay.ofOmegaOne β := LongRay.strictMono_ofOmegaOne hβ
          change (omegaOneToOpenLongRay β : OnePoint OpenLongRay) = _
          rw [omegaOneToOpenLongRay_of_ne_bot hβne]
          simp [hβpos]
        have hlim1 : Filter.Tendsto (fun β : OmegaOne ↦ LongRay.ofOmegaOne β) (nhds α)
            (nhds (LongRay.ofOmegaOne α)) := LongRay.continuous_ofOmegaOne.continuousAt
        have hlim2 : Filter.Tendsto (omegaOneToLongCircle ∘ ((↑) : OmegaOne → OnePoint OmegaOne))
            (nhds α) (nhds ((omegaOneToOpenLongRay α : OpenLongRay) : OnePoint OpenLongRay)) := by
          rw [Filter.tendsto_congr' hEq, omegaOneToOpenLongRay_of_ne_bot hα, Filter.tendsto_def]
          intro U hU
          have hU' : ((↑) : OpenLongRay → OnePoint OpenLongRay) ⁻¹' U ∈
              nhds (⟨LongRay.ofOmegaOne α, LongRay.strictMono_ofOmegaOne hlt⟩ : OpenLongRay) :=
            OnePoint.continuous_coe.continuousAt hU
          rw [nhds_induced, Filter.mem_comap] at hU'
          obtain ⟨V, hV, hVU⟩ := hU'
          filter_upwards [isOpen_Ioi.mem_nhds hlt, hlim1 hV] with β hβ hβV
          have hβpos : ⊥ < LongRay.ofOmegaOne β := LongRay.strictMono_ofOmegaOne hβ
          change (if h : ⊥ < LongRay.ofOmegaOne β then
            ((⟨LongRay.ofOmegaOne β, h⟩ : OpenLongRay) : OnePoint OpenLongRay) else ∞) ∈ U
          simp only [hβpos, ↓reduceDIte]
          exact hVU hβV
        exact hlim2
    | infty =>
      rw [ContinuousAt]
      change Filter.Tendsto omegaOneToLongCircle (nhds ∞) (nhds ∞)
      rw [LongCircle.hasBasis_nhds_infty.tendsto_right_iff]
      rintro ⟨a, b⟩ _
      let γ : OmegaOne := Order.succ (ofLex b.val).1
      have hIicComp : IsCompact (Set.Iic γ) := by
        have : Set.Iic γ = Set.Icc ⊥ γ := by ext x; simp
        rw [this]
        exact isCompact_Icc
      have hnhd : (((↑) : OmegaOne → OnePoint OmegaOne) '' (Set.Iic γ)ᶜ ∪ {∞}) ∈
          nhds (∞ : OnePoint OmegaOne) :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨isClosed_Iic, hIicComp⟩
      refine Filter.mem_of_superset hnhd fun q hq ↦ ?_
      rcases hq with ⟨β, hβ, rfl⟩ | rfl
      · have hγlt : γ < β := not_le.1 hβ
        have hβne : β ≠ ⊥ := ne_of_gt (bot_le.trans_lt hγlt)
        have hb_lt : b < omegaOneToOpenLongRay β := by
          rw [omegaOneToOpenLongRay_of_ne_bot hβne]
          change b.val < toLex (β, (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1))
          exact Prod.Lex.toLex_lt_toLex.2 (Or.inl (lt_trans (Order.lt_succ _) hγlt))
        exact Or.inl ⟨omegaOneToOpenLongRay β, fun hIcc ↦ not_lt_of_ge hIcc.2 hb_lt, rfl⟩
      · exact Or.inr rfl
  exact hcont.isClosedEmbedding hinj

/-- `LongRay × OnePoint OpenLongRay` is not normal, as it contains `OmegaOne × OnePoint OmegaOne`
as a closed subspace. -/
theorem not_normalSpace_longRay_prod_onePoint_openLongRay :
    ¬NormalSpace (LongRay × OnePoint OpenLongRay) := fun _ ↦ by
  have hce : Topology.IsClosedEmbedding (Prod.map LongRay.ofOmegaOne omegaOneToLongCircle) :=
    isClosedEmbedding_longRay_ofOmegaOne.prodMap isClosedEmbedding_omegaOneToLongCircle
  exact OmegaOneTimesSuccessor.not_normalSpace hce.normalSpace

/-! ### 3. The `p`-compact convex subspace `PCompactConvex` of `ContinuumCube` -/

/-- A fixed nonprincipal ultrafilter on `ℕ` extending `atTop`. -/
noncomputable def freeUltra : Ultrafilter ℕ := Ultrafilter.of Filter.atTop

private theorem freeUltra_le_atTop : (freeUltra : Filter ℕ) ≤ Filter.atTop :=
  Ultrafilter.of_le Filter.atTop

/-- The `freeUltra`-limit of a sequence in `ContinuumCube`. -/
noncomputable def pLim (u : ℕ → ContinuumCube) : ContinuumCube :=
  letI : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  (isCompact_univ.ultrafilter_le_nhds (freeUltra.map u) (by simp)).choose

private theorem tendsto_pLim (u : ℕ → ContinuumCube) :
    Filter.Tendsto u (freeUltra : Filter ℕ) (nhds (pLim u)) := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  exact (isCompact_univ.ultrafilter_le_nhds (freeUltra.map u) (by simp)).choose_spec.2

/-- Convex combination `(1 - t) • f + t • g` in `ContinuumCube`. -/
def convexComb (t : unitInterval) (f g : ContinuumCube) : ContinuumCube :=
  fun r ↦ ⟨(1 - (t : ℝ)) * (f r : ℝ) + (t : ℝ) * (g r : ℝ),
    add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) (f r).property.1)
      (mul_nonneg t.property.1 (g r).property.1),
    by nlinarith [t.property.1, t.property.2, (f r).property.1, (f r).property.2,
      (g r).property.1, (g r).property.2]⟩

/-- A fixed countable dense subset of `ContinuumCube`. -/
noncomputable def baseDense : Set ContinuumCube :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose

private theorem countable_baseDense : baseDense.Countable :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose_spec.1

private theorem dense_baseDense : Dense baseDense :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose_spec.2

/-- One closure step: union with `baseDense`, all convex combinations, and all `pLim` limits. -/
noncomputable def closeStep (B : Set ContinuumCube) : Set ContinuumCube :=
  baseDense ∪ B ∪
    (Set.range fun q : unitInterval × B × B ↦ convexComb q.1 q.2.1.val q.2.2.val) ∪
    (Set.range fun u : ℕ → B ↦ pLim (fun n ↦ (u n).val))

private theorem mk_closeStep_le {B : Set ContinuumCube} (hB : Cardinal.mk B ≤ Cardinal.continuum) :
    Cardinal.mk (closeStep B) ≤ Cardinal.continuum := by
  have hD : Cardinal.mk baseDense ≤ Cardinal.continuum :=
    (Cardinal.mk_le_aleph0_iff.2 countable_baseDense.to_subtype).trans
      Cardinal.aleph0_lt_continuum.le
  have hI : Cardinal.mk unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
  have h1 : Cardinal.mk (baseDense ∪ B : Set ContinuumCube) ≤ Cardinal.continuum :=
    (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hD hB)
  have h2 : Cardinal.mk (Set.range fun q : unitInterval × B × B ↦
      convexComb q.1 q.2.1.val q.2.2.val) ≤ Cardinal.continuum := by
    refine (Cardinal.mk_range_le).trans ?_
    rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hI]
    simp only [Cardinal.lift_id]
    exact (mul_le_mul' le_rfl (mul_le_mul' hB hB)).trans (by
      rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le])
  have h3 : Cardinal.mk (Set.range fun u : ℕ → B ↦ pLim (fun n ↦ (u n).val)) ≤
      Cardinal.continuum := by
    refine (Cardinal.mk_range_le).trans ?_
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.lift_id]
    exact (Cardinal.power_le_power_right hB).trans (by rw [Cardinal.continuum_power_aleph0])
  refine (Cardinal.mk_union_le _ _).trans
    (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le ?_ h3)
  exact (Cardinal.mk_union_le _ _).trans
    (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le h1 h2)

/-- Transfinite hierarchy of length `ω₁` closing `baseDense` under convex combinations and
`freeUltra`-limits. -/
noncomputable def pStage : OmegaOne → Set ContinuumCube :=
  WellFoundedLT.fix fun α ih ↦ closeStep (⋃ β : {β : OmegaOne // β < α}, ih β.val β.property)

private theorem pStage_eq (α : OmegaOne) :
    pStage α = closeStep (⋃ β : {β : OmegaOne // β < α}, pStage β.val) :=
  WellFoundedLT.fix_eq _ α

private theorem mk_pStage_le : ∀ α : OmegaOne, Cardinal.mk (pStage α) ≤ Cardinal.continuum := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [pStage_eq]
    apply mk_closeStep_le
    have hcnt : Countable {β : OmegaOne // β < α} := (OmegaOne.countable_Iio α).to_subtype
    have hle : Cardinal.mk {β : OmegaOne // β < α} ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    refine (Cardinal.mk_iUnion_le _).trans ?_
    refine (mul_le_mul' hle (ciSup_le' fun (β : {β : OmegaOne // β < α}) ↦
      ih β.val β.property)).trans ?_
    exact (mul_le_mul' Cardinal.aleph0_lt_continuum.le le_rfl).trans
      (by rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le])

/-- The `p`-compact convex subspace of `ContinuumCube`. -/
abbrev PCompactConvex : Type :=
  {f : ContinuumCube // ∃ α : OmegaOne, f ∈ pStage α}

namespace PCompactConvex

private theorem baseDense_subset : ∀ f ∈ baseDense, ∃ α : OmegaOne, f ∈ pStage α := fun f hf ↦
  ⟨⊥, by rw [pStage_eq]; exact Or.inl (Or.inl (Or.inl hf))⟩

/-- `PCompactConvex` is completely regular (as a subspace of `ContinuumCube`). -/
theorem completelyRegularSpace : CompletelyRegularSpace PCompactConvex := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  infer_instance

/-- `PCompactConvex` is `T₁`. -/
theorem t1Space : T1Space PCompactConvex := by
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  infer_instance

/-- `PCompactConvex` is separable, as it contains the countable dense subset `baseDense`. -/
theorem separableSpace : TopologicalSpace.SeparableSpace PCompactConvex := by
  refine ⟨⟨Subtype.val ⁻¹' baseDense, countable_baseDense.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨y, hyV, hyD⟩ := dense_baseDense.inter_open_nonempty V hVo ⟨x.val, hx⟩
  exact ⟨⟨y, baseDense_subset y hyD⟩, hyV, hyD⟩

/-- `PCompactConvex` is countably compact, as every sequence has a `freeUltra`-limit in the
subspace. -/
theorem countablyCompactSpace : CountablyCompactSpace PCompactConvex := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hcov ↦ ?_⟩
  by_contra hno
  push Not at hno
  have hex : ∀ n : ℕ, ∃ x : PCompactConvex, x ∉ ⋃ k ∈ Finset.range n, U k := fun n ↦ by
    by_contra hall
    push Not at hall
    exact hno (Finset.range n : Set ℕ) (Finset.range n).finite_toSet fun x _ ↦ hall x
  choose u hu using hex
  choose α hα using fun n ↦ (u n).property
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range α)
  let δ : OmegaOne := Order.succ γ
  have hmemB : ∀ n : ℕ, (u n).val ∈ ⋃ β : {β : OmegaOne // β < δ}, pStage β.val := fun n ↦
    Set.mem_iUnion.2 ⟨⟨α n, lt_of_le_of_lt (hγ ⟨n, rfl⟩) (Order.lt_succ γ)⟩, hα n⟩
  let g : ContinuumCube := pLim (fun n ↦ (u n).val)
  have hgStage : g ∈ pStage δ := by
    rw [pStage_eq]
    exact Or.inr ⟨fun n ↦ ⟨(u n).val, hmemB n⟩, rfl⟩
  let gPt : PCompactConvex := ⟨g, ⟨δ, hgStage⟩⟩
  obtain ⟨m, hm⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ gPt))
  have hlim : Filter.Tendsto u (freeUltra : Filter ℕ) (nhds gPt) :=
    tendsto_subtype_rng.2 (tendsto_pLim fun n ↦ (u n).val)
  have hfreq1 : {n : ℕ | u n ∈ U m} ∈ (freeUltra : Filter ℕ) :=
    hlim ((hUo m).mem_nhds hm)
  have hfreq2 : {n : ℕ | m + 1 ≤ n} ∈ (freeUltra : Filter ℕ) :=
    freeUltra_le_atTop (Filter.eventually_ge_atTop (m + 1))
  obtain ⟨n, hnU, hnm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hfreq1 hfreq2)
  have hnm' : m + 1 ≤ n := hnm
  exact hu n (Set.mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (by omega), hnU⟩)

/-- `PCompactConvex` is locally connected (in fact locally path connected, being convex in
`ContinuumCube`). -/
theorem locallyConnectedSpace : LocallyConnectedSpace PCompactConvex := by
  have hconv : ∀ (x y : PCompactConvex) (t : unitInterval),
      ∃ α : OmegaOne, convexComb t x.val y.val ∈ pStage α := fun x y t ↦ by
    obtain ⟨α₁, hα₁⟩ := x.property
    obtain ⟨α₂, hα₂⟩ := y.property
    let γ : OmegaOne := Order.succ (max α₁ α₂)
    refine ⟨γ, ?_⟩
    rw [pStage_eq]
    refine Or.inl (Or.inr ⟨(t,
      ⟨x.val, Set.mem_iUnion.2 ⟨⟨α₁, lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _)⟩, hα₁⟩⟩,
      ⟨y.val, Set.mem_iUnion.2 ⟨⟨α₂, lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)⟩, hα₂⟩⟩),
      rfl⟩)
  refine ⟨fun x ↦ ?_⟩
  let B : Set (Set PCompactConvex) :=
    {U | ∃ (F : Finset unitInterval) (a b : unitInterval → ℝ),
      (∀ r ∈ F, a r < (x.val r : ℝ) ∧ (x.val r : ℝ) < b r) ∧
      U = {y : PCompactConvex | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r}}
  have hopen : ∀ U ∈ B, IsOpen U := by
    rintro U ⟨F, a, b, _, rfl⟩
    have heq : {y : PCompactConvex | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r} =
        ⋂ r ∈ F, {y : PCompactConvex | a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r} := by
      ext y; simp
    rw [heq]
    refine isOpen_biInter_finset fun r _ ↦ ?_
    have hc : Continuous (fun y : PCompactConvex ↦ (y.val r : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply r).comp continuous_subtypeVal)
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hconn : ∀ U ∈ B, IsConnected U := by
    rintro U ⟨F, a, b, hF, rfl⟩
    have hpc : IsPathConnected
        {y : PCompactConvex | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r} := by
      refine ⟨x, hF, fun y hy ↦ ?_⟩
      let γfun : unitInterval → PCompactConvex := fun t ↦ ⟨convexComb t x.val y.val, hconv x y t⟩
      have hcont : Continuous γfun := by
        refine Continuous.subtype_mk (continuous_pi fun r ↦ Continuous.subtype_mk ?_ _) _
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      refine ⟨{
        toFun := γfun
        continuous_toFun := hcont
        source' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp [γfun, convexComb]))
        target' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp [γfun, convexComb])) },
        fun t r hr ↦ ?_⟩
      have hxr := hF r hr
      have hyr := hy r hr
      change a r < (1 - (t : ℝ)) * (x.val r : ℝ) + (t : ℝ) * (y.val r : ℝ) ∧
        (1 - (t : ℝ)) * (x.val r : ℝ) + (t : ℝ) * (y.val r : ℝ) < b r
      rcases eq_or_lt_of_le t.property.1 with ht0 | ht0
      · rw [← ht0]; simp [hxr]
      · rcases eq_or_lt_of_le t.property.2 with ht1 | ht1
        · rw [ht1]; simp [hyr]
        · constructor <;> nlinarith
    exact hpc.isConnected
  refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUW⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUW⟩⟩
  rw [nhds_induced, Filter.mem_comap] at hW
  obtain ⟨V, hV, hVW⟩ := hW
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨F, t, ht, hFt⟩ := hV
  have hstep : ∀ r : unitInterval, ∃ a b : ℝ,
      a < (x.val r : ℝ) ∧ (x.val r : ℝ) < b ∧
      ∀ s : unitInterval, a < (s : ℝ) → (s : ℝ) < b → s ∈ t r := fun r ↦ by
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (ht r)
    refine ⟨(x.val r : ℝ) - ε, (x.val r : ℝ) + ε, by linarith, by linarith, fun s hs1 hs2 ↦ ?_⟩
    apply hball
    change |(s : ℝ) - (x.val r : ℝ)| < ε
    rw [abs_lt]
    constructor <;> linarith
  choose a b ha hb hab using hstep
  let U : Set PCompactConvex :=
    {y | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r}
  have hUB : U ∈ B := ⟨F, a, b, fun r _ ↦ ⟨ha r, hb r⟩, rfl⟩
  refine ⟨U, ⟨hopen U hUB, fun r _ ↦ ⟨ha r, hb r⟩, hconn U hUB⟩, fun y hy ↦
    hVW (hFt fun r hr ↦ hab r (y.val r) (hy r hr).1 (hy r hr).2)⟩

/-- `PCompactConvex` is not compact: it is dense in `ContinuumCube`, yet has cardinality at most
`𝔠 < 2 ^ 𝔠 = #ContinuumCube`. -/
theorem not_compactSpace : ¬CompactSpace PCompactConvex := by
  intro hComp
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have hcl : IsClosed (Set.range (Subtype.val : PCompactConvex → ContinuumCube)) := by
    simpa using (isCompact_univ.image (continuous_subtypeVal (p := fun f : ContinuumCube ↦
      ∃ α : OmegaOne, f ∈ pStage α))).isClosed
  have hdense : Dense (Set.range (Subtype.val : PCompactConvex → ContinuumCube)) :=
    dense_baseDense.mono fun f hf ↦ ⟨⟨f, baseDense_subset f hf⟩, rfl⟩
  have hsurj : Set.range (Subtype.val : PCompactConvex → ContinuumCube) = Set.univ := by
    rw [← hcl.closure_eq, hdense.closure_eq]
  have hcard : Cardinal.mk PCompactConvex ≤ Cardinal.continuum := by
    have h1 : Cardinal.mk PCompactConvex = Cardinal.mk (⋃ α : OmegaOne, pStage α) :=
      Cardinal.mk_congr (Equiv.subtypeEquivRight fun _ ↦ Set.mem_iUnion.symm)
    rw [h1]
    refine (Cardinal.mk_iUnion_le _).trans ?_
    have hO : Cardinal.mk OmegaOne ≤ Cardinal.continuum := by
      change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ Cardinal.continuum
      rw [Cardinal.mk_toType, Ordinal.card_omega]
      exact Cardinal.aleph_one_le_continuum
    exact (mul_le_mul' hO (ciSup_le' mk_pStage_le)).trans
      (by rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le])
  have hge : Cardinal.mk ContinuumCube ≤ Cardinal.mk PCompactConvex := by
    have hsurj' : Function.Surjective (Subtype.val : PCompactConvex → ContinuumCube) :=
      Set.range_eq_univ.1 hsurj
    exact Cardinal.mk_le_of_surjective hsurj'
  have hlt : Cardinal.continuum < Cardinal.mk ContinuumCube := by
    rw [ContinuumCube.cardinality]
    exact Cardinal.cantor Cardinal.continuum
  exact not_lt_of_ge (hge.trans hcard) hlt

/-- `PCompactConvex` is not Lindelöf (being regular, countably compact, and noncompact). -/
theorem not_lindelofSpace : ¬LindelofSpace PCompactConvex := fun _ ↦ by
  have : CompletelyRegularSpace PCompactConvex := completelyRegularSpace
  have : CountablyCompactSpace PCompactConvex := countablyCompactSpace
  have : ParacompactSpace PCompactConvex := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

end PCompactConvex

/-! ### 4. The Prüfer half-plane manifold -/

/-- The Prüfer half-plane: the open upper half-plane `{(x, y) ∈ ℝ² | y > 0}` together with a
boundary `ℝ × ℝ` where `(a, u)` represents `(a, 0)` approached along slope `u`. -/
inductive PruferHalf : Type
  | upper (x y : ℝ) (hy : 0 < y)
  | bdy (a u : ℝ)

namespace PruferHalf

/-- The local chart `φ_a : ℝ × [0, ∞) → PruferHalf` sending `(u, y)` with `y > 0` to
`(a + u * y, y)` and `(u, 0)` to the boundary point `(a, u)`. -/
noncomputable def chart (a : ℝ) (p : ℝ × Set.Ici (0 : ℝ)) : PruferHalf :=
  if h : 0 < (p.2 : ℝ) then .upper (a + p.1 * (p.2 : ℝ)) (p.2 : ℝ) h
  else .bdy a p.1

private theorem chart_injective (a : ℝ) : Function.Injective (chart a) := by
  intro p q hpq
  by_cases hp : 0 < (p.2 : ℝ) <;> by_cases hq : 0 < (q.2 : ℝ)
  · simp only [chart, dite_eq_left hp, dite_eq_left hq] at hpq
    injection hpq with hx hy
    have h2 : p.2 = q.2 := Subtype.ext hy
    have h1 : p.1 = q.1 := by
      rw [hy] at hx
      have hmul : p.1 * (q.2 : ℝ) = q.1 * (q.2 : ℝ) := add_left_cancel hx
      exact mul_right_cancel₀ hq.ne' hmul
    exact Prod.ext h1 h2
  · simp only [chart, dite_eq_left hp, dite_eq_right hq] at hpq
    cases hpq
  · simp only [chart, dite_eq_right hp, dite_eq_left hq] at hpq
    cases hpq
  · simp only [chart, dite_eq_right hp, dite_eq_right hq] at hpq
    injection hpq with _ h1
    have hp0 : (p.2 : ℝ) = 0 := le_antisymm (not_lt.1 hp) p.2.property
    have hq0 : (q.2 : ℝ) = 0 := le_antisymm (not_lt.1 hq) q.2.property
    exact Prod.ext h1 (Subtype.ext (hp0.trans hq0.symm))

/-- The manifold topology on `PruferHalf`: a set is open iff its preimage under every chart `φ_a`
is open in `ℝ × [0, ∞)`. -/
instance instTopologicalSpace : TopologicalSpace PruferHalf where
  IsOpen V := ∀ a : ℝ, IsOpen (chart a ⁻¹' V)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht a := (hs a).inter (ht a)
  isOpen_sUnion S hS a := by
    rw [Set.preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ hS s hs a

private theorem continuous_chart (a : ℝ) : Continuous (chart a) :=
  continuous_def.2 fun _ hV ↦ hV a

private theorem isOpenMap_chart (a : ℝ) : IsOpenMap (chart a) := by
  intro U hU b
  by_cases hba : b = a
  · subst hba
    rwa [Set.preimage_image_eq U (chart_injective b)]
  · let T : Set (ℝ × Set.Ici (0 : ℝ)) := {p | 0 < (p.2 : ℝ)}
    let g : ℝ × Set.Ici (0 : ℝ) → ℝ × Set.Ici (0 : ℝ) :=
      fun p ↦ (p.1 + (b - a) / (p.2 : ℝ), p.2)
    have hpre : chart b ⁻¹' (chart a '' U) = T ∩ g ⁻¹' U := by
      ext p
      constructor
      · rintro ⟨q, hqU, hqp⟩
        by_cases hp : 0 < (p.2 : ℝ)
        · by_cases hq : 0 < (q.2 : ℝ)
          · simp only [chart, dite_eq_left hp, dite_eq_left hq] at hqp
            injection hqp with hx hy
            refine ⟨hp, ?_⟩
            have hgp : g p = q := by
              apply Prod.ext
              · dsimp [g]
                have hy' : (p.2 : ℝ) ≠ 0 := hp.ne'
                have : a + q.1 * (p.2 : ℝ) = b + p.1 * (p.2 : ℝ) := by rw [hy] at hx; exact hx
                field_simp [hy']
                linarith
              · exact Subtype.ext hy.symm
            rwa [Set.mem_preimage, hgp]
          · simp only [chart, dite_eq_left hp, dite_eq_right hq] at hqp
            cases hqp
        · by_cases hq : 0 < (q.2 : ℝ)
          · simp only [chart, dite_eq_right hp, dite_eq_left hq] at hqp
            cases hqp
          · simp only [chart, dite_eq_right hp, dite_eq_right hq] at hqp
            injection hqp with hab _
            exact (hba hab.symm).elim
      · rintro ⟨hp, hgpU⟩
        refine ⟨g p, hgpU, ?_⟩
        have hp' : 0 < (p.2 : ℝ) := hp
        have hgp2 : (g p).2 = p.2 := rfl
        simp only [chart, hgp2, dite_eq_left hp']
        congr 1
        dsimp [g]
        have hy' : (p.2 : ℝ) ≠ 0 := hp'.ne'
        field_simp [hy']
        ring
    rw [hpre]
    have hT : IsOpen T := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
    have hg : ContinuousOn g T := by
      refine ContinuousOn.prodMk ?_ continuous_snd.continuousOn
      refine continuous_fst.continuousOn.add ?_
      exact continuousOn_const.div (continuous_subtypeVal.comp continuous_snd).continuousOn
        fun p hp ↦ (hp : 0 < (p.2 : ℝ)).ne'
    exact hg.isOpen_inter_preimage hT hU

private theorem isOpenEmbedding_chart (a : ℝ) : Topology.IsOpenEmbedding (chart a) := by
  refine ⟨⟨⟨?_⟩, chart_injective a⟩, ?_⟩
  · ext U
    constructor
    · intro hU
      exact ⟨chart a '' U, isOpenMap_chart a U hU, Set.preimage_image_eq U (chart_injective a)⟩
    · rintro ⟨V, hV, rfl⟩
      exact hV a
  · rw [← Set.image_univ]
    exact isOpenMap_chart a Set.univ isOpen_univ

private theorem mem_range_chart_upper (a x y : ℝ) (hy : 0 < y) :
    PruferHalf.upper x y hy = chart a ((x - a) / y, ⟨y, hy.le⟩) := by
  simp only [chart, dite_eq_left hy]
  congr 1
  field_simp [hy.ne']
  ring

private theorem exists_chart_eq (p : PruferHalf) :
    ∃ (a : ℝ) (q : ℝ × Set.Ici (0 : ℝ)), chart a q = p := by
  cases p with
  | upper x y hy => exact ⟨0, ((x - 0) / y, ⟨y, hy.le⟩), (mem_range_chart_upper 0 x y hy).symm⟩
  | bdy a u =>
    refine ⟨a, (u, ⟨0, le_rfl⟩), ?_⟩
    simp [chart]

/-- `PruferHalf` is first countable, being covered by open embeddings of `ℝ × [0, ∞)`. -/
theorem firstCountableTopology : FirstCountableTopology PruferHalf := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨a, q, rfl⟩ := exists_chart_eq p
  rw [← (isOpenEmbedding_chart a).map_nhds_eq q]
  infer_instance

/-- `PruferHalf` is weakly locally compact, being covered by open embeddings of `ℝ × [0, ∞)`. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace PruferHalf := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨a, q, rfl⟩ := exists_chart_eq p
  have : WeaklyLocallyCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.weaklyLocallyCompactSpace
  obtain ⟨K, hK, hKq⟩ := exists_compact_mem_nhds q
  exact ⟨chart a '' K, hK.image (continuous_chart a),
    (isOpenEmbedding_chart a).isOpenMap.image_mem_nhds hKq⟩

/-- `PruferHalf` is locally connected, being covered by open embeddings of `ℝ × [0, ∞)`. -/
theorem locallyConnectedSpace : LocallyConnectedSpace PruferHalf := by
  have : LocallyConnectedSpace (Set.Ici (0 : ℝ)) := by
    refine ⟨fun y ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩
    · rw [nhds_induced] at hU
      obtain ⟨W, hW, hWU⟩ := hU
      obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 hW
      let V : Set (Set.Ici (0 : ℝ)) :=
        (Subtype.val : Set.Ici (0 : ℝ) → ℝ) ⁻¹' Metric.ball (y : ℝ) r
      have hVo : IsOpen V := Metric.isOpen_ball.preimage continuous_subtypeVal
      have hyV : y ∈ V := Metric.mem_ball_self hr
      have hVc : IsConnected V := by
        refine ⟨⟨y, hyV⟩, ?_⟩
        have himg : (Subtype.val : Set.Ici (0 : ℝ) → ℝ) '' V =
            Set.Ici (0 : ℝ) ∩ Metric.ball (y : ℝ) r := by
          ext z
          simp only [V, Set.mem_image, Set.mem_preimage, Set.mem_inter_iff]
          exact ⟨fun ⟨w, hw, hwz⟩ ↦ hwz ▸ ⟨w.property, hw⟩, fun ⟨hz, hzb⟩ ↦ ⟨⟨z, hz⟩, hzb, rfl⟩⟩
        have hconv : Convex ℝ (Set.Ici (0 : ℝ) ∩ Metric.ball (y : ℝ) r) :=
          (convex_Ici (0 : ℝ)).inter (convex_ball (y : ℝ) r)
        have hpre : IsPreconnected ((Subtype.val : Set.Ici (0 : ℝ) → ℝ) '' V) :=
          himg ▸ hconv.isPreconnected
        exact Topology.IsInducing.subtypeVal.isPreconnected_image.1 hpre
      exact ⟨V, ⟨hVo, hyV, hVc⟩, fun z hz ↦ hWU (hball hz)⟩
    · rintro ⟨V, ⟨hVo, hyV, _⟩, hVU⟩
      exact Filter.mem_of_superset (hVo.mem_nhds hyV) hVU
  refine ⟨fun p ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩
  · obtain ⟨a, q, rfl⟩ := exists_chart_eq p
    have hpre : chart a ⁻¹' U ∈ nhds q := (continuous_chart a).continuousAt hU
    obtain ⟨V, ⟨hVo, hqV, hVc⟩, hVU⟩ :=
      (LocallyConnectedSpace.open_connected_basis q).mem_iff.1 hpre
    refine ⟨chart a '' V,
      ⟨isOpenMap_chart a V hVo, ⟨q, hqV, rfl⟩,
        hVc.image (chart a) (continuous_chart a).continuousOn⟩,
      Set.image_subset_iff.2 hVU⟩
  · rintro ⟨V, ⟨hVo, hpV, _⟩, hVU⟩
    exact Filter.mem_of_superset (hVo.mem_nhds hpV) hVU

private theorem denseRange_chart_zero : DenseRange (chart 0) := by
  rw [denseRange_iff_closure_range]
  ext p
  simp only [Set.mem_univ, iff_true, mem_closure_iff]
  intro V hVo hpV
  cases p with
  | upper x y hy =>
    exact ⟨.upper x y hy, hpV, ((x - 0) / y, ⟨y, hy.le⟩), (mem_range_chart_upper 0 x y hy).symm⟩
  | bdy a u =>
    have hpre : IsOpen (chart a ⁻¹' V) := hVo a
    have hmem : (u, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ))) ∈ chart a ⁻¹' V := by
      simpa [chart] using hpV
    have hnhds : chart a ⁻¹' V ∈ nhds (u, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ))) := hpre.mem_nhds hmem
    rw [nhds_prod_eq] at hnhds
    obtain ⟨U₁, hU₁, U₂, hU₂, hsub⟩ := Filter.mem_prod_iff.1 hnhds
    rw [nhds_induced] at hU₂
    obtain ⟨W, hW, hWU₂⟩ := hU₂
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hW
    let y : Set.Ici (0 : ℝ) := ⟨ε / 2, by change (0 : ℝ) ≤ ε / 2; linarith⟩
    have hypos : 0 < (y : ℝ) := by dsimp [y]; linarith
    have hyU₂ : y ∈ U₂ := hWU₂ (hball (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hypos]
      dsimp [y]; linarith))
    have hpt : chart a (u, y) ∈ V := hsub ⟨mem_of_mem_nhds hU₁, hyU₂⟩
    have hchart : chart a (u, y) = .upper (a + u * (y : ℝ)) (y : ℝ) hypos := by
      simp [chart, dite_eq_left hypos]
    refine ⟨chart a (u, y), hpt, ?_⟩
    rw [hchart, mem_range_chart_upper 0]
    exact ⟨_, rfl⟩

/-- `PruferHalf` is connected, as the image of `chart 0` is connected and dense. -/
theorem preconnectedSpace : PreconnectedSpace PruferHalf := by
  have : PreconnectedSpace (Set.Ici (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ici
  exact denseRange_chart_zero.preconnectedSpace (continuous_chart 0)

/-- `PruferHalf` is separable, as `chart 0` has dense range from the separable space
`ℝ × [0, ∞)`. -/
theorem separableSpace : TopologicalSpace.SeparableSpace PruferHalf :=
  denseRange_chart_zero.separableSpace (continuous_chart 0)

/-- `PruferHalf` is Hausdorff. -/
theorem t2Space : T2Space PruferHalf := by
  have hsepChart : ∀ (a : ℝ) (q₁ q₂ : ℝ × Set.Ici (0 : ℝ)), q₁ ≠ q₂ →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ chart a q₁ ∈ U ∧ chart a q₂ ∈ V ∧ Disjoint U V := by
    intro a q₁ q₂ hne
    obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hne
    exact ⟨chart a '' U, chart a '' V, isOpenMap_chart a U hUo, isOpenMap_chart a V hVo,
      ⟨q₁, h1, rfl⟩, ⟨q₂, h2, rfl⟩, Set.disjoint_image_of_injective (chart_injective a) hdisj⟩
  refine ⟨fun p₁ p₂ hne ↦ ?_⟩
  cases p₁ with
  | upper x₁ y₁ hy₁ =>
    cases p₂ with
    | upper x₂ y₂ hy₂ =>
      rw [mem_range_chart_upper 0 x₁ y₁ hy₁, mem_range_chart_upper 0 x₂ y₂ hy₂] at hne ⊢
      exact hsepChart 0 _ _ fun h ↦ hne (congrArg (chart 0) h)
    | bdy a u =>
      have h1 := mem_range_chart_upper a x₁ y₁ hy₁
      have h2 : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by simp [chart]
      rw [h1, h2] at hne ⊢
      exact hsepChart a _ _ fun h ↦ hne (congrArg (chart a) h)
  | bdy a u =>
    cases p₂ with
    | upper x₂ y₂ hy₂ =>
      have h1 : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by simp [chart]
      have h2 := mem_range_chart_upper a x₂ y₂ hy₂
      rw [h1, h2] at hne ⊢
      exact hsepChart a _ _ fun h ↦ hne (congrArg (chart a) h)
    | bdy b v =>
      by_cases hab : a = b
      · subst hab
        have h1 : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by simp [chart]
        have h2 : PruferHalf.bdy a v = chart a (v, ⟨0, le_rfl⟩) := by simp [chart]
        rw [h1, h2] at hne ⊢
        exact hsepChart a _ _ fun h ↦ hne (congrArg (chart a) h)
      · let δ : ℝ := |a - b|
        have hδ : 0 < δ := abs_pos.2 (sub_ne_zero.2 hab)
        let M : ℝ := max |u| |v| + 1
        have hM : 0 < M := by positivity
        let ε : ℝ := δ / (3 * M)
        have hε : 0 < ε := by positivity
        let U₀ : Set (ℝ × Set.Ici (0 : ℝ)) :=
          Set.Ioo (u - 1) (u + 1) ×ˢ {y : Set.Ici (0 : ℝ) | (y : ℝ) < ε}
        let V₀ : Set (ℝ × Set.Ici (0 : ℝ)) :=
          Set.Ioo (v - 1) (v + 1) ×ˢ {y : Set.Ici (0 : ℝ) | (y : ℝ) < ε}
        have hU₀ : IsOpen U₀ :=
          isOpen_Ioo.prod (isOpen_lt continuous_subtypeVal continuous_const)
        have hV₀ : IsOpen V₀ :=
          isOpen_Ioo.prod (isOpen_lt continuous_subtypeVal continuous_const)
        refine ⟨chart a '' U₀, chart b '' V₀, isOpenMap_chart a U₀ hU₀, isOpenMap_chart b V₀ hV₀,
          ⟨(u, ⟨0, le_rfl⟩), ⟨⟨by linarith, by linarith⟩, hε⟩, by simp [chart]⟩,
          ⟨(v, ⟨0, le_rfl⟩), ⟨⟨by linarith, by linarith⟩, hε⟩, by simp [chart]⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro z ⟨p, ⟨⟨hp1l, hp1r⟩, hp2⟩, rfl⟩ ⟨q, ⟨⟨hq1l, hq1r⟩, hq2⟩, hqp⟩
        by_cases hp : 0 < (p.2 : ℝ) <;> by_cases hq : 0 < (q.2 : ℝ)
        · simp only [chart, dite_eq_left hp, dite_eq_left hq] at hqp
          injection hqp with hx hy
          have hsub : a - b = (q.1 - p.1) * (p.2 : ℝ) := by rw [hy] at hx; linarith
          have hp1M : |p.1| ≤ M := by
            have : |p.1| ≤ |u| + 1 :=
              abs_le.2 ⟨by linarith [neg_abs_le u], by linarith [le_abs_self u]⟩
            exact this.trans (by linarith [le_max_left |u| |v|])
          have hq1M : |q.1| ≤ M := by
            have : |q.1| ≤ |v| + 1 :=
              abs_le.2 ⟨by linarith [neg_abs_le v], by linarith [le_abs_self v]⟩
            exact this.trans (by linarith [le_max_right |u| |v|])
          have hqpM : |q.1 - p.1| ≤ 2 * M := by
            calc |q.1 - p.1| ≤ |q.1| + |p.1| := abs_sub _ _
              _ ≤ M + M := add_le_add hq1M hp1M
              _ = 2 * M := by ring
          have hlt : δ < δ := by
            calc δ = |a - b| := rfl
              _ = |(q.1 - p.1) * (p.2 : ℝ)| := by rw [hsub]
              _ = |q.1 - p.1| * (p.2 : ℝ) := by rw [abs_mul, abs_of_pos hp]
              _ ≤ (2 * M) * (p.2 : ℝ) := mul_le_mul_of_nonneg_right hqpM hp.le
              _ < (2 * M) * ε := mul_lt_mul_of_pos_left hp2 (by positivity)
              _ = (2 / 3) * δ := by dsimp [ε]; field_simp [hM.ne']
              _ < δ := by linarith
          exact lt_irrefl _ hlt
        · simp only [chart, dite_eq_left hp, dite_eq_right hq] at hqp
          cases hqp
        · simp only [chart, dite_eq_right hp, dite_eq_left hq] at hqp
          cases hqp
        · simp only [chart, dite_eq_right hp, dite_eq_right hq] at hqp
          injection hqp with hab' _
          exact hab hab'.symm

/-- `PruferHalf` is regular, being Hausdorff and weakly locally compact. -/
theorem regularSpace : RegularSpace PruferHalf := by
  have : T2Space PruferHalf := t2Space
  have : WeaklyLocallyCompactSpace PruferHalf := weaklyLocallyCompactSpace
  infer_instance

/-- `PruferHalf` is not normal: it is separable and contains `{bdy a 0 | a : ℝ}` as a closed
discrete subset of cardinality `𝔠`, contradicting Jones's lemma. -/
theorem not_normalSpace : ¬NormalSpace PruferHalf := by
  have : TopologicalSpace.SeparableSpace PruferHalf := separableSpace
  let D : Set PruferHalf := Set.range fun a : ℝ ↦ PruferHalf.bdy a 0
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff]
    intro b
    have hpre : chart b ⁻¹' Dᶜ = ({(0, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ)))} : Set _)ᶜ := by
      ext p
      simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff, D, Set.mem_range]
      constructor
      · intro h hp
        apply h
        refine ⟨b, ?_⟩
        rw [hp]
        simp [chart]
      · rintro h ⟨a, ha⟩
        apply h
        by_cases hp : 0 < (p.2 : ℝ)
        · simp only [chart, dite_eq_left hp] at ha
          cases ha
        · simp only [chart, dite_eq_right hp] at ha
          injection ha with _ hu
          exact Prod.ext hu.symm (Subtype.ext (le_antisymm (not_lt.1 hp) p.2.property))
    rw [hpre]
    exact isClosed_singleton.isOpen_compl
  have hDdisc : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, a, rfl⟩
    have hU : IsOpen (Set.range (chart a)) := (isOpenEmbedding_chart a).isOpen_range
    have heq : ({⟨PruferHalf.bdy a 0, ⟨a, rfl⟩⟩} : Set D) =
        (Subtype.val : D → PruferHalf) ⁻¹' Set.range (chart a) := by
      ext ⟨_, b, rfl⟩
      simp only [Set.mem_singleton_iff, Set.mem_preimage, Set.mem_range]
      constructor
      · intro h
        have h' : PruferHalf.bdy b 0 = PruferHalf.bdy a 0 := congrArg Subtype.val h
        injection h' with hab _
        subst hab
        exact ⟨(0, ⟨0, le_rfl⟩), by simp [chart]⟩
      · rintro ⟨p, hp⟩
        by_cases hpos : 0 < (p.2 : ℝ)
        · simp only [chart, dite_eq_left hpos] at hp
          cases hp
        · simp only [chart, dite_eq_right hpos] at hp
          injection hp with hab _
          exact Subtype.ext (by rw [hab])
    rw [heq]
    exact hU.preimage continuous_subtypeVal
  have hDcard : Cardinal.continuum ≤ Cardinal.mk D := by
    have hinj : Function.Injective (fun a : ℝ ↦ PruferHalf.bdy a 0) := fun _ _ h ↦ by
      injection h
    rw [Cardinal.mk_range_eq _ hinj, Cardinal.mk_real]
  exact not_normalSpace_of_exists_closed_discrete_continuum_le ⟨D, hDclosed, hDdisc, hDcard⟩

end PruferHalf

end TopologyByExample.OpenProblems.Solutions.Sweep30E1
