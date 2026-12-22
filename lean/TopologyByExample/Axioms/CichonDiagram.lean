/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Baire.CompleteMetrizable
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Cichoń's Diagram, Crowded Polish Category Invariance, and Sierpiński Sets

This file establishes the clean, forcing-free combinatorial set theory underlying both the
Cohen-real and Random-real theories of topology:

1. **Crowded Polish Baire-space embedding** (`exists_isEmbedding_baire_dense_gdelta`): every
   nonempty Polish space with no isolated points contains a dense `G_δ` subspace homeomorphic to
   the Baire space `ℕ → ℕ`.
2. **Cichoń's diagram invariants** (under `TopologyByExample.CardinalCharacteristics`):
   * `meagreCoveringNumber` (`cov(ℳ)`): least cardinality of a covering of `ℕ → ℕ` by meagre sets.
   * `meagreUniformityNumber` (`non(ℳ)`): least cardinality of a non-meagre subset of `ℕ → ℕ`.
   * `nullCoveringNumber` (`cov(𝒩)`): least cardinality of a covering of `ℝ` by Lebesgue-null sets.
   * `nullUniformityNumber` (`non(𝒩)`): least cardinality of a non-null subset of `ℝ`.
   * Invariance of `cov(ℳ)` and `non(ℳ)` across all nonempty crowded Polish spaces (including `ℝ`).
3. **ZFC Cichoń's diagram inequalities**:
   * `ℵ₁ ≤ cov(ℳ) ≤ 𝔡 ≤ 𝔠`, `ℵ₁ ≤ 𝔟 ≤ non(ℳ) ≤ 𝔠`.
   * Rothberger's inequalities: `cov(ℳ) ≤ non(𝒩)` and `cov(𝒩) ≤ non(ℳ)` via the classical
     decomposition `ℝ = M ∪ N` into a meagre `F_σ` set and a Lebesgue-null `G_δ` set.
   * `MA(ℵ₁) → 𝔟 > ℵ₁ ∧ 𝔡 > ℵ₁ ∧ cov(ℳ) > ℵ₁ ∧ non(ℳ) > ℵ₁`, and `CH` collapses all invariants
     to `ℵ₁`.
4. **Sierpiński sets** (under `TopologyByExample.SetTheory`):
   * `IsSierpinskiSet`, `ExistsSierpinskiSet` (exact measure-theoretic dual of `IsLuzinSet`).
   * `existsSierpinskiSet_of_ch` (`CH → ExistsSierpinskiSet`).
   * Mutual exclusion laws:
     - `existsLuzinSet_implies_meagreUniformityNumber_eq_aleph_one`
       (`non(ℳ) > ℵ₁ → ¬ExistsLuzinSet`, ruling out Luzin sets in the Random-real and `PFA`
       universes).
     - `existsSierpinskiSet_implies_nullUniformityNumber_eq_aleph_one` and
       `existsSierpinskiSet_implies_meagreCoveringNumber_eq_aleph_one`
       (`cov(ℳ) > ℵ₁ → ¬ExistsSierpinskiSet`, ruling out Sierpiński sets in the Cohen and `PFA`
       universes).

## References

* T. Bartoszyński and H. Judah, *Set Theory: On the Structure of the Real Line*, A K Peters, 1995.
* A. Blass, *Combinatorial cardinal characteristics of the continuum*, Handbook of Set Theory, 2010.
* D. H. Fremlin and A. W. Miller, *On some properties of Hurewicz, Menger, and Rothberger*,
  Fund. Math. 129 (1988), 17–33.
* F. Rothberger, *Eine Äquivalenz zwischen der Kontinuumhypothese und der Existenz der
  Lusinschen und Sierpińskischen Mengen*, Fund. Math. 30 (1938), 215–217.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function MeasureTheory
open scoped Cardinal TopologyByExample ENNReal

namespace TopologyByExample.CardinalCharacteristics

/-! ## Part 1: Dense `G_δ` Baire-space embedding into any crowded Polish space -/

/-- In any nonempty Baire space, `Set.univ` is not meagre. -/
private theorem univ_not_isMeagre_of_baire {X : Type*} [TopologicalSpace X] [BaireSpace X]
    [Nonempty X] : ¬ IsMeagre (univ : Set X) := by
  intro hm
  obtain ⟨𝒮, h𝒮nd, h𝒮cnt, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  by_cases hne : 𝒮.Nonempty
  · obtain ⟨f, hf⟩ := h𝒮cnt.exists_eq_range hne
    have hopen : ∀ n, IsOpen (closure (f n))ᶜ := fun _ ↦ isClosed_closure.isOpen_compl
    have hdense : ∀ n, Dense (closure (f n))ᶜ := fun n ↦ by
      rw [dense_iff_closure_eq, closure_compl]
      have hnd : interior (closure (f n)) = ∅ := h𝒮nd (f n) (hf.symm ▸ mem_range_self n)
      rw [hnd, compl_empty]
    have hd := dense_iInter_of_isOpen hopen hdense
    obtain ⟨x, hx⟩ := hd.nonempty
    have hxin : x ∈ ⋃₀ 𝒮 := hcov (mem_univ x)
    obtain ⟨F, hF𝒮, hxF⟩ := hxin
    rw [hf] at hF𝒮
    obtain ⟨n, rfl⟩ := hF𝒮
    exact (mem_iInter.mp hx n) (subset_closure hxF)
  · rw [not_nonempty_iff_eq_empty] at hne
    rw [hne, sUnion_empty] at hcov
    obtain ⟨x⟩ := ‹Nonempty X›
    exact hcov (mem_univ x)

section CrowdedPolishBaire

variable {P : Type*} [MetricSpace P] [CompleteSpace P] [SeparableSpace P] [Nonempty P]

