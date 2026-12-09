/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp3160.Banakh

/-!
# TBE-OP-0634: `C_p([0,1],[0,1])` has the Banakh property

Direct oscillation argument. `U k` is the set of `f` for which some level `n > k` has every grid
interval `[i/n, (i+1)/n]` containing a point where `f > 2/3` and a point where `f < 1/3`.
Each `U k` is open and dense; a compact set meeting every `U k` yields (by metrizability of
compact subsets via restriction to a countable dense set) a pointwise convergent subsequence
whose limit `g` is uniformly continuous, and Baire category in `[0,1]` gives a point where the
subsequence stays `1/12` away from `g` infinitely often, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0634

open Set Filter Topology Function
open TopologyByExample.OpenProblems.QagtPartQ3

local notation "𝕀" => Set.Icc (0 : ℝ) 1

/-- The space `C_p([0,1],[0,1])`. -/
abbrev Y := CpUnitInterval 𝕀

/-- `x` lies in the grid interval `[i/n, (i+1)/n]`. -/
def J (n i : ℕ) (x : 𝕀) : Prop := (i : ℝ) / n ≤ (x : ℝ) ∧ (x : ℝ) ≤ ((i : ℝ) + 1) / n

/-- The open dense sets. -/
def U (k : ℕ) : Set Y :=
  ⋃ n : ℕ, ⋃ (_ : k < n), ⋂ i : Fin n, ⋃ x : 𝕀, ⋃ y : 𝕀, ⋃ (_ : J n i x ∧ J n i y),
    {f : Y | (2 / 3 : ℝ) < (f.val x : ℝ) ∧ (f.val y : ℝ) < 1 / 3}

theorem mem_U {k : ℕ} {f : Y} : f ∈ U k ↔ ∃ n, k < n ∧ ∀ i : Fin n, ∃ x y : 𝕀,
    (J n i x ∧ J n i y) ∧ (2 / 3 : ℝ) < (f.val x : ℝ) ∧ (f.val y : ℝ) < 1 / 3 := by
  simp only [U, mem_iUnion, mem_iInter, mem_ofPred_eq, exists_prop]

theorem continuous_eval' (x : 𝕀) : Continuous fun f : Y => (f.val x : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)

