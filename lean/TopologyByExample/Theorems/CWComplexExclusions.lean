/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Core exclusion theorems for connected CW-complexes

This file proves the foundational exclusion and structural theorems for the connected CW-complexes
study, spanning four interacting areas:

1. **Homotopy, fundamental group, H-spaces, and covering spaces:**
   * `contractible_simplyConnected`, `contractible_aspherical`, `contractible_acyclic`,
     `contractible_rationallyAcyclic`.
   * `simplyConnected_abelianFundamentalGroup`, `simplyConnected_finiteFundamentalGroup`,
     `simplyConnected_finitelyGeneratedFundamentalGroup`,
     `simplyConnected_torsionFreeFundamentalGroup`.
   * `finiteFundamentalGroup_finitelyGeneratedFundamentalGroup`,
     `pathConnected_finite_torsionFree_simplyConnected`.
   * `admitsTopologicalGroupStructure_admitsHSpaceStructure`,
     `admitsHSpaceStructure_abelianFundamentalGroup` (Eckmann–Hilton),
     `admitsHSpaceStructure_nonempty`.
   * `coveringHomotopyGroupEquiv` and `isCoveringMap_aspherical_of_aspherical`.
2. **Singular homology and Euler characteristic:**
   * `acyclic_trivialFirstHomology`, `acyclic_torsionFreeHomology`,
     `acyclic_finitelyGeneratedHomology`, `acyclic_rationallyAcyclic` (via clearing denominators
     in rational singular chains).
   * `rationallyAcyclic_not_eulerCharacteristicZero`, `acyclic_connected`,
     `rationallyAcyclic_connected`.
   * Complete subsingleton collapses (`empty-space` vs `one-point-space`).