omit [CompleteSpace P] [Nonempty P] in
/-- Every nonempty open subset `V` of a crowded separable metric space admits a countably infinite
family of pairwise disjoint nonempty bounded open subsets of diameter `≤ r` whose closures lie in
`V` and whose union is dense in `V`. -/
private theorem exists_dense_disjoint_open_balls
    (hno : ¬ HasIsolatedPoint P) {V : Set P} (hVopen : IsOpen V) (hVne : V.Nonempty)
    {r : ℝ} (hr : 0 < r) :
    ∃ U : ℕ → Set P,
      (∀ k, IsOpen (U k)) ∧
      (∀ k, (U k).Nonempty) ∧
      (∀ k, Bornology.IsBounded (U k)) ∧
      (∀ k, closure (U k) ⊆ V) ∧
      (∀ k, Metric.diam (U k) ≤ r) ∧
      Pairwise (Disjoint on U) ∧
      V ⊆ closure (⋃ k, U k) := by
  classical
  obtain ⟨x₀, hx₀V⟩ := hVne
  let Good (B : Set P) : Prop :=
    ∃ z ∈ V \ {x₀}, ∃ ε : ℝ, 0 < ε ∧ ε ≤ r / 4 ∧
      B = Metric.ball z ε ∧ closure B ⊆ V \ {x₀}
  let 𝒮 : Set (Set (Set P)) :=
    {ℱ | (∀ B ∈ ℱ, Good B) ∧ ℱ.PairwiseDisjoint id}
  have hZorn : ∃ ℳ, Maximal (fun ℱ ↦ ℱ ∈ 𝒮) ℳ := by
    refine zorn_subset 𝒮 fun c hc𝒮 hchain ↦ ?_
    refine ⟨⋃₀ c, ⟨fun B hB ↦ ?_, ?_⟩, fun ℱ hℱ ↦ subset_sUnion_of_mem hℱ⟩
    · obtain ⟨ℱ, hℱc, hBℱ⟩ := hB
      exact (hc𝒮 hℱc).1 B hBℱ
    · intro B₁ hB₁ B₂ hB₂ hne
      obtain ⟨ℱ₁, hℱ₁, h1⟩ := hB₁
      obtain ⟨ℱ₂, hℱ₂, h2⟩ := hB₂
      rcases hchain.total hℱ₁ hℱ₂ with h12 | h21
      · exact (hc𝒮 hℱ₂).2 (h12 h1) h2 hne
      · exact (hc𝒮 hℱ₁).2 h1 (h21 h2) hne
  obtain ⟨ℳ, hℳmax⟩ := hZorn
  obtain ⟨hℳgood, hℳdisj⟩ := hℳmax.prop
  have hGood_open : ∀ B, Good B → IsOpen B := by
    rintro B ⟨_, _, _, _, _, rfl, _⟩; exact Metric.isOpen_ball
  have hGood_ne : ∀ B, Good B → B.Nonempty := by
    rintro B ⟨z, _, ε, hε, _, rfl, _⟩; exact ⟨z, Metric.mem_ball_self hε⟩
  have hGood_bdd : ∀ B, Good B → Bornology.IsBounded B := by
    rintro B ⟨_, _, _, _, _, rfl, _⟩; exact Metric.isBounded_ball
  have hGood_diam : ∀ B, Good B → Metric.diam B ≤ r := by
    rintro B ⟨z, _, ε, hε, hεr, rfl, _⟩
    calc Metric.diam (Metric.ball z ε) ≤ 2 * ε := Metric.diam_ball hε.le
      _ ≤ 2 * (r / 4) := by linarith
      _ ≤ r := by linarith
  have hℳcnt : ℳ.Countable :=
    hℳdisj.countable_of_nonempty_interior fun B hB ↦ by
      change (interior B).Nonempty
      rw [(hGood_open B (hℳgood B hB)).interior_eq]
      exact hGood_ne B (hℳgood B hB)
  have hDense_sdiff : V \ {x₀} ⊆ closure (⋃₀ ℳ) := by
    intro y hy
    rw [Metric.mem_closure_iff]
    intro δ hδ
    by_contra hnone
    push Not at hnone
    have hWopen : IsOpen ((V \ {x₀}) ∩ Metric.ball y δ) :=
      (hVopen.sdiff isClosed_singleton).inter Metric.isOpen_ball
    have hyW : y ∈ (V \ {x₀}) ∩ Metric.ball y δ := ⟨hy, Metric.mem_ball_self hδ⟩
    obtain ⟨η, hη, hηsub⟩ := Metric.isOpen_iff.mp hWopen y hyW
    let ε := min (η / 2) (r / 4)
    have hε : 0 < ε := lt_min (half_pos hη) (by linarith)
    have hεle : ε ≤ r / 4 := min_le_right _ _
    have hclSub : closure (Metric.ball y ε) ⊆ V \ {x₀} := by
      refine Metric.closure_ball_subset_closedBall.trans ?_
      intro w hw
      have hw' : w ∈ Metric.ball y η := by
        rw [Metric.mem_closedBall] at hw
        rw [Metric.mem_ball]
        exact hw.trans_lt (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hη))
      exact (hηsub hw').1
    have hDisjNew : ∀ B ∈ ℳ, Disjoint (Metric.ball y ε) B := by
      intro B hB
      rw [Set.disjoint_left]
      intro w hw1 hw2
      have hwd : dist w y < δ := by
        have hw' : w ∈ Metric.ball y η :=
          Metric.ball_subset_ball ((min_le_left _ _).trans (half_lt_self hη).le) hw1
        exact (hηsub hw').2
      exact (hnone w ⟨B, hB, hw2⟩).not_gt (by simpa [dist_comm] using hwd)
    have hnotMem : Metric.ball y ε ∉ ℳ := fun hmem ↦
      Set.disjoint_left.mp (hDisjNew _ hmem) (Metric.mem_ball_self hε) (Metric.mem_ball_self hε)
    have hIns : insert (Metric.ball y ε) ℳ ∈ 𝒮 := by
      refine ⟨?_, ?_⟩
      · intro B hB
        rcases hB with rfl | hB
        · exact ⟨y, hy, ε, hε, hεle, rfl, hclSub⟩
        · exact hℳgood B hB
      · rw [Set.pairwiseDisjoint_insert_of_notMem hnotMem]
        exact ⟨hℳdisj, fun B hB ↦ hDisjNew B hB⟩
    have hEq := (hℳmax.eq_of_le hIns (subset_insert _ _)).symm
    exact hnotMem (hEq ▸ mem_insert _ _)
  have hDenseV : V ⊆ closure (⋃₀ ℳ) := by
    intro y hy
    by_cases hyx : y = x₀
    · rw [hyx, mem_closure_iff]
      intro W hW hx₀W
      have hWV : IsOpen (W ∩ V) := hW.inter hVopen
      have hnotSing : W ∩ V ≠ {x₀} := fun heq ↦ hno ⟨x₀, heq ▸ hWV⟩
      have hex : ∃ z ∈ W ∩ V, z ≠ x₀ := by
        by_contra h
        push Not at h
        exact hnotSing (Subset.antisymm (fun z hz ↦ h z hz)
          (singleton_subset_iff.mpr ⟨hx₀W, hx₀V⟩))
      obtain ⟨z, ⟨hzW, hzV⟩, hzne⟩ := hex
      have hzcl := hDense_sdiff ⟨hzV, hzne⟩
      exact mem_closure_iff.mp hzcl W hW hzW
    · exact hDense_sdiff ⟨hy, hyx⟩
  have hℳinf : ℳ.Infinite := by
    intro hfin
    let K : Set P := ⋃ B ∈ ℳ, closure B
    have hKclosed : IsClosed K := hfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hx₀K : x₀ ∉ K := by
      rintro ⟨_, ⟨B, rfl⟩, _, ⟨hB, rfl⟩, hx₀B⟩
      obtain ⟨_, _, _, _, _, _, hcl⟩ := hℳgood B hB
      exact (hcl hx₀B).2 rfl
    have hOpen : IsOpen (V \ K) := hVopen.sdiff hKclosed
    have hx₀O : x₀ ∈ V \ K := ⟨hx₀V, hx₀K⟩
    have hnotSing : V \ K ≠ {x₀} := fun heq ↦ hno ⟨x₀, heq ▸ hOpen⟩
    have hex : ∃ z ∈ V \ K, z ≠ x₀ := by
      by_contra h; push Not at h
      exact hnotSing (Subset.antisymm (fun z hz ↦ h z hz) (singleton_subset_iff.mpr hx₀O))
    obtain ⟨z, ⟨hzV, hzK⟩, hzne⟩ := hex
    have hzcl := hDense_sdiff ⟨hzV, hzne⟩
    obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hzcl (V \ K) hOpen ⟨hzV, hzK⟩
    obtain ⟨B, hB, hwB⟩ := hw2
    exact hw1.2 (mem_biUnion hB (subset_closure hwB))
  have : Infinite ℳ := hℳinf.to_subtype
  have : Countable ℳ := hℳcnt.to_subtype
  let _ : Encodable ℳ := Encodable.ofCountable ℳ
  let _ : Denumerable ℳ := Denumerable.ofEncodableOfInfinite ℳ
  let e : ℳ ≃ ℕ := Denumerable.eqv ℳ
  refine ⟨fun k ↦ (e.symm k).val,
    fun k ↦ hGood_open _ (hℳgood _ (e.symm k).property),
    fun k ↦ hGood_ne _ (hℳgood _ (e.symm k).property),
    fun k ↦ hGood_bdd _ (hℳgood _ (e.symm k).property),
    fun k ↦ (by
      obtain ⟨_, _, _, _, _, _, hcl⟩ := hℳgood _ (e.symm k).property
      exact hcl.trans sdiff_subset),
    fun k ↦ hGood_diam _ (hℳgood _ (e.symm k).property),
    fun i j hij ↦ hℳdisj (e.symm i).property (e.symm j).property
      (fun heq ↦ hij (e.symm.injective (Subtype.ext heq))),
    ?_⟩
  refine hDenseV.trans (closure_mono ?_)
  rintro x ⟨B, hB, hxB⟩
  exact mem_iUnion.mpr ⟨e ⟨B, hB⟩, by simpa using hxB⟩

omit [CompleteSpace P] in
/-- A shrinking Cantor-style scheme of open subsets of a crowded complete separable metric space
indexed by finite sequences of natural numbers. -/
private theorem exists_baire_open_scheme (hno : ¬ HasIsolatedPoint P) :
    ∃ U : (n : ℕ) → (Fin n → ℕ) → Set P,
      (∀ w : Fin 0 → ℕ, U 0 w = univ) ∧
      (∀ n w, IsOpen (U n w)) ∧
      (∀ n w, (U n w).Nonempty) ∧
      (∀ n (w : Fin (n + 1) → ℕ), Bornology.IsBounded (U (n + 1) w)) ∧
      (∀ n (w : Fin (n + 1) → ℕ), closure (U (n + 1) w) ⊆ U n (fun i ↦ w i.castSucc)) ∧
      (∀ n (w : Fin (n + 1) → ℕ), Metric.diam (U (n + 1) w) ≤ (1 / 2 : ℝ) ^ (n + 1)) ∧
      (∀ n (w : Fin n → ℕ),
        U n w ⊆ closure (⋃ k : ℕ, U (n + 1) (Fin.snoc (α := fun _ ↦ ℕ) w k))) ∧
      (∀ (n : ℕ) {w₁ w₂ : Fin n → ℕ}, w₁ ≠ w₂ → Disjoint (U n w₁) (U n w₂)) := by
  classical
  have hStep : ∀ (n : ℕ) (V : Set P), IsOpen V → V.Nonempty →
      ∃ U : ℕ → Set P,
        (∀ k, IsOpen (U k)) ∧ (∀ k, (U k).Nonempty) ∧
        (∀ k, Bornology.IsBounded (U k)) ∧
        (∀ k, closure (U k) ⊆ V) ∧
        (∀ k, Metric.diam (U k) ≤ (1 / 2 : ℝ) ^ (n + 1)) ∧
        Pairwise (Disjoint on U) ∧
        V ⊆ closure (⋃ k, U k) :=
    fun n V hVo hVne ↦ exists_dense_disjoint_open_balls hno hVo hVne (by positivity)
  let scheme : (n : ℕ) → (Fin n → ℕ) → {S : Set P // IsOpen S ∧ S.Nonempty} :=
    Nat.rec (fun _ ↦ ⟨univ, isOpen_univ, univ_nonempty⟩)
      (fun n prev w ↦
        let parent := prev (fun i ↦ w i.castSucc)
        let children := Classical.choose (hStep n parent.val parent.property.1 parent.property.2)
        let hch := Classical.choose_spec (hStep n parent.val parent.property.1 parent.property.2)
        ⟨children (w (Fin.last n)), hch.1 _, hch.2.1 _⟩)
  let U (n : ℕ) (w : Fin n → ℕ) : Set P := (scheme n w).val
  have hUzero : ∀ w : Fin 0 → ℕ, U 0 w = univ := fun _ ↦ rfl
  have hUsucc : ∀ (n : ℕ) (w : Fin (n + 1) → ℕ),
      U (n + 1) w = Classical.choose
        (hStep n (U n (fun i ↦ w i.castSucc))
          (scheme n (fun i ↦ w i.castSucc)).property.1
          (scheme n (fun i ↦ w i.castSucc)).property.2) (w (Fin.last n)) := fun _ _ ↦ rfl
  have hUopen : ∀ n w, IsOpen (U n w) := fun n w ↦ (scheme n w).property.1
  have hUne : ∀ n w, (U n w).Nonempty := fun n w ↦ (scheme n w).property.2
  have hUbdd : ∀ n (w : Fin (n + 1) → ℕ), Bornology.IsBounded (U (n + 1) w) := fun n w ↦ by
    rw [hUsucc]
    exact (Classical.choose_spec (hStep n (U n (fun i ↦ w i.castSucc))
      (scheme n _).property.1 (scheme n _).property.2)).2.2.1 _
  have hUcl : ∀ n (w : Fin (n + 1) → ℕ),
      closure (U (n + 1) w) ⊆ U n (fun i ↦ w i.castSucc) := fun n w ↦ by
    rw [hUsucc]
    exact (Classical.choose_spec (hStep n (U n (fun i ↦ w i.castSucc))
      (scheme n _).property.1 (scheme n _).property.2)).2.2.2.1 _
  have hUdiam : ∀ n (w : Fin (n + 1) → ℕ),
      Metric.diam (U (n + 1) w) ≤ (1 / 2 : ℝ) ^ (n + 1) := fun n w ↦ by
    rw [hUsucc]
    exact (Classical.choose_spec (hStep n (U n (fun i ↦ w i.castSucc))
      (scheme n _).property.1 (scheme n _).property.2)).2.2.2.2.1 _
  have hUeq_snoc : ∀ (n : ℕ) (w : Fin n → ℕ) (k : ℕ),
      U (n + 1) (Fin.snoc (α := fun _ ↦ ℕ) w k) =
        Classical.choose (hStep n (U n w) (scheme n w).property.1 (scheme n w).property.2) k := by
    intro n w k
    have hk : (fun i : Fin n ↦ Fin.snoc (α := fun _ ↦ ℕ) w k i.castSucc) = w := by
      ext i; simp
    rw [hUsucc]
    simp only [Fin.snoc_last]
    revert hk
    generalize (fun i : Fin n ↦ Fin.snoc (α := fun _ ↦ ℕ) w k i.castSucc) = w'
    rintro rfl
    rfl
  have hUdisj : ∀ n (w : Fin n → ℕ) {a b : ℕ}, a ≠ b →
      Disjoint (U (n + 1) (Fin.snoc (α := fun _ ↦ ℕ) w a))
        (U (n + 1) (Fin.snoc (α := fun _ ↦ ℕ) w b)) := fun n w a b hab ↦ by
    rw [hUeq_snoc n w a, hUeq_snoc n w b]
    exact (Classical.choose_spec
      (hStep n (U n w) (scheme n w).property.1 (scheme n w).property.2)).2.2.2.2.2.1 hab
  have hUdense : ∀ n (w : Fin n → ℕ),
      U n w ⊆ closure (⋃ k : ℕ, U (n + 1) (Fin.snoc (α := fun _ ↦ ℕ) w k)) := fun n w ↦ by
    simp_rw [hUeq_snoc n w]
    exact (Classical.choose_spec
      (hStep n (U n w) (scheme n w).property.1 (scheme n w).property.2)).2.2.2.2.2.2
  have hLevelDisj : ∀ (n : ℕ) {w₁ w₂ : Fin n → ℕ}, w₁ ≠ w₂ → Disjoint (U n w₁) (U n w₂) := by
    intro n
    induction n with
    | zero => intro w₁ w₂ hne; exact (hne (Subsingleton.elim w₁ w₂)).elim
    | succ n ih =>
      intro w₁ w₂ hne
      let p₁ : Fin n → ℕ := fun i ↦ w₁ i.castSucc
      let p₂ : Fin n → ℕ := fun i ↦ w₂ i.castSucc
      by_cases hp : p₁ = p₂
      · have hlast : w₁ (Fin.last n) ≠ w₂ (Fin.last n) := by
          intro hlast
          apply hne; ext i
          refine Fin.lastCases hlast (fun j ↦ congr_fun hp j) i
        have hw₁ : w₁ = Fin.snoc (α := fun _ ↦ ℕ) p₁ (w₁ (Fin.last n)) := by
          ext i; refine Fin.lastCases (by simp) (fun j ↦ by simp [p₁]) i
        have hw₂ : w₂ = Fin.snoc (α := fun _ ↦ ℕ) p₁ (w₂ (Fin.last n)) := by
          ext i; refine Fin.lastCases (by simp) (fun j ↦ by simp [p₁, hp, p₂]) i
        rw [hw₁, hw₂]
        exact hUdisj n p₁ hlast
      · exact (ih hp).mono (subset_closure.trans (hUcl n w₁)) (subset_closure.trans (hUcl n w₂))
  exact ⟨U, hUzero, hUopen, hUne, hUbdd, hUcl, hUdiam, hUdense, hLevelDisj⟩

/-- **Crowded Complete Separable Metric Baire-Space Embedding**: every nonempty complete separable
metric space with no isolated points contains a dense `G_δ` subspace homeomorphic to `ℕ → ℕ`. -/
theorem exists_isEmbedding_baire_dense_gdelta_metric
    (hno : ¬ HasIsolatedPoint P) :
    ∃ e : (ℕ → ℕ) → P, Topology.IsEmbedding e ∧ Dense (range e) ∧ IsGδ (range e) := by
  classical
  obtain ⟨U, hUzero, hUopen, hUne, hUbdd, hUcl, hUdiam, hUdense, hLevelDisj⟩ :=
    exists_baire_open_scheme hno
  let pref (f : ℕ → ℕ) (n : ℕ) : Fin n → ℕ := fun i ↦ f i.val
  have hAnti : ∀ f : ℕ → ℕ, Antitone (fun n ↦ closure (U n (pref f n))) := fun f ↦
    antitone_nat_of_succ_le fun n ↦ by
      have hcast : (fun i : Fin n ↦ pref f (n + 1) i.castSucc) = pref f n := rfl
      exact (hUcl n (pref f (n + 1))).trans (hcast ▸ subset_closure)
  have hBranch_ne : ∀ f : ℕ → ℕ, (⋂ n, U n (pref f n)).Nonempty := fun f ↦ by
    choose pts hpts using fun n ↦ hUne n (pref f n)
    have hCauchy : CauchySeq pts := by
      rw [Metric.cauchySeq_iff]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
      refine ⟨N + 1, fun m hm n hn ↦ ?_⟩
      have hm' : pts m ∈ closure (U (N + 1) (pref f (N + 1))) :=
        hAnti f hm (subset_closure (hpts m))
      have hn' : pts n ∈ closure (U (N + 1) (pref f (N + 1))) :=
        hAnti f hn (subset_closure (hpts n))
      calc dist (pts m) (pts n)
          ≤ Metric.diam (closure (U (N + 1) (pref f (N + 1)))) :=
            Metric.dist_le_diam_of_mem (hUbdd N _).closure hm' hn'
        _ = Metric.diam (U (N + 1) (pref f (N + 1))) := Metric.diam_closure _
        _ ≤ (1 / 2 : ℝ) ^ (N + 1) := hUdiam N _
        _ ≤ (1 / 2 : ℝ) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ N)
        _ < ε := hN
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hCauchy
    refine ⟨x, mem_iInter.mpr fun n ↦ ?_⟩
    have hxcl : x ∈ closure (U (n + 1) (pref f (n + 1))) :=
      isClosed_closure.mem_of_tendsto hx (eventually_atTop.mpr ⟨n + 1, fun m hm ↦
        hAnti f hm (subset_closure (hpts m))⟩)
    exact hUcl n (pref f (n + 1)) hxcl
  choose e he using hBranch_ne
  have he_mem : ∀ f n, e f ∈ U n (pref f n) := fun f n ↦ mem_iInter.mp (he f) n
  have he_inj : Function.Injective e := by
    intro f g hfg
    by_contra hne
    have hex : ∃ n, f n ≠ g n := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨n, hn⟩ := hex
    have hpw : pref f (n + 1) ≠ pref g (n + 1) := fun h ↦
      hn (congr_fun h ⟨n, Nat.lt_succ_self n⟩)
    exact Set.disjoint_left.mp (hLevelDisj (n + 1) hpw) (he_mem f (n + 1)) (hfg ▸ he_mem g (n + 1))
  have he_cont : Continuous e := by
    rw [continuous_iff_continuousAt]
    intro f
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    have hnb : {g : ℕ → ℕ | ∀ i : Fin (N + 1), g i.val = f i.val} ∈ 𝓝 f := by
      have hEq : {g : ℕ → ℕ | ∀ i : Fin (N + 1), g i.val = f i.val} =
          ⋂ i : Fin (N + 1), {g : ℕ → ℕ | g i.val = f i.val} := by ext g; simp
      rw [hEq]
      exact Filter.iInter_mem.mpr fun i ↦
        show (fun g : ℕ → ℕ ↦ g i.val) ⁻¹' {f i.val} ∈ 𝓝 f from
          ((isOpen_discrete {f i.val}).preimage (continuous_apply i.val)).mem_nhds rfl
    refine Filter.mem_of_superset hnb fun g hg ↦ ?_
    have hpref : pref g (N + 1) = pref f (N + 1) := funext hg
    have hgU : e g ∈ U (N + 1) (pref f (N + 1)) := hpref ▸ he_mem g (N + 1)
    have hfU : e f ∈ U (N + 1) (pref f (N + 1)) := he_mem f (N + 1)
    calc dist (e g) (e f)
        ≤ Metric.diam (U (N + 1) (pref f (N + 1))) :=
          Metric.dist_le_diam_of_mem (hUbdd N _) hgU hfU
      _ ≤ (1 / 2 : ℝ) ^ (N + 1) := hUdiam N _
      _ ≤ (1 / 2 : ℝ) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ N)
      _ < ε := hN
  have he_emb : Topology.IsEmbedding e := by
    refine ⟨⟨?_⟩, he_inj⟩
    apply le_antisymm
    · exact he_cont.le_induced
    · intro s hs
      rw [isOpen_induced_iff]
      have hloc : ∀ f ∈ s, ∃ N : ℕ, {g : ℕ → ℕ | pref g N = pref f N} ⊆ s := by
        intro f hf
        rw [isOpen_iff_mem_nhds] at hs
        have hnhds := hs f hf
        rw [nhds_pi, Filter.mem_pi'] at hnhds
        obtain ⟨I, t, ht, htsub⟩ := hnhds
        let N := I.sup (fun i ↦ i + 1)
        refine ⟨N, fun g hg ↦ htsub fun i hi ↦ ?_⟩
        have hiN : i < N := Nat.lt_of_lt_of_le (Nat.lt_succ_self i)
          (Finset.le_sup (f := fun j ↦ j + 1) hi)
        have hgi : g i = f i := congr_fun hg ⟨i, hiN⟩
        rw [hgi]
        exact mem_of_mem_nhds (ht i)
      choose N hN using fun (f : s) ↦ hloc f.val f.property
      refine ⟨⋃ f : s, U (N f) (pref f.val (N f)),
        isOpen_iUnion fun f ↦ hUopen _ _, ?_⟩
      ext g
      simp only [mem_preimage, mem_iUnion]
      constructor
      · rintro ⟨f, hgf⟩
        have hpref : pref g (N f) = pref f.val (N f) := by
          by_contra hne
          exact Set.disjoint_left.mp (hLevelDisj (N f) hne) (he_mem g (N f)) hgf
        exact hN f hpref
      · intro hg
        exact ⟨⟨g, hg⟩, he_mem g (N ⟨g, hg⟩)⟩
  let W (n : ℕ) : Set P := ⋃ w : Fin n → ℕ, U n w
  have hWopen : ∀ n, IsOpen (W n) := fun n ↦ isOpen_iUnion fun w ↦ hUopen n w
  have hWdense : ∀ n, Dense (W n) := by
    intro n
    induction n with
    | zero =>
      intro x
      exact subset_closure (mem_iUnion.mpr ⟨Fin.elim0, hUzero Fin.elim0 ▸ mem_univ x⟩)
    | succ n ih =>
      intro x
      rw [← closure_eq_iff_isClosed.mpr isClosed_closure]
      have hsub : W n ⊆ closure (W (n + 1)) := by
        rintro y ⟨_, ⟨w, rfl⟩, hyw⟩
        refine closure_mono ?_ (hUdense n w hyw)
        rintro z ⟨_, ⟨k, rfl⟩, hzk⟩
        exact mem_iUnion.mpr ⟨Fin.snoc (α := fun _ ↦ ℕ) w k, hzk⟩
      exact closure_mono hsub (ih x)
  have hRangeEq : range e = ⋂ n, W n := by
    ext x
    constructor
    · rintro ⟨f, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨pref f n, he_mem f n⟩
    · intro hx
      have huniq : ∀ n, ∃ w : Fin n → ℕ, x ∈ U n w := fun n ↦ mem_iUnion.mp (mem_iInter.mp hx n)
      choose w hw using huniq
      have hcompat : ∀ n (i : Fin n), w (n + 1) i.castSucc = w n i := fun n ↦ by
        have hmem : x ∈ U n (fun i : Fin n ↦ w (n + 1) i.castSucc) :=
          hUcl n (w (n + 1)) (subset_closure (hw (n + 1)))
        have heq : (fun i : Fin n ↦ w (n + 1) i.castSucc) = w n := by
          by_contra hne
          exact Set.disjoint_left.mp (hLevelDisj n hne) hmem (hw n)
        exact congr_fun heq
      let f : ℕ → ℕ := fun n ↦ w (n + 1) (Fin.last n)
      have hprefEq : ∀ n, pref f n = w n := by
        intro n
        induction n with
        | zero => ext i; exact Fin.elim0 i
        | succ n ih =>
          ext i
          refine Fin.lastCases (by simp [pref, f]) (fun j ↦ ?_) i
          have h1 : pref f (n + 1) j.castSucc = pref f n j := rfl
          rw [h1, ih, ← hcompat n j]
      refine ⟨f, ?_⟩
      apply eq_of_forall_dist_le
      intro ε hε
      obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
      have hxN : x ∈ U (N + 1) (pref f (N + 1)) := (hprefEq (N + 1)).symm ▸ hw (N + 1)
      calc dist (e f) x
          ≤ Metric.diam (U (N + 1) (pref f (N + 1))) :=
            Metric.dist_le_diam_of_mem (hUbdd N _) (he_mem f (N + 1)) hxN
        _ ≤ (1 / 2 : ℝ) ^ (N + 1) := hUdiam N _
        _ ≤ (1 / 2 : ℝ) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ N)
        _ ≤ ε := hN.le
  refine ⟨e, he_emb, ?_, ?_⟩
  · rw [hRangeEq]
    exact dense_iInter_of_isOpen hWopen hWdense
  · rw [hRangeEq]
    exact IsGδ.iInter_of_isOpen hWopen

end CrowdedPolishBaire

/-- **Crowded Polish Baire-Space Embedding**: every nonempty Polish space with no isolated points
contains a dense `G_δ` subspace homeomorphic to `ℕ → ℕ`. -/
theorem exists_isEmbedding_baire_dense_gdelta {P : Type*} [TopologicalSpace P] [PolishSpace P]
    [Nonempty P] (hno : ¬ HasIsolatedPoint P) :
    ∃ e : (ℕ → ℕ) → P, Topology.IsEmbedding e ∧ Dense (range e) ∧ IsGδ (range e) := by
  let _ := upgradeIsCompletelyMetrizable P
  exact exists_isEmbedding_baire_dense_gdelta_metric (P := P) hno

/-! ## Part 2: Cichoń's diagram invariants and invariance across crowded Polish spaces -/

/-- The covering number `cov(ℳ(X))` of the meagre ideal on a topological space `X`: least
cardinality of a family of meagre subsets covering `X`. -/
def meagreCoveringNumberOf (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  sInf {κ | ∃ ℱ : Set (Set X), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}

/-- The uniformity number `non(ℳ(X))` of the meagre ideal on a topological space `X`: least
cardinality of a non-meagre subset of `X`. -/
def meagreUniformityNumberOf (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  sInf {κ | ∃ S : Set X, ¬ IsMeagre S ∧ #S = κ}

/-- **`cov(ℳ)`**: least cardinality of a family of meagre subsets of Baire space `ℕ → ℕ` covering
`ℕ → ℕ`. -/
def meagreCoveringNumber : Cardinal.{0} := meagreCoveringNumberOf (ℕ → ℕ)

/-- **`non(ℳ)`**: least cardinality of a non-meagre subset of Baire space `ℕ → ℕ`. -/
def meagreUniformityNumber : Cardinal.{0} := meagreUniformityNumberOf (ℕ → ℕ)

/-- **`cov(𝒩)`**: least cardinality of a family of Lebesgue-null subsets of `ℝ` covering `ℝ`. -/
def nullCoveringNumber : Cardinal.{0} :=
  sInf {κ | ∃ ℱ : Set (Set ℝ), (∀ N ∈ ℱ, volume N = 0) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}

/-- **`non(𝒩)`**: least cardinality of a subset of `ℝ` not of Lebesgue measure zero. -/
def nullUniformityNumber : Cardinal.{0} :=
  sInf {κ | ∃ S : Set ℝ, volume S ≠ 0 ∧ #S = κ}

/-- If `e : X → Y` is a topological embedding with dense range, then pulling back a nowhere-dense
subset of `Y` along `e` gives a nowhere-dense subset of `X`. -/
theorem isNowhereDense_preimage_of_isEmbedding_dense {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {e : X → Y} (he : Topology.IsEmbedding e) (hd : Dense (range e))
    {F : Set Y} (hF : IsNowhereDense F) : IsNowhereDense (e ⁻¹' F) := by
  change interior (closure (e ⁻¹' F)) = ∅
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hne
  have hopen : IsOpen (interior (closure (e ⁻¹' F))) := isOpen_interior
  obtain ⟨V, hVopen, hVeq⟩ := he.isInducing.isOpen_iff.mp hopen
  have hVne : V.Nonempty := ⟨e x, by rw [← mem_preimage, hVeq]; exact hx⟩
  have hVsub : V ⊆ closure F := by
    have hVdense : V ⊆ closure (V ∩ range e) := fun y hy ↦ by
      rw [mem_closure_iff]
      intro W hW hyW
      obtain ⟨z, hzW, hzR⟩ := mem_closure_iff.mp (hd y) (W ∩ V) (hW.inter hVopen) ⟨hyW, hy⟩
      exact ⟨z, hzW.1, hzW.2, hzR⟩
    refine hVdense.trans (closure_minimal ?_ isClosed_closure)
    rintro y ⟨hyV, x', rfl⟩
    have hx' : x' ∈ closure (e ⁻¹' F) := interior_subset (hVeq ▸ hyV)
    exact (he.continuous.closure_preimage_subset F) hx'
  have hVint : V ⊆ interior (closure F) := interior_maximal hVsub hVopen
  obtain ⟨y, hy⟩ := hVne
  have : y ∈ (∅ : Set Y) := hF ▸ hVint hy
  exact this

/-- If `e : X → Y` is a topological embedding with dense range, then pulling back a meagre subset
of `Y` along `e` yields a meagre subset of `X`. -/
theorem isMeagre_preimage_of_isEmbedding_dense {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {e : X → Y} (he : Topology.IsEmbedding e) (hd : Dense (range e))
    {M : Set Y} (hM : IsMeagre M) : IsMeagre (e ⁻¹' M) := by
  obtain ⟨𝒮, h𝒮nd, h𝒮cnt, hMsub⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  refine isMeagre_iff_countable_union_isNowhereDense.mpr
    ⟨(preimage e) '' 𝒮, ?_, h𝒮cnt.image _, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact isNowhereDense_preimage_of_isEmbedding_dense he hd (h𝒮nd F hF)
  · intro x hx
    obtain ⟨F, hF, hFx⟩ := hMsub hx
    exact ⟨e ⁻¹' F, ⟨F, hF, rfl⟩, hFx⟩

/-- The complement of a dense `G_δ` subset is meagre. -/
theorem isMeagre_compl_of_dense_isGδ {X : Type*} [TopologicalSpace X] {G : Set X}
    (hd : Dense G) (hG : IsGδ G) : IsMeagre Gᶜ := by
  obtain ⟨U, hUopen, hUcnt, hGeq⟩ := hG
  rw [hGeq, show (⋂₀ U)ᶜ = ⋃ V ∈ U, Vᶜ by ext x; simp]
  refine isMeagre_biUnion hUcnt fun V hV ↦ ?_
  have hVdense : Dense V := hd.mono (hGeq ▸ sInter_subset_of_mem hV)
  exact IsNowhereDense.isMeagre (by
    change interior (closure Vᶜ) = ∅
    rw [(hUopen V hV).isClosed_compl.closure_eq, interior_compl, hVdense.closure_eq, compl_univ])

/-- Every nonempty crowded Polish space has the same `cov(ℳ)` as Baire space `ℕ → ℕ`. -/
theorem meagreCoveringNumberOf_eq_baire (P : Type) [TopologicalSpace P] [PolishSpace P]
    [Nonempty P] (hno : ¬ HasIsolatedPoint P) :
    meagreCoveringNumberOf P = meagreCoveringNumber := by
  obtain ⟨e, he, hd, hG⟩ := exists_isEmbedding_baire_dense_gdelta (P := P) hno
  have hcomplM : IsMeagre (range e)ᶜ := isMeagre_compl_of_dense_isGδ hd hG
  have hBaire_not_meagre : ¬ IsMeagre (univ : Set (ℕ → ℕ)) := univ_not_isMeagre_of_baire
  have hSingleP : ∀ x : P, IsMeagre ({x} : Set P) := fun x ↦
    IsNowhereDense.isMeagre (by
      change interior (closure ({x} : Set P)) = ∅
      rw [closure_singleton]
      by_contra hne
      obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.mp hne
      have hyx : y = x := interior_subset hy
      subst hyx
      have hEq : interior ({y} : Set P) = {y} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hy)
      exact hno ⟨y, hEq ▸ isOpen_interior⟩)
  have hSingleB : ∀ x : ℕ → ℕ, IsMeagre ({x} : Set (ℕ → ℕ)) := fun x ↦ by
    have h := hSingleP (e x)
    have hpre : e ⁻¹' {e x} = {x} := by ext y; simp [he.injective.eq_iff]
    exact hpre ▸ isMeagre_preimage_of_isEmbedding_dense he hd h
  have hneP :
      {κ | ∃ ℱ : Set (Set P), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
    ⟨_, (fun x : P ↦ ({x} : Set P)) '' univ,
      by rintro _ ⟨x, _, rfl⟩; exact hSingleP x,
      by ext x; simp, rfl⟩
  have hneB :
      {κ | ∃ ℱ : Set (Set (ℕ → ℕ)), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
    ⟨_, (fun x : ℕ → ℕ ↦ ({x} : Set (ℕ → ℕ))) '' univ,
      by rintro _ ⟨x, _, rfl⟩; exact hSingleB x,
      by ext x; simp, rfl⟩
  apply le_antisymm
  · obtain ⟨ℱ, hℱm, hℱcov, hℱcard⟩ := csInf_mem hneB
    change meagreCoveringNumberOf P ≤ sInf _
    rw [← hℱcard]
    let 𝒢 : Set (Set P) := insert (range e)ᶜ ((image e) '' ℱ)
    have h𝒢m : ∀ M ∈ 𝒢, IsMeagre M := by
      rintro M (rfl | ⟨A, hA, rfl⟩)
      · exact hcomplM
      · exact he.isInducing.isMeagre_image (hℱm A hA)
    have h𝒢cov : ⋃₀ 𝒢 = univ := by
      ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hy : y ∈ range e
      · obtain ⟨f, rfl⟩ := hy
        have hf : f ∈ ⋃₀ ℱ := hℱcov.symm ▸ mem_univ f
        obtain ⟨A, hA, hfA⟩ := hf
        exact ⟨e '' A, Or.inr ⟨A, hA, rfl⟩, mem_image_of_mem e hfA⟩
      · exact ⟨(range e)ᶜ, Or.inl rfl, hy⟩
    have hInfℱ : ℵ₀ ≤ #ℱ := by
      by_contra hlt
      have hcnt : ℱ.Countable := Cardinal.mk_le_aleph0_iff.mp (le_of_lt (not_le.mp hlt))
      have hm : IsMeagre (⋃₀ ℱ) := by rw [sUnion_eq_biUnion]; exact isMeagre_biUnion hcnt hℱm
      exact hBaire_not_meagre (hℱcov ▸ hm)
    have hcard𝒢 : #𝒢 ≤ #ℱ := by
      calc #𝒢 ≤ #((image e) '' ℱ) + 1 := Cardinal.mk_insert_le
        _ ≤ #ℱ + 1 := by gcongr; exact Cardinal.mk_image_le
        _ = #ℱ := Cardinal.add_one_eq hInfℱ
    have hle : meagreCoveringNumberOf P ≤ #𝒢 := csInf_le' ⟨𝒢, h𝒢m, h𝒢cov, rfl⟩
    exact hle.trans hcard𝒢
  · obtain ⟨ℱ, hℱm, hℱcov, hℱcard⟩ := csInf_mem hneP
    change meagreCoveringNumber ≤ sInf _
    rw [← hℱcard]
    let 𝒢 : Set (Set (ℕ → ℕ)) := (preimage e) '' ℱ
    have h𝒢m : ∀ M ∈ 𝒢, IsMeagre M := by
      rintro _ ⟨A, hA, rfl⟩
      exact isMeagre_preimage_of_isEmbedding_dense he hd (hℱm A hA)
    have h𝒢cov : ⋃₀ 𝒢 = univ := by
      ext f
      simp only [mem_sUnion, mem_univ, iff_true]
      have hf : e f ∈ ⋃₀ ℱ := hℱcov.symm ▸ mem_univ (e f)
      obtain ⟨A, hA, hfA⟩ := hf
      exact ⟨e ⁻¹' A, ⟨A, hA, rfl⟩, hfA⟩
    have hle : meagreCoveringNumber ≤ #𝒢 := csInf_le' ⟨𝒢, h𝒢m, h𝒢cov, rfl⟩
    exact hle.trans Cardinal.mk_image_le

/-- Every nonempty crowded Polish space has the same `non(ℳ)` as Baire space `ℕ → ℕ`. -/
theorem meagreUniformityNumberOf_eq_baire (P : Type) [TopologicalSpace P] [PolishSpace P]
    [Nonempty P] (hno : ¬ HasIsolatedPoint P) :
    meagreUniformityNumberOf P = meagreUniformityNumber := by
  obtain ⟨e, he, hd, hG⟩ := exists_isEmbedding_baire_dense_gdelta (P := P) hno
  have hcomplM : IsMeagre (range e)ᶜ := isMeagre_compl_of_dense_isGδ hd hG
  have hBaire_not_meagre : ¬ IsMeagre (univ : Set (ℕ → ℕ)) := univ_not_isMeagre_of_baire
  have hP_not_meagre : ¬ IsMeagre (univ : Set P) := univ_not_isMeagre_of_baire
  have hneB : {κ | ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, univ, hBaire_not_meagre, rfl⟩
  have hneP : {κ | ∃ S : Set P, ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, univ, hP_not_meagre, rfl⟩
  apply le_antisymm
  · obtain ⟨S, hS, hScard⟩ := csInf_mem hneB
    change meagreUniformityNumberOf P ≤ sInf _
    rw [← hScard]
    have himg : ¬ IsMeagre (e '' S) := fun hm ↦ by
      have hpre := isMeagre_preimage_of_isEmbedding_dense he hd hm
      rw [preimage_image_eq S he.injective] at hpre
      exact hS hpre
    have hle : meagreUniformityNumberOf P ≤ #(e '' S) := csInf_le' ⟨e '' S, himg, rfl⟩
    exact hle.trans Cardinal.mk_image_le
  · obtain ⟨T, hT, hTcard⟩ := csInf_mem hneP
    change meagreUniformityNumber ≤ sInf _
    rw [← hTcard]
    have hpre : ¬ IsMeagre (e ⁻¹' T) := fun hm ↦ by
      have himg : IsMeagre (e '' (e ⁻¹' T)) := he.isInducing.isMeagre_image hm
      have hsub : T ⊆ (e '' (e ⁻¹' T)) ∪ (range e)ᶜ := fun y hy ↦ by
        by_cases hyr : y ∈ range e
        · obtain ⟨f, rfl⟩ := hyr
          exact Or.inl ⟨f, hy, rfl⟩
        · exact Or.inr hyr
      exact hT ((himg.union hcomplM).mono hsub)
    have hcard : #(e ⁻¹' T) ≤ #T := by
      refine Cardinal.mk_le_of_injective (f := fun x : e ⁻¹' T ↦ (⟨e x.val, x.property⟩ : T)) ?_
      intro x y hxy
      exact Subtype.ext (he.injective (congr_arg Subtype.val hxy))
    have hle : meagreUniformityNumber ≤ #(e ⁻¹' T) := csInf_le' ⟨e ⁻¹' T, hpre, rfl⟩
    exact hle.trans hcard

/-- `ℝ` has no isolated points. -/
theorem not_hasIsolatedPoint_real : ¬ HasIsolatedPoint ℝ := by
  rintro ⟨x, hx⟩
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hx x (mem_singleton x)
  have hmem : x + ε / 2 ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, dist_eq_norm]
    have h1 : x + ε / 2 - x = ε / 2 := by ring
    rw [h1, Real.norm_eq_abs, abs_of_pos (half_pos hε)]
    exact half_lt_self hε
  have heq : x + ε / 2 = x := hsub hmem
  linarith

/-- `cov(ℳ(ℝ)) = cov(ℳ)`. -/
theorem meagreCoveringNumberOf_real : meagreCoveringNumberOf ℝ = meagreCoveringNumber :=
  meagreCoveringNumberOf_eq_baire ℝ not_hasIsolatedPoint_real

/-- `non(ℳ(ℝ)) = non(ℳ)`. -/
theorem meagreUniformityNumberOf_real : meagreUniformityNumberOf ℝ = meagreUniformityNumber :=
  meagreUniformityNumberOf_eq_baire ℝ not_hasIsolatedPoint_real

/-! ## Part 3: ZFC Cichoń's diagram inequalities and Rothberger's inequalities -/

/-- `ℕ → ℕ` is not meagre in itself (Baire category theorem). -/
private theorem baire_univ_not_isMeagre : ¬ IsMeagre (univ : Set (ℕ → ℕ)) :=
  univ_not_isMeagre_of_baire

/-- Every singleton in `ℕ → ℕ` is nowhere dense. -/
private theorem baire_singleton_isNowhereDense (f : ℕ → ℕ) :
    IsNowhereDense ({f} : Set (ℕ → ℕ)) := by
  change interior (closure ({f} : Set (ℕ → ℕ))) = ∅
  rw [closure_singleton]
  by_contra hne
  obtain ⟨g, hg⟩ := Set.ne_empty_iff_nonempty.mp hne
  have hgf : g = f := interior_subset hg
  subst hgf
  have hmem : ({g} : Set (ℕ → ℕ)) ∈ 𝓝 g :=
    Filter.mem_of_superset (isOpen_interior.mem_nhds hg) interior_subset
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨I, t, ht, hsub⟩ := hmem
  let k := I.sup (fun i ↦ i + 1)
  let h : ℕ → ℕ := fun i ↦ if i = k then g k + 1 else g i
  have hh : h ∈ ({g} : Set (ℕ → ℕ)) := hsub fun i hi ↦ by
    have hik : i ≠ k := ne_of_lt (Nat.lt_of_lt_of_le (Nat.lt_succ_self i)
      (Finset.le_sup (f := fun j ↦ j + 1) hi))
    simp [h, hik, mem_of_mem_nhds (ht i)]
  have hgk : h k = g k := congr_fun hh k
  simp [h] at hgk

/-- Every countable subset of `ℕ → ℕ` is meagre. -/
theorem baire_isMeagre_of_countable {S : Set (ℕ → ℕ)} (hS : S.Countable) : IsMeagre S := by
  rw [show S = ⋃ f ∈ S, ({f} : Set (ℕ → ℕ)) by ext; simp]
  exact isMeagre_biUnion hS fun f _ ↦ (baire_singleton_isNowhereDense f).isMeagre

/-- A single coordinate-bound closed set `{f | ∀ n ≥ k, f n ≤ g n}` is nowhere dense in `ℕ → ℕ`. -/
theorem isNowhereDense_eventually_le_from (g : ℕ → ℕ) (k : ℕ) :
    IsNowhereDense {f : ℕ → ℕ | ∀ n ≥ k, f n ≤ g n} := by
  have hcl : IsClosed {f : ℕ → ℕ | ∀ n ≥ k, f n ≤ g n} := by
    have hEq : {f : ℕ → ℕ | ∀ n ≥ k, f n ≤ g n} =
        ⋂ n : {n : ℕ // k ≤ n}, {f : ℕ → ℕ | f n.val ≤ g n.val} := by
      ext f; simp
    rw [hEq]
    exact isClosed_iInter fun n ↦
      show IsClosed ((fun f : ℕ → ℕ ↦ f n.val) ⁻¹' {m : ℕ | m ≤ g n.val}) from
        (isClosed_discrete {m : ℕ | m ≤ g n.val}).preimage (continuous_apply n.val)
  change interior (closure {f : ℕ → ℕ | ∀ n ≥ k, f n ≤ g n}) = ∅
  rw [hcl.closure_eq]
  by_contra hne
  obtain ⟨f, hf⟩ := Set.ne_empty_iff_nonempty.mp hne
  have hmem : {h : ℕ → ℕ | ∀ n ≥ k, h n ≤ g n} ∈ 𝓝 f :=
    Filter.mem_of_superset (isOpen_interior.mem_nhds hf) interior_subset
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨I, t, ht, hsub⟩ := hmem
  let m := max k (I.sup (fun i ↦ i + 1))
  let h : ℕ → ℕ := fun i ↦ if i = m then g m + 1 else f i
  have hh : h ∈ {h : ℕ → ℕ | ∀ n ≥ k, h n ≤ g n} := hsub fun i hi ↦ by
    have him : i ≠ m := ne_of_lt (lt_of_lt_of_le (Nat.lt_succ_self i)
      ((Finset.le_sup (f := fun j ↦ j + 1) hi).trans (le_max_right _ _)))
    simp [h, him, mem_of_mem_nhds (ht i)]
  have hhm := hh m (le_max_left _ _)
  simp [h] at hhm

/-- Every eventually bounded family of functions `ℕ → ℕ` is meagre in Baire space. -/
theorem isMeagre_of_isEventuallyBounded {F : Set (ℕ → ℕ)} (hF : IsEventuallyBounded F) :
    IsMeagre F := by
  obtain ⟨g, hg⟩ := hF
  have hsub : F ⊆ ⋃ k : ℕ, {f : ℕ → ℕ | ∀ n ≥ k, f n ≤ g n} := by
    intro f hf
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hg f hf)
    exact mem_iUnion.mpr ⟨k, hk⟩
  exact (isMeagre_iUnion fun k ↦ (isNowhereDense_eventually_le_from g k).isMeagre).mono hsub

/-- **`ℵ₁ ≤ cov(ℳ)`**: Baire space cannot be covered by countably many meagre sets. -/
theorem aleph_one_le_meagreCoveringNumber : ℵ₁ ≤ meagreCoveringNumber := by
  have hne :
      {κ | ∃ ℱ : Set (Set (ℕ → ℕ)), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
    ⟨_, (fun f : ℕ → ℕ ↦ ({f} : Set (ℕ → ℕ))) '' univ,
      by rintro _ ⟨f, _, rfl⟩; exact (baire_singleton_isNowhereDense f).isMeagre,
      by ext f; simp, rfl⟩
  obtain ⟨ℱ, hℱm, hℱcov, hℱcard⟩ := csInf_mem hne
  change ℵ₁ ≤ sInf _
  rw [← hℱcard, Cardinal.aleph_one_le_iff]
  by_contra hle
  have hcnt : ℱ.Countable := Cardinal.mk_le_aleph0_iff.mp (not_lt.mp hle)
  have hm : IsMeagre (⋃₀ ℱ) := by rw [sUnion_eq_biUnion]; exact isMeagre_biUnion hcnt hℱm
  exact baire_univ_not_isMeagre (hℱcov ▸ hm)

/-- **`cov(ℳ) ≤ 𝔡`**: any dominating family gives a meagre covering of Baire space of the same
cardinality. -/
theorem meagreCoveringNumber_le_dominatingNumber : meagreCoveringNumber ≤ dominatingNumber := by
  obtain ⟨𝒟, h𝒟dom, h𝒟card⟩ := exists_dominating_cardinal_eq
  rw [← h𝒟card]
  let M (g : ℕ → ℕ) : Set (ℕ → ℕ) := ⋃ k : ℕ, {f : ℕ → ℕ | ∀ n ≥ k, f n ≤ g n}
  let ℱ : Set (Set (ℕ → ℕ)) := M '' 𝒟
  have hℱm : ∀ A ∈ ℱ, IsMeagre A := by
    rintro _ ⟨g, _, rfl⟩
    exact isMeagre_iUnion fun k ↦ (isNowhereDense_eventually_le_from g k).isMeagre
  have hℱcov : ⋃₀ ℱ = univ := by
    ext f
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨g, hg𝒟, hfg⟩ := h𝒟dom f
    obtain ⟨k, hk⟩ := eventually_atTop.mp hfg
    exact ⟨M g, ⟨g, hg𝒟, rfl⟩, mem_iUnion.mpr ⟨k, hk⟩⟩
  have hle : meagreCoveringNumber ≤ #ℱ := csInf_le' ⟨ℱ, hℱm, hℱcov, rfl⟩
  exact hle.trans Cardinal.mk_image_le

/-- **`cov(ℳ) ≤ 𝔠`**. -/
theorem meagreCoveringNumber_le_continuum : meagreCoveringNumber ≤ 𝔠 :=
  meagreCoveringNumber_le_dominatingNumber.trans dominatingNumber_le_continuum

/-- **`𝔟 ≤ non(ℳ)`**: every non-meagre subset of Baire space is unbounded. -/
theorem boundingNumber_le_meagreUniformityNumber : boundingNumber ≤ meagreUniformityNumber := by
  have hne : {κ | ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, univ, baire_univ_not_isMeagre, rfl⟩
  obtain ⟨S, hS, hScard⟩ := csInf_mem hne
  change boundingNumber ≤ sInf _
  rw [← hScard]
  exact IsUnbounded.boundingNumber_le fun hbdd ↦ hS (isMeagre_of_isEventuallyBounded hbdd)

/-- **`ℵ₁ ≤ non(ℳ)`**. -/
theorem aleph_one_le_meagreUniformityNumber : ℵ₁ ≤ meagreUniformityNumber :=
  aleph_one_le_boundingNumber.trans boundingNumber_le_meagreUniformityNumber

/-- **`non(ℳ) ≤ 𝔠`**. -/
theorem meagreUniformityNumber_le_continuum : meagreUniformityNumber ≤ 𝔠 := by
  have h : meagreUniformityNumber ≤ #(univ : Set (ℕ → ℕ)) :=
    csInf_le' ⟨univ, baire_univ_not_isMeagre, rfl⟩
  refine h.trans_eq ?_
  rw [Cardinal.mk_univ, Cardinal.mk_pi, Cardinal.prod_const, Cardinal.mk_nat]
  simp only [Cardinal.lift_id, Cardinal.aleph0_power_aleph0]

/-- Every subset of Baire space of cardinality `< non(ℳ)` is meagre. -/
theorem isMeagre_of_mk_lt_meagreUniformityNumber {S : Set (ℕ → ℕ)}
    (hS : #S < meagreUniformityNumber) : IsMeagre S := by
  by_contra h
  exact (not_le_of_gt hS) (csInf_le' ⟨S, h, rfl⟩)

/-- Every family of `< cov(ℳ)` meagre subsets of Baire space fails to cover Baire space. -/
theorem sUnion_ne_univ_of_mk_lt_meagreCoveringNumber {ℱ : Set (Set (ℕ → ℕ))}
    (hℱm : ∀ M ∈ ℱ, IsMeagre M) (hℱcard : #ℱ < meagreCoveringNumber) : ⋃₀ ℱ ≠ univ := fun hcov ↦
  (not_le_of_gt hℱcard) (csInf_le' ⟨ℱ, hℱm, hcov, rfl⟩)

/-- Every subset of a crowded Polish space of cardinality `< non(ℳ)` is meagre. -/
theorem isMeagre_of_mk_lt_meagreUniformityNumber_polish {P : Type} [TopologicalSpace P]
    [PolishSpace P] [Nonempty P] (hno : ¬ HasIsolatedPoint P) {S : Set P}
    (hS : #S < meagreUniformityNumber) : IsMeagre S := by
  rw [← meagreUniformityNumberOf_eq_baire P hno] at hS
  by_contra h
  exact (not_le_of_gt hS) (csInf_le' ⟨S, h, rfl⟩)

/-- Every family of `< cov(ℳ)` meagre subsets of a crowded Polish space fails to cover it. -/
theorem sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish {P : Type} [TopologicalSpace P]
    [PolishSpace P] [Nonempty P] (hno : ¬ HasIsolatedPoint P) {ℱ : Set (Set P)}
    (hℱm : ∀ M ∈ ℱ, IsMeagre M) (hℱcard : #ℱ < meagreCoveringNumber) : ⋃₀ ℱ ≠ univ := by
  rw [← meagreCoveringNumberOf_eq_baire P hno] at hℱcard
  intro hcov
  exact (not_le_of_gt hℱcard) (csInf_le' ⟨ℱ, hℱm, hcov, rfl⟩)

/-- **Rothberger's decomposition of `ℝ`**: there exist a meagre set `M ⊆ ℝ` and a Lebesgue-null
set `N ⊆ ℝ` with `M ∪ N = univ` (in fact `N` is a dense `G_δ` null set and `M = Nᶜ`). -/
theorem exists_isMeagre_and_volume_zero_cover_real :
    ∃ (M N : Set ℝ), IsMeagre M ∧ volume N = 0 ∧ M ∪ N = univ := by
  classical
  obtain ⟨q, hq⟩ := exists_surjective_nat ℚ
  let U (n : ℕ) : Set ℝ := ⋃ k : ℕ, Metric.ball (q k : ℝ) ((1 / 2 : ℝ) ^ (n + k + 2))
  have hUopen : ∀ n, IsOpen (U n) := fun n ↦ isOpen_iUnion fun k ↦ Metric.isOpen_ball
  have hUdense : ∀ n, Dense (U n) := fun n ↦ by
    refine Rat.isDenseEmbedding_coe_real.dense.mono ?_
    rintro _ ⟨r, rfl⟩
    obtain ⟨k, rfl⟩ := hq r
    exact mem_iUnion.mpr ⟨k, Metric.mem_ball_self (by positivity)⟩
  let N : Set ℝ := ⋂ n : ℕ, U n
  have hN_Gδ : IsGδ N := IsGδ.iInter_of_isOpen hUopen
  have hN_dense : Dense N := dense_iInter_of_isOpen hUopen hUdense
  have hM_meagre : IsMeagre Nᶜ := isMeagre_compl_of_dense_isGδ hN_dense hN_Gδ
  have hN_vol : volume N = 0 := by
    have hle : ∀ n : ℕ, volume N ≤ ENNReal.ofReal ((1 / 2 : ℝ) ^ n) := fun n ↦ by
      calc volume N ≤ volume (U n) := measure_mono (iInter_subset U n)
        _ ≤ ∑' k : ℕ, volume (Metric.ball (q k : ℝ) ((1 / 2 : ℝ) ^ (n + k + 2))) :=
          measure_iUnion_le _
        _ = ∑' k : ℕ, ENNReal.ofReal (2 * ((1 / 2 : ℝ) ^ (n + k + 2))) := by
          congr 1; ext k; rw [Real.volume_ball]
        _ = ENNReal.ofReal (∑' k : ℕ, 2 * ((1 / 2 : ℝ) ^ (n + k + 2))) := by
          rw [ENNReal.ofReal_tsum_of_nonneg (fun k ↦ by positivity)]
          exact (hasSum_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1)).mul_left
            (2 * (1 / 2 : ℝ) ^ (n + 2)) |>.summable.congr fun k ↦ by ring
        _ = ENNReal.ofReal ((1 / 2 : ℝ) ^ n) := by
          congr 1
          have hsum : HasSum (fun k : ℕ ↦ 2 * ((1 / 2 : ℝ) ^ (n + k + 2)))
              (2 * (1 / 2 : ℝ) ^ (n + 2) * (1 - (1 / 2 : ℝ))⁻¹) :=
            ((hasSum_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1)).mul_left
              (2 * (1 / 2 : ℝ) ^ (n + 2))).congr_fun fun k ↦ by ring
          rw [hsum.tsum_eq]
          ring
    have htend : Tendsto (fun n : ℕ ↦ ENNReal.ofReal ((1 / 2 : ℝ) ^ n)) atTop (𝓝 0) := by
      have h0 : Tendsto (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) atTop (𝓝 0) :=
        tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
      have h1 := (ENNReal.continuous_ofReal.tendsto 0).comp h0
      rw [ENNReal.ofReal_zero] at h1
      exact h1
    exact le_antisymm (ge_of_tendsto htend (Eventually.of_forall hle)) bot_le
  exact ⟨Nᶜ, N, hM_meagre, hN_vol, compl_union_self N⟩

/-- **Rothberger's first inequality (`cov(ℳ) ≤ non(𝒩)`)**: every subset of `ℝ` of cardinality
`< cov(ℳ)` has Lebesgue measure zero. -/
theorem meagreCoveringNumber_le_nullUniformityNumber :
    meagreCoveringNumber ≤ nullUniformityNumber := by
  have hne : {κ | ∃ S : Set ℝ, volume S ≠ 0 ∧ #S = κ}.Nonempty :=
    ⟨_, univ, by simp, rfl⟩
  obtain ⟨S, hSvol, hScard⟩ := csInf_mem hne
  change meagreCoveringNumber ≤ sInf _
  rw [← hScard]
  by_contra hlt
  have hcard : #S < meagreCoveringNumber := not_le.mp hlt
  obtain ⟨M, N, hM, hN, hcov⟩ := exists_isMeagre_and_volume_zero_cover_real
  let ℱ : Set (Set ℝ) := (fun a : ℝ ↦ (fun y ↦ a + y) '' M) '' S
  have hℱm : ∀ A ∈ ℱ, IsMeagre A := by
    rintro _ ⟨a, _, rfl⟩
    exact (Homeomorph.addLeft a).isEmbedding.isInducing.isMeagre_image hM
  have hℱcard : #ℱ < meagreCoveringNumber := Cardinal.mk_image_le.trans_lt hcard
  have hneU := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish
    not_hasIsolatedPoint_real hℱm hℱcard
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x ∉ ⋃₀ ℱ := by
    by_contra h; push Not at h
    exact hneU (eq_univ_of_forall h)
  have hsub : (fun a : ℝ ↦ x - a) '' S ⊆ N := by
    rintro _ ⟨a, haS, rfl⟩
    have hnotM : x - a ∉ M := fun hmem ↦
      hx ⟨(fun y ↦ a + y) '' M, ⟨a, haS, rfl⟩, ⟨x - a, hmem, by ring⟩⟩
    rcases (hcov.symm ▸ mem_univ (x - a) : x - a ∈ M ∪ N) with h1 | h2
    · exact (hnotM h1).elim
    · exact h2
  have hvolImg : volume ((fun a : ℝ ↦ x - a) '' S) = 0 :=
    measure_mono_null hsub hN
  have hvolEq : volume ((fun a : ℝ ↦ x - a) '' S) = volume S := by
    have hEq : (fun a : ℝ ↦ x - a) '' S = (fun y : ℝ ↦ -y + x) ⁻¹' S := by
      ext y
      simp only [mem_image, mem_preimage]
      exact ⟨fun ⟨a, ha, hya⟩ ↦ by
        have : -y + x = a := by linarith
        rwa [this],
        fun hy ↦ ⟨-y + x, hy, by ring⟩⟩
    rw [hEq]
    have hEq2 : (fun y : ℝ ↦ -y + x) ⁻¹' S =
        (fun y : ℝ ↦ (-1 : ℝ) * y) ⁻¹' ((fun z : ℝ ↦ z + x) ⁻¹' S) := by
      ext y; simp [mem_preimage]
    rw [hEq2, Real.volume_preimage_mul_left (show (-1 : ℝ) ≠ 0 by norm_num),
      measure_preimage_add_right]
    simp
  exact hSvol (hvolEq.symm.trans hvolImg)

/-- **Rothberger's second inequality (`cov(𝒩) ≤ non(ℳ)`)**: every subset of `ℝ` of cardinality
`< cov(𝒩)` is meagre. -/
theorem nullCoveringNumber_le_meagreUniformityNumber :
    nullCoveringNumber ≤ meagreUniformityNumber := by
  rw [← meagreUniformityNumberOf_real]
  have hne : {κ | ∃ S : Set ℝ, ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, univ, univ_not_isMeagre_of_baire, rfl⟩
  obtain ⟨S, hSm, hScard⟩ := csInf_mem hne
  change nullCoveringNumber ≤ sInf _
  rw [← hScard]
  by_contra hlt
  have hcard : #S < nullCoveringNumber := not_le.mp hlt
  obtain ⟨M, N, hM, hN, hcov⟩ := exists_isMeagre_and_volume_zero_cover_real
  let ℱ : Set (Set ℝ) := (fun a : ℝ ↦ (fun y ↦ a + y) '' N) '' S
  have hℱn : ∀ A ∈ ℱ, volume A = 0 := by
    rintro _ ⟨a, _, rfl⟩
    dsimp only
    rw [Set.image_add_left, measure_preimage_add, hN]
  have hℱcard : #ℱ < nullCoveringNumber := Cardinal.mk_image_le.trans_lt hcard
  have hneU : ⋃₀ ℱ ≠ univ := fun hu ↦ (not_le_of_gt hℱcard) (csInf_le' ⟨ℱ, hℱn, hu, rfl⟩)
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x ∉ ⋃₀ ℱ := by
    by_contra h; push Not at h
    exact hneU (eq_univ_of_forall h)
  have hsub : (fun a : ℝ ↦ x - a) '' S ⊆ M := by
    rintro _ ⟨a, haS, rfl⟩
    have hnotN : x - a ∉ N := fun hmem ↦
      hx ⟨(fun y ↦ a + y) '' N, ⟨a, haS, rfl⟩, ⟨x - a, hmem, by ring⟩⟩
    rcases (hcov.symm ▸ mem_univ (x - a) : x - a ∈ M ∪ N) with h1 | h2
    · exact h1
    · exact (hnotN h2).elim
  have hmeagImg : IsMeagre ((fun a : ℝ ↦ x - a) '' S) := hM.mono hsub
  let φ : ℝ ≃ₜ ℝ := (Homeomorph.neg ℝ).trans (Homeomorph.addLeft x)
  have hEq : (fun a : ℝ ↦ x - a) '' S = φ '' S := by
    ext y; simp [φ, sub_eq_add_neg]
  rw [hEq] at hmeagImg
  have hSmeag : IsMeagre S := by
    have h := φ.symm.isEmbedding.isInducing.isMeagre_image hmeagImg
    simpa [Set.image_image] using h
  exact hSm hSmeag

/-- **`ℵ₁ ≤ cov(𝒩)`**: `ℝ` cannot be covered by countably many Lebesgue-null sets. -/
theorem aleph_one_le_nullCoveringNumber : ℵ₁ ≤ nullCoveringNumber := by
  have hne : {κ | ∃ ℱ : Set (Set ℝ), (∀ N ∈ ℱ, volume N = 0) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
    ⟨_, (fun x : ℝ ↦ ({x} : Set ℝ)) '' univ,
      by rintro _ ⟨x, _, rfl⟩; simp, by ext x; simp, rfl⟩
  obtain ⟨ℱ, hℱn, hℱcov, hℱcard⟩ := csInf_mem hne
  change ℵ₁ ≤ sInf _
  rw [← hℱcard, Cardinal.aleph_one_le_iff]
  by_contra hle
  have hcnt : ℱ.Countable := Cardinal.mk_le_aleph0_iff.mp (not_lt.mp hle)
  have : Countable ℱ := hcnt.to_subtype
  have h0 : volume (univ : Set ℝ) = 0 := by
    rw [← hℱcov, sUnion_eq_iUnion]
    exact measure_iUnion_null fun A ↦ hℱn A.val A.property
  exact (by simp : volume (univ : Set ℝ) ≠ 0) h0

/-- **`ℵ₁ ≤ non(𝒩)`**: every countable subset of `ℝ` has Lebesgue measure zero. -/
theorem aleph_one_le_nullUniformityNumber : ℵ₁ ≤ nullUniformityNumber :=
  aleph_one_le_meagreCoveringNumber.trans meagreCoveringNumber_le_nullUniformityNumber

/-- **`cov(𝒩) ≤ 𝔠`**. -/
theorem nullCoveringNumber_le_continuum : nullCoveringNumber ≤ 𝔠 :=
  nullCoveringNumber_le_meagreUniformityNumber.trans meagreUniformityNumber_le_continuum

/-- **`non(𝒩) ≤ 𝔠`**. -/
theorem nullUniformityNumber_le_continuum : nullUniformityNumber ≤ 𝔠 := by
  have h : nullUniformityNumber ≤ #(univ : Set ℝ) := csInf_le' ⟨univ, by simp, rfl⟩
  simpa [Cardinal.mk_univ, Cardinal.mk_real] using h

/-! ## Part 4: Axiom implications for Cichoń invariants and `MA(ℵ₁)` -/

/-- `CH → 𝔡 = ℵ₁`. -/
theorem ch_implies_dominatingNumber_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    dominatingNumber = ℵ₁ :=
  le_antisymm (dominatingNumber_le_continuum.trans_eq hCH) aleph_one_le_dominatingNumber

/-- `𝔡 = ℵ₁ → 𝔟 = ℵ₁`. -/
theorem dominatingNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one
    (hD : dominatingNumber = ℵ₁) : boundingNumber = ℵ₁ :=
  le_antisymm (boundingNumber_le_dominatingNumber.trans_eq hD) aleph_one_le_boundingNumber

/-- `𝔡 = ℵ₁ → 𝔰 = ℵ₁`. -/
theorem dominatingNumber_eq_aleph_one_implies_splittingNumber_eq_aleph_one
    (hD : dominatingNumber = ℵ₁) : splittingNumber = ℵ₁ :=
  le_antisymm (splittingNumber_le_dominatingNumber.trans_eq hD) aleph_one_le_splittingNumber

/-- Wrapper for Hechler dominating conditions over a family `F ⊆ ℕ → ℕ`. -/
private structure HechlerCond (F : Set (ℕ → ℕ)) where
  stem : List ℕ
  side : Finset F

private instance (F : Set (ℕ → ℕ)) : Nonempty (HechlerCond F) := ⟨⟨[], ∅⟩⟩

private instance (F : Set (ℕ → ℕ)) : Preorder (HechlerCond F) where
  le p q :=
    p.stem <+: q.stem ∧ p.side ⊆ q.side ∧
      ∀ f ∈ p.side, ∀ i : ℕ, p.stem.length ≤ i → (hq : i < q.stem.length) →
        f.val i ≤ q.stem[i]'hq
  le_refl p := ⟨List.prefix_refl _, Subset.rfl, fun _ _ _ hp hq ↦ (not_lt_of_ge hp hq).elim⟩
  le_trans p q r hpq hqr :=
    ⟨hpq.1.trans hqr.1, hpq.2.1.trans hqr.2.1, fun f hf i hpi hri ↦ by
      by_cases hqi : i < q.stem.length
      · have h1 := hpq.2.2 f hf i hpi hqi
        have h2 : q.stem[i]'hqi = r.stem[i]'hri := List.IsPrefix.getElem hqr.1 hqi
        exact h2 ▸ h1
      · exact hqr.2.2 f (hpq.2.1 hf) i (not_lt.mp hqi) hri⟩

/-- Wrapper for finite sequences of natural numbers ordered by prefix extension (`Add(ω, 1)`). -/
private structure CohenOneCond where
  val : List ℕ

private instance : Nonempty CohenOneCond := ⟨⟨[]⟩⟩

private instance : Preorder CohenOneCond where
  le p q := p.val <+: q.val
  le_refl p := List.prefix_refl p.val
  le_trans _ _ _ := List.IsPrefix.trans

/-- `MA(ℵ₁) → 𝔟 > ℵ₁` (via the `σ`-centred Hechler dominating poset on any family of size `ℵ₁`). -/
theorem maAlephOne_implies_not_boundingNumber_eq_aleph_one
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : boundingNumber ≠ ℵ₁ := by
  classical
  intro hB
  obtain ⟨F, hFunb, hFcard⟩ := exists_unbounded_cardinal_eq
  rw [hB] at hFcard
  have hCCC : SetTheory.CCC (HechlerCond F) := by
    intro A hAnti
    have hInj : Function.Injective (fun a : A ↦ a.val.stem) := by
      intro a b hab
      by_contra hne
      have hincomp := hAnti a.val a.property b.val b.property (fun h ↦ hne (Subtype.ext h))
      apply hincomp
      refine ⟨⟨a.val.stem, a.val.side ∪ b.val.side⟩, ?_, ?_⟩
      · exact ⟨List.prefix_refl _, Finset.subset_union_left,
          fun _ _ _ hp hq ↦ (not_lt_of_ge hp hq).elim⟩
      · refine ⟨?_, Finset.subset_union_right, fun _ _ _ hp hq ↦ ?_⟩
        · simp [hab]
        · have hlen : b.val.stem.length = a.val.stem.length := congrArg List.length hab.symm
          exact (not_lt_of_ge (hlen ▸ hp) hq).elim
    exact Set.countable_iff_exists_injective.mpr
      ⟨(Encodable.encode : List ℕ → ℕ) ∘ (fun a : A ↦ a.val.stem),
        Encodable.encode_injective.comp hInj⟩
  let D_fun (f : F) : Set (HechlerCond F) := {p | f ∈ p.side}
  let D_len (n : ℕ) : Set (HechlerCond F) := {p | n ≤ p.stem.length}
  have hD_fun_upper : ∀ f : F, IsUpperSet (D_fun f) := fun f _ _ hpq hfp ↦ hpq.2.1 hfp
  have hD_fun_cofinal : ∀ f : F, IsCofinal (D_fun f) := fun f p ↦
    ⟨⟨p.stem, insert f p.side⟩, Finset.mem_insert_self f p.side,
      ⟨List.prefix_refl _, Finset.subset_insert _ _,
        fun _ _ _ hp hq ↦ (not_lt_of_ge hp hq).elim⟩⟩
  have hD_len_upper : ∀ n : ℕ, IsUpperSet (D_len n) := fun _ _ _ hpq hnp ↦
    hnp.trans hpq.1.length_le
  have hD_len_cofinal : ∀ n : ℕ, IsCofinal (D_len n) := fun n p ↦ by
    let m := max n p.stem.length
    let extFun : ℕ → ℕ := fun i ↦ p.side.sup (fun f ↦ f.val i)
    let tail : List ℕ :=
      List.ofFn (fun j : Fin (m - p.stem.length) ↦ extFun (p.stem.length + j.val))
    refine ⟨⟨p.stem ++ tail, p.side⟩, ?_,
      ⟨List.prefix_append _ _, Subset.rfl, fun f hf i hpi hqi ↦ ?_⟩⟩
    · simp only [D_len, mem_ofPred_eq, List.length_append, tail, List.length_ofFn]
      omega
    · have hget : (p.stem ++ tail)[i]'hqi =
          tail[i - p.stem.length]'(by
            have hlt := hqi; simp only [List.length_append] at hlt; omega) :=
        List.getElem_append_right hpi
      rw [hget]
      simp only [tail, List.getElem_ofFn, extFun, Nat.add_sub_of_le hpi]
      exact Finset.le_sup (f := fun g : F ↦ g.val i) hf
  let 𝒟 : Set (Set (HechlerCond F)) := range D_fun ∪ range D_len
  have h𝒟spec : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro d (⟨f, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨hD_fun_upper f, hD_fun_cofinal f⟩
    · exact ⟨hD_len_upper n, hD_len_cofinal n⟩
  have h𝒟card : #𝒟 ≤ ℵ₁ := by
    calc #𝒟 ≤ #(range D_fun) + #(range D_len) := Cardinal.mk_union_le _ _
      _ ≤ #F + ℵ₀ := by
        gcongr
        · exact Cardinal.mk_range_le
        · exact Cardinal.mk_range_le.trans (by simp)
      _ = ℵ₁ + ℵ₀ := by rw [hFcard]
      _ = ℵ₁ := Cardinal.add_eq_left (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
  obtain ⟨G, hG⟩ := hMA (HechlerCond F) hCCC 𝒟 h𝒟spec h𝒟card
  have hexAt : ∀ n : ℕ, ∃ p ∈ G, n < p.stem.length := fun n ↦ by
    obtain ⟨p, hpG, hplen⟩ := hG.2 (D_len (n + 1)) (Or.inr ⟨n + 1, rfl⟩)
    exact ⟨p, hpG, Nat.lt_of_succ_le hplen⟩
  choose pAt hpAtG hpAtLen using hexAt
  let g : ℕ → ℕ := fun n ↦ (pAt n).stem[n]'(hpAtLen n)
  apply hFunb
  refine ⟨g, fun f hf ↦ ?_⟩
  obtain ⟨p, hpG, hfp⟩ := hG.2 (D_fun ⟨f, hf⟩) (Or.inl ⟨⟨f, hf⟩, rfl⟩)
  change ∀ᶠ n in atTop, f n ≤ g n
  rw [eventually_atTop]
  refine ⟨p.stem.length, fun n hn ↦ ?_⟩
  obtain ⟨r, hrG, hpr, hqr⟩ := hG.1.2.1 p hpG (pAt n) (hpAtG n)
  have hnr : n < r.stem.length := (hpAtLen n).trans_le hqr.1.length_le
  have h1 : f n ≤ r.stem[n]'hnr := hpr.2.2 ⟨f, hf⟩ hfp n hn hnr
  have h2 : g n = r.stem[n]'hnr := List.IsPrefix.getElem hqr.1 (hpAtLen n)
  exact h2 ▸ h1

/-- `MA(ℵ₁) → 𝔡 > ℵ₁`. -/
theorem maAlephOne_implies_not_dominatingNumber_eq_aleph_one
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : dominatingNumber ≠ ℵ₁ := fun hD ↦
  maAlephOne_implies_not_boundingNumber_eq_aleph_one hMA
    (dominatingNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one hD)

/-- `CH → cov(ℳ) = ℵ₁`. -/
theorem ch_implies_meagreCoveringNumber_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    meagreCoveringNumber = ℵ₁ :=
  le_antisymm (meagreCoveringNumber_le_continuum.trans_eq hCH) aleph_one_le_meagreCoveringNumber

/-- `𝔡 = ℵ₁ → cov(ℳ) = ℵ₁`. -/
theorem dominatingNumber_eq_aleph_one_implies_meagreCoveringNumber_eq_aleph_one
    (hD : dominatingNumber = ℵ₁) : meagreCoveringNumber = ℵ₁ :=
  le_antisymm (meagreCoveringNumber_le_dominatingNumber.trans_eq hD)
    aleph_one_le_meagreCoveringNumber

/-- Meeting all families of at most κ dense open sets on countable posets forces the
covering number of the meagre ideal to exceed κ. Only Cohen forcing is needed. -/
theorem lt_meagreCoveringNumber_of_countable_forcing {κ : Cardinal.{0}}
    (hMA : ∀ (P : Type) [Preorder P] [Nonempty P] [Countable P], ∀ D : Set (Set P),
      (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → #D ≤ κ →
        ∃ G : Set P, SetTheory.IsGenericFilter D G) :
    κ < meagreCoveringNumber := by
  classical
  by_contra! hCov
  have hk := (Cardinal.aleph0_le_aleph 1).trans (aleph_one_le_meagreCoveringNumber.trans hCov)
  have hne :
      {κ | ∃ ℱ : Set (Set (ℕ → ℕ)), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
    ⟨_, (fun f : ℕ → ℕ ↦ ({f} : Set (ℕ → ℕ))) '' univ,
      by rintro _ ⟨f, _, rfl⟩; exact (baire_singleton_isNowhereDense f).isMeagre,
      by ext f; simp, rfl⟩
  obtain ⟨ℱ, hℱm, hℱcov, hℱcard⟩ := csInf_mem hne
  have hℱle : #ℱ ≤ κ := hℱcard.trans_le hCov
  have hDecomp : ∀ M : ℱ, ∃ S : Set (Set (ℕ → ℕ)),
      (∀ F ∈ S, IsNowhereDense F) ∧ S.Countable ∧ M.val ⊆ ⋃₀ S := fun M ↦
    isMeagre_iff_countable_union_isNowhereDense.mp (hℱm M.val M.property)
  choose S hSnd hScnt hSsub using hDecomp
  let 𝒩 : Set (Set (ℕ → ℕ)) := ⋃ M : ℱ, S M
  have h𝒩nd : ∀ F ∈ 𝒩, IsNowhereDense F := by
    rintro F hF; obtain ⟨M, hFM⟩ := mem_iUnion.mp hF; exact hSnd M F hFM
  have h𝒩card : #𝒩 ≤ κ := by
    calc #𝒩 ≤ Cardinal.sum (fun M : ℱ ↦ #(S M)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _M : ℱ ↦ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ fun M ↦ Cardinal.mk_le_aleph0_iff.mpr (hScnt M)
      _ = #ℱ * ℵ₀ := by simp
      _ ≤ κ * ℵ₀ := by gcongr
      _ = κ := Cardinal.mul_eq_left hk hk Cardinal.aleph0_ne_zero
  have : Countable CohenOneCond :=
    Function.Injective.countable (f := CohenOneCond.val) (by
      rintro ⟨a⟩ ⟨b⟩ h
      exact congrArg CohenOneCond.mk h)
  let D_avoid (F : Set (ℕ → ℕ)) : Set CohenOneCond :=
    {p | ∀ f : ℕ → ℕ, (∀ i : Fin p.val.length, f i.val = p.val[i.val]) → f ∉ closure F}
  let D_len (n : ℕ) : Set CohenOneCond := {p | n ≤ p.val.length}
  have hD_avoid_upper : ∀ F : Set (ℕ → ℕ), IsUpperSet (D_avoid F) := by
    intro F p q hpq hp f hf
    refine hp f fun i ↦ ?_
    have hiq : i.val < q.val.length := i.isLt.trans_le hpq.length_le
    exact (hf ⟨i.val, hiq⟩).trans (List.IsPrefix.getElem hpq i.isLt).symm
  have hD_avoid_cofinal : ∀ F ∈ 𝒩, IsCofinal (D_avoid F) := by
    intro F hF p
    let cyl : Set (ℕ → ℕ) := {f : ℕ → ℕ | ∀ i : Fin p.val.length, f i.val = p.val[i.val]}
    have hcyl_open : IsOpen cyl := by
      have hEq : cyl = ⋂ i : Fin p.val.length, {f : ℕ → ℕ | f i.val = p.val[i.val]} := by
        ext f; simp [cyl]
      rw [hEq]
      exact isOpen_iInter_of_finite fun i ↦
        show IsOpen ((fun f : ℕ → ℕ ↦ f i.val) ⁻¹' {p.val[i.val]}) from
          (isOpen_discrete {p.val[i.val]}).preimage (continuous_apply i.val)
    have hcyl_ne : cyl.Nonempty :=
      ⟨fun i ↦ if h : i < p.val.length then p.val[i]'h else 0, fun i ↦ by simp [i.isLt]⟩
    have hnotSub : ¬ cyl ⊆ closure F := fun hsub ↦ by
      have hsubInt : cyl ⊆ interior (closure F) := interior_maximal hsub hcyl_open
      obtain ⟨f, hf⟩ := hcyl_ne
      have : f ∈ (∅ : Set (ℕ → ℕ)) := (h𝒩nd F hF) ▸ hsubInt hf
      exact this
    obtain ⟨f, hfcyl, hfnot⟩ := not_subset.mp hnotSub
    have hopenC : IsOpen (closure F)ᶜ := isClosed_closure.isOpen_compl
    have hnhds : (closure F)ᶜ ∈ 𝓝 f := hopenC.mem_nhds hfnot
    rw [nhds_pi, Filter.mem_pi'] at hnhds
    obtain ⟨I, t, ht, htsub⟩ := hnhds
    let m := max p.val.length (I.sup (fun i ↦ i + 1))
    let q : CohenOneCond := ⟨List.ofFn (fun i : Fin m ↦ f i.val)⟩
    have hpq : p ≤ q := by
      change p.val <+: q.val
      refine List.prefix_iff_getElem?.mpr fun i hi ↦ ?_
      have him : i < m := hi.trans_le (le_max_left _ _)
      simp only [q, List.getElem?_ofFn, him, ↓reduceDIte]
      exact congrArg some (hfcyl ⟨i, hi⟩)
    refine ⟨q, fun g hg hcl ↦ ?_, hpq⟩
    have hgmem : g ∈ (closure F)ᶜ := htsub fun i hi ↦ by
      have him : i < m := lt_of_lt_of_le (Nat.lt_succ_self i)
        ((Finset.le_sup (f := fun j ↦ j + 1) hi).trans (le_max_right _ _))
      have hgi : g i = f i := by
        have hlen : q.val.length = m := List.length_ofFn
        have := hg ⟨i, hlen.symm ▸ him⟩
        simpa [q] using this
      rw [hgi]
      exact mem_of_mem_nhds (ht i)
    exact hgmem hcl
  have hD_len_upper : ∀ n : ℕ, IsUpperSet (D_len n) := fun _ _ _ hpq hnp ↦
    hnp.trans hpq.length_le
  have hD_len_cofinal : ∀ n : ℕ, IsCofinal (D_len n) := fun n p ↦
    ⟨⟨p.val ++ List.replicate n 0⟩, by simp [D_len], List.prefix_append p.val _⟩
  let 𝒟 : Set (Set CohenOneCond) := (D_avoid '' 𝒩) ∪ range D_len
  have h𝒟spec : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro d (⟨F, hF, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨hD_avoid_upper F, hD_avoid_cofinal F hF⟩
    · exact ⟨hD_len_upper n, hD_len_cofinal n⟩
  have h𝒟card : #𝒟 ≤ κ := by
    calc #𝒟 ≤ #(D_avoid '' 𝒩) + #(range D_len) := Cardinal.mk_union_le _ _
      _ ≤ #𝒩 + ℵ₀ := by
        gcongr
        · exact Cardinal.mk_image_le
        · exact Cardinal.mk_range_le.trans (by simp)
      _ ≤ κ + ℵ₀ := by gcongr
      _ = κ := Cardinal.add_eq_left hk hk
  obtain ⟨G, hG⟩ := hMA CohenOneCond 𝒟 h𝒟spec h𝒟card
  have hexAt : ∀ n : ℕ, ∃ p ∈ G, n < p.val.length := fun n ↦ by
    obtain ⟨p, hpG, hplen⟩ := hG.2 (D_len (n + 1)) (Or.inr ⟨n + 1, rfl⟩)
    exact ⟨p, hpG, Nat.lt_of_succ_le hplen⟩
  choose pAt hpAtG hpAtLen using hexAt
  let f : ℕ → ℕ := fun n ↦ (pAt n).val[n]'(hpAtLen n)
  have hf_agree : ∀ p ∈ G, ∀ i : Fin p.val.length, f i.val = p.val[i.val] := by
    intro p hpG i
    obtain ⟨r, hrG, hpr, hqr⟩ := hG.1.2.1 p hpG (pAt i.val) (hpAtG i.val)
    have h1 : p.val[i.val] = r.val[i.val]'(i.isLt.trans_le hpr.length_le) :=
      List.IsPrefix.getElem hpr i.isLt
    have h2 : (pAt i.val).val[i.val]'(hpAtLen i.val) =
        r.val[i.val]'((hpAtLen i.val).trans_le hqr.length_le) :=
      List.IsPrefix.getElem hqr (hpAtLen i.val)
    exact h2.trans h1.symm
  have hf_in : f ∈ ⋃₀ ℱ := hℱcov.symm ▸ mem_univ f
  obtain ⟨M, hMℱ, hfM⟩ := hf_in
  obtain ⟨F, hFS, hfF⟩ := hSsub ⟨M, hMℱ⟩ hfM
  have hF𝒩 : F ∈ 𝒩 := mem_iUnion.mpr ⟨⟨M, hMℱ⟩, hFS⟩
  obtain ⟨p, hpG, hpAvoid⟩ := hG.2 (D_avoid F) (Or.inl ⟨F, hF𝒩, rfl⟩)
  exact hpAvoid f (hf_agree p hpG) (subset_closure hfF)

/-- `MA(ℵ₁) → cov(ℳ) > ℵ₁` (via countable Cohen forcing `Add(ω, 1)`). -/
theorem maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : meagreCoveringNumber ≠ ℵ₁ :=
  (lt_meagreCoveringNumber_of_countable_forcing (κ := ℵ₁)
    (fun P _ _ _ ↦ hMA P (fun _ _ ↦ Set.to_countable _))).ne'

/-- `CH → non(ℳ) = ℵ₁`. -/
theorem ch_implies_meagreUniformityNumber_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    meagreUniformityNumber = ℵ₁ :=
  le_antisymm (meagreUniformityNumber_le_continuum.trans_eq hCH)
    aleph_one_le_meagreUniformityNumber

/-- `non(ℳ) = ℵ₁ → 𝔟 = ℵ₁`. -/
theorem meagreUniformityNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one
    (hNon : meagreUniformityNumber = ℵ₁) : boundingNumber = ℵ₁ :=
  le_antisymm (boundingNumber_le_meagreUniformityNumber.trans_eq hNon) aleph_one_le_boundingNumber

/-- `MA(ℵ₁) → non(ℳ) > ℵ₁`. -/
theorem maAlephOne_implies_not_meagreUniformityNumber_eq_aleph_one
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : meagreUniformityNumber ≠ ℵ₁ := fun hNon ↦
  maAlephOne_implies_not_boundingNumber_eq_aleph_one hMA
    (meagreUniformityNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one hNon)

end TopologyByExample.CardinalCharacteristics

/-! ## Part 5: Sierpiński sets and Luzin/Sierpiński mutual exclusion -/

namespace TopologyByExample.SetTheory

open CardinalCharacteristics

/-- A **Sierpiński set** in `ℝ` is an uncountable subset whose intersection with every
Lebesgue-null subset of `ℝ` is countable (the exact measure-theoretic dual of a Luzin set). -/
def IsSierpinskiSet (S : Set ℝ) : Prop :=
  ¬ S.Countable ∧ ∀ N : Set ℝ, volume N = 0 → (S ∩ N).Countable

/-- Existence of a Sierpiński set in `ℝ`. -/
def ExistsSierpinskiSet : Prop :=
  ∃ S : Set ℝ, IsSierpinskiSet S

/-- Any Luzin set in Baire space forces `non(ℳ) = ℵ₁` (contrapositively, `non(ℳ) > ℵ₁` rules out
all Luzin sets, as in the Random-real and `PFA` universes). -/
theorem existsLuzinSet_implies_meagreUniformityNumber_eq_aleph_one (hL : ExistsLuzinSet) :
    meagreUniformityNumber = ℵ₁ := by
  obtain ⟨L, hLunc, hLinter⟩ := hL
  have hle : ℵ₁ ≤ #L := by
    rw [Cardinal.aleph_one_le_iff]
    exact lt_of_not_ge fun h ↦ hLunc (Cardinal.mk_le_aleph0_iff.mp h)
  obtain ⟨e⟩ := (Cardinal.le_def (TopologyByExample.OmegaOne) L).mp
    (by rw [OrdinalCardinalities.omegaOne]; exact hle)
  let L₀ : Set (ℕ → ℕ) := range (fun α ↦ (e α).val)
  have hL₀card : #L₀ = ℵ₁ := by
    have hinj : Function.Injective (fun α : TopologyByExample.OmegaOne ↦ (e α).val) :=
      Subtype.val_injective.comp e.injective
    rw [Cardinal.mk_range_eq _ hinj, OrdinalCardinalities.omegaOne]
  have hL₀notMeagre : ¬ IsMeagre L₀ := fun hm ↦ by
    have hsub : L₀ ⊆ L := by rintro _ ⟨α, rfl⟩; exact (e α).property
    have hcnt : L₀.Countable := by
      simpa [inter_eq_right.mpr hsub] using hLinter L₀ hm
    have hle0 : #L₀ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hcnt
    rw [hL₀card] at hle0
    exact not_lt_of_ge hle0 Cardinal.aleph0_lt_aleph_one
  have hinf : meagreUniformityNumber ≤ #L₀ := csInf_le' ⟨L₀, hL₀notMeagre, rfl⟩
  exact le_antisymm (hinf.trans_eq hL₀card) aleph_one_le_meagreUniformityNumber

/-- Any Sierpiński set in `ℝ` forces `non(𝒩) = ℵ₁`. -/
theorem existsSierpinskiSet_implies_nullUniformityNumber_eq_aleph_one (hS : ExistsSierpinskiSet) :
    nullUniformityNumber = ℵ₁ := by
  obtain ⟨S, hSunc, hSinter⟩ := hS
  have hle : ℵ₁ ≤ #S := by
    rw [Cardinal.aleph_one_le_iff]
    exact lt_of_not_ge fun h ↦ hSunc (Cardinal.mk_le_aleph0_iff.mp h)
  obtain ⟨e⟩ := (Cardinal.le_def (TopologyByExample.OmegaOne) S).mp
    (by rw [OrdinalCardinalities.omegaOne]; exact hle)
  let S₀ : Set ℝ := range (fun α ↦ (e α).val)
  have hS₀card : #S₀ = ℵ₁ := by
    have hinj : Function.Injective (fun α : TopologyByExample.OmegaOne ↦ (e α).val) :=
      Subtype.val_injective.comp e.injective
    rw [Cardinal.mk_range_eq _ hinj, OrdinalCardinalities.omegaOne]
  have hS₀notNull : volume S₀ ≠ 0 := fun hvol ↦ by
    have hsub : S₀ ⊆ S := by rintro _ ⟨α, rfl⟩; exact (e α).property
    have hcnt : S₀.Countable := by
      simpa [inter_eq_right.mpr hsub] using hSinter S₀ hvol
    have hle0 : #S₀ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hcnt
    rw [hS₀card] at hle0
    exact not_lt_of_ge hle0 Cardinal.aleph0_lt_aleph_one
  have hinf : nullUniformityNumber ≤ #S₀ := csInf_le' ⟨S₀, hS₀notNull, rfl⟩
  exact le_antisymm (hinf.trans_eq hS₀card) aleph_one_le_nullUniformityNumber

/-- Any Sierpiński set in `ℝ` forces `cov(ℳ) = ℵ₁` (contrapositively, `cov(ℳ) > ℵ₁` rules out all
Sierpiński sets, as in the Cohen-real and `PFA` universes). -/
theorem existsSierpinskiSet_implies_meagreCoveringNumber_eq_aleph_one (hS : ExistsSierpinskiSet) :
    meagreCoveringNumber = ℵ₁ :=
  le_antisymm
    (meagreCoveringNumber_le_nullUniformityNumber.trans_eq
      (existsSierpinskiSet_implies_nullUniformityNumber_eq_aleph_one hS))
    aleph_one_le_meagreCoveringNumber

/-- Under `CH`, there exists a Sierpiński set in `ℝ`. -/
theorem existsSierpinskiSet_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ExistsSierpinskiSet := by
  classical
  let GNull : Set (Set ℝ) := {G : Set ℝ | IsGδ G ∧ volume G = 0}
  have hGNull_card : #GNull ≤ ℵ₁ := by
    let B := TopologicalSpace.countableBasis ℝ
    have hBcnt : B.Countable := TopologicalSpace.countable_countableBasis ℝ
    have hBbasis := TopologicalSpace.isBasis_countableBasis ℝ
    let OpenSet := {U : Set ℝ // IsOpen U}
    have hOpenCard : #OpenSet ≤ 𝔠 := by
      have hinj : Function.Injective (fun U : OpenSet ↦ {V : B | V.val ⊆ U.val}) := by
        intro U₁ U₂ hEq
        apply Subtype.ext
        exact hBbasis.eq_of_forall_subset_iff U₁.property U₂.property
          fun V hV ↦ Set.ext_iff.mp hEq ⟨V, hV⟩
      calc #OpenSet ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
        _ = 2 ^ #B := Cardinal.mk_set
        _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero
          (Cardinal.mk_le_aleph0_iff.mpr hBcnt)
        _ = 𝔠 := Cardinal.two_power_aleph0
    have hrep : ∀ G : GNull, ∃ U : ℕ → OpenSet, G.val = ⋂ n, (U n).val := by
      intro G
      obtain ⟨U, hUopen, hUcnt, hGeq⟩ := G.property.1
      by_cases hne : U.Nonempty
      · obtain ⟨f, hf⟩ := hUcnt.exists_eq_range hne
        refine ⟨fun n ↦ ⟨f n, hUopen _ (hf.symm ▸ mem_range_self n)⟩, ?_⟩
        rw [hGeq]
        ext x
        simp only [mem_sInter, mem_iInter, hf, mem_range, forall_exists_index,
          forall_apply_eq_imp_iff]
      · rw [not_nonempty_iff_eq_empty] at hne
        rw [hne, sInter_empty] at hGeq
        have : volume (univ : Set ℝ) = 0 := hGeq ▸ G.property.2
        exact absurd this (by simp)
    choose rep hrep using hrep
    have hinj : Function.Injective rep := fun G₁ G₂ hEq ↦
      Subtype.ext ((hrep G₁).trans
        ((congrArg (fun u : ℕ → OpenSet ↦ ⋂ n, (u n).val) hEq).trans (hrep G₂).symm))
    calc #GNull ≤ #(ℕ → OpenSet) := Cardinal.mk_le_of_injective hinj
      _ = (#OpenSet) ^ ℵ₀ := by simp [Cardinal.mk_pi]
      _ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hOpenCard
      _ = 𝔠 := by rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
      _ = ℵ₁ := hCH
  have hGNull_ne : Nonempty GNull := ⟨⟨∅, IsGδ.empty, by simp⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def GNull TopologyByExample.OmegaOne).mp
    (by rw [OrdinalCardinalities.omegaOne]; exact hGNull_card)
  let enum : TopologyByExample.OmegaOne → GNull := Function.invFun e
  have henum_surj : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  have hstep : ∀ (α : TopologyByExample.OmegaOne)
      (prev : ∀ β : TopologyByExample.OmegaOne, β < α → ℝ),
      ∃ x : ℝ, (∀ β : TopologyByExample.OmegaOne, β ≤ α → x ∉ (enum β).val) ∧
        (∀ (β : TopologyByExample.OmegaOne) (h : β < α), x ≠ prev β h) := by
    intro α prev
    have hIic_cnt : (Set.Iic α).Countable := TopologyByExample.OmegaOne.countable_Iic α
    have hIio_cnt : (Set.Iio α).Countable := TopologyByExample.OmegaOne.countable_Iio α
    let bad : Set ℝ :=
      (⋃ β ∈ Set.Iic α, (enum β).val) ∪ (⋃ β : Set.Iio α, {prev β.val β.property})
    have hbad_vol : volume bad = 0 := by
      have : Countable (Set.Iic α) := hIic_cnt.to_subtype
      have h1 : volume (⋃ β ∈ Set.Iic α, (enum β).val) = 0 := by
        rw [biUnion_eq_iUnion]
        exact measure_iUnion_null fun β ↦ (enum β.val).property.2
      have : Countable (Set.Iio α) := hIio_cnt.to_subtype
      have h2 : volume (⋃ β : Set.Iio α, {prev β.val β.property}) = 0 :=
        measure_iUnion_null fun _ ↦ by simp
      exact measure_union_null h1 h2
    have hne : bad ≠ univ := fun heq ↦ (by simp : volume (univ : Set ℝ) ≠ 0) (heq ▸ hbad_vol)
    obtain ⟨x, hx⟩ : ∃ x : ℝ, x ∉ bad := by
      by_contra h; push Not at h; exact hne (eq_univ_of_forall h)
    exact ⟨x, fun β hβ hxβ ↦ hx (Or.inl (mem_biUnion hβ hxβ)),
      fun β hβ hxeq ↦ hx (Or.inr (mem_iUnion.mpr ⟨⟨β, hβ⟩, hxeq⟩))⟩
  let seq : TopologyByExample.OmegaOne → ℝ :=
    WellFounded.fix wellFounded_lt fun α prev ↦ Classical.choose (hstep α prev)
  have hseq_spec : ∀ α : TopologyByExample.OmegaOne,
      (∀ β ≤ α, seq α ∉ (enum β).val) ∧ (∀ β < α, seq α ≠ seq β) := fun α ↦ by
    have h := Classical.choose_spec (hstep α (fun β _ ↦ seq β))
    have heq : seq α = Classical.choose (hstep α (fun β _ ↦ seq β)) :=
      WellFounded.fix_eq wellFounded_lt _ α
    rw [heq]
    exact h
  have hseq_inj : Function.Injective seq := fun α β hEq ↦ by
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact ((hseq_spec β).2 α hlt hEq.symm).elim
    · rfl
    · exact ((hseq_spec α).2 β hgt hEq).elim
  refine ⟨range seq, ?_, ?_⟩
  · intro hcnt
    have hle : #(range seq) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hcnt
    rw [Cardinal.mk_range_eq seq hseq_inj, OrdinalCardinalities.omegaOne] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one
  · intro N hN
    have hexOpen : ∀ n : ℕ,
        ∃ U : Set ℝ, N ⊆ U ∧ IsOpen U ∧ volume U < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := by
      intro n
      have hlt : volume N < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := by
        rw [hN]; exact ENNReal.inv_pos.mpr (ENNReal.natCast_ne_top (n + 1))
      exact Set.exists_isOpen_lt_of_lt N _ hlt
    choose U hNU hUopen hUvol using hexOpen
    let G : Set ℝ := ⋂ n : ℕ, U n
    have hG_Gδ : IsGδ G := IsGδ.iInter_of_isOpen hUopen
    have hG_vol : volume G = 0 := by
      have hle : ∀ n : ℕ, volume G ≤ ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := fun n ↦
        (measure_mono (iInter_subset U n)).trans (hUvol n).le
      have htend : Tendsto (fun n : ℕ ↦ ((n + 1 : ℕ) : ℝ≥0∞)⁻¹) atTop (𝓝 0) :=
        ENNReal.tendsto_inv_nat_nhds_zero.comp (tendsto_add_atTop_nat 1)
      exact le_antisymm (ge_of_tendsto htend (Eventually.of_forall hle)) bot_le
    obtain ⟨β₀, hβ₀⟩ := henum_surj ⟨G, hG_Gδ, hG_vol⟩
    have hsub : range seq ∩ N ⊆ seq '' Set.Iio β₀ := by
      rintro _ ⟨⟨α, rfl⟩, hxN⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hnotlt
      have hle : β₀ ≤ α := not_lt.mp hnotlt
      have hxG : seq α ∈ (enum β₀).val := by
        rw [hβ₀]; exact mem_iInter.mpr fun n ↦ hNU n hxN
      exact (hseq_spec α).1 β₀ hle hxG
    exact ((TopologyByExample.OmegaOne.countable_Iio β₀).image seq).mono hsub

end TopologyByExample.SetTheory