theorem isOpen_U (k : ℕ) : IsOpen (U k) := by
  refine isOpen_iUnion fun n => isOpen_iUnion fun _ => isOpen_iInter_of_finite fun i =>
    isOpen_iUnion fun x => isOpen_iUnion fun y => isOpen_iUnion fun _ => ?_
  rw [Set.ofPred_and]
  exact (isOpen_lt continuous_const (continuous_eval' x)).inter
    (isOpen_lt (continuous_eval' y) continuous_const)

theorem exists_finite_of_mem_nhds' {g : Y} {O : Set Y} (hO : O ∈ 𝓝 g) :
    ∃ P : Set 𝕀, P.Finite ∧ ∃ t : 𝕀 → Set 𝕀, (∀ y, t y ∈ 𝓝 (g.val y)) ∧
      ∀ g' : Y, (∀ y ∈ P, g'.val y ∈ t y) → g' ∈ O := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_induced (fun g : Y => g.val) g O).1 hO
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, t, ht, hIt⟩ := hu
  exact ⟨I, hI, t, ht, fun g' hg' => hsub (hIt hg')⟩

theorem exists_fresh_point (n : ℕ) (i : ℕ) (hi : i < n) (E : Set 𝕀) (hE : E.Finite) :
    ∃ x : 𝕀, J n i x ∧ x ∉ E := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (Nat.zero_lt_of_lt hi)
  have hlt : (i : ℝ) / n < ((i : ℝ) + 1) / n := div_lt_div_of_pos_right (by linarith) hn
  have hinf := ((Set.Icc_infinite hlt).sdiff (hE.image Subtype.val))
  obtain ⟨r, ⟨hr1, hr2⟩, hrE⟩ := hinf.nonempty
  have h0 : (0 : ℝ) ≤ (i : ℝ) / n := by positivity
  have h1 : ((i : ℝ) + 1) / n ≤ 1 := by
    rw [div_le_one hn]; exact_mod_cast hi
  refine ⟨⟨r, le_trans h0 hr1, le_trans hr2 h1⟩, ⟨hr1, hr2⟩, fun hx => hrE ⟨_, hx, rfl⟩⟩

theorem dense_U (k : ℕ) : Dense (U k) := by
  rw [dense_iff_inter_open]
  rintro O hO ⟨f, hfO⟩
  obtain ⟨P, hP, t, ht, hsub⟩ := exists_finite_of_mem_nhds' (hO.mem_nhds hfO)
  set n := k + 1
  have hx : ∀ i : Fin n, ∃ x : 𝕀, J n i x ∧ x ∉ P := fun i => exists_fresh_point n i i.isLt P hP
  choose x hxJ hxP using hx
  have hy : ∀ i : Fin n, ∃ y : 𝕀, J n i y ∧ y ∉ P ∪ range x := fun i =>
    exists_fresh_point n i i.isLt _ (hP.union (finite_range x))
  choose y hyJ hyP using hy
  obtain ⟨ψ1, hψ1c, hψ10, hψ1I, hψ1S⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp3160.exists_bump
      (hP.union (finite_range y)) (Finset.univ.image x) (by
        intro z hz
        simp only [Finset.mem_image, Finset.mem_univ, true_and] at hz
        obtain ⟨j, rfl⟩ := hz
        rintro (h | ⟨i, hi⟩)
        · exact hxP j h
        · exact hyP i (Or.inr ⟨j, hi.symm⟩))
  obtain ⟨ψ2, hψ2c, hψ20, hψ2I, hψ2S⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp3160.exists_bump
      (hP.union (finite_range x)) (Finset.univ.image y) (by
        intro z hz
        simp only [Finset.mem_image, Finset.mem_univ, true_and] at hz
        obtain ⟨j, rfl⟩ := hz
        exact hyP j)
  let h : 𝕀 → 𝕀 := fun z =>
    Set.projIcc 0 1 zero_le_one ((f.val z : ℝ) + 2 * ψ1 z - 2 * ψ2 z)
  have hc : Continuous h := continuous_projIcc.comp
    (((continuous_subtypeVal.comp f.property).add (continuous_const.mul hψ1c)).sub
      (continuous_const.mul hψ2c))
  refine ⟨⟨h, hc⟩, hsub _ fun p hp => ?_, ?_⟩
  · have e1 : ψ1 p = 0 := hψ1I p (Or.inl hp)
    have e2 : ψ2 p = 0 := hψ2I p (Or.inl hp)
    change h p ∈ t p
    simp only [h, e1, e2, mul_zero, add_zero, sub_zero, Set.projIcc_val]
    exact mem_of_mem_nhds (ht p)
  · rw [mem_U]
    refine ⟨n, Nat.lt_succ_self k, fun i => ⟨x i, y i, ⟨hxJ i, hyJ i⟩, ?_, ?_⟩⟩
    · have e2 : ψ2 (x i) = 0 := hψ2I _ (Or.inr ⟨i, rfl⟩)
      have g1 : 1 ≤ ψ1 (x i) := hψ1S _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
      have hf0 : (0 : ℝ) ≤ (f.val (x i) : ℝ) := (f.val (x i)).property.1
      change (2 / 3 : ℝ) < (h (x i) : ℝ)
      simp only [h, e2, mul_zero, sub_zero]
      rw [Set.projIcc_of_right_le _ (by linarith)]
      norm_num
    · have e1 : ψ1 (y i) = 0 := hψ1I _ (Or.inr ⟨i, rfl⟩)
      have g2 : 1 ≤ ψ2 (y i) := hψ2S _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
      have hf1 : (f.val (y i) : ℝ) ≤ 1 := (f.val (y i)).property.2
      change (h (y i) : ℝ) < 1 / 3
      simp only [h, e1, mul_zero, add_zero]
      rw [Set.projIcc_of_le_left _ (by linarith)]
      norm_num

theorem exists_tendsto_subseq {K : Set Y} (hK : IsCompact K) (f : ℕ → Y) (hf : ∀ k, f k ∈ K) :
    ∃ g ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ z : 𝕀, Tendsto (fun j => ((f (φ j)).val z : ℝ)) atTop (𝓝 (g.val z : ℝ)) := by
  obtain ⟨s, hsc, hsd⟩ := TopologicalSpace.exists_countable_dense 𝕀
  have : Countable s := hsc.to_subtype
  let r : Y → (s → ℝ) := fun f q => (f.val q : ℝ)
  have hr : Continuous r := continuous_pi fun q => continuous_eval' q
  have hinj : Injective r := by
    intro f g hfg
    apply Subtype.ext
    refine Continuous.ext_on hsd f.property g.property ?_
    intro q hq
    exact Subtype.ext (congrFun hfg ⟨q, hq⟩)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let rK : K → (s → ℝ) := fun f => r f.val
  have hemb : IsClosedEmbedding rK :=
    (hr.comp continuous_subtypeVal).isClosedEmbedding (fun a b h => Subtype.ext (hinj h))
  obtain ⟨a, ⟨g, hgK, rfl⟩, φ, hφ, hlim⟩ :=
    (hK.image hr).tendsto_subseq (x := fun k => r (f k)) (fun k => mem_image_of_mem r (hf k))
  refine ⟨g, hgK, φ, hφ, fun z => ?_⟩
  have h1 : Tendsto (fun j => (⟨f (φ j), hf _⟩ : K)) atTop (𝓝 ⟨g, hgK⟩) :=
    hemb.isEmbedding.isInducing.tendsto_nhds_iff.mpr hlim
  exact (((continuous_eval' z).comp continuous_subtypeVal).tendsto _).comp h1

theorem compact_subset (K : Set Y) (hK : IsCompact K) : ∃ k, K ⊆ (U k)ᶜ := by
  by_contra hcon
  push Not at hcon
  have : ∀ k, ∃ f ∈ K, f ∈ U k := fun k => by
    obtain ⟨f, hfK, hf⟩ := not_subset.mp (hcon k)
    exact ⟨f, hfK, by simpa using hf⟩
  choose f hfK hfU using this
  choose n hn hosc using fun k => mem_U.mp (hfU k)
  obtain ⟨g, -, φ, hφ, hlim⟩ := exists_tendsto_subseq hK f hfK
  have hgu : UniformContinuous (fun z : 𝕀 => (g.val z : ℝ)) :=
    CompactSpace.uniformContinuous_of_continuous (continuous_subtypeVal.comp g.property)
  obtain ⟨δ, hδ, hδg⟩ := Metric.uniformContinuous_iff.mp hgu (1 / 6) (by norm_num)
  let W : ℕ → Set 𝕀 := fun j => {z | (1 / 12 : ℝ) < |((f (φ j)).val z : ℝ) - g.val z|}
  have hWo : ∀ j, IsOpen (W j) := fun j => isOpen_lt continuous_const
    (((continuous_subtypeVal.comp (f (φ j)).property).sub
      (continuous_subtypeVal.comp g.property)).abs)
  let V : ℕ → Set 𝕀 := fun m => ⋃ j, ⋃ (_ : m ≤ j), W j
  have hVo : ∀ m, IsOpen (V m) := fun m => isOpen_iUnion fun j => isOpen_iUnion fun _ => hWo j
  have hVd : ∀ m, Dense (V m) := by
    intro m
    rw [Metric.dense_iff]
    intro z0 ε hε
    obtain ⟨J0, hJ0⟩ := exists_nat_gt (1 / min δ ε)
    set j := max m J0 with hjdef
    set N := n (φ j) with hNdef
    have hjN : j < N := lt_of_le_of_lt (hφ.id_le j) (hn (φ j))
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (Nat.zero_lt_of_lt hjN)
    have hmin : 0 < min δ ε := lt_min hδ hε
    have hN : 1 / (N : ℝ) < min δ ε := by
      have hJN : (J0 : ℝ) < N := by exact_mod_cast lt_of_le_of_lt (le_max_right m J0) hjN
      rw [div_lt_iff₀ hNpos]
      rw [div_lt_iff₀ hmin] at hJ0
      nlinarith
    have hz0 := z0.property
    set i := min ⌊(z0 : ℝ) * N⌋₊ (N - 1) with hidef
    have hN1 : 1 ≤ N := by omega
    have hiN : i < N := lt_of_le_of_lt (min_le_right _ _) (by omega)
    have hi1 : (i : ℝ) ≤ z0 * N :=
      (Nat.cast_le.2 (min_le_left _ _)).trans (Nat.floor_le (mul_nonneg hz0.1 hNpos.le))
    have hi2 : (z0 : ℝ) * N ≤ i + 1 := by
      rcases le_total ⌊(z0 : ℝ) * N⌋₊ (N - 1) with h | h
      · rw [hidef, min_eq_left h]
        exact (Nat.lt_floor_add_one _).le
      · rw [hidef, min_eq_right h, Nat.cast_sub hN1]
        have : (z0 : ℝ) * N ≤ N := by nlinarith [hz0.2]
        simpa using this
    have hzl : (i : ℝ) / N ≤ z0 := by rw [div_le_iff₀ hNpos]; exact hi1
    have hzr : (z0 : ℝ) ≤ ((i : ℝ) + 1) / N := by rw [le_div_iff₀ hNpos]; exact hi2
    have hsplit : ((i : ℝ) + 1) / N = i / N + 1 / N := by ring
    have hclose : ∀ w : 𝕀, J N i w → dist w z0 ≤ 1 / N := by
      rintro w ⟨hw1, hw2⟩
      rw [Subtype.dist_eq, Real.dist_eq, abs_sub_le_iff]
      constructor <;> linarith
    obtain ⟨x, y, ⟨hx, hy⟩, hfx, hfy⟩ := hosc (φ j) ⟨i, hiN⟩
    have hxy : dist x y < δ := by
      have : dist x y ≤ 1 / N := by
        obtain ⟨hx1, hx2⟩ := hx
        obtain ⟨hy1, hy2⟩ := hy
        rw [Subtype.dist_eq, Real.dist_eq, abs_sub_le_iff]
        constructor <;> linarith
      exact lt_of_le_of_lt this (lt_of_lt_of_le hN (min_le_left _ _))
    have hg := hδg hxy
    rw [Real.dist_eq] at hg
    have hball : ∀ w : 𝕀, J N i w → w ∈ Metric.ball z0 ε := fun w hw =>
      Metric.mem_ball.2 (lt_of_le_of_lt (hclose w hw) (lt_of_lt_of_le hN (min_le_right _ _)))
    have hmV : ∀ w : 𝕀, w ∈ W j → w ∈ V m := fun w hw =>
      mem_iUnion₂.2 ⟨j, le_max_left _ _, hw⟩
    by_cases hxW : x ∈ W j
    · exact ⟨x, hball x hx, hmV x hxW⟩
    · by_cases hyW : y ∈ W j
      · exact ⟨y, hball y hy, hmV y hyW⟩
      · exfalso
        simp only [W, mem_ofPred_eq, not_lt] at hxW hyW
        rw [abs_le] at hxW hyW
        rw [abs_lt] at hg
        obtain ⟨_, _⟩ := hxW
        obtain ⟨_, _⟩ := hyW
        obtain ⟨_, _⟩ := hg
        linarith
  have : Nonempty 𝕀 := ⟨⟨0, le_refl _, zero_le_one⟩⟩
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen_nat hVo hVd).nonempty
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp (hlim z) (1 / 12) (by norm_num)
  obtain ⟨j, hj, hjW⟩ := mem_iUnion₂.mp (mem_iInter.mp hz M)
  have h1 := hM j hj
  rw [Real.dist_eq] at h1
  exact absurd hjW (not_lt.2 h1.le)

/-- Verified resolution of TBE-OP-0634. -/
public theorem proved : TkachukCpIntervalIntervalHasBanakhProp :=
  ⟨fun k => (U k)ᶜ, fun k => isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_U k, dense_U k⟩,
    fun K hK => compact_subset K hK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0634