3. **Point-set CW-complex theory:**
   * `cw_t2`, `cw_locallyPathConnected`, `cw_locallyConnected`, `cw_connected_pathPreconnected`.
   * `cw_isCompact_finite_openCells`, `cw_compact_finiteCells`, `cw_compact_locallyCompact`,
     `cw_compact_separable`, `cw_compact_finiteDimensional`.
   * `cw_locallyCompact_compactOpenHomeoGroup` (via Arens's theorem),
     `cw_connected_locallyCompact_separable`,
     `cw_connected_locallyCompact_noncompact_not_fixedPointProperty` (via Polish spaces).
4. **Top-cell openness, rigidity, and homogeneity:**
   * `cw_coveringDimLe_isEmpty_cell_gt` (via Brouwer covering dimension of cubes),
     `cw_openCell_isOpen_of_maxDim`.
   * `cw_connected_finiteDimensional_not_subsingleton_not_rigid`.
   * `cw_finiteDimensional_homogeneous_locallyCompact`,
     `cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology Metric
open scoped unitInterval HSpaces

namespace TopologyByExample.CWComplexes

universe u v

section CWPointSet

variable {X : Type u} [TopologicalSpace X]

/-! ### Part 4: Finite-dimensionality, top-cell openness, rigidity, and homogeneity -/

/-- The closed `n`-cube `Fin n → unitInterval` has finite covering dimension (`CoveringDimLe _ (2 ^
n)`
or `≤ (2 ^ n) - 1`; we prove a clean inductive bound using the tube lemma). -/
theorem coveringDimLe_prod_compact {A : Type u} {B : Type v}
    [TopologicalSpace A] [TopologicalSpace B] [CompactSpace A] [CompactSpace B]
    {d₁ d₂ : ℕ} (hA : CoveringDimLe A d₁) (hB : CoveringDimLe B d₂) :
    CoveringDimLe (A × B) ((d₁ + 1) * (d₂ + 1)) := by
  intro m U hUo hUcov
  -- Refine `U` by open boxes `V_a × W_b` using compactness of `A × B`.
  have hbox : ∀ p : A × B, ∃ i : Fin m, ∃ V : Set A, ∃ W : Set B,
      IsOpen V ∧ IsOpen W ∧ p.1 ∈ V ∧ p.2 ∈ W ∧ V ×ˢ W ⊆ U i := by
    intro p
    have hp : p ∈ ⋃ i, U i := by rw [hUcov]; exact Set.mem_univ p
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hp
    obtain ⟨V, W, hVo, hWo, hpV, hpW, hVW⟩ := isOpen_prod_iff.mp (hUo i) p.1 p.2 hi
    exact ⟨i, V, W, hVo, hWo, hpV, hpW, hVW⟩
  -- For each `a : A`, cover `{a} × B` by finitely many boxes, obtaining an open neighbourhood `G a`
  -- of `a` and a finite open cover `W_a` of `B` such that each `G a × W_a k` sits in some `U i`.
  have hslice : ∀ a : A, ∃ G : Set A, IsOpen G ∧ a ∈ G ∧
      ∃ r : ℕ, ∃ W : Fin r → Set B, ∃ idx : Fin r → Fin m,
        (∀ k, IsOpen (W k)) ∧ (⋃ k, W k) = Set.univ ∧ ∀ k, G ×ˢ W k ⊆ U (idx k) := by
    intro a
    choose idx V W hVo hWo haV hbW hVW using fun b : B ↦ hbox (a, b)
    obtain ⟨t, ht⟩ :=
      isCompact_univ.elim_finite_subcover W hWo (fun b _ ↦ Set.mem_iUnion.mpr ⟨b, hbW b⟩)
    classical
    let e := t.equivFin
    refine ⟨⋂ b ∈ t, V b, isOpen_biInter_finset fun b _ ↦ hVo b,
      Set.mem_iInter₂.mpr fun b _ ↦ haV b, t.card, fun k ↦ W (e.symm k).val,
      fun k ↦ idx (e.symm k).val, fun k ↦ hWo _, ?_, fun k ↦ ?_⟩
    · ext b
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      have hb := ht (Set.mem_univ b)
      simp only [Set.mem_iUnion, exists_prop] at hb
      obtain ⟨b', hb't, hbb'⟩ := hb
      exact ⟨e ⟨b', hb't⟩, by simpa only [Equiv.symm_apply_apply] using hbb'⟩
    · refine Set.prod_mono ?_ Subset.rfl |>.trans (hVW (e.symm k).val)
      exact Set.biInter_subset_of_mem (e.symm k).property
  choose G hGo haG r W idx hWo hWcov hGW using hslice
  obtain ⟨s, hs⟩ :=
    isCompact_univ.elim_finite_subcover G hGo (fun a _ ↦ Set.mem_iUnion.mpr ⟨a, haG a⟩)
  classical
  let eA := s.equivFin
  let GA : Fin s.card → Set A := fun j ↦ G (eA.symm j).val
  have hGAcov : (⋃ j, GA j) = Set.univ := by
    ext a
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    have ha := hs (Set.mem_univ a)
    simp only [Set.mem_iUnion, exists_prop] at ha
    obtain ⟨a', ha's, haa'⟩ := ha
    exact ⟨eA ⟨a', ha's⟩, by simpa only [Equiv.symm_apply_apply, GA] using haa'⟩
  -- Shrink `GA` to order `≤ d₁ + 1` on `A`, and for each `j`, shrink `W` to order `≤ d₂ + 1` on
  -- `B`.
  obtain ⟨GA', hGA'o, hGA'sub, hGA'cov, hGA'ord⟩ := hA s.card GA (fun j ↦ hGo _) hGAcov
  have hWshr : ∀ j : Fin s.card, ∃ W' : Fin (r (eA.symm j).val) → Set B,
      (∀ k, IsOpen (W' k)) ∧ (∀ k, W' k ⊆ W (eA.symm j).val k) ∧
      (⋃ k, W' k) = Set.univ ∧ ∀ b : B, {k | b ∈ W' k}.ncard ≤ d₂ + 1 :=
    fun j ↦ hB (r (eA.symm j).val) (W (eA.symm j).val) (hWo _) (hWcov _)
  choose W' hW'o hW'sub hW'cov hW'ord using hWshr
  -- Collect the boxes `GA' j ×ˢ W' j k` into `U i` according to `idx`.
  let V : Fin m → Set (A × B) := fun i ↦
    ⋃ (j : Fin s.card), ⋃ (k : Fin (r (eA.symm j).val)),
      if idx (eA.symm j).val k = i then GA' j ×ˢ W' j k else ∅
  refine ⟨V, fun i ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun k ↦ by
      split_ifs
      · exact (hGA'o j).prod (hW'o j k)
      · exact isOpen_empty,
    fun i ↦ iUnion_subset fun j ↦ iUnion_subset fun k ↦ by
      split_ifs with h
      · subst h
        exact (Set.prod_mono (hGA'sub j) (hW'sub j k)).trans (hGW (eA.symm j).val k)
      · exact empty_subset _,
    ?_, ?_⟩
  · ext ⟨a, b⟩
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    have ha : a ∈ ⋃ j, GA' j := by rw [hGA'cov]; exact Set.mem_univ a
    obtain ⟨j, haj⟩ := Set.mem_iUnion.mp ha
    have hb : b ∈ ⋃ k, W' j k := by rw [hW'cov j]; exact Set.mem_univ b
    obtain ⟨k, hbk⟩ := Set.mem_iUnion.mp hb
    exact ⟨idx (eA.symm j).val k, Set.mem_iUnion.mpr ⟨j, Set.mem_iUnion.mpr ⟨k, by simp [haj,
      hbk]⟩⟩⟩
  · intro ⟨a, b⟩
    let S : Set (Σ j : Fin s.card, Fin (r (eA.symm j).val)) :=
      {jk | a ∈ GA' jk.1 ∧ b ∈ W' jk.1 jk.2}
    have hsub : {i : Fin m | (a, b) ∈ V i} ⊆ (fun jk : Σ j, Fin (r (eA.symm j).val) ↦
        idx (eA.symm jk.1).val jk.2) '' S := by
      intro i hi
      simp only [Set.mem_ofPred_eq, V, Set.mem_iUnion] at hi
      obtain ⟨j, k, hjk⟩ := hi
      split_ifs at hjk with h
      · exact ⟨⟨j, k⟩, hjk, h⟩
      · exact False.elim hjk
    have hScard : S.ncard ≤ (d₁ + 1) * (d₂ + 1) := by
      have hSfin : S.Finite := Set.toFinite S
      let Aset : Finset (Fin s.card) := Finset.univ.filter fun j ↦ a ∈ GA' j
      let Bset (j : Fin s.card) : Finset (Fin (r (eA.symm j).val)) :=
        Finset.univ.filter fun k ↦ b ∈ W' j k
      have hAcard : Aset.card ≤ d₁ + 1 := by
        simpa only [ncard_eq_toFinset_card', toFinset_ofPred] using hGA'ord a
      have hBcard : ∀ j, (Bset j).card ≤ d₂ + 1 := fun j ↦ by
        simpa only [ncard_eq_toFinset_card', toFinset_ofPred, Bset] using hW'ord j b
      have hSeq : hSfin.toFinset = Aset.sigma Bset := by
        ext ⟨j, k⟩
        simp only [Finite.toFinset_ofPred, Finset.mem_filter, Finset.mem_univ, true_and,
            Finset.mem_sigma, S, Aset, Bset]
      rw [Set.ncard_eq_toFinset_card _ hSfin, hSeq, Finset.card_sigma]
      calc ∑ j ∈ Aset, (Bset j).card
          ≤ ∑ _j ∈ Aset, (d₂ + 1) := Finset.sum_le_sum fun j _ ↦ hBcard j
        _ = Aset.card * (d₂ + 1) := by simp only [Finset.sum_const, Nat.nsmul_eq_mul]
        _ ≤ (d₁ + 1) * (d₂ + 1) := Nat.mul_le_mul_right _ hAcard
    exact ((Set.ncard_le_ncard hsub ((Set.toFinite S).image _)).trans
      (Set.ncard_image_le (Set.toFinite S))).trans (hScard.trans (Nat.le_succ _))

/-- Every finite cube `Fin n → unitInterval` has finite covering dimension. -/
theorem finiteDimensional_fin_unitInterval (n : ℕ) :
    FiniteDimensionalSpace (Fin n → unitInterval) := by
  induction n with
  | zero =>
    have : Subsingleton (Fin 0 → unitInterval) := inferInstance
    exact PolishSpaces.finiteDimensional_of_subsingleton
  | succ n ih =>
    obtain ⟨d, hd⟩ := ih.out
    have hI : CoveringDimLe unitInterval 1 :=
      (Homeomorph.dimAtMostOneSpace_iff (Homeomorph.refl unitInterval)).mp
        PolishSpaces.unitInterval_dimAtMostOne |>.out
    have hprod := coveringDimLe_prod_compact hI hd
    let e : (Fin (n + 1) → unitInterval) ≃ₜ unitInterval × (Fin n → unitInterval) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cases p.1 p.2
        left_inv := fun f ↦ by ext i; refine Fin.cases rfl (fun _ ↦ rfl) i
        right_inv := fun ⟨a, g⟩ ↦ by ext <;> rfl
        continuous_toFun := (continuous_apply 0).prodMk
          (continuous_pi fun i ↦ continuous_apply i.succ)
        continuous_invFun := continuous_pi fun i ↦ by
          refine Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i }
    exact ⟨_, Homeomorph.coveringDimLe_of_homeomorph e.symm hprod⟩

/-- Every closed ball `Metric.closedBall (0 : Fin n → ℝ) 1` has finite covering dimension. -/
theorem finiteDimensional_closedBall_fin (n : ℕ) :
    FiniteDimensionalSpace (Metric.closedBall (0 : Fin n → ℝ) 1) := by
  -- `closedBall (0 : Fin n → ℝ) 1` (max norm) is homeomorphic to `Fin n → unitInterval`.
  let e : (Fin n → unitInterval) ≃ₜ Metric.closedBall (0 : Fin n → ℝ) 1 :=
    { toFun := fun f ↦ ⟨fun i ↦ 2 * (f i : ℝ) - 1, by
        rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
        intro i
        rw [Real.norm_eq_abs, abs_le]
        constructor <;> linarith [(f i).property.1, (f i).property.2]⟩
      invFun := fun x i ↦ ⟨(x.val i + 1) / 2, by
        have hx0 : ‖x.val‖ ≤ 1 := by
          have := x.property
          rwa [Metric.mem_closedBall, dist_zero_right] at this
        have hx := (pi_norm_le_iff_of_nonneg zero_le_one).mp hx0 i
        rw [Real.norm_eq_abs, abs_le] at hx
        constructor <;> linarith⟩
      left_inv := fun f ↦ by ext i; dsimp only; ring
      right_inv := fun x ↦ by ext i; dsimp only; ring
      continuous_toFun := Continuous.subtype_mk
        (continuous_pi fun i ↦
          (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply i))).sub
            continuous_const)
        (fun f ↦ by
          rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
          intro i
          rw [Real.norm_eq_abs, abs_le]
          dsimp only [Pi.sub_apply, Pi.mul_apply, Function.comp_apply]
          constructor <;> linarith [(f i).property.1, (f i).property.2])
      continuous_invFun := continuous_pi fun i ↦ Continuous.subtype_mk
        (((continuous_apply i).comp continuous_subtypeVal |>.add continuous_const).div_const 2)
        (fun x ↦ by
          have hx0 : ‖x.val‖ ≤ 1 := by
            have := x.property
            rwa [Metric.mem_closedBall, dist_zero_right] at this
          have hx := (pi_norm_le_iff_of_nonneg zero_le_one).mp hx0 i
          rw [Real.norm_eq_abs, abs_le] at hx
          dsimp only [Pi.add_apply, Function.comp_apply]
          constructor <;> linarith) }
  exact (Homeomorph.finiteDimensionalSpace_iff e).mp
    (finiteDimensional_fin_unitInterval n)

/-- **Swelling lemma in a normal space:** given a finite family of closed sets `F i ⊆ U i`
(with `U i` open) of order `≤ k`, there exist open sets `V i` with `F i ⊆ V i ⊆ U i` having the
exact same order `≤ k`. -/
theorem normal_open_swelling [NormalSpace X] {m k : ℕ}
    (F U : Fin m → Set X) (hFc : ∀ i, IsClosed (F i)) (hUo : ∀ i, IsOpen (U i))
    (hFU : ∀ i, F i ⊆ U i) (hord : ∀ x : X, {i : Fin m | x ∈ F i}.ncard ≤ k) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, F i ⊆ V i) ∧ (∀ i, V i ⊆ U i) ∧
      ∀ x : X, {i : Fin m | x ∈ V i}.ncard ≤ k := by
  classical
  -- Inductively expand `F 0, F 1, ..., F (m - 1)` one by one while keeping the nerve bound.
  have hstep : ∀ (t : ℕ) (ht : t ≤ m),
      ∃ G : Fin m → Set X,
        (∀ i : Fin m, i.val < t → IsOpen (G i)) ∧
        (∀ i : Fin m, t ≤ i.val → G i = F i) ∧
        (∀ i : Fin m, F i ⊆ G i) ∧
        (∀ i : Fin m, G i ⊆ U i) ∧
        (∀ x : X, {i : Fin m | x ∈ closure (G i)}.ncard ≤ k) := by
    intro t ht
    induction t with
    | zero =>
      refine ⟨F, fun i hi ↦ False.elim (Nat.not_lt_zero _ hi), fun _ _ ↦ rfl,
        fun _ ↦ Subset.rfl, hFU, fun x ↦ ?_⟩
      convert hord x using 2
      ext i; simp only [Set.mem_ofPred_eq, (hFc i).closure_eq]
    | succ t ih =>
      obtain ⟨G, hGo, hGF, hFG, hGU, hGord⟩ := ih (Nat.le_of_succ_le ht)
      let i₀ : Fin m := ⟨t, ht⟩
      -- Closed bad set `B`: union of all intersections of `k` closures of `G j` (`j ≠ i₀`)
      -- that are disjoint from `F i₀`. Wait: even simpler! Every point `x ∈ F i₀` lies in at most
      -- `k - 1` sets `closure (G j)` with `j ≠ i₀`! So `B = ⋃ (S : Finset (Fin m))` with
      -- `i₀ ∉ S`, `S.card = k`, `⋂ j ∈ S, closure (G j)` is CLOSED and DISJOINT from `F i₀`!
      let badFinsets : Finset (Finset (Fin m)) :=
        Finset.univ.filter fun S ↦ i₀ ∉ S ∧ S.card = k
      let B : Set X := ⋃ S ∈ badFinsets, ⋂ j ∈ S, closure (G j)
      have hBc : IsClosed B :=
        isClosed_biUnion_finset fun S _ ↦ isClosed_biInter fun _ _ ↦ isClosed_closure
      have hFB : Disjoint (F i₀) B := by
        rw [Set.disjoint_left]
        intro x hxF hxB
        simp only [B, Set.mem_iUnion, Set.mem_iInter, exists_prop] at hxB
        obtain ⟨S, hSmem, hxS⟩ := hxB
        simp only [badFinsets, Finset.mem_filter, Finset.mem_univ, true_and] at hSmem
        have hsub : ((insert i₀ S : Finset (Fin m)) : Set (Fin m)) ⊆
            {j : Fin m | x ∈ closure (G j)} := by
          intro j hj
          simp only [Finset.mem_coe, Finset.mem_insert] at hj
          rcases hj with rfl | hjS
          · exact subset_closure (hFG i₀ hxF)
          · exact hxS j hjS
        have hle := (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hGord x)
        rw [Set.ncard_coe_finset, Finset.card_insert_of_notMem hSmem.1, hSmem.2] at hle
        omega
      -- By normality, separate closed `F i₀` from closed `B ∪ (U i₀)ᶜ`!
      have hdisj : Disjoint (F i₀) (B ∪ (U i₀)ᶜ) :=
        disjoint_union_right.mpr ⟨hFB, Set.disjoint_compl_right_iff_subset.mpr (hFU i₀)⟩
      obtain ⟨V₀, W₀, hV₀o, hW₀o, hFV₀, hBW₀, hV₀W₀⟩ :=
        normal_separation (hFc i₀) (hBc.union (hUo i₀).isClosed_compl) hdisj
      have hclV₀_disj : Disjoint (closure V₀) (B ∪ (U i₀)ᶜ) :=
        Set.disjoint_left.mpr fun x hxcl hxBU ↦
          (Set.disjoint_left.mp hV₀W₀) (mem_closure_iff.mp hxcl W₀ hW₀o
            (hBW₀ hxBU) |>.choose_spec.2)
            (mem_closure_iff.mp hxcl W₀ hW₀o (hBW₀ hxBU) |>.choose_spec.1)
      let G' : Fin m → Set X := Function.update G i₀ V₀
      refine ⟨G', fun i hi ↦ ?_, fun i hi ↦ ?_, fun i ↦ ?_, fun i ↦ ?_, fun x ↦ ?_⟩
      · by_cases hEq : i = i₀
        · subst hEq; simp [G', hV₀o]
        · have hlt : i.val < t := lt_of_le_of_ne (Nat.lt_succ_iff.mp hi) (fun h ↦ hEq (Fin.ext h))
          simpa [G', hEq] using hGo i hlt
      · have hne : i ≠ i₀ := fun h ↦ by subst h; dsimp only [i₀] at hi; omega
        simpa [G', hne] using hGF i (Nat.le_of_succ_le hi)
      · by_cases hEq : i = i₀
        · subst hEq; simpa [G'] using hFV₀
        · simpa [G', hEq] using hFG i
      · by_cases hEq : i = i₀
        · subst hEq
          simp only [G', Function.update_self]
          exact fun x hx ↦ by
            by_contra hnot
            exact Set.disjoint_left.mp hclV₀_disj (subset_closure hx) (Or.inr hnot)
        · simpa [G', hEq] using hGU i
      · by_cases hxV : x ∈ closure V₀
        · -- If `x ∈ closure V₀`, then `x ∉ B`, so `x` lies in at most `k - 1` sets `closure (G j)`
          -- for `j ≠ i₀`!
          have hxnotB : x ∉ B := fun hxB ↦ Set.disjoint_left.mp hclV₀_disj hxV (Or.inl hxB)
          let T : Finset (Fin m) := Finset.univ.filter fun j ↦ j ≠ i₀ ∧ x ∈ closure (G j)
          have hTlt : T.card < k := by
            by_contra hge
            obtain ⟨S, hST, hScard⟩ := Finset.exists_subset_card_eq (not_lt.mp hge)
            have hi₀notS : i₀ ∉ S := fun hiS ↦ ((Finset.mem_filter.mp (hST hiS)).2.1) rfl
            have hxS : ∀ j ∈ S, x ∈ closure (G j) := fun j hj ↦
              (Finset.mem_filter.mp (hST hj)).2.2
            exact hxnotB (Set.mem_biUnion (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi₀notS,
              hScard⟩)
              (Set.mem_iInter₂.mpr hxS))
          have hsub : {j : Fin m | x ∈ closure (G' j)} ⊆ ((insert i₀ T : Finset (Fin m)) : Set
            (Fin m)) := by
            intro j hj
            simp only [Finset.mem_coe, Finset.mem_insert, T, Finset.mem_filter, Finset.mem_univ,
              true_and]
            by_cases hEq : j = i₀
            · exact Or.inl hEq
            · exact Or.inr ⟨hEq, by simpa [G', hEq] using hj⟩
          calc {j : Fin m | x ∈ closure (G' j)}.ncard
              ≤ ((insert i₀ T : Finset (Fin m)) : Set (Fin m)).ncard :=
                Set.ncard_le_ncard hsub (Set.toFinite _)
            _ = (insert i₀ T).card := Set.ncard_coe_finset _
            _ ≤ T.card + 1 := Finset.card_insert_le _ _
            _ ≤ k := hTlt
        · have hsub : {j : Fin m | x ∈ closure (G' j)} ⊆ {j : Fin m | x ∈ closure (G j)} := by
            intro j hj
            by_cases hEq : j = i₀
            · subst hEq; simp only [Set.mem_ofPred_eq, G', Function.update_self] at hj
              exact False.elim (hxV hj)
            · simpa [G', hEq] using hj
          exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hGord x)
  obtain ⟨G, hGo, _, hFG, hGU, hGord⟩ := hstep m le_rfl
  refine ⟨G, fun i ↦ hGo i i.isLt, hFG, hGU, fun x ↦ ?_⟩
  have hsub : {i : Fin m | x ∈ G i} ⊆ {i : Fin m | x ∈ closure (G i)} :=
    fun i hi ↦ subset_closure hi
  exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hGord x)

/-- Attaching a single open `n`-cell to a closed finite-dimensional subset of a compact Hausdorff
space preserves finite covering dimension. -/
theorem finiteDimensional_of_closed_and_open_ball [CompactSpace X] [T2Space X]
    {A : Set X} (hAc : IsClosed A) (hAdim : FiniteDimensionalSpace A)
    {n : ℕ} (e : Metric.ball (0 : Fin n → ℝ) 1 ≃ₜ (Aᶜ : Set X)) :
    FiniteDimensionalSpace X := by
  obtain ⟨dA, hdA⟩ := hAdim.out
  obtain ⟨dB, hdB⟩ := (finiteDimensional_closedBall_fin n).out
  refine ⟨dA + dB + 1, fun m U hUo hUcov ↦ ?_⟩
  -- Shrink `U` on closed `A` to open sets `V'_i` in `A` of order `≤ dA + 1`, then shrink again to
  -- closed sets `F_i ⊆ V'_i` (using normality of `A`), then swell `F_i` into open sets `V_i ⊆ U_i`
  -- in `X` of order `≤ dA + 1`.
  have hcovA : (⋃ i : Fin m, (Subtype.val : A → X) ⁻¹' U i) = Set.univ := by
    rw [← Set.preimage_iUnion, hUcov, Set.preimage_univ]
  obtain ⟨V', hV'o, hV'U, hV'cov, hV'ord⟩ :=
    hdA m (fun i ↦ (Subtype.val : A → X) ⁻¹' U i)
      (fun i ↦ (hUo i).preimage continuous_subtypeVal) hcovA
  have : CompactSpace A := isCompact_iff_compactSpace.mp hAc.isCompact
  have : NormalSpace A := inferInstance
  -- Closed shrinking of `V'` in the normal space `A` (`exists_subset_iUnion_closed_subset`!).
  obtain ⟨F', hF'cov, hF'c, hF'V'⟩ :=
    exists_iUnion_eq_closed_subset (fun i ↦ hV'o i) (fun _ ↦ Set.toFinite _) hV'cov
  let F : Fin m → Set X := fun i ↦ Subtype.val '' F' i
  have hFc : ∀ i, IsClosed (F i) := fun i ↦
    hAc.isClosedMap_subtypeVal _ (hF'c i)
  have hFU : ∀ i, F i ⊆ U i := fun i ↦ by
    rintro _ ⟨a, ha, rfl⟩; exact hV'U i (hF'V' i ha)
  have hFord : ∀ x : X, {i : Fin m | x ∈ F i}.ncard ≤ dA + 1 := fun x ↦ by
    by_cases hxA : x ∈ A
    · have hsub : {i : Fin m | x ∈ F i} ⊆ {i : Fin m | (⟨x, hxA⟩ : A) ∈ V' i} := by
        intro i hi
        rcases hi with ⟨a, ha, hax⟩
        have : a = ⟨x, hxA⟩ := Subtype.ext hax
        exact hF'V' i (this ▸ ha)
      exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hV'ord ⟨x, hxA⟩)
    · have hemp : {i : Fin m | x ∈ F i} = ∅ := by
        ext i; simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
        rintro ⟨a, _, rfl⟩; exact hxA a.property
      rw [hemp]; simp only [ncard_empty, le_add_iff_nonneg_left, zero_le]
  obtain ⟨V, hVo, hFV, hVU, hVord⟩ := normal_open_swelling F U hFc hUo hFU hFord
  -- Now `K = X \ ⋃ i, V i` is compact and disjoint from `A`, hence `e.symm '' K` is a compact
  -- subset of `ball 0 1`, hence closed inside `closedBall 0 1`, hence `CoveringDimLe K dB`!
  let K : Set X := (⋃ i, V i)ᶜ
  have hKc : IsClosed K := (isOpen_iUnion hVo).isClosed_compl
  have hKA : K ⊆ Aᶜ := fun x hxK hxA ↦ by
    have ha : (⟨x, hxA⟩ : A) ∈ ⋃ i, F' i := by rw [hF'cov]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp ha
    exact hxK (Set.mem_iUnion.mpr ⟨i, hFV i ⟨⟨x, hxA⟩, hi, rfl⟩⟩)
  have hKdim : CoveringDimLe K dB := by
    -- Closed embedding `K ↪ closedBall 0 1` via `e.symm`.
    let g : K → Metric.closedBall (0 : Fin n → ℝ) 1 := fun x ↦
      ⟨(e.symm ⟨x.val, hKA x.property⟩).val, Metric.ball_subset_closedBall (e.symm ⟨x.val,
        hKA x.property⟩).property⟩
    have hg_cont : Continuous g := by
      refine Continuous.subtype_mk ?_ _
      exact continuous_subtypeVal.comp (e.symm.continuous.comp
        (continuous_subtypeVal.subtype_mk fun x ↦ hKA x.property))
    have hg_inj : Function.Injective g := by
      intro x y hxy
      have h1 : (e.symm ⟨x.val, hKA x.property⟩) = (e.symm ⟨y.val, hKA y.property⟩) :=
        Subtype.ext (congrArg (Subtype.val : Metric.closedBall (0 : Fin n → ℝ) 1 → Fin n → ℝ) hxy)
      exact Subtype.ext (congrArg (Subtype.val : (Aᶜ : Set X) → X) (e.symm.injective h1))
    have : CompactSpace K := isCompact_iff_compactSpace.mp hKc.isCompact
    have hg_emb : Topology.IsClosedEmbedding g := hg_cont.isClosedEmbedding hg_inj
    exact PolishSpaces.coveringDimLe_of_isClosedEmbedding hg_emb hdB
  -- Shrink `U` on `K`, then swell into open sets `W_i ⊆ U_i ∩ Aᶜ` of order `≤ dB + 1`!
  have hcovK : (⋃ i : Fin m, (Subtype.val : K → X) ⁻¹' U i) = Set.univ := by
    rw [← Set.preimage_iUnion, hUcov, Set.preimage_univ]
  obtain ⟨W', hW'o, hW'U, hW'cov, hW'ord⟩ :=
    hKdim m (fun i ↦ (Subtype.val : K → X) ⁻¹' U i)
      (fun i ↦ (hUo i).preimage continuous_subtypeVal) hcovK
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKc.isCompact
  have : NormalSpace K := inferInstance
  obtain ⟨E', hE'cov, hE'c, hE'W'⟩ :=
    exists_iUnion_eq_closed_subset (fun i ↦ hW'o i) (fun _ ↦ Set.toFinite _) hW'cov
  let E : Fin m → Set X := fun i ↦ Subtype.val '' E' i
  have hEc : ∀ i, IsClosed (E i) := fun i ↦ hKc.isClosedMap_subtypeVal _ (hE'c i)
  have hEU : ∀ i, E i ⊆ U i ∩ Aᶜ := fun i ↦ by
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨hW'U i (hE'W' i ha), hKA a.property⟩
  have hEord : ∀ x : X, {i : Fin m | x ∈ E i}.ncard ≤ dB + 1 := fun x ↦ by
    by_cases hxK : x ∈ K
    · have hsub : {i : Fin m | x ∈ E i} ⊆ {i : Fin m | (⟨x, hxK⟩ : K) ∈ W' i} := by
        intro i hi
        rcases hi with ⟨a, ha, hax⟩
        exact hE'W' i ((Subtype.ext hax : a = ⟨x, hxK⟩) ▸ ha)
      exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hW'ord ⟨x, hxK⟩)
    · have hemp : {i : Fin m | x ∈ E i} = ∅ := by
        ext i; simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
        rintro ⟨a, _, rfl⟩; exact hxK a.property
      rw [hemp]; simp only [ncard_empty, le_add_iff_nonneg_left, zero_le]
  obtain ⟨W, hWo, hEW, hWU, hWord⟩ :=
    normal_open_swelling E (fun i ↦ U i ∩ Aᶜ) hEc (fun i ↦ (hUo i).inter hAc.isOpen_compl) hEU hEord
  refine ⟨fun i ↦ V i ∪ W i, fun i ↦ (hVo i).union (hWo i),
    fun i ↦ union_subset (hVU i) ((hWU i).trans inter_subset_left), ?_, fun x ↦ ?_⟩
  · ext x
    simp only [Set.mem_iUnion, Set.mem_union, Set.mem_univ, iff_true]
    by_cases hxV : ∃ i, x ∈ V i
    · rcases hxV with ⟨i, hi⟩; exact ⟨i, Or.inl hi⟩
    · have hxK : x ∈ K := by simpa [K] using hxV
      have ha : (⟨x, hxK⟩ : K) ∈ ⋃ i, E' i := by rw [hE'cov]; exact Set.mem_univ _
      obtain ⟨i, hi⟩ := Set.mem_iUnion.mp ha
      exact ⟨i, Or.inr (hEW i ⟨⟨x, hxK⟩, hi, rfl⟩)⟩
  · have hsub : {i : Fin m | x ∈ V i ∪ W i} ⊆ {i : Fin m | x ∈ V i} ∪ {i : Fin m | x ∈ W i} :=
      fun _ hi ↦ hi
    calc {i : Fin m | x ∈ V i ∪ W i}.ncard
        ≤ ({i : Fin m | x ∈ V i} ∪ {i : Fin m | x ∈ W i}).ncard :=
          Set.ncard_le_ncard hsub (Set.toFinite _)
      _ ≤ {i : Fin m | x ∈ V i}.ncard + {i : Fin m | x ∈ W i}.ncard := Set.ncard_union_le _ _
      _ ≤ (dA + 1) + (dB + 1) := Nat.add_le_add (hVord x) (hWord x)
      _ = dA + dB + 1 + 1 := by omega

/-- Every compact CW-complex is finite-dimensional (in Lebesgue covering dimension). -/
theorem cw_compact_finiteDimensional [h : CWComplexSpace X] [CompactSpace X] :
    FiniteDimensionalSpace X := by
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  classical
  have hfin : Finite (Σ n, hCW.cell n) :=
    (Topology.CWComplex.finite_iff_finite_cells).mp cw_compact_finiteCells
  have : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  -- Induct on the number of cells of a closed union of open cells `U(S) = ⋃ c ∈ S, openCell c`.
  have haux : ∀ k : ℕ, ∀ S : Finset (Σ n, hCW.cell n), S.card = k →
      IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      FiniteDimensionalSpace (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro k
    induction k with
    | zero =>
      intro S hcard _
      have hS : S = ∅ := Finset.card_eq_zero.mp hcard
      have : IsEmpty (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
        refine ⟨fun ⟨x, hx⟩ ↦ ?_⟩
        simp only [hS, Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
            mem_empty_iff_false] at hx
      exact PolishSpaces.finiteDimensional_of_isEmpty
    | succ k ih =>
      intro S hcard hSclosed
      have hSne : S.Nonempty := Finset.card_pos.mp (by omega)
      -- Pick a cell `c₀ ∈ S` of maximum dimension.
      obtain ⟨c₀, hc₀S, hc₀max⟩ := S.exists_max_image (fun c ↦ c.1) hSne
      let S' := S.erase c₀
      have hS'card : S'.card = k := by
        rw [Finset.card_erase_of_mem hc₀S, hcard]; rfl
      let US : Set X := ⋃ c ∈ S, cwOpenCell c.1 c.2
      let US' : Set X := ⋃ c ∈ S', cwOpenCell c.1 c.2
      -- Every `c ∈ S'` has `closedCell c ⊆ US'`, so `US' = ⋃ c ∈ S', closedCell c` is closed!
      have hcl_sub : ∀ c ∈ S', cwClosedCell c.1 c.2 ⊆ US' := by
        intro c hcS'
        have hcS : c ∈ S := Finset.mem_of_mem_erase hcS'
        have hc_sub_US : cwClosedCell c.1 c.2 ⊆ US := by
          dsimp only [cwClosedCell]
          rw [← Topology.RelCWComplex.closure_openCell_eq_closedCell]
          exact hSclosed.closure_subset_iff.mpr fun x hx ↦ Set.mem_biUnion hcS hx
        have hdisj : Disjoint (cwClosedCell c.1 c.2) (cwOpenCell c₀.1 c₀.2) := by
          dsimp only [cwClosedCell, cwOpenCell]
          rw [← Topology.RelCWComplex.cellFrontier_union_openCell_eq_closedCell,
            disjoint_union_left]
          refine ⟨?_, hCW.pairwiseDisjoint' (Set.mem_univ c) (Set.mem_univ c₀)
            (Finset.ne_of_mem_erase hcS')⟩
          rw [Set.disjoint_left]
          intro x hxfr hxop
          obtain ⟨J, hJ⟩ := Topology.CWComplex.cellFrontier_subset_finite_openCell
            (C := (Set.univ : Set X)) c.1 c.2
          have hm := hJ hxfr
          simp only [Set.mem_iUnion, exists_prop] at hm
          obtain ⟨m, hmc, j, _, hxj⟩ := hm
          have hle : c.1 ≤ c₀.1 := hc₀max c hcS
          have hne' : (⟨m, j⟩ : Σ r, hCW.cell r) ≠ c₀ := fun h ↦ by
            have : m = c₀.1 := congrArg Sigma.fst h; omega
          exact Set.disjoint_left.mp
            (hCW.pairwiseDisjoint' (Set.mem_univ ⟨m, j⟩) (Set.mem_univ c₀) hne') hxj hxop
        intro x hxc
        have hxUS := hc_sub_US hxc
        simp only [US, Set.mem_iUnion, exists_prop] at hxUS
        obtain ⟨d, hdS, hxd⟩ := hxUS
        have hdc₀ : d ≠ c₀ := fun h ↦ Set.disjoint_left.mp hdisj hxc (h ▸ hxd)
        exact Set.mem_biUnion (Finset.mem_erase.mpr ⟨hdc₀, hdS⟩) hxd
      have hUS'_eq : US' = ⋃ c ∈ S', cwClosedCell c.1 c.2 := by
        apply Subset.antisymm
        · exact Set.iUnion₂_subset fun c hc x hx ↦ Set.mem_biUnion hc
            (Topology.RelCWComplex.openCell_subset_closedCell (C := (Set.univ : Set X)) (D := ∅)
              c.1 c.2 hx)
        · exact Set.iUnion₂_subset hcl_sub
      have hS'closed : IsClosed US' := by
        rw [hUS'_eq]
        exact isClosed_biUnion_finset fun c _ ↦ Topology.RelCWComplex.isClosed_closedCell
      have hUS'_dim : FiniteDimensionalSpace US' := ih S' hS'card hS'closed
      -- Apply `finiteDimensional_of_closed_and_open_ball` inside the compact Hausdorff space `US`!
      have : CompactSpace US := isCompact_iff_compactSpace.mp hSclosed.isCompact
      let A : Set US := (Subtype.val : US → X) ⁻¹' US'
      have hAc : IsClosed A := hS'closed.preimage continuous_subtypeVal
      have hAdim : FiniteDimensionalSpace A := by
        let eA : A ≃ₜ US' :=
          { toFun := fun a ↦ ⟨a.val.val, a.property⟩
            invFun := fun b ↦ ⟨⟨b.val, by
              rcases Set.mem_iUnion₂.mp b.property with ⟨c, hc, hbc⟩
              exact Set.mem_biUnion (Finset.mem_of_mem_erase hc) hbc⟩, b.property⟩
            left_inv := fun _ ↦ rfl
            right_inv := fun _ ↦ rfl
            continuous_toFun :=
              (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk (fun a ↦ a.property)
            continuous_invFun :=
              (continuous_subtypeVal.subtype_mk (fun b : US' ↦ by
                rcases Set.mem_iUnion₂.mp b.property with ⟨c, hc, hbc⟩
                exact Set.mem_biUnion (Finset.mem_of_mem_erase hc) hbc)).subtype_mk
                (fun b ↦ b.property) }
        exact (Homeomorph.finiteDimensionalSpace_iff eA.symm).mp hUS'_dim
      have hcompl_eq : ∀ x : US, x ∈ Aᶜ ↔ x.val ∈ cwOpenCell c₀.1 c₀.2 := by
        intro ⟨x, hxUS⟩
        simp only [A, Set.mem_compl_iff, Set.mem_preimage, US', Set.mem_iUnion, exists_prop]
        constructor
        · intro hnot
          rcases Set.mem_iUnion₂.mp hxUS with ⟨c, hcS, hxc⟩
          by_cases hEq : c = c₀
          · exact hEq ▸ hxc
          · exact False.elim (hnot ⟨c, Finset.mem_erase.mpr ⟨hEq, hcS⟩, hxc⟩)
        · rintro hxc₀ ⟨c, hcS', hxc⟩
          exact Set.disjoint_left.mp
            (hCW.pairwiseDisjoint' (Set.mem_univ c) (Set.mem_univ c₀)
              (Finset.ne_of_mem_erase hcS')) hxc hxc₀
      have hsrc : (hCW.map c₀.1 c₀.2).source = Metric.ball 0 1 := hCW.source_eq c₀.1 c₀.2
      have htgt : (hCW.map c₀.1 c₀.2).target = cwOpenCell c₀.1 c₀.2 := by
        change (hCW.map c₀.1 c₀.2).target = hCW.map c₀.1 c₀.2 '' Metric.ball 0 1
        rw [← hsrc, PartialEquiv.image_source_eq_target]
      let eBall : Metric.ball (0 : Fin c₀.1 → ℝ) 1 ≃ₜ (Aᶜ : Set US) :=
        { toFun := fun v ↦
            ⟨⟨hCW.map c₀.1 c₀.2 v.val, Set.mem_biUnion hc₀S ⟨v.val, v.property, rfl⟩⟩,
             (hcompl_eq _).mpr ⟨v.val, v.property, rfl⟩⟩
          invFun := fun y ↦
            ⟨(hCW.map c₀.1 c₀.2).symm y.val.val, by
              rw [← hsrc]
              exact (hCW.map c₀.1 c₀.2).map_target (htgt ▸ (hcompl_eq y.val).mp y.property)⟩
          left_inv := fun v ↦ Subtype.ext ((hCW.map c₀.1 c₀.2).left_inv (hsrc.symm ▸ v.property))
          right_inv := fun y ↦ Subtype.ext (Subtype.ext
            ((hCW.map c₀.1 c₀.2).right_inv (htgt ▸ (hcompl_eq y.val).mp y.property)))
          continuous_toFun :=
            (((hCW.continuousOn c₀.1 c₀.2).mono
              Metric.ball_subset_closedBall).domRestrict.subtype_mk
              (fun v ↦ show hCW.map c₀.1 c₀.2 v.val ∈ US from
                Set.mem_iUnion₂.mpr ⟨c₀, hc₀S, ⟨v.val, v.property, rfl⟩⟩)).subtype_mk
              (fun v ↦ (hcompl_eq _).mpr ⟨v.val, v.property, rfl⟩)
          continuous_invFun := by
            have hmaps : Set.MapsTo (fun y : (Aᶜ : Set US) ↦ y.val.val) Set.univ
                (hCW.map c₀.1 c₀.2).target := fun y _ ↦ htgt ▸ (hcompl_eq y.val).mp y.property
            exact ((hCW.continuousOn_symm c₀.1 c₀.2).comp_continuous
              (continuous_subtypeVal.comp continuous_subtypeVal) (fun y ↦ hmaps trivial)).subtype_mk
              (fun y ↦ by
                rw [← hsrc]
                exact (hCW.map c₀.1 c₀.2).map_target (htgt ▸ (hcompl_eq y.val).mp y.property)) }
      exact finiteDimensional_of_closed_and_open_ball hAc hAdim eBall
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, hCW.cell n)), cwOpenCell c.1 c.2) = Set.univ := by
    have hEq : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = Set.univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (Set.univ : Set X))
    ext x
    simp only [Finset.mem_univ, Set.iUnion_true, Set.mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [hEq]; trivial
    simp only [Set.mem_iUnion] at hx ⊢
    obtain ⟨n, i, hxi⟩ := hx
    exact ⟨⟨n, i⟩, hxi⟩
  have hdim_univ := haux Finset.univ.card Finset.univ rfl (by rw [hall]; exact isClosed_univ)
  let eUniv : (⋃ c ∈ (Finset.univ : Finset (Σ n, hCW.cell n)), cwOpenCell c.1 c.2 : Set X) ≃ₜ X :=
    (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact (Homeomorph.finiteDimensionalSpace_iff eUniv).mp hdim_univ

/-- A top-dimensional open cell in a CW-complex with no cells of higher dimension is open in `X`
and homeomorphic to `Metric.ball (0 : Fin n → ℝ) 1`. -/
theorem cw_openCell_isOpen_of_maxDim [T2Space X] [hCW : Topology.CWComplex (Set.univ : Set X)]
    {n : ℕ} (hmax : ∀ m : ℕ, n < m → IsEmpty (hCW.cell m)) (i : hCW.cell n) :
    IsOpen (cwOpenCell n i) ∧ Nonempty (Metric.ball (0 : Fin n → ℝ) 1 ≃ₜ cwOpenCell n i) := by
  have hopen : IsOpen (cwOpenCell n i) := by
    rw [cw_isOpen_iff_preimage_closedBall]
    intro m j
    by_cases hEq : (⟨m, j⟩ : Σ k, hCW.cell k) = ⟨n, i⟩
    · rcases Sigma.mk.inj_iff.mp hEq.symm with ⟨rfl, hij⟩
      have hij' : j = i := eq_of_heq hij.symm
      rw [hij']
      have hpre : (fun v : Metric.closedBall (0 : Fin n → ℝ) 1 ↦ hCW.map n i v.val) ⁻¹'
          cwOpenCell n i = (Subtype.val : Metric.closedBall (0 : Fin n → ℝ) 1 → Fin n → ℝ) ⁻¹'
          Metric.ball 0 1 := by
        ext ⟨v, hv⟩
        simp only [Set.mem_preimage]
        constructor
        · intro hmem
          by_contra hvball
          have hvsph : v ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
            rw [Metric.mem_closedBall] at hv
            rw [Metric.mem_ball, not_lt] at hvball
            exact le_antisymm hv hvball
          have hfr : hCW.map n i v ∈ Topology.RelCWComplex.cellFrontier (C :=
            (Set.univ : Set X)) n i :=
            ⟨v, hvsph, rfl⟩
          obtain ⟨J, hJ⟩ := Topology.CWComplex.cellFrontier_subset_finite_openCell
            (C := (Set.univ : Set X)) n i
          have hm := hJ hfr
          simp only [Set.mem_iUnion, exists_prop] at hm
          obtain ⟨k, hkn, l, _, hkl⟩ := hm
          have hne' : (⟨k, l⟩ : Σ r, hCW.cell r) ≠ ⟨n, i⟩ := fun h ↦ by
            have := (Sigma.mk.inj_iff.mp h).1; omega
          exact Set.disjoint_left.mp
            (hCW.pairwiseDisjoint' (Set.mem_univ ⟨k, l⟩) (Set.mem_univ ⟨n, i⟩) hne') hkl hmem
        · intro hvball
          exact ⟨v, hvball, rfl⟩
      rw [hpre]
      exact Metric.isOpen_ball.preimage continuous_subtypeVal
    · -- Any other cell `⟨m, j⟩ ≠ ⟨n, i⟩` has `m ≤ n`, so `closedCell m j` is completely disjoint
      -- from `openCell n i`!
      have hle : m ≤ n := not_lt.mp fun hgt ↦ (hmax m hgt).false j
      have hdisj : Disjoint (cwClosedCell m j) (cwOpenCell n i) := by
        dsimp only [cwClosedCell, cwOpenCell]
        rw [← Topology.RelCWComplex.cellFrontier_union_openCell_eq_closedCell, disjoint_union_left]
        refine ⟨?_, ?_⟩
        · rw [Set.disjoint_left]
          intro x hxfr hxop
          obtain ⟨J, hJ⟩ := Topology.CWComplex.cellFrontier_subset_finite_openCell
            (C := (Set.univ : Set X)) m j
          have hm := hJ hxfr
          simp only [Set.mem_iUnion, exists_prop] at hm
          obtain ⟨k, hkm, l, _, hxl⟩ := hm
          have hne' : (⟨k, l⟩ : Σ r, hCW.cell r) ≠ ⟨n, i⟩ := fun h ↦ by
            have := (Sigma.mk.inj_iff.mp h).1; omega
          exact Set.disjoint_left.mp
            (hCW.pairwiseDisjoint' (Set.mem_univ ⟨k, l⟩) (Set.mem_univ ⟨n, i⟩) hne') hxl hxop
        · exact hCW.pairwiseDisjoint' (Set.mem_univ ⟨m, j⟩) (Set.mem_univ ⟨n, i⟩) hEq
      have hpre : (fun v : Metric.closedBall (0 : Fin m → ℝ) 1 ↦ hCW.map m j v.val) ⁻¹'
          cwOpenCell n i = ∅ := by
        ext ⟨v, hv⟩
        simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false]
        exact Set.disjoint_left.mp hdisj ⟨v, hv, rfl⟩
      rw [hpre]
      exact isOpen_empty
  refine ⟨hopen, ⟨?_⟩⟩
  have hsrc : (hCW.map n i).source = Metric.ball 0 1 := hCW.source_eq n i
  have htgt : (hCW.map n i).target = cwOpenCell n i := by
    change (hCW.map n i).target = hCW.map n i '' Metric.ball 0 1
    rw [← hsrc, PartialEquiv.image_source_eq_target]
  exact
    { toFun := fun v ↦ ⟨hCW.map n i v.val, ⟨v.val, v.property, rfl⟩⟩
      invFun := fun x ↦ ⟨(hCW.map n i).symm x.val, by
        rw [← hsrc]
        have hx : x.val ∈ (hCW.map n i).target := by rw [htgt]; exact x.property
        exact (hCW.map n i).map_target hx⟩
      left_inv := fun v ↦ Subtype.ext ((hCW.map n i).left_inv (by rw [hsrc]; exact v.property))
      right_inv := fun x ↦ Subtype.ext ((hCW.map n i).right_inv (by rw [htgt]; exact x.property))
      continuous_toFun :=
        ((hCW.continuousOn n i).mono Metric.ball_subset_closedBall).domRestrict.subtype_mk
          (fun v ↦ ⟨v.val, v.property, rfl⟩)
      continuous_invFun :=
        ((hCW.continuousOn_symm n i).mono (htgt.symm.subset)).domRestrict.subtype_mk
          (fun x ↦ by
            rw [← hsrc]
            have hx : x.val ∈ (hCW.map n i).target := by rw [htgt]; exact x.property
            exact (hCW.map n i).map_target hx) }

/-- If a CW-complex has covering dimension at most `n`, then it has no cells of dimension `> n`
(by Brouwer's lower bound on the covering dimension of cubes). -/
theorem cw_coveringDimLe_isEmpty_cell_gt [T2Space X] [hCW : Topology.CWComplex (Set.univ : Set X)]
    {n : ℕ} (hdim : CoveringDimLe X n) {m : ℕ} (hm : n < m) : IsEmpty (hCW.cell m) := by
  refine ⟨fun i ↦ ?_⟩
  -- Embed `Fin m → unitInterval` as a closed subset inside `openCell m i` (specifically
  -- `closedBall 0 (1/2)`).
  let f : (Fin m → unitInterval) → X := fun v ↦
    hCW.map m i (fun k ↦ (v k : ℝ) / 2)
  have hmaps : ∀ v : Fin m → unitInterval, (fun k ↦
    (v k : ℝ) / 2) ∈ Metric.ball (0 : Fin m → ℝ) 1 := by
    intro v
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro k
    rw [Real.norm_eq_abs, abs_lt]
    constructor <;> linarith [(v k).property.1, (v k).property.2]
  have hf_cont : Continuous f :=
    (hCW.continuousOn m i).comp_continuous (continuous_pi fun k ↦ by fun_prop)
      fun v ↦ Metric.ball_subset_closedBall (hmaps v)
  have hf_inj : Function.Injective f := by
    intro v₁ v₂ hEq
    have h1 := (hCW.map m i).injOn (hCW.source_eq m i ▸ hmaps v₁) (hCW.source_eq m i ▸ hmaps v₂) hEq
    ext k
    have hk := congrFun h1 k
    linarith
  have hf_emb : Topology.IsClosedEmbedding f := hf_cont.isClosedEmbedding hf_inj
  have hcube : CoveringDimLe (Fin m → unitInterval) n :=
    PolishSpaces.coveringDimLe_of_isClosedEmbedding hf_emb hdim
  -- Embed `Fin (n + 1) → unitInterval` into `Fin m → unitInterval` as a closed subspace.
  let g : (Fin (n + 1) → unitInterval) → (Fin m → unitInterval) := fun v k ↦
    if h : k.val < n + 1 then v ⟨k.val, h⟩ else 0
  have hg_cont : Continuous g := continuous_pi fun k ↦ by
    dsimp only [Order.lt_add_one_iff, g]; split_ifs
    · exact continuous_apply _
    · exact continuous_const
  have hg_inj : Function.Injective g := by
    intro v₁ v₂ hEq
    ext ⟨k, hk⟩
    have h1 := congrFun hEq ⟨k, lt_of_lt_of_le hk hm⟩
    dsimp only [g] at h1
    simp only [hk, ↓reduceDIte] at h1
    exact congrArg Subtype.val h1
  have hcube' : CoveringDimLe (Fin (n + 1) → unitInterval) n :=
    PolishSpaces.coveringDimLe_of_isClosedEmbedding (hg_cont.isClosedEmbedding hg_inj) hcube
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval n hcube'

/-- Compactly supported homeomorphism of `Fin N → ℝ` sending `0 ↦ a` and fixing every point with
`‖v‖ ≥ r`, constructed via the Banach fixed-point theorem whenever `‖a‖ ≤ r / 2` and `0 < r`. -/
def euclideanBallShift {N : ℕ} (a : Fin N → ℝ) {r : ℝ} (hr : 0 < r) (ha : ‖a‖ ≤ r / 2) :
    (Fin N → ℝ) ≃ₜ (Fin N → ℝ) := by
  let φ : (Fin N → ℝ) → (Fin N → ℝ) := fun v ↦ v + max 0 (1 - ‖v‖ / r) • a
  have hlip_bump : LipschitzWith (1 / r).toNNReal (fun v : Fin N → ℝ ↦ max 0 (1 - ‖v‖ / r)) := by
    refine LipschitzWith.of_dist_le_mul fun v w ↦ ?_
    rw [Real.coe_toNNReal _ (by positivity), Real.dist_eq]
    have h1 : |max 0 (1 - ‖v‖ / r) - max 0 (1 - ‖w‖ / r)| ≤ |(1 - ‖v‖ / r) - (1 - ‖w‖ / r)| := by
      rw [max_comm 0, max_comm 0]
      exact abs_max_sub_max_le_abs _ _ _
    have h2 : |(1 - ‖v‖ / r) - (1 - ‖w‖ / r)| = |‖v‖ - ‖w‖| / r := by
      rw [show (1 - ‖v‖ / r) - (1 - ‖w‖ / r) = -(‖v‖ - ‖w‖) / r by ring, abs_div, abs_neg,
        abs_of_pos hr]
    calc |max 0 (1 - ‖v‖ / r) - max 0 (1 - ‖w‖ / r)|
        ≤ |‖v‖ - ‖w‖| / r := h2 ▸ h1
      _ ≤ dist v w / r := div_le_div_of_nonneg_right (abs_norm_sub_norm_le v w) hr.le
      _ = 1 / r * dist v w := by ring
  let stepFn (w : Fin N → ℝ) : (Fin N → ℝ) → (Fin N → ℝ) := fun v ↦ w - max 0 (1 - ‖v‖ / r) • a
  have hstep_contr : ∀ w : Fin N → ℝ, ContractingWith (1 / 2 : NNReal) (stepFn w) := by
    intro w
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun v₁ v₂ ↦ ?_⟩
    rw [dist_eq_norm]
    have hsub : stepFn w v₁ - stepFn w v₂ =
        (max 0 (1 - ‖v₂‖ / r) - max 0 (1 - ‖v₁‖ / r)) • a := by
      dsimp only [stepFn]; rw [sub_smul]; abel
    rw [hsub, norm_smul, Real.norm_eq_abs, abs_sub_comm]
    have hdist := hlip_bump.dist_le_mul v₁ v₂
    rw [Real.dist_eq, Real.coe_toNNReal _ (by positivity)] at hdist
    calc |max 0 (1 - ‖v₁‖ / r) - max 0 (1 - ‖v₂‖ / r)| * ‖a‖
        ≤ (1 / r * dist v₁ v₂) * (r / 2) := mul_le_mul hdist ha (norm_nonneg a) (by positivity)
      _ = ↑(1 / 2 : NNReal) * dist v₁ v₂ := by
          push_cast
          field_simp [ne_of_gt hr]
  let inv : (Fin N → ℝ) → (Fin N → ℝ) :=
    fun w ↦ ContractingWith.fixedPoint (stepFn w) (hstep_contr w)
  have hright : ∀ w, φ (inv w) = w := fun w ↦ by
    have hfp : w - max 0 (1 - ‖inv w‖ / r) • a = inv w := (hstep_contr w).fixedPoint_isFixedPt
    exact (sub_eq_iff_eq_add.mp hfp).symm
  have hleft : ∀ v, inv (φ v) = v := fun v ↦ by
    have hfp : Function.IsFixedPt (stepFn (φ v)) v := by
      change φ v - max 0 (1 - ‖v‖ / r) • a = v
      dsimp only [φ]; abel
    exact ((hstep_contr (φ v)).fixedPoint_unique hfp).symm
  have hinv_cont : Continuous inv := by
    refine continuous_iff_continuousAt.mpr fun w₀ ↦ ?_
    rw [Metric.continuousAt_iff]
    intro ε hε
    refine ⟨ε / 2, by linarith, fun w hw ↦ ?_⟩
    have h1 : stepFn w (inv w) = inv w := (hstep_contr w).fixedPoint_isFixedPt
    have h2 : stepFn w₀ (inv w₀) = inv w₀ := (hstep_contr w₀).fixedPoint_isFixedPt
    have htri : dist (inv w) (inv w₀) ≤
        dist (stepFn w (inv w)) (stepFn w (inv w₀)) +
        dist (stepFn w (inv w₀)) (stepFn w₀ (inv w₀)) := by
      conv_lhs => rw [← h1, ← h2]
      exact dist_triangle _ _ _
    have hpart1 : dist (stepFn w (inv w)) (stepFn w (inv w₀)) ≤
        (1 / 2 : ℝ) * dist (inv w) (inv w₀) := by
      simpa only [one_div, NNReal.coe_inv,
          NNReal.coe_ofNat] using (hstep_contr w).2.dist_le_mul (inv w) (inv w₀)
    have hpart2 : dist (stepFn w (inv w₀)) (stepFn w₀ (inv w₀)) = dist w w₀ := by
      simp only [dist_eq_norm, sub_sub_sub_cancel_right, stepFn]
    linarith
  exact
    { toFun := φ
      invFun := inv
      left_inv := hleft
      right_inv := hright
      continuous_toFun := continuous_id.add
        ((continuous_const.max (continuous_const.sub (continuous_norm.div_const r))).smul
          continuous_const)
      continuous_invFun := hinv_cont }

theorem euclideanBallShift_zero {N : ℕ} (a : Fin N → ℝ) {r : ℝ} (hr : 0 < r) (ha : ‖a‖ ≤ r / 2) :
    euclideanBallShift a hr ha 0 = a := by
  dsimp only [euclideanBallShift, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk]
  simp only [norm_zero, zero_div, sub_zero, zero_le_one, sup_of_le_right, one_smul, zero_add]

theorem euclideanBallShift_eq_self {N : ℕ} (a : Fin N → ℝ) {r : ℝ} (hr : 0 < r)
    (ha : ‖a‖ ≤ r / 2) {v : Fin N → ℝ} (hv : r ≤ ‖v‖) :
    euclideanBallShift a hr ha v = v := by
  dsimp only [euclideanBallShift, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk]
  have hle : 1 - ‖v‖ / r ≤ 0 := by
    have : 1 ≤ ‖v‖ / r := (one_le_div hr).mpr hv
    linarith
  simp only [max_eq_left hle, zero_smul, add_zero]

/-- Extend a homeomorphism of `Fin N → ℝ` supported inside `Metric.ball 0 r` (`r < 1`) to an
autohomeomorphism of a Hausdorff space `X` containing an open copy of `Metric.ball 0 1`. -/
def extendBallHomeo [T2Space X] {N : ℕ} {U : Set X} (hUo : IsOpen U)
    (e : Metric.ball (0 : Fin N → ℝ) 1 ≃ₜ U)
    (ψ : (Fin N → ℝ) ≃ₜ (Fin N → ℝ)) {r : ℝ} (hr1 : r < 1)
    (hsupp : ∀ v : Fin N → ℝ, r ≤ ‖v‖ → ψ v = v) : X ≃ₜ X := by
  classical
  have hmem_ball : ∀ v : Metric.ball (0 : Fin N → ℝ) 1,
    ψ v.val ∈ Metric.ball (0 : Fin N → ℝ) 1 := by
    intro v
    by_cases hv : r ≤ ‖v.val‖
    · rw [hsupp v.val hv]; exact v.property
    · by_contra hnot
      rw [Metric.mem_ball, dist_zero_right, not_lt] at hnot
      have hfix : ψ (ψ v.val) = ψ v.val := hsupp (ψ v.val) (le_trans hr1.le hnot)
      have hEq : ψ v.val = v.val := ψ.injective hfix
      have hv1 : ‖v.val‖ < 1 := by
        have hv2 := v.property
        rwa [Metric.mem_ball, dist_zero_right] at hv2
      exact not_lt.mpr hnot (hEq.symm ▸ hv1)
  have hmem_ball_symm : ∀ v : Metric.ball (0 : Fin N → ℝ) 1,
      ψ.symm v.val ∈ Metric.ball (0 : Fin N → ℝ) 1 := by
    intro v
    by_cases hv : r ≤ ‖v.val‖
    · have : ψ.symm v.val = v.val := (ψ.symm_apply_eq).mpr (hsupp v.val hv).symm
      rw [this]; exact v.property
    · by_contra hnot
      rw [Metric.mem_ball, dist_zero_right, not_lt] at hnot
      have hfix : ψ (ψ.symm v.val) = ψ.symm v.val := hsupp (ψ.symm v.val) (le_trans hr1.le hnot)
      rw [ψ.apply_symm_apply] at hfix
      have hv1 : ‖v.val‖ < 1 := by
        have hv2 := v.property
        rwa [Metric.mem_ball, dist_zero_right] at hv2
      exact not_lt.mpr hnot (hfix ▸ hv1)
  let f : X → X := fun x ↦ if hx : x ∈ U then
    (e ⟨ψ (e.symm ⟨x, hx⟩).val, hmem_ball _⟩).val else x
  let g : X → X := fun x ↦ if hx : x ∈ U then
    (e ⟨ψ.symm (e.symm ⟨x, hx⟩).val, hmem_ball_symm _⟩).val else x
  -- Compact core `K = e '' closedBall 0 r` is closed in `X`, so `{U, Kᶜ}` is an open cover!
  let K : Set X := Subtype.val '' (e '' (Subtype.val ⁻¹' Metric.closedBall (0 : Fin N → ℝ) r))
  have hKc : IsClosed K := by
    have hK₀ : IsCompact (Subtype.val ⁻¹' Metric.closedBall (0 : Fin N → ℝ) r :
        Set (Metric.ball (0 : Fin N → ℝ) 1)) := by
      have himg : Subtype.val '' (Subtype.val ⁻¹' Metric.closedBall (0 : Fin N → ℝ) r :
          Set (Metric.ball (0 : Fin N → ℝ) 1)) = Metric.closedBall (0 : Fin N → ℝ) r := by
        ext v
        simp only [Set.mem_image, Set.mem_preimage, Subtype.exists]
        refine ⟨fun ⟨_, _, hv, rfl⟩ ↦ hv, fun hv ↦ ⟨v, ?_, hv, rfl⟩⟩
        rw [Metric.mem_closedBall, dist_zero_right] at hv
        rw [Metric.mem_ball, dist_zero_right]
        linarith
      rw [Topology.IsInducing.subtypeVal.isCompact_iff, himg]
      exact isCompact_closedBall 0 r
    exact ((hK₀.image e.continuous).image continuous_subtypeVal).isClosed
  have hf_id_outside : ∀ x ∈ Kᶜ, f x = x := by
    intro x hxKc
    dsimp only [f]
    split_ifs with hxU
    · have hge : r ≤ ‖(e.symm ⟨x, hxU⟩).val‖ := by
        by_contra hlt
        apply hxKc
        refine ⟨⟨x, hxU⟩, ⟨e.symm ⟨x, hxU⟩, ?_, e.apply_symm_apply _⟩, rfl⟩
        rw [Set.mem_preimage, Metric.mem_closedBall, dist_zero_right]
        exact le_of_lt (not_le.mp hlt)
      have hfix := hsupp (e.symm ⟨x, hxU⟩).val hge
      have : (⟨ψ (e.symm ⟨x, hxU⟩).val, hmem_ball _⟩ : Metric.ball (0 : Fin N → ℝ) 1) =
          e.symm ⟨x, hxU⟩ := Subtype.ext hfix
      rw [this, e.apply_symm_apply]
    · rfl
  have hg_id_outside : ∀ x ∈ Kᶜ, g x = x := by
    intro x hxKc
    dsimp only [g]
    split_ifs with hxU
    · have hge : r ≤ ‖(e.symm ⟨x, hxU⟩).val‖ := by
        by_contra hlt
        apply hxKc
        refine ⟨⟨x, hxU⟩, ⟨e.symm ⟨x, hxU⟩, ?_, e.apply_symm_apply _⟩, rfl⟩
        rw [Set.mem_preimage, Metric.mem_closedBall, dist_zero_right]
        exact le_of_lt (not_le.mp hlt)
      have hfix : ψ.symm (e.symm ⟨x, hxU⟩).val = (e.symm ⟨x, hxU⟩).val :=
        (ψ.symm_apply_eq).mpr (hsupp _ hge).symm
      have : (⟨ψ.symm (e.symm ⟨x, hxU⟩).val, hmem_ball_symm _⟩ : Metric.ball (0 : Fin N → ℝ) 1) =
          e.symm ⟨x, hxU⟩ := Subtype.ext hfix
      rw [this, e.apply_symm_apply]
    · rfl
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hxU : x ∈ U
    · have hOn : ContinuousOn f U := by
        have hcomp : Continuous (fun y : U ↦ (e ⟨ψ (e.symm y).val, hmem_ball _⟩).val) :=
          continuous_subtypeVal.comp (e.continuous.comp (Continuous.subtype_mk
            (ψ.continuous.comp (continuous_subtypeVal.comp e.symm.continuous)) _))
        rw [continuousOn_iff_continuous_domRestrict]
        exact hcomp.congr fun y ↦ by simp only [domRestrict_apply, y.property, ↓reduceDIte,
            Subtype.coe_eta, f]
      exact hOn.continuousAt (hUo.mem_nhds hxU)
    · have hxKc : x ∈ Kᶜ := fun hxK ↦ by
        rcases hxK with ⟨y, _, rfl⟩; exact hxU y.property
      exact continuousAt_id.congr
        (Filter.mem_of_superset (hKc.isOpen_compl.mem_nhds hxKc) fun y hy ↦
          (hf_id_outside y hy).symm)
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hxU : x ∈ U
    · have hOn : ContinuousOn g U := by
        have hcomp : Continuous (fun y : U ↦ (e ⟨ψ.symm (e.symm y).val, hmem_ball_symm _⟩).val) :=
          continuous_subtypeVal.comp (e.continuous.comp (Continuous.subtype_mk
            (ψ.symm.continuous.comp (continuous_subtypeVal.comp e.symm.continuous)) _))
        rw [continuousOn_iff_continuous_domRestrict]
        exact hcomp.congr fun y ↦ by simp only [domRestrict_apply, y.property, ↓reduceDIte,
            Subtype.coe_eta, g]
      exact hOn.continuousAt (hUo.mem_nhds hxU)
    · have hxKc : x ∈ Kᶜ := fun hxK ↦ by
        rcases hxK with ⟨y, _, rfl⟩; exact hxU y.property
      exact continuousAt_id.congr
        (Filter.mem_of_superset (hKc.isOpen_compl.mem_nhds hxKc) fun y hy ↦
          (hg_id_outside y hy).symm)
  exact
    { toFun := f
      invFun := g
      left_inv := fun x ↦ by
        dsimp only [g, f]
        split_ifs with hxU hfxU
        · simp only [Subtype.coe_eta, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply]
        · exact False.elim (hfxU (e _).property)
        · rfl
      right_inv := fun x ↦ by
        dsimp only [f, g]
        split_ifs with hxU hgxU
        · simp only [Subtype.coe_eta, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply]
        · exact False.elim (hgxU (e _).property)
        · rfl
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }

theorem extendBallHomeo_apply_of_mem [T2Space X] {N : ℕ} {U : Set X} (hUo : IsOpen U)
    (e : Metric.ball (0 : Fin N → ℝ) 1 ≃ₜ U)
    (ψ : (Fin N → ℝ) ≃ₜ (Fin N → ℝ)) {r : ℝ} (hr1 : r < 1)
    (hsupp : ∀ v : Fin N → ℝ, r ≤ ‖v‖ → ψ v = v)
    (v : Metric.ball (0 : Fin N → ℝ) 1) (hv : ψ v.val ∈ Metric.ball (0 : Fin N → ℝ) 1) :
    extendBallHomeo hUo e ψ hr1 hsupp (e v).val = (e ⟨ψ v.val, hv⟩).val := by
  classical
  change (if hx : (e v).val ∈ U then (e ⟨ψ (e.symm ⟨(e v).val, hx⟩).val, _⟩).val else (e v).val) = _
  simp only [(e v).property, ↓reduceDIte]
  have hsymm : e.symm ⟨(e v).val, (e v).property⟩ = v := e.symm_apply_apply v
  congr 1; apply congrArg e; apply Subtype.ext
  exact congrArg ψ (congrArg Subtype.val hsymm)

theorem extendBallHomeo_apply_of_notMem [T2Space X] {N : ℕ} {U : Set X} (hUo : IsOpen U)
    (e : Metric.ball (0 : Fin N → ℝ) 1 ≃ₜ U)
    (ψ : (Fin N → ℝ) ≃ₜ (Fin N → ℝ)) {r : ℝ} (hr1 : r < 1)
    (hsupp : ∀ v : Fin N → ℝ, r ≤ ‖v‖ → ψ v = v)
    {x : X} (hx : x ∉ U) :
    extendBallHomeo hUo e ψ hr1 hsupp x = x := by
  classical
  change (if h : x ∈ U then _ else x) = x
  simp only [hx, ↓reduceDIte]

/-- Every nonempty finite-dimensional CW-complex with a cell of positive dimension admits a
nontrivial autohomeomorphism supported in a top-dimensional open cell, hence is not rigid. -/
theorem cw_connected_finiteDimensional_not_subsingleton_not_rigid [h : CWComplexSpace X]
    [PreconnectedSpace X] [hdim : FiniteDimensionalSpace X] (hns : ¬Subsingleton X) :
    ¬RigidSpace X := by
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  obtain ⟨D, hD⟩ := hdim.out
  have hex_pos : ∃ m : ℕ, 1 ≤ m ∧ Nonempty (hCW.cell m) := by
    by_contra hno
    push Not at hno
    have hdisc : DiscreteTopology X := by
      rw [discreteTopology_iff_forall_isClosed]
      intro A
      refine hCW.closed' A (Set.subset_univ _) fun m i ↦ ?_
      rcases m with _ | m
      · have hsub : (A ∩ cwClosedCell 0 i).Subsingleton := by
          dsimp only [cwClosedCell]
          rw [Topology.RelCWComplex.closedCell_zero_eq_singleton]
          exact Set.subsingleton_singleton.anti inter_subset_right
        exact hsub.finite.isClosed
      · exact (hno (m + 1) (Nat.succ_le_succ (Nat.zero_le m))).elim i
    have : DiscreteTopology X := hdisc
    refine hns ⟨fun x y ↦ ?_⟩
    have hcl : IsClopen ({x} : Set X) := ⟨isClosed_discrete _, isOpen_discrete _⟩
    have heq : ({x} : Set X) = Set.univ := hcl.eq_univ (Set.singleton_nonempty x)
    exact (Set.mem_singleton_iff.mp (heq ▸ Set.mem_univ y)).symm
  classical
  let dims : Finset ℕ := (Finset.range (D + 1)).filter fun m ↦ Nonempty (hCW.cell m)
  have hdims_ne : dims.Nonempty := by
    obtain ⟨m, _, hmne⟩ := hex_pos
    have hmle : m ≤ D :=
      not_lt.mp fun hgt ↦ (cw_coveringDimLe_isEmpty_cell_gt hD hgt).false hmne.some
    exact ⟨m, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmle), hmne⟩⟩
  let N := dims.max' hdims_ne
  have hNne : Nonempty (hCW.cell N) := (Finset.mem_filter.mp (Finset.max'_mem dims hdims_ne)).2
  have hNpos : 1 ≤ N := by
    obtain ⟨m, hm1, hmne⟩ := hex_pos
    have hmle : m ≤ D :=
      not_lt.mp fun hgt ↦ (cw_coveringDimLe_isEmpty_cell_gt hD hgt).false hmne.some
    exact hm1.trans (Finset.le_max' dims m
      (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmle), hmne⟩))
  have hNmax : ∀ m, N < m → IsEmpty (hCW.cell m) := by
    intro m hm
    by_cases hmD : m ≤ D
    · refine ⟨fun j ↦ ?_⟩
      exact absurd (Finset.le_max' dims m
        (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmD), ⟨j⟩⟩)) (not_le.mpr hm)
    · exact cw_coveringDimLe_isEmpty_cell_gt hD (not_le.mp hmD)
  obtain ⟨hopen, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim hNmax hNne.some
  let a : Fin N → ℝ := fun _ ↦ 1 / 4
  have ha_norm : ‖a‖ ≤ (1 / 2 : ℝ) / 2 := by
    rw [pi_norm_le_iff_of_nonneg (by norm_num)]
    intro _; simp only [one_div, norm_inv, Real.norm_ofNat, a]; norm_num
  let ψ := euclideanBallShift a (r := 1 / 2) (by norm_num) ha_norm
  let H := extendBallHomeo hopen e ψ (r := 1 / 2) (by norm_num)
    (fun v hv ↦ euclideanBallShift_eq_self a (by norm_num) ha_norm hv)
  intro hrig
  have hH_id : H = Homeomorph.refl X := hrig.out H
  let p₀ : Metric.ball (0 : Fin N → ℝ) 1 := ⟨0, Metric.mem_ball_self zero_lt_one⟩
  have hHp : H (e p₀).val = (e p₀).val := congrArg (fun k : X ≃ₜ X ↦ k (e p₀).val) hH_id
  have ha_mem : a ∈ Metric.ball (0 : Fin N → ℝ) 1 := by
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _; simp only [one_div, norm_inv, Real.norm_ofNat, a]; norm_num
  have hψ0 : ψ p₀.val = a := euclideanBallShift_zero a (by norm_num) ha_norm
  have hHval : H (e p₀).val = (e ⟨a, ha_mem⟩).val := by
    have h1 := extendBallHomeo_apply_of_mem hopen e ψ (r := 1 / 2) (by norm_num)
      (fun v hv ↦ euclideanBallShift_eq_self a (by norm_num) ha_norm hv) p₀ (hψ0.symm ▸ ha_mem)
    rw [h1]
    congr 1; apply congrArg e; exact Subtype.ext hψ0
  have hEq : a = 0 := congrArg Subtype.val (e.injective (Subtype.ext (hHval.symm.trans hHp)))
  have h0 : a ⟨0, by omega⟩ = 0 := congrFun hEq ⟨0, by omega⟩
  simp only [one_div, inv_eq_zero, OfNat.ofNat_ne_zero, a] at h0

/-- Every finite-dimensional homogeneous CW-complex is locally compact. -/
theorem cw_finiteDimensional_homogeneous_locallyCompact [h : CWComplexSpace X]
    [hdim : FiniteDimensionalSpace X] [hhom : HomogeneousSpace X] : LocallyCompactSpace X := by
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  rcases isEmpty_or_nonempty X with _ | hne
  · infer_instance
  obtain ⟨x₀⟩ := hne
  obtain ⟨D, hD⟩ := hdim.out
  classical
  let dims : Finset ℕ := (Finset.range (D + 1)).filter fun m ↦ Nonempty (hCW.cell m)
  have hdims_ne : dims.Nonempty := by
    have hx : x₀ ∈ ⋃ (n : ℕ) (i : hCW.cell n), hCW.map n i '' Metric.closedBall 0 1 := by
      rw [hCW.union']; exact Set.mem_univ x₀
    simp only [Set.mem_iUnion] at hx
    obtain ⟨m, i, _⟩ := hx
    have hmle : m ≤ D := not_lt.mp fun hgt ↦ (cw_coveringDimLe_isEmpty_cell_gt hD hgt).false i
    exact ⟨m, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmle), ⟨i⟩⟩⟩
  let N := dims.max' hdims_ne
  have hNne : Nonempty (hCW.cell N) := (Finset.mem_filter.mp (Finset.max'_mem dims hdims_ne)).2
  have hNmax : ∀ m, N < m → IsEmpty (hCW.cell m) := by
    intro m hm
    by_cases hmD : m ≤ D
    · refine ⟨fun j ↦ ?_⟩
      exact absurd (Finset.le_max' dims m
        (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmD), ⟨j⟩⟩)) (not_le.mpr hm)
    · exact cw_coveringDimLe_isEmpty_cell_gt hD (not_le.mp hmD)
  obtain ⟨hopen, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim hNmax hNne.some
  let p : X := (e ⟨0, Metric.mem_ball_self zero_lt_one⟩).val
  have hp_nhds : ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 p := by
    let K₀ : Set (Metric.ball (0 : Fin N → ℝ) 1) :=
      Subtype.val ⁻¹' Metric.closedBall 0 (1 / 2)
    have hK₀_cmp : IsCompact K₀ := by
      have himg : Subtype.val '' K₀ = Metric.closedBall (0 : Fin N → ℝ) (1 / 2) := by
        ext v
        simp only [Set.mem_image, Set.mem_preimage, K₀, Subtype.exists]
        constructor
        · rintro ⟨_, _, hv, rfl⟩; exact hv
        · intro hv
          refine ⟨v, ?_, hv, rfl⟩
          rw [Metric.mem_closedBall] at hv
          rw [Metric.mem_ball]
          linarith
      rw [Topology.IsInducing.subtypeVal.isCompact_iff, himg]
      exact isCompact_closedBall 0 (1 / 2)
    let K : Set X := Subtype.val '' (e '' K₀)
    have hK_cmp : IsCompact K := (hK₀_cmp.image e.continuous).image continuous_subtypeVal
    have hU_open : IsOpen (Subtype.val '' (e '' (Subtype.val ⁻¹' Metric.ball (0 : Fin N → ℝ)
      (1 / 2)))) :=
      hopen.isOpenMap_subtypeVal _ (e.isOpenMap _
        (Metric.isOpen_ball.preimage continuous_subtypeVal))
    have hpU : p ∈ Subtype.val '' (e '' (Subtype.val ⁻¹' Metric.ball (0 : Fin N → ℝ) (1 / 2))) :=
      ⟨e ⟨0, Metric.mem_ball_self zero_lt_one⟩,
       ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩, Metric.mem_ball_self (by norm_num), rfl⟩, rfl⟩
    have hUK : Subtype.val '' (e '' (Subtype.val ⁻¹' Metric.ball (0 : Fin N → ℝ) (1 / 2))) ⊆ K :=
      Set.image_mono (Set.image_mono fun _ hv ↦ Metric.ball_subset_closedBall hv)
    exact ⟨K, hK_cmp, Filter.mem_of_superset (hU_open.mem_nhds hpU) hUK⟩
  obtain ⟨K, hKcmp, hKnhds⟩ := hp_nhds
  have : WeaklyLocallyCompactSpace X := ⟨fun x ↦ by
    obtain ⟨φ, hφ⟩ := hhom.out p x
    refine ⟨φ '' K, hKcmp.image φ.continuous, ?_⟩
    rw [← hφ]
    exact φ.isOpenMap.image_mem_nhds hKnhds⟩
  infer_instance

/-- Every finite-dimensional homogeneous CW-complex is strongly locally homogeneous (every point
has a Euclidean ball neighbourhood). -/
theorem cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous [h : CWComplexSpace X]
    [hdim : FiniteDimensionalSpace X] [hhom : HomogeneousSpace X] :
    StronglyLocallyHomogeneousSpace X := by
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  rcases isEmpty_or_nonempty X with _ | hne
  · exact ⟨fun x ↦ IsEmpty.elim inferInstance x⟩
  obtain ⟨x₀⟩ := hne
  obtain ⟨D, hD⟩ := hdim.out
  classical
  let dims : Finset ℕ := (Finset.range (D + 1)).filter fun m ↦ Nonempty (hCW.cell m)
  have hdims_ne : dims.Nonempty := by
    have hx : x₀ ∈ ⋃ (n : ℕ) (i : hCW.cell n), hCW.map n i '' Metric.closedBall 0 1 := by
      rw [hCW.union']; exact Set.mem_univ x₀
    simp only [Set.mem_iUnion] at hx
    obtain ⟨m, i, _⟩ := hx
    have hmle : m ≤ D := not_lt.mp fun hgt ↦ (cw_coveringDimLe_isEmpty_cell_gt hD hgt).false i
    exact ⟨m, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmle), ⟨i⟩⟩⟩
  let N := dims.max' hdims_ne
  have hNne : Nonempty (hCW.cell N) := (Finset.mem_filter.mp (Finset.max'_mem dims hdims_ne)).2
  have hNmax : ∀ m, N < m → IsEmpty (hCW.cell m) := by
    intro m hm
    by_cases hmD : m ≤ D
    · refine ⟨fun j ↦ ?_⟩
      exact absurd (Finset.le_max' dims m
        (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmD), ⟨j⟩⟩)) (not_le.mpr hm)
    · exact cw_coveringDimLe_isEmpty_cell_gt hD (not_le.mp hmD)
  obtain ⟨hopen, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim hNmax hNne.some
  let p : X := (e ⟨0, Metric.mem_ball_self zero_lt_one⟩).val
  -- First prove SLH at the centre `p` of the open Euclidean ball `e`: any two points in
  -- `ball 0 (r / 4)` can be moved to `0` (hence to each other) by `euclideanBallShift` supported
  -- in `ball 0 r`!
  have hSLH_p : ∀ W : Set X, IsOpen W → p ∈ W →
      ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ U ⊆ W ∧
        ∀ a ∈ U, ∀ b ∈ U, ∃ φ : X ≃ₜ X, φ a = b ∧ ∀ z, z ∉ U → φ z = z := by
    intro W hWo hpW
    have hpre : IsOpen ((fun v : Metric.ball (0 : Fin N → ℝ) 1 ↦ (e v).val) ⁻¹' W) :=
      hWo.preimage (continuous_subtypeVal.comp e.continuous)
    have h0pre : (⟨0, Metric.mem_ball_self zero_lt_one⟩ : Metric.ball (0 : Fin N → ℝ) 1) ∈
        (fun v : Metric.ball (0 : Fin N → ℝ) 1 ↦ (e v).val) ⁻¹' W := hpW
    obtain ⟨δ, hδpos, hδsub⟩ := Metric.isOpen_iff.mp hpre _ h0pre
    let r : ℝ := min (1 / 2) (δ / 2)
    have hrpos : 0 < r := lt_min (by norm_num) (by linarith)
    have hr1 : r < 1 := (min_le_left _ _).trans_lt (by norm_num)
    have hrδ : r < δ := (min_le_right _ _).trans_lt (by linarith)
    -- Take `U = e '' ball 0 (r / 2)`? No, we need `φ` supported in `U` itself!
    -- Take `U = e '' ball 0 r`, and move any `a ∈ ball 0 r` to `0` via a finite chain of small
    -- shifts `euclideanBallShift` supported inside `ball 0 r`!
    -- Specifically, for any `v ∈ ball 0 r`, choose `k : ℕ` large enough that `‖v‖ / (k + 1) ≤ (r -
    -- ‖v‖) / 2`?
    -- Wait: along the straight segment `t ↦ (j / k) • v`, every step moves by `d = (1 / k) • v`
    -- inside a ball of radius `s = (r - ‖v‖) / 2` centred at `(j / k) • v`, which lies ENTIRELY
    -- inside `ball 0 r`!
    let U : Set X := Subtype.val '' (e '' (Subtype.val ⁻¹' Metric.ball (0 : Fin N → ℝ) r))
    have hUo : IsOpen U :=
      hopen.isOpenMap_subtypeVal _ (e.isOpenMap _
        (Metric.isOpen_ball.preimage continuous_subtypeVal))
    have hpU : p ∈ U :=
      ⟨e ⟨0, Metric.mem_ball_self zero_lt_one⟩,
       ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩, Metric.mem_ball_self hrpos, rfl⟩, rfl⟩
    have hUW : U ⊆ W := by
      rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
      apply hδsub
      change dist v.val 0 < δ
      exact (Metric.mem_ball.mp hv).trans hrδ
    -- Helper: move `0 ↦ v` inside `ball 0 r` by a homeomorphism fixing `‖w‖ ≥ r`!
    have hmove : ∀ v : Fin N → ℝ, ‖v‖ < r →
        ∃ ψ : (Fin N → ℝ) ≃ₜ (Fin N → ℝ), ψ 0 = v ∧ ∀ w, r ≤ ‖w‖ → ψ w = w := by
      intro v hv
      -- Choose `k ≥ 1` with `‖v‖ / k ≤ (r - ‖v‖) / 2`.
      have hgap : 0 < (r - ‖v‖) / 2 := by linarith
      obtain ⟨k, hk⟩ := exists_nat_gt (‖v‖ / ((r - ‖v‖) / 2))
      let m : ℕ := k + 1
      have hmpos : (0 : ℝ) < m := Nat.cast_pos.mpr (Nat.succ_pos k)
      let step : Fin N → ℝ := ((1 : ℝ) / m) • v
      have hstep_le : ‖step‖ ≤ (r - ‖v‖) / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
        have hlt : ‖v‖ / ((r - ‖v‖) / 2) < m := hk.trans (by exact_mod_cast Nat.lt_succ_self k)
        have := (div_lt_iff₀ hgap).mp hlt
        calc (1 / (m : ℝ)) * ‖v‖ = ‖v‖ / m := by ring
          _ ≤ (r - ‖v‖) / 2 := (div_le_iff₀ hmpos).mpr (by linarith)
      let s : ℝ := (r - ‖v‖) / 2
      -- At stage `j : ℕ` (`j ≤ m`), conjugate `euclideanBallShift step (r := 2 * s)` by
      -- translation to `c_j = (j / m) • v`: it sends `c_j ↦ c_{j+1}` and fixes everything outside
      -- `ball c_j (r - ‖v‖) ⊆ ball 0 r`!
      have hchain : ∀ j : ℕ, j ≤ m →
          ∃ ψ : (Fin N → ℝ) ≃ₜ (Fin N → ℝ),
            ψ 0 = ((j : ℝ) / m) • v ∧ ∀ w, r ≤ ‖w‖ → ψ w = w := by
        intro j hj
        induction j with
        | zero =>
          exact ⟨Homeomorph.refl _, by simp, fun _ _ ↦ rfl⟩
        | succ j ih =>
          obtain ⟨ψ₁, hψ₁0, hψ₁supp⟩ := ih (Nat.le_of_succ_le hj)
          let c : Fin N → ℝ := ((j : ℝ) / m) • v
          have hc_le : ‖c‖ ≤ ‖v‖ := by
            rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
            have hjle : (j : ℝ) / m ≤ 1 :=
              (div_le_one hmpos).mpr (by exact_mod_cast Nat.le_of_succ_le hj)
            exact mul_le_of_le_one_left (norm_nonneg v) hjle
          have hs2 : 0 < r - ‖v‖ := by linarith
          have hstep2 : ‖step‖ ≤ (r - ‖v‖) / 2 := hstep_le
          let shift := euclideanBallShift step hs2 hstep2
          let conj : (Fin N → ℝ) ≃ₜ (Fin N → ℝ) :=
            (Homeomorph.subRight c).trans (shift.trans (Homeomorph.addRight c))
          refine ⟨ψ₁.trans conj, ?_, ?_⟩
          · change (shift (ψ₁ 0 - c) + c) = ((↑(j + 1) : ℝ) / m) • v
            rw [hψ₁0, sub_self, euclideanBallShift_zero]
            dsimp only [step, c]
            rw [← add_smul]
            congr 1
            push_cast
            ring
          · intro w hw
            change shift (ψ₁ w - c) + c = w
            rw [hψ₁supp w hw]
            have hge : r - ‖v‖ ≤ ‖w - c‖ := by
              have htri : ‖w‖ ≤ ‖c‖ + ‖w - c‖ := norm_le_insert' w c
              linarith
            rw [euclideanBallShift_eq_self step hs2 hstep2 hge]
            abel
      obtain ⟨ψ, hψ0, hψsupp⟩ := hchain m le_rfl
      refine ⟨ψ, ?_, hψsupp⟩
      rw [hψ0, div_self (ne_of_gt hmpos), one_smul]
    refine ⟨U, hUo, hpU, hUW, fun a ha b hb ↦ ?_⟩
    rcases ha with ⟨_, ⟨va, hva, rfl⟩, rfl⟩
    rcases hb with ⟨_, ⟨vb, hvb, rfl⟩, rfl⟩
    obtain ⟨ψa, hψa0, hψasupp⟩ :=
      hmove va.val (by simpa only [mem_preimage, mem_ball, dist_zero_right] using hva)
    obtain ⟨ψb, hψb0, hψbsupp⟩ :=
      hmove vb.val (by simpa only [mem_preimage, mem_ball, dist_zero_right] using hvb)
    let ψ := ψa.symm.trans ψb
    have hψsupp : ∀ w, r ≤ ‖w‖ → ψ w = w := fun w hw ↦ by
      have ha' : ψa.symm w = w := (ψa.symm_apply_eq).mpr (hψasupp w hw).symm
      simp only [Homeomorph.trans_apply, ha', hψbsupp w hw, ψ]
    let φ := extendBallHomeo hopen e ψ hr1 hψsupp
    refine ⟨φ, ?_, ?_⟩
    · have hψva : ψ va.val = vb.val := by
        change ψb (ψa.symm va.val) = vb.val
        have h1 : ψa.symm va.val = 0 := (ψa.symm_apply_eq).mpr hψa0.symm
        rw [h1, hψb0]
      have h1 := extendBallHomeo_apply_of_mem hopen e ψ hr1 hψsupp va (hψva.symm ▸ vb.property)
      rw [h1]
      congr 1; apply congrArg e; exact Subtype.ext hψva
    · intro z hzU
      by_cases hzopen : z ∈ cwOpenCell N hNne.some
      · let vz : Metric.ball (0 : Fin N → ℝ) 1 := e.symm ⟨z, hzopen⟩
        have hge : r ≤ ‖vz.val‖ := by
          by_contra hlt
          apply hzU
          refine ⟨⟨z, hzopen⟩, ⟨vz, ?_, e.apply_symm_apply _⟩, rfl⟩
          simpa only [mem_preimage, mem_ball, dist_zero_right] using not_le.mp hlt
        have hψvz : ψ vz.val = vz.val := hψsupp _ hge
        have hz_eq : (e vz).val = z := congrArg Subtype.val (e.apply_symm_apply ⟨z, hzopen⟩)
        have h1 := extendBallHomeo_apply_of_mem hopen e ψ hr1 hψsupp vz (hψvz.symm ▸ vz.property)
        rw [← hz_eq, h1]
        congr 1; apply congrArg e; exact Subtype.ext hψvz
      · exact extendBallHomeo_apply_of_notMem hopen e ψ hr1 hψsupp hzopen
  -- Transport SLH from `p` to every point `x : X` by homogeneity!
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  obtain ⟨τ, hτ⟩ := hhom.out p x
  obtain ⟨U, hUo, hpU, hUW, hUtrans⟩ :=
    hSLH_p (τ ⁻¹' W) (hWo.preimage τ.continuous) (by simpa only [mem_preimage, hτ] using hxW)
  refine ⟨τ '' U, τ.isOpenMap _ hUo, ⟨p, hpU, hτ⟩, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩; exact hUW hu
  · rintro a ⟨ua, hua, rfl⟩ b ⟨ub, hub, rfl⟩
    obtain ⟨φ, hφab, hφsupp⟩ := hUtrans ua hua ub hub
    refine ⟨τ.symm.trans (φ.trans τ), by simp [hφab], fun z hz ↦ ?_⟩
    have hz' : τ.symm z ∉ U := fun hmem ↦ hz ⟨τ.symm z, hmem, τ.apply_symm_apply z⟩
    simp only [Homeomorph.trans_apply, hφsupp _ hz', Homeomorph.apply_symm_apply]

end CWPointSet

end TopologyByExample.CWComplexes
