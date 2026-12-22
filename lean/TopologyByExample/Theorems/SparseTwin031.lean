/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin031`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWComplexOperators
section _Consolidated_001

/-!
# Operator transfer theorems for CW-complexes and algebraic topology properties

This file establishes product transfer theorems for CW-complexes and the algebraic topology
properties of the connected CW-complexes study:

* **Whitehead's CW product theorem** (`prod_cwComplex_of_locallyCompact_left`,
  `prod_cwComplex_of_locallyCompact_right`): the product of two CW-complexes, at least one of
  which is locally compact, is again a CW-complex (using the max-norm identification of
  `closedBall (0 : Fin (m + n) → ℝ) 1` with the product of closed unit balls).
* **Homotopy, fundamental group, asphericity, and H-space product transfers**:
  `prod_contractible_iff`, `prod_simplyConnected_iff`, `prod_abelianFundamentalGroup_iff`,
  `prod_finiteFundamentalGroup_iff`, `prod_finitelyGeneratedFundamentalGroup_iff`,
  `prod_torsionFreeFundamentalGroup_iff`, `prod_aspherical_iff`,
  `prod_admitsHSpaceStructure_iff`.
* **Contractible-factor homology transfers**: multiplying by a contractible factor preserves and
  reflects all six singular homology and Euler characteristic properties (`AcyclicSpace`,
  `RationallyAcyclicSpace`, `TrivialFirstHomologySpace`, `TorsionFreeHomologySpace`,
  `FinitelyGeneratedHomologySpace`, `EulerCharacteristicZeroSpace`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function CategoryTheory ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u v

/-! ### Part 1: Whitehead's CW-complex product theorem -/

section CWProduct

/-- Equivalence between `Fin k → ℝ` and `(Fin m.val → ℝ) × (Fin (k - m.val) → ℝ)` for
`m : Fin (k + 1)`. -/
private def finSplitOfLe {k : ℕ} (m : Fin (k + 1)) :
    (Fin k → ℝ) ≃ₜ (Fin m.val → ℝ) × (Fin (k - m.val) → ℝ) where
  toFun v := (fun i ↦ v ⟨i.val, by omega⟩, fun j ↦ v ⟨m.val + j.val, by omega⟩)
  invFun p i := if h : i.val < m.val then p.1 ⟨i.val, h⟩ else p.2 ⟨i.val - m.val, by omega⟩
  left_inv v := by
    ext i
    by_cases h : i.val < m.val
    · simp only [h, ↓reduceDIte]
    · simp only [h, ↓reduceDIte]
      congr 1; apply Fin.ext; dsimp only; omega
  right_inv := fun ⟨a, b⟩ ↦ by
    apply Prod.ext
    · ext i
      have hi : i.val < m.val := i.isLt
      simp only [hi, ↓reduceDIte]
    · ext j
      have hj : ¬(m.val + j.val < m.val) := by omega
      simp only [hj, ↓reduceDIte]
      congr 1; apply Fin.ext; dsimp only; omega
  continuous_toFun :=
    (continuous_pi fun _ ↦ continuous_apply _).prodMk (continuous_pi fun _ ↦ continuous_apply _)
  continuous_invFun := continuous_pi fun i ↦ by
    by_cases h : i.val < m.val
    · simp only [h, ↓reduceDIte]
      exact (continuous_apply _).comp continuous_fst
    · simp only [h, ↓reduceDIte]
      exact (continuous_apply _).comp continuous_snd

private lemma finSplitOfLe_norm_eq {k : ℕ} (m : Fin (k + 1)) (v : Fin k → ℝ) :
    ‖v‖ = max ‖(finSplitOfLe m v).1‖ ‖(finSplitOfLe m v).2‖ := by
  apply le_antisymm
  · rw [pi_norm_le_iff_of_nonneg (le_max_of_le_left (norm_nonneg _))]
    intro i
    by_cases h : i.val < m.val
    · refine le_trans ?_ (le_max_left _ _)
      exact norm_le_pi_norm (finSplitOfLe m v).1 ⟨i.val, h⟩
    · refine le_trans ?_ (le_max_right _ _)
      have h1 : v i = (finSplitOfLe m v).2 ⟨i.val - m.val, by omega⟩ := by
        dsimp [finSplitOfLe]; congr 1; apply Fin.ext; dsimp; omega
      rw [h1]
      exact norm_le_pi_norm (finSplitOfLe m v).2 ⟨i.val - m.val, by omega⟩
  · refine max_le ?_ ?_
    · rw [pi_norm_le_iff_of_nonneg (norm_nonneg v)]
      intro i
      exact norm_le_pi_norm v ⟨i.val, by omega⟩
    · rw [pi_norm_le_iff_of_nonneg (norm_nonneg v)]
      intro j
      exact norm_le_pi_norm v ⟨m.val + j.val, by omega⟩

private lemma finSplitOfLe_mem_ball_iff {k : ℕ} (m : Fin (k + 1)) (v : Fin k → ℝ) :
    v ∈ Metric.ball (0 : Fin k → ℝ) 1 ↔
      (finSplitOfLe m v).1 ∈ Metric.ball (0 : Fin m.val → ℝ) 1 ∧
      (finSplitOfLe m v).2 ∈ Metric.ball (0 : Fin (k - m.val) → ℝ) 1 := by
  simp only [Metric.mem_ball, dist_zero_right]
  rw [finSplitOfLe_norm_eq m v, max_lt_iff]

private lemma finSplitOfLe_mem_closedBall_iff {k : ℕ} (m : Fin (k + 1)) (v : Fin k → ℝ) :
    v ∈ Metric.closedBall (0 : Fin k → ℝ) 1 ↔
      (finSplitOfLe m v).1 ∈ Metric.closedBall (0 : Fin m.val → ℝ) 1 ∧
      (finSplitOfLe m v).2 ∈ Metric.closedBall (0 : Fin (k - m.val) → ℝ) 1 := by
  simp only [Metric.mem_closedBall, dist_zero_right]
  rw [finSplitOfLe_norm_eq m v, max_le_iff]

private lemma finSplitOfLe_mem_sphere_iff {k : ℕ} (m : Fin (k + 1)) (v : Fin k → ℝ) :
    v ∈ Metric.sphere (0 : Fin k → ℝ) 1 ↔
      ((finSplitOfLe m v).1 ∈ Metric.sphere (0 : Fin m.val → ℝ) 1 ∧
        (finSplitOfLe m v).2 ∈ Metric.closedBall (0 : Fin (k - m.val) → ℝ) 1) ∨
      ((finSplitOfLe m v).1 ∈ Metric.closedBall (0 : Fin m.val → ℝ) 1 ∧
        (finSplitOfLe m v).2 ∈ Metric.sphere (0 : Fin (k - m.val) → ℝ) 1) := by
  simp only [Metric.mem_sphere, Metric.mem_closedBall, dist_zero_right]
  rw [finSplitOfLe_norm_eq m v, max_eq_iff]
  constructor
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact Or.inl ⟨h1, h1 ▸ h2⟩
    · exact Or.inr ⟨h1 ▸ h2, h1⟩
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact Or.inl ⟨h1, h1.symm ▸ h2⟩
    · exact Or.inr ⟨h2, h2.symm ▸ h1⟩

/-- Helper for Whitehead's CW product theorem: if `A ⊆ X × Y` meets every product of closed cells
in a closed set and `X` is locally compact, then `A` is closed in `X × Y`. -/
private theorem cw_prod_isClosed {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
    [hX : Topology.CWComplex (Set.univ : Set X)] [hY : Topology.CWComplex (Set.univ : Set Y)]
    [LocallyCompactSpace X] (A : Set (X × Y))
    (hA : ∀ (m : ℕ) (i : hX.cell m) (n : ℕ) (j : hY.cell n),
      IsClosed (A ∩ (cwClosedCell m i ×ˢ cwClosedCell n j))) :
    IsClosed A := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ hxy
  -- Step 1: Pick a compact neighbourhood `K` of `x` in `X`; `K` meets only finitely many open
  -- cells of `X`, so `K` is covered by finitely many closed cells of `X`.
  obtain ⟨K, hKcmp, hKnhds⟩ := exists_compact_mem_nhds x
  have hKfin := cw_isCompact_finite_openCells hKcmp
  let FX : Set (Σ m, hX.cell m) := {c | (K ∩ cwOpenCell c.1 c.2).Nonempty}
  have hKcov : K ⊆ ⋃ c ∈ FX, cwClosedCell c.1 c.2 := by
    intro x' hx'K
    have hx' : x' ∈ ⋃ (m : ℕ) (i : hX.cell m), cwOpenCell m i := by
      have hEq : (⋃ (m : ℕ) (i : hX.cell m), cwOpenCell m i) = Set.univ :=
        Topology.CWComplex.iUnion_openCell_eq_complex (C := (Set.univ : Set X))
      rw [hEq]
      exact Set.mem_univ x'
    simp only [Set.mem_iUnion] at hx'
    obtain ⟨m, i, hx'O⟩ := hx'
    exact Set.mem_iUnion₂.mpr ⟨⟨m, i⟩, ⟨x', hx'K, hx'O⟩,
      Topology.RelCWComplex.openCell_subset_closedCell (C := (Set.univ : Set X)) (D := ∅) m i hx'O⟩
  -- For any compact `K₀ ⊆ K` and any closed cell `C_Y` of `Y`, `A ∩ (K₀ ×ˢ C_Y)` is closed!
  have hAK_closed : ∀ (K₀ : Set X), IsClosed K₀ → K₀ ⊆ K → ∀ (n : ℕ) (j : hY.cell n),
      IsClosed (A ∩ (K₀ ×ˢ cwClosedCell n j)) := by
    intro K₀ hK₀c hK₀K n j
    have hEq : A ∩ (K₀ ×ˢ cwClosedCell n j) =
        ⋃ c ∈ FX, (A ∩ (cwClosedCell c.1 c.2 ×ˢ cwClosedCell n j)) ∩ (K₀ ×ˢ Set.univ) := by
      ext ⟨a, b⟩
      simp only [Set.mem_inter_iff, Set.mem_prod, Set.mem_iUnion, Set.mem_univ, and_true,
        exists_prop]
      constructor
      · rintro ⟨hab, haK₀, hbC⟩
        have haF := hKcov (hK₀K haK₀)
        simp only [Set.mem_iUnion, exists_prop] at haF
        obtain ⟨c, hcF, hac⟩ := haF
        exact ⟨c, hcF, ⟨hab, hac, hbC⟩, haK₀⟩
      · rintro ⟨_, _, ⟨hab, _, hbC⟩, haK₀⟩
        exact ⟨hab, haK₀, hbC⟩
    rw [hEq]
    exact hKfin.isClosed_biUnion fun c _ ↦ (hA c.1 c.2 n j).inter (hK₀c.prod isClosed_univ)
  -- Step 2: Pick a cell `(n₀, j₀)` of `Y` containing `y`, and shrink `K` to a compact
  -- neighbourhood `K₀ ⊆ K` of `x` such that `(K₀ ×ˢ {y}) ∩ A = ∅`.
  have hy_mem : y ∈ ⋃ (n : ℕ) (j : hY.cell n), hY.map n j '' Metric.closedBall 0 1 := by
    rw [hY.union']; exact Set.mem_univ y
  simp only [Set.mem_iUnion] at hy_mem
  obtain ⟨n₀, j₀, hyC₀⟩ := hy_mem
  have hslice_closed : IsClosed {a : X | a ∈ K ∧ (a, y) ∈ A} := by
    have hEq : {a : X | a ∈ K ∧ (a, y) ∈ A} =
        (fun a : X ↦ (a, y)) ⁻¹' (A ∩ (K ×ˢ cwClosedCell n₀ j₀)) := by
      ext a
      simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_inter_iff, Set.mem_prod]
      exact ⟨fun ⟨haK, haA⟩ ↦ ⟨haA, haK, hyC₀⟩, fun ⟨haA, haK, _⟩ ↦ ⟨haK, haA⟩⟩
    rw [hEq]
    exact (hAK_closed K hKcmp.isClosed Subset.rfl n₀ j₀).preimage
      (continuous_id.prodMk continuous_const)
  have hx_open : {a : X | a ∈ K ∧ (a, y) ∈ A}ᶜ ∩ interior K ∈ 𝓝 x :=
    Filter.inter_mem (hslice_closed.isOpen_compl.mem_nhds (fun h ↦ hxy h.2))
      (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hKnhds))
  obtain ⟨K₀, hK₀cmp, hK₀int, hK₀sub⟩ := exists_compact_subset
    (hslice_closed.isOpen_compl.inter isOpen_interior) (mem_of_mem_nhds hx_open)
  have hK₀nhds : K₀ ∈ 𝓝 x := mem_interior_iff_mem_nhds.mp hK₀int
  have hK₀K : K₀ ⊆ K := hK₀sub.trans (inter_subset_right.trans interior_subset)
  -- Step 3: Let `W = (Prod.snd '' (A ∩ (K₀ ×ˢ Set.univ)))ᶜ`. Then `y ∈ W`, `W` is open in `Y`,
  -- and `K₀ ×ˢ W ⊆ Aᶜ`!
  let W : Set Y := (Prod.snd '' (A ∩ (K₀ ×ˢ Set.univ)))ᶜ
  have hyW : y ∈ W := by
    rintro ⟨⟨a, b⟩, ⟨habA, haK₀, _⟩, rfl⟩
    exact (hK₀sub haK₀).1 ⟨hK₀K haK₀, habA⟩
  have hWo : IsOpen W := by
    rw [isOpen_compl_iff]
    refine hY.closed' (Prod.snd '' (A ∩ (K₀ ×ˢ Set.univ))) (Set.subset_univ _) fun n j ↦ ?_
    change IsClosed ((Prod.snd '' (A ∩ (K₀ ×ˢ Set.univ))) ∩ cwClosedCell n j)
    have hEq : (Prod.snd '' (A ∩ (K₀ ×ˢ Set.univ))) ∩ cwClosedCell n j =
        Prod.snd '' (A ∩ (K₀ ×ˢ cwClosedCell n j)) := by
      ext b
      simp only [Set.mem_inter_iff, Set.mem_image, Set.mem_prod, Set.mem_univ, and_true,
        Prod.exists]
      constructor
      · rintro ⟨⟨a, _, ⟨habA, haK₀⟩, rfl⟩, hbC⟩
        exact ⟨a, _, ⟨habA, haK₀, hbC⟩, rfl⟩
      · rintro ⟨a, _, ⟨habA, haK₀, hbC⟩, rfl⟩
        exact ⟨⟨a, _, ⟨habA, haK₀⟩, rfl⟩, hbC⟩
    rw [hEq]
    have hCcmp : IsCompact (cwClosedCell n j) := Topology.RelCWComplex.isCompact_closedCell
    have hcmp : IsCompact (A ∩ (K₀ ×ˢ cwClosedCell n j)) :=
      (hK₀cmp.prod hCcmp).of_isClosed_subset
        (hAK_closed K₀ hK₀cmp.isClosed hK₀K n j) inter_subset_right
    exact (hcmp.image continuous_snd).isClosed
  refine Filter.mem_of_superset (prod_mem_nhds hK₀nhds (hWo.mem_nhds hyW)) ?_
  rintro ⟨a, b⟩ ⟨haK₀, hbW⟩ habA
  exact hbW ⟨(a, b), ⟨habA, haK₀, trivial⟩, rfl⟩

private lemma cwClosedCell_cast {Y : Type v} [TopologicalSpace Y]
    [cwY : Topology.CWComplex (Set.univ : Set Y)] {a b : ℕ} (h : a = b) (j : cwY.cell a) :
    cwClosedCell b (cast (by rw [h]) j) = cwClosedCell a j := by
  subst h; rfl

/-- **Whitehead's CW product theorem (left locally compact):** if `X` and `Y` are CW-complexes
and `X` is locally compact, then `X × Y` is a CW-complex. -/
theorem prod_cwComplex_of_locallyCompact_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [hX : CWComplexSpace X] [hY : CWComplexSpace Y] [LocallyCompactSpace X] :
    CWComplexSpace (X × Y) := by
  have : T2Space X := hX.t2
  have : T2Space Y := hY.t2
  obtain ⟨cwX⟩ := hX.cw
  obtain ⟨cwY⟩ := hY.cw
  let : Topology.CWComplex (Set.univ : Set X) := cwX
  let : Topology.CWComplex (Set.univ : Set Y) := cwY
  classical
  refine ⟨inferInstance, ⟨?_⟩⟩
  let cellProd (k : ℕ) : Type (max u v) := Σ m : Fin (k + 1), cwX.cell m.val × cwY.cell (k - m.val)
  let mapProd (k : ℕ) (c : cellProd k) : PartialEquiv (Fin k → ℝ) (X × Y) :=
    (finSplitOfLe c.1).toEquiv.toPartialEquiv.trans
      ((cwX.map c.1.val c.2.1).prod (cwY.map (k - c.1.val) c.2.2))
  have hsrc : ∀ k (c : cellProd k), (mapProd k c).source = Metric.ball 0 1 := fun k c ↦ by
    ext v
    simp only [mapProd, PartialEquiv.trans_source, Equiv.toPartialEquiv_source,
      Equiv.toPartialEquiv_apply, Homeomorph.coe_toEquiv, PartialEquiv.prod_source, cwX.source_eq,
      cwY.source_eq, Set.mem_inter_iff, Set.mem_univ, true_and, Set.mem_preimage, Set.mem_prod]
    exact (finSplitOfLe_mem_ball_iff c.1 v).symm
  have htgt : ∀ k (c : cellProd k),
      (mapProd k c).target =
        (cwX.map c.1.val c.2.1).target ×ˢ (cwY.map (k - c.1.val) c.2.2).target := fun k c ↦ by
    ext p
    simp only [PartialEquiv.trans_target, PartialEquiv.prod_target, PartialEquiv.prod_symm,
        PartialEquiv.prod_coe, Equiv.toPartialEquiv_target, preimage_univ, subset_univ,
        inf_of_le_left, mem_prod, mapProd]
  have hopen_eq : ∀ k (c : cellProd k),
      mapProd k c '' Metric.ball 0 1 =
        cwOpenCell c.1.val c.2.1 ×ˢ cwOpenCell (k - c.1.val) c.2.2 := by
    intro k c
    ext ⟨x, y⟩
    simp only [mapProd, PartialEquiv.trans_apply, Equiv.toPartialEquiv_apply,
      Homeomorph.coe_toEquiv, PartialEquiv.prod_coe, Set.mem_image, Set.mem_prod, cwOpenCell,
      Topology.RelCWComplex.openCell]
    constructor
    · rintro ⟨v, hv, hEq⟩
      rcases (finSplitOfLe_mem_ball_iff c.1 v).mp hv with ⟨hv1, hv2⟩
      rcases Prod.mk.inj hEq with ⟨rfl, rfl⟩
      exact ⟨⟨_, hv1, rfl⟩, ⟨_, hv2, rfl⟩⟩
    · rintro ⟨⟨v₁, hv₁, rfl⟩, ⟨v₂, hv₂, rfl⟩⟩
      refine ⟨(finSplitOfLe c.1).symm (v₁, v₂), ?_, ?_⟩
      · rw [finSplitOfLe_mem_ball_iff, Homeomorph.apply_symm_apply]
        exact ⟨hv₁, hv₂⟩
      · rw [Homeomorph.apply_symm_apply]; rfl
  have hclosed_eq : ∀ k (c : cellProd k),
      mapProd k c '' Metric.closedBall 0 1 =
        cwClosedCell c.1.val c.2.1 ×ˢ cwClosedCell (k - c.1.val) c.2.2 := by
    intro k c
    ext ⟨x, y⟩
    simp only [mapProd, PartialEquiv.trans_apply, Equiv.toPartialEquiv_apply,
      Homeomorph.coe_toEquiv, PartialEquiv.prod_coe, Set.mem_image, Set.mem_prod, cwClosedCell,
      Topology.RelCWComplex.closedCell]
    constructor
    · rintro ⟨v, hv, hEq⟩
      rcases (finSplitOfLe_mem_closedBall_iff c.1 v).mp hv with ⟨hv1, hv2⟩
      rcases Prod.mk.inj hEq with ⟨rfl, rfl⟩
      exact ⟨⟨_, hv1, rfl⟩, ⟨_, hv2, rfl⟩⟩
    · rintro ⟨⟨v₁, hv₁, rfl⟩, ⟨v₂, hv₂, rfl⟩⟩
      refine ⟨(finSplitOfLe c.1).symm (v₁, v₂), ?_, ?_⟩
      · rw [finSplitOfLe_mem_closedBall_iff, Homeomorph.apply_symm_apply]
        exact ⟨hv₁, hv₂⟩
      · rw [Homeomorph.apply_symm_apply]; rfl
  exact Topology.CWComplex.mk
    (cell := cellProd)
    (map := mapProd)
    (source_eq := hsrc)
    (continuousOn := fun k c ↦ by
      have hcont : ContinuousOn (fun p : (Fin c.1.val → ℝ) × (Fin (k - c.1.val) → ℝ) ↦
          (cwX.map c.1.val c.2.1 p.1, cwY.map (k - c.1.val) c.2.2 p.2))
          (Metric.closedBall 0 1 ×ˢ Metric.closedBall 0 1) :=
        (cwX.continuousOn c.1.val c.2.1).prodMap (cwY.continuousOn (k - c.1.val) c.2.2)
      refine hcont.comp (finSplitOfLe c.1).continuous.continuousOn fun v hv ↦ ?_
      exact (finSplitOfLe_mem_closedBall_iff c.1 v).mp hv)
    (continuousOn_symm := fun k c ↦ by
      rw [htgt]
      have hcont : ContinuousOn (fun p : X × Y ↦
          ((cwX.map c.1.val c.2.1).symm p.1, (cwY.map (k - c.1.val) c.2.2).symm p.2))
          ((cwX.map c.1.val c.2.1).target ×ˢ (cwY.map (k - c.1.val) c.2.2).target) :=
        (cwX.continuousOn_symm c.1.val c.2.1).prodMap (cwY.continuousOn_symm (k - c.1.val) c.2.2)
      exact (finSplitOfLe c.1).symm.continuous.comp_continuousOn hcont)
    (pairwiseDisjoint' := by
      rintro ⟨k₁, m₁, i₁, j₁⟩ _ ⟨k₂, m₂, i₂, j₂⟩ _ hne
      dsimp only [Function.onFun]
      rw [hopen_eq, hopen_eq]
      by_cases hXeq : (⟨m₁.val, i₁⟩ : Σ r, cwX.cell r) = ⟨m₂.val, i₂⟩
      · have hYne : (⟨k₁ - m₁.val, j₁⟩ : Σ r, cwY.cell r) ≠ ⟨k₂ - m₂.val, j₂⟩ := by
          intro hYeq
          apply hne
          rcases Sigma.mk.inj_iff.mp hXeq with ⟨hm, hi⟩
          rcases Sigma.mk.inj_iff.mp hYeq with ⟨hn, hj⟩
          have hk : k₁ = k₂ := by omega
          subst hk
          have hmFin : m₁ = m₂ := Fin.ext hm
          subst hmFin
          have hi' : i₁ = i₂ := eq_of_heq hi
          have hj' : j₁ = j₂ := eq_of_heq hj
          subst hi'; subst hj'; rfl
        have hdisjY := cwY.pairwiseDisjoint' (Set.mem_univ ⟨k₁ - m₁.val, j₁⟩)
          (Set.mem_univ ⟨k₂ - m₂.val, j₂⟩) hYne
        exact Set.disjoint_left.mpr fun p hp1 hp2 ↦ Set.disjoint_left.mp hdisjY hp1.2 hp2.2
      · have hdisjX := cwX.pairwiseDisjoint' (Set.mem_univ ⟨m₁.val, i₁⟩)
          (Set.mem_univ ⟨m₂.val, i₂⟩) hXeq
        exact Set.disjoint_left.mpr fun p hp1 hp2 ↦ Set.disjoint_left.mp hdisjX hp1.1 hp2.1)
    (mapsTo' := fun k ⟨m, i, j⟩ ↦ by
      obtain ⟨IX, hIX⟩ := Topology.CWComplex.mapsTo (C := (Set.univ : Set X)) m.val i
      obtain ⟨IY, hIY⟩ := Topology.CWComplex.mapsTo (C := (Set.univ : Set Y)) (k - m.val) j
      let Iprod : Π r : ℕ, Finset (cellProd r) := fun r ↦
        Finset.univ.biUnion fun a : Fin (r + 1) ↦
          (if ha : a.val < m.val ∧ r - a.val = k - m.val then
            (IX a.val).image fun i' ↦ ⟨a, i', cast (by rw [ha.2]) j⟩
          else ∅) ∪
          (if hb : a.val = m.val ∧ r - a.val < k - m.val then
            (IY (r - a.val)).image fun j' ↦ ⟨a, cast (by rw [hb.1]) i, j'⟩
          else ∅)
      refine ⟨Iprod, fun v hv ↦ ?_⟩
      rcases (finSplitOfLe_mem_sphere_iff m v).mp hv with ⟨hv1, hv2⟩ | ⟨hv1, hv2⟩
      · have hm1 := hIX hv1
        simp only [Set.mem_iUnion, exists_prop] at hm1
        obtain ⟨m', hm'lt, i', hi'mem, hxmem⟩ := hm1
        let r : ℕ := m' + (k - m.val)
        have hrk : r < k := by omega
        let a : Fin (r + 1) := ⟨m', by omega⟩
        have ha : a.val < m.val ∧ r - a.val = k - m.val := ⟨hm'lt, by dsimp only [r, a]; omega⟩
        let c' : cellProd r := ⟨a, i', cast (by rw [ha.2]) j⟩
        have hc'mem : c' ∈ Iprod r := by
          refine Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ a, Finset.mem_union_left _ ?_⟩
          rw [dite_eq_left ha]
          exact Finset.mem_image.mpr ⟨i', hi'mem, rfl⟩
        refine Set.mem_iUnion₂.mpr ⟨r, hrk, Set.mem_iUnion₂.mpr ⟨c', hc'mem, ?_⟩⟩
        rw [hclosed_eq]
        refine ⟨hxmem, ?_⟩
        rw [cwClosedCell_cast ha.2.symm j]
        exact ⟨_, hv2, rfl⟩
      · have hm2 := hIY hv2
        simp only [Set.mem_iUnion, exists_prop] at hm2
        obtain ⟨n', hn'lt, j', hj'mem, hymem⟩ := hm2
        let r : ℕ := m.val + n'
        have hrk : r < k := by omega
        let a : Fin (r + 1) := ⟨m.val, by omega⟩
        have hsub : n' = r - a.val := by dsimp only [r, a]; omega
        have hb : a.val = m.val ∧ r - a.val < k - m.val := ⟨rfl, by omega⟩
        let j'' : cwY.cell (r - a.val) := cast (congrArg cwY.cell hsub) j'
        let c' : cellProd r := ⟨a, cast (by rw [hb.1]) i, j''⟩
        have hc'mem : c' ∈ Iprod r := by
          refine Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ a, Finset.mem_union_right _ ?_⟩
          rw [dite_eq_left hb]
          refine Finset.mem_image.mpr ⟨j'', ?_, rfl⟩
          have hmem_cast : ∀ (q : ℕ) (hq : n' = q), cast (congrArg cwY.cell hq) j' ∈ IY q := by
            rintro q rfl; exact hj'mem
          exact hmem_cast (r - a.val) hsub
        refine Set.mem_iUnion₂.mpr ⟨r, hrk, Set.mem_iUnion₂.mpr ⟨c', hc'mem, ?_⟩⟩
        rw [hclosed_eq]
        refine ⟨⟨_, hv1, rfl⟩, ?_⟩
        change (mapProd k ⟨m, i, j⟩ v).2 ∈ cwClosedCell (r - a.val) j''
        rw [cwClosedCell_cast hsub j']
        exact hymem)
    (closed' := fun A _ hA ↦ cw_prod_isClosed A fun m i n j ↦ by
      let k := m + n
      let a : Fin (k + 1) := ⟨m, by omega⟩
      have hsub : n = k - a.val := by dsimp only [k, a]; omega
      let c : cellProd k := ⟨a, i, cast (by rw [hsub]) j⟩
      have hc := hA k c
      rw [hclosed_eq] at hc
      change IsClosed (A ∩ cwClosedCell m i ×ˢ cwClosedCell (k - a.val) (cast (by rw [hsub]) j))
        at hc
      rwa [cwClosedCell_cast hsub j] at hc)
    (union' := by
      ext ⟨x, y⟩
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      have hx : x ∈ ⋃ (m : ℕ) (i : cwX.cell m), cwX.map m i '' Metric.closedBall 0 1 := by
        rw [cwX.union']; exact Set.mem_univ x
      have hy : y ∈ ⋃ (n : ℕ) (j : cwY.cell n), cwY.map n j '' Metric.closedBall 0 1 := by
        rw [cwY.union']; exact Set.mem_univ y
      simp only [Set.mem_iUnion] at hx hy
      obtain ⟨m, i, hxi⟩ := hx
      obtain ⟨n, j, hyj⟩ := hy
      let k := m + n
      let a : Fin (k + 1) := ⟨m, by omega⟩
      have hsub : n = k - a.val := by dsimp only [k, a]; omega
      refine ⟨k, ⟨a, i, cast (by rw [hsub]) j⟩, ?_⟩
      rw [hclosed_eq]
      refine ⟨hxi, ?_⟩
      change y ∈ cwClosedCell (k - a.val) (cast (by rw [hsub]) j)
      rw [cwClosedCell_cast hsub j]
      exact hyj)

/-- **Whitehead's CW product theorem (right locally compact):** if `X` and `Y` are CW-complexes
and `Y` is locally compact, then `X × Y` is a CW-complex. -/
theorem prod_cwComplex_of_locallyCompact_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [CWComplexSpace Y] [LocallyCompactSpace Y] :
    CWComplexSpace (X × Y) :=
  (Homeomorph.cwComplexSpace_iff (Homeomorph.prodComm X Y)).mpr
    prod_cwComplex_of_locallyCompact_left

end CWProduct

/-! ### Part 2: Homotopy, fundamental group, asphericity, and H-space product transfers -/

section HomotopyProducts

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of contractible spaces is contractible. -/
theorem prod_contractible [ContractibleSpace X] [ContractibleSpace Y] :
    ContractibleSpace (X × Y) := inferInstance

/-- If `X × Y` is contractible, then both `X` and `Y` are contractible. -/
theorem contractible_of_prod_left [ContractibleSpace (X × Y)] : ContractibleSpace X := by
  obtain ⟨⟨x₀, y₀⟩, ⟨H⟩⟩ := id_nullhomotopic (X × Y)
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨x₀, ⟨{
    toContinuousMap := ⟨fun p ↦ (H (p.1, (p.2, y₀))).1, by fun_prop⟩
    map_zero_left := fun x ↦ by
      have := H.map_zero_left (x, y₀)
      exact congrArg Prod.fst this
    map_one_left := fun x ↦ by
      have := H.map_one_left (x, y₀)
      exact congrArg Prod.fst this
  }⟩⟩

/-- If `X × Y` is contractible, then `Y` is contractible. -/
theorem contractible_of_prod_right [ContractibleSpace (X × Y)] : ContractibleSpace Y := by
  have : ContractibleSpace (Y × X) :=
    (Homeomorph.contractibleSpace_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact contractible_of_prod_left (X := Y) (Y := X)

/-- `X × Y` is contractible iff both `X` and `Y` are contractible. -/
theorem prod_contractible_iff :
    ContractibleSpace (X × Y) ↔ ContractibleSpace X ∧ ContractibleSpace Y :=
  ⟨fun h ↦ ⟨@contractible_of_prod_left X Y _ _ h, @contractible_of_prod_right X Y _ _ h⟩,
   fun ⟨_, _⟩ ↦ prod_contractible⟩

/-- `X × Y` is simply connected iff both `X` and `Y` are simply connected. -/
theorem prod_simplyConnected_iff :
    SimplyConnectedSpace (X × Y) ↔ SimplyConnectedSpace X ∧ SimplyConnectedSpace Y := by
  constructor
  · intro _
    have ⟨x₀, y₀⟩ : Nonempty (X × Y) := inferInstance
    constructor
    · rw [simply_connected_iff_paths_homotopic]
      refine ⟨⟨⟨x₀⟩, fun a b ↦ ?_⟩, fun a b ↦ ⟨fun q₁ q₂ ↦
        Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ Quotient.sound ?_⟩⟩
      · obtain ⟨p⟩ := PathConnectedSpace.joined (a, y₀) (b, y₀)
        exact ⟨p.map continuous_fst⟩
      · have h := SimplyConnectedSpace.paths_homotopic
          (γ₁.prod (Path.refl y₀)) (γ₂.prod (Path.refl y₀))
        obtain ⟨H⟩ := h
        exact ⟨{
          toContinuousMap := ⟨fun q ↦ (H q).1, by fun_prop⟩
          map_zero_left := fun t ↦ congrArg Prod.fst (H.map_zero_left t)
          map_one_left := fun t ↦ congrArg Prod.fst (H.map_one_left t)
          prop' := fun s t ht ↦ congrArg Prod.fst (H.prop' s t ht)
        }⟩
    · rw [simply_connected_iff_paths_homotopic]
      refine ⟨⟨⟨y₀⟩, fun a b ↦ ?_⟩, fun a b ↦ ⟨fun q₁ q₂ ↦
        Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ Quotient.sound ?_⟩⟩
      · obtain ⟨p⟩ := PathConnectedSpace.joined (x₀, a) (x₀, b)
        exact ⟨p.map continuous_snd⟩
      · have h := SimplyConnectedSpace.paths_homotopic
          ((Path.refl x₀).prod γ₁) ((Path.refl x₀).prod γ₂)
        obtain ⟨H⟩ := h
        exact ⟨{
          toContinuousMap := ⟨fun q ↦ (H q).2, by fun_prop⟩
          map_zero_left := fun t ↦ congrArg Prod.snd (H.map_zero_left t)
          map_one_left := fun t ↦ congrArg Prod.snd (H.map_one_left t)
          prop' := fun s t ht ↦ congrArg Prod.snd (H.prop' s t ht)
        }⟩
  · rintro ⟨_, _⟩
    rw [simply_connected_iff_paths_homotopic]
    refine ⟨inferInstance, fun a b ↦ ⟨fun q₁ q₂ ↦
      Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ Quotient.sound ?_⟩⟩
    obtain ⟨H₁⟩ := SimplyConnectedSpace.paths_homotopic
      (γ₁.map continuous_fst) (γ₂.map continuous_fst)
    obtain ⟨H₂⟩ := SimplyConnectedSpace.paths_homotopic
      (γ₁.map continuous_snd) (γ₂.map continuous_snd)
    exact ⟨{
      toContinuousMap := ⟨fun q ↦ (H₁ q, H₂ q), by fun_prop⟩
      map_zero_left := fun t ↦ Prod.ext (H₁.map_zero_left t) (H₂.map_zero_left t)
      map_one_left := fun t ↦ Prod.ext (H₁.map_one_left t) (H₂.map_one_left t)
      prop' := fun s t ht ↦ Prod.ext (H₁.prop' s t ht) (H₂.prop' s t ht)
    }⟩

/-- The fundamental group of a product is isomorphic to the product of the fundamental groups. -/
def prodFundamentalGroupMulEquiv (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x × FundamentalGroup Y y := by
  let toQ : Path.Homotopic.Quotient (x, y) (x, y) →
      Path.Homotopic.Quotient x x × Path.Homotopic.Quotient y y :=
    fun q ↦ (Quotient.liftOn q (fun γ ↦ ⟦γ.map continuous_fst⟧)
        (fun _ _ ⟨H⟩ ↦ Quotient.sound ⟨{
          toContinuousMap := ⟨fun p ↦ (H p).1, by fun_prop⟩
          map_zero_left := fun t ↦ congrArg Prod.fst (H.map_zero_left t)
          map_one_left := fun t ↦ congrArg Prod.fst (H.map_one_left t)
          prop' := fun s t ht ↦ congrArg Prod.fst (H.prop' s t ht)
        }⟩),
      Quotient.liftOn q (fun γ ↦ ⟦γ.map continuous_snd⟧)
        (fun _ _ ⟨H⟩ ↦ Quotient.sound ⟨{
          toContinuousMap := ⟨fun p ↦ (H p).2, by fun_prop⟩
          map_zero_left := fun t ↦ congrArg Prod.snd (H.map_zero_left t)
          map_one_left := fun t ↦ congrArg Prod.snd (H.map_one_left t)
          prop' := fun s t ht ↦ congrArg Prod.snd (H.prop' s t ht)
        }⟩))
  let invQ : Path.Homotopic.Quotient x x × Path.Homotopic.Quotient y y →
      Path.Homotopic.Quotient (x, y) (x, y) := fun ⟨q₁, q₂⟩ ↦
    Quotient.map₂ (fun γ₁ γ₂ ↦ γ₁.prod γ₂)
      (fun _ _ h₁ _ _ h₂ ↦ by
        obtain ⟨H₁⟩ := h₁
        obtain ⟨H₂⟩ := h₂
        exact ⟨{
          toContinuousMap := ⟨fun p ↦ (H₁ p, H₂ p), by fun_prop⟩
          map_zero_left := fun t ↦ Prod.ext (H₁.map_zero_left t) (H₂.map_zero_left t)
          map_one_left := fun t ↦ Prod.ext (H₁.map_one_left t) (H₂.map_one_left t)
          prop' := fun s t ht ↦ Prod.ext (H₁.prop' s t ht) (H₂.prop' s t ht)
        }⟩) q₁ q₂
  refine
    { toFun := fun ⟨q⟩ ↦ (End.of (toQ q).1, End.of (toQ q).2)
      invFun := fun ⟨⟨q₁⟩, ⟨q₂⟩⟩ ↦ End.of (invQ (q₁, q₂))
      left_inv := fun ⟨q⟩ ↦ by
        refine Quotient.inductionOn q fun γ ↦ ?_
        apply congrArg (fun r : FundamentalGroupoid.mk (x, y) ⟶ FundamentalGroupoid.mk (x, y) ↦
          End.of r)
        apply Quotient.sound
        exact ⟨(Path.Homotopy.refl γ).cast (by ext t <;> rfl) rfl⟩
      right_inv := fun ⟨⟨q₁⟩, ⟨q₂⟩⟩ ↦ by
        refine Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ ?_
        apply Prod.ext
        · apply congrArg (fun r : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk x ↦ End.of r)
          apply Quotient.sound
          exact ⟨(Path.Homotopy.refl γ₁).cast (by ext t; rfl) rfl⟩
        · apply congrArg (fun r : FundamentalGroupoid.mk y ⟶ FundamentalGroupoid.mk y ↦ End.of r)
          apply Quotient.sound
          exact ⟨(Path.Homotopy.refl γ₂).cast (by ext t; rfl) rfl⟩
      map_mul' := fun ⟨p⟩ ⟨q⟩ ↦ by
        refine Quotient.inductionOn₂ p q fun γ₁ γ₂ ↦ ?_
        apply Prod.ext
        · apply congrArg (fun r : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk x ↦ End.of r)
          apply Quotient.sound
          refine ⟨(Path.Homotopy.refl _).cast rfl ?_⟩
          ext t
          change ((γ₂.trans γ₁) t).1 = ((γ₂.map continuous_fst).trans (γ₁.map continuous_fst)) t
          simp only [Path.trans_apply]
          split_ifs <;> rfl
        · apply congrArg (fun r : FundamentalGroupoid.mk y ⟶ FundamentalGroupoid.mk y ↦ End.of r)
          apply Quotient.sound
          refine ⟨(Path.Homotopy.refl _).cast rfl ?_⟩
          ext t
          change ((γ₂.trans γ₁) t).2 = ((γ₂.map continuous_snd).trans (γ₁.map continuous_snd)) t
          simp only [Path.trans_apply]
          split_ifs <;> rfl }

/-- For nonempty `X` and `Y`, `X × Y` has abelian fundamental group iff both factors do. -/
theorem prod_abelianFundamentalGroup_iff [Nonempty X] [Nonempty Y] :
    AbelianFundamentalGroupSpace (X × Y) ↔
      AbelianFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace Y := by
  constructor
  · intro h
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    refine ⟨⟨fun x a b ↦ ?_⟩, ⟨fun y a b ↦ ?_⟩⟩
    · let φ := prodFundamentalGroupMulEquiv x y₀
      have := congrArg (fun p ↦ (φ p).1) (h.out (x, y₀) (φ.symm (a, 1)) (φ.symm (b, 1)))
      simpa only [map_mul, MulEquiv.apply_symm_apply, Prod.mk_mul_mk, mul_one] using this
    · let φ := prodFundamentalGroupMulEquiv x₀ y
      have := congrArg (fun p ↦ (φ p).2) (h.out (x₀, y) (φ.symm (1, a)) (φ.symm (1, b)))
      simpa only [map_mul, MulEquiv.apply_symm_apply, Prod.mk_mul_mk, mul_one] using this
  · rintro ⟨hX, hY⟩
    refine ⟨fun ⟨x, y⟩ a b ↦ ?_⟩
    let φ := prodFundamentalGroupMulEquiv x y
    apply φ.injective
    rw [map_mul, map_mul]
    exact Prod.ext (hX.out x _ _) (hY.out y _ _)

/-- For nonempty `X` and `Y`, `X × Y` has finite fundamental group iff both factors do. -/
theorem prod_finiteFundamentalGroup_iff [Nonempty X] [Nonempty Y] :
    FiniteFundamentalGroupSpace (X × Y) ↔
      FiniteFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace Y := by
  constructor
  · intro h
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · have : Finite (FundamentalGroup (X × Y) (x, y₀)) := h.out (x, y₀)
      exact Finite.of_injective (fun a ↦ (prodFundamentalGroupMulEquiv x y₀).symm (a, 1))
        fun a b hab ↦ by simpa using congrArg (fun p ↦ (prodFundamentalGroupMulEquiv x y₀ p).1) hab
    · have : Finite (FundamentalGroup (X × Y) (x₀, y)) := h.out (x₀, y)
      exact Finite.of_injective (fun a ↦ (prodFundamentalGroupMulEquiv x₀ y).symm (1, a))
        fun a b hab ↦ by simpa using congrArg (fun p ↦ (prodFundamentalGroupMulEquiv x₀ y p).2) hab
  · rintro ⟨hX, hY⟩
    refine ⟨fun ⟨x, y⟩ ↦ ?_⟩
    have : Finite (FundamentalGroup X x) := hX.out x
    have : Finite (FundamentalGroup Y y) := hY.out y
    exact Finite.of_equiv _ (prodFundamentalGroupMulEquiv x y).toEquiv.symm

/-- For nonempty `X` and `Y`, `X × Y` has finitely generated fundamental group iff both factors
do. -/
theorem prod_finitelyGeneratedFundamentalGroup_iff [Nonempty X] [Nonempty Y] :
    FinitelyGeneratedFundamentalGroupSpace (X × Y) ↔
      FinitelyGeneratedFundamentalGroupSpace X ∧ FinitelyGeneratedFundamentalGroupSpace Y := by
  constructor
  · intro h
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · have : Group.FG (FundamentalGroup (X × Y) (x, y₀)) := h.out (x, y₀)
      let f : FundamentalGroup (X × Y) (x, y₀) →* FundamentalGroup X x :=
        (MonoidHom.fst _ _).comp (prodFundamentalGroupMulEquiv x y₀).toMonoidHom
      have hf : Surjective f :=
        fun a ↦ ⟨(prodFundamentalGroupMulEquiv x y₀).symm (a, 1), by simp [f]⟩
      exact Group.fg_of_surjective hf
    · have : Group.FG (FundamentalGroup (X × Y) (x₀, y)) := h.out (x₀, y)
      let f : FundamentalGroup (X × Y) (x₀, y) →* FundamentalGroup Y y :=
        (MonoidHom.snd _ _).comp (prodFundamentalGroupMulEquiv x₀ y).toMonoidHom
      have hf : Surjective f :=
        fun a ↦ ⟨(prodFundamentalGroupMulEquiv x₀ y).symm (1, a), by simp [f]⟩
      exact Group.fg_of_surjective hf
  · rintro ⟨hX, hY⟩
    refine ⟨fun ⟨x, y⟩ ↦ ?_⟩
    obtain ⟨⟨SX, hSX⟩⟩ := hX.out x
    obtain ⟨⟨SY, hSY⟩⟩ := hY.out y
    classical
    let φ := prodFundamentalGroupMulEquiv x y
    let S : Finset (FundamentalGroup (X × Y) (x, y)) :=
      (SX.image fun a ↦ φ.symm (a, 1)) ∪ (SY.image fun b ↦ φ.symm (1, b))
    refine ⟨⟨S, ?_⟩⟩
    rw [eq_top_iff]
    intro g _
    have h1 : (φ g).1 ∈ Subsemigroup.closure (SX : Set (FundamentalGroup X x)) := by
      rw [hSX]; trivial
    have h2 : (φ g).2 ∈ Subsemigroup.closure (SY : Set (FundamentalGroup Y y)) := by
      rw [hSY]; trivial
    have hg1 : φ.symm ((φ g).1, 1) ∈ Subsemigroup.closure (S : Set _) := by
      let f₁ : FundamentalGroup X x →ₙ* FundamentalGroup (X × Y) (x, y) :=
        (φ.symm.toMonoidHom.comp (MonoidHom.inl _ _)).toMulHom
      have hsub : f₁ '' (SX : Set _) ⊆ (S : Set _) := by
        rintro _ ⟨a, ha, rfl⟩
        exact Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_image_of_mem _ ha))
      have : f₁ (φ g).1 ∈ Subsemigroup.closure (f₁ '' (SX : Set _)) := by
        rw [← MulHom.map_mclosure]; exact ⟨(φ g).1, h1, rfl⟩
      exact Subsemigroup.closure_mono hsub this
    have hg2 : φ.symm (1, (φ g).2) ∈ Subsemigroup.closure (S : Set _) := by
      let f₂ : FundamentalGroup Y y →ₙ* FundamentalGroup (X × Y) (x, y) :=
        (φ.symm.toMonoidHom.comp (MonoidHom.inr _ _)).toMulHom
      have hsub : f₂ '' (SY : Set _) ⊆ (S : Set _) := by
        rintro _ ⟨b, hb, rfl⟩
        exact Finset.mem_coe.mpr (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hb))
      have : f₂ (φ g).2 ∈ Subsemigroup.closure (f₂ '' (SY : Set _)) := by
        rw [← MulHom.map_mclosure]; exact ⟨(φ g).2, h2, rfl⟩
      exact Subsemigroup.closure_mono hsub this
    have hmul : φ.symm ((φ g).1, 1) * φ.symm (1, (φ g).2) = g := by
      rw [← map_mul]; simp only [Prod.mk_mul_mk, mul_one, one_mul, Prod.mk.eta,
          MulEquiv.symm_apply_apply]
    rw [← hmul]
    exact Subsemigroup.mul_mem _ hg1 hg2

/-- For nonempty `X` and `Y`, `X × Y` has torsion-free fundamental group iff both factors do. -/
theorem prod_torsionFreeFundamentalGroup_iff [Nonempty X] [Nonempty Y] :
    TorsionFreeFundamentalGroupSpace (X × Y) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  constructor
  · intro h
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    refine ⟨⟨fun x g n hn hgn ↦ ?_⟩, ⟨fun y g n hn hgn ↦ ?_⟩⟩
    · let φ := prodFundamentalGroupMulEquiv x y₀
      have hpow : (φ.symm (g, 1)) ^ n = 1 := by
        rw [← map_pow]; simp only [Prod.pow_mk, hgn, one_pow, EmbeddingLike.map_eq_one_iff,
            Prod.mk_eq_one, and_self]
      have h1 := h.out (x, y₀) (φ.symm (g, 1)) n hn hpow
      simpa only [MulEquiv.apply_symm_apply, map_one,
          Prod.fst_one] using congrArg (fun p ↦ (φ p).1) h1
    · let φ := prodFundamentalGroupMulEquiv x₀ y
      have hpow : (φ.symm (1, g)) ^ n = 1 := by
        rw [← map_pow]; simp only [Prod.pow_mk, one_pow, hgn, EmbeddingLike.map_eq_one_iff,
            Prod.mk_eq_one, and_self]
      have h1 := h.out (x₀, y) (φ.symm (1, g)) n hn hpow
      simpa only [MulEquiv.apply_symm_apply, map_one,
          Prod.snd_one] using congrArg (fun p ↦ (φ p).2) h1
  · rintro ⟨hX, hY⟩
    refine ⟨fun ⟨x, y⟩ g n hn hgn ↦ ?_⟩
    let φ := prodFundamentalGroupMulEquiv x y
    have hpow := congrArg φ hgn
    rw [map_pow, map_one] at hpow
    have h1 : (φ g).1 = 1 := hX.out x (φ g).1 n hn (congrArg Prod.fst hpow)
    have h2 : (φ g).2 = 1 := hY.out y (φ g).2 n hn (congrArg Prod.snd hpow)
    apply φ.injective
    rw [map_one]
    exact Prod.ext h1 h2

/-- Bijection `π_n(X × Y, (x, y)) ≃ π_n(X, x) × π_n(Y, y)`. -/
def prodHomotopyGroupEquiv (n : ℕ) (x : X) (y : Y) :
    HomotopyGroup.Pi n (X × Y) (x, y) ≃ HomotopyGroup.Pi n X x × HomotopyGroup.Pi n Y y where
  toFun q :=
    (Quotient.liftOn q
        (fun f ↦ ⟦⟨⟨fun u ↦ (f.val u).1, continuous_fst.comp f.val.continuous⟩,
          fun u hu ↦ congrArg Prod.fst (f.property u hu)⟩⟧)
        (fun _ _ ⟨H⟩ ↦ Quotient.sound ⟨{
          toContinuousMap := ⟨fun p ↦ (H p).1, by fun_prop⟩
          map_zero_left := fun u ↦ congrArg Prod.fst (H.map_zero_left u)
          map_one_left := fun u ↦ congrArg Prod.fst (H.map_one_left u)
          prop' := fun s u hu ↦ congrArg Prod.fst (H.prop' s u hu)
        }⟩),
      Quotient.liftOn q
        (fun f ↦ ⟦⟨⟨fun u ↦ (f.val u).2, continuous_snd.comp f.val.continuous⟩,
          fun u hu ↦ congrArg Prod.snd (f.property u hu)⟩⟧)
        (fun _ _ ⟨H⟩ ↦ Quotient.sound ⟨{
          toContinuousMap := ⟨fun p ↦ (H p).2, by fun_prop⟩
          map_zero_left := fun u ↦ congrArg Prod.snd (H.map_zero_left u)
          map_one_left := fun u ↦ congrArg Prod.snd (H.map_one_left u)
          prop' := fun s u hu ↦ congrArg Prod.snd (H.prop' s u hu)
        }⟩))
  invFun := fun ⟨q₁, q₂⟩ ↦
    Quotient.map₂
      (fun f₁ f₂ ↦ ⟨⟨fun u ↦ (f₁.val u, f₂.val u), f₁.val.continuous.prodMk f₂.val.continuous⟩,
        fun u hu ↦ Prod.ext (f₁.property u hu) (f₂.property u hu)⟩)
      (fun _ _ h₁ _ _ h₂ ↦ by
        obtain ⟨H₁⟩ := h₁
        obtain ⟨H₂⟩ := h₂
        exact ⟨{
          toContinuousMap := ⟨fun p ↦ (H₁ p, H₂ p), by fun_prop⟩
          map_zero_left := fun u ↦ Prod.ext (H₁.map_zero_left u) (H₂.map_zero_left u)
          map_one_left := fun u ↦ Prod.ext (H₁.map_one_left u) (H₂.map_one_left u)
          prop' := fun s u hu ↦ Prod.ext (H₁.prop' s u hu) (H₂.prop' s u hu)
        }⟩) q₁ q₂
  left_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    change GenLoop.Homotopic _ f
    have heq : (⟨⟨fun u ↦ ((f.val u).1, (f.val u).2),
        (continuous_fst.comp f.val.continuous).prodMk
          (continuous_snd.comp f.val.continuous)⟩,
        fun u hu ↦ Prod.ext (congrArg Prod.fst (f.property u hu))
          (congrArg Prod.snd (f.property u hu))⟩ : GenLoop (Fin n) (X × Y) (x, y)) = f := by
      ext u <;> rfl
    exact heq ▸ GenLoop.Homotopic.refl f
  right_inv := fun ⟨q₁, q₂⟩ ↦ by
    refine Quotient.inductionOn₂ q₁ q₂ fun f₁ f₂ ↦ ?_
    apply Prod.ext <;> rfl

/-- For nonempty `X` and `Y`, `X × Y` is aspherical iff both `X` and `Y` are aspherical. -/
theorem prod_aspherical_iff [Nonempty X] [Nonempty Y] :
    AsphericalSpace (X × Y) ↔ AsphericalSpace X ∧ AsphericalSpace Y := by
  constructor
  · intro h
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    refine ⟨⟨fun x n hn ↦ ?_⟩, ⟨fun y n hn ↦ ?_⟩⟩
    · have : Subsingleton (HomotopyGroup.Pi n (X × Y) (x, y₀)) := h.out (x, y₀) n hn
      have : Subsingleton (HomotopyGroup.Pi n X x × HomotopyGroup.Pi n Y y₀) :=
        (prodHomotopyGroupEquiv n x y₀).symm.subsingleton
      refine ⟨fun a b ↦ ?_⟩
      have c0 : HomotopyGroup.Pi n Y y₀ := ⟦⟨ContinuousMap.const _ y₀, fun _ _ ↦ rfl⟩⟧
      exact congrArg Prod.fst (Subsingleton.elim (a, c0) (b, c0))
    · have : Subsingleton (HomotopyGroup.Pi n (X × Y) (x₀, y)) := h.out (x₀, y) n hn
      have : Subsingleton (HomotopyGroup.Pi n X x₀ × HomotopyGroup.Pi n Y y) :=
        (prodHomotopyGroupEquiv n x₀ y).symm.subsingleton
      refine ⟨fun a b ↦ ?_⟩
      have c0 : HomotopyGroup.Pi n X x₀ := ⟦⟨ContinuousMap.const _ x₀, fun _ _ ↦ rfl⟩⟧
      exact congrArg Prod.snd (Subsingleton.elim (c0, a) (c0, b))
  · rintro ⟨hX, hY⟩
    refine ⟨fun ⟨x, y⟩ n hn ↦ ?_⟩
    have : Subsingleton (HomotopyGroup.Pi n X x) := hX.out x n hn
    have : Subsingleton (HomotopyGroup.Pi n Y y) := hY.out y n hn
    exact (prodHomotopyGroupEquiv n x y).subsingleton

/-- `X × Y` admits an H-space structure iff both `X` and `Y` admit H-space structures. -/
theorem prod_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (X × Y) ↔ AdmitsHSpaceStructure X ∧ AdmitsHSpaceStructure Y := by
  constructor
  · intro h
    obtain ⟨hs⟩ := h.out
    let eX : X := hs.e.1
    let eY : Y := hs.e.2
    refine ⟨⟨⟨{
      hmul := ⟨fun p ↦ (hs.hmul ((p.1, eY), (p.2, eY))).1, by fun_prop⟩
      e := eX
      hmul_e_e := congrArg Prod.fst hs.hmul_e_e
      eHmul := {
        toContinuousMap := ⟨fun q ↦ (hs.eHmul (q.1, (q.2, eY))).1, by fun_prop⟩
        map_zero_left := fun x ↦ congrArg Prod.fst (hs.eHmul.map_zero_left (x, eY))
        map_one_left := fun x ↦ congrArg Prod.fst (hs.eHmul.map_one_left (x, eY))
        prop' := fun s x hx ↦ by
          rw [Set.mem_singleton_iff] at hx; subst hx
          exact congrArg Prod.fst (hs.eHmul.prop' s hs.e (Set.mem_singleton _))
      }
      hmulE := {
        toContinuousMap := ⟨fun q ↦ (hs.hmulE (q.1, (q.2, eY))).1, by fun_prop⟩
        map_zero_left := fun x ↦ congrArg Prod.fst (hs.hmulE.map_zero_left (x, eY))
        map_one_left := fun x ↦ congrArg Prod.fst (hs.hmulE.map_one_left (x, eY))
        prop' := fun s x hx ↦ by
          rw [Set.mem_singleton_iff] at hx; subst hx
          exact congrArg Prod.fst (hs.hmulE.prop' s hs.e (Set.mem_singleton _))
      }
    }⟩⟩, ⟨⟨{
      hmul := ⟨fun p ↦ (hs.hmul ((eX, p.1), (eX, p.2))).2, by fun_prop⟩
      e := eY
      hmul_e_e := congrArg Prod.snd hs.hmul_e_e
      eHmul := {
        toContinuousMap := ⟨fun q ↦ (hs.eHmul (q.1, (eX, q.2))).2, by fun_prop⟩
        map_zero_left := fun y ↦ congrArg Prod.snd (hs.eHmul.map_zero_left (eX, y))
        map_one_left := fun y ↦ congrArg Prod.snd (hs.eHmul.map_one_left (eX, y))
        prop' := fun s y hy ↦ by
          rw [Set.mem_singleton_iff] at hy; subst hy
          exact congrArg Prod.snd (hs.eHmul.prop' s hs.e (Set.mem_singleton _))
      }
      hmulE := {
        toContinuousMap := ⟨fun q ↦ (hs.hmulE (q.1, (eX, q.2))).2, by fun_prop⟩
        map_zero_left := fun y ↦ congrArg Prod.snd (hs.hmulE.map_zero_left (eX, y))
        map_one_left := fun y ↦ congrArg Prod.snd (hs.hmulE.map_one_left (eX, y))
        prop' := fun s y hy ↦ by
          rw [Set.mem_singleton_iff] at hy; subst hy
          exact congrArg Prod.snd (hs.hmulE.prop' s hs.e (Set.mem_singleton _))
      }
    }⟩⟩⟩
  · rintro ⟨hX, hY⟩
    obtain ⟨hsX⟩ := hX.out
    obtain ⟨hsY⟩ := hY.out
    exact ⟨⟨@HSpace.prod X Y _ _ hsX hsY⟩⟩

end HomotopyProducts

/-! ### Part 3: Contractible-factor homotopy invariance for singular homology properties -/

section ContractibleFactorHomology

variable {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` is contractible, then `X × Y` is homotopy equivalent to `X`. -/
noncomputable def prodHomotopyEquivOfContractibleRight [ContractibleSpace Y] :
    ContinuousMap.HomotopyEquiv (X × Y) X :=
  let y₀ : Y := (id_nullhomotopic Y).choose
  { toFun := ContinuousMap.fst
    invFun := ContinuousMap.id X |>.prodMk (ContinuousMap.const X y₀)
    left_inv := by
      obtain ⟨H⟩ := (id_nullhomotopic Y).choose_spec
      exact ⟨{
        toContinuousMap := ⟨fun p ↦ (p.2.1, H.symm (p.1, p.2.2)), by fun_prop⟩
        map_zero_left := fun ⟨x, y⟩ ↦ Prod.ext rfl (H.symm.map_zero_left y)
        map_one_left := fun ⟨x, y⟩ ↦ Prod.ext rfl (H.symm.map_one_left y)
      }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }

/-- Homotopy equivalences preserve all six singular homology and Euler characteristic properties. -/
theorem acyclicSpace_iff_of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    AcyclicSpace X ↔ AcyclicSpace Y := by
  constructor
  · intro h
    have := h.pathConnected
    refine ⟨?_, fun n hn ↦ ?_⟩
    · refine ⟨⟨e (Classical.arbitrary X)⟩, fun y₁ y₂ ↦ ?_⟩
      obtain ⟨p⟩ := PathConnectedSpace.joined (e.invFun y₁) (e.invFun y₂)
      obtain ⟨H⟩ := e.right_inv
      have h1 : Joined (e (e.invFun y₁)) y₁ :=
        ⟨⟨⟨fun t ↦ H (t, y₁), by fun_prop⟩, H.map_zero_left y₁, H.map_one_left y₁⟩⟩
      have h2 : Joined (e (e.invFun y₂)) y₂ :=
        ⟨⟨⟨fun t ↦ H (t, y₂), by fun_prop⟩, H.map_zero_left y₂, H.map_one_left y₂⟩⟩
      exact Joined.trans h1.symm (Joined.trans ⟨p.map e.toFun.continuous⟩ h2)
    · have : Subsingleton (SingularHomology ℤ X n) := h.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℤ e n).symm.toEquiv.subsingleton
  · intro h
    have := h.pathConnected
    refine ⟨?_, fun n hn ↦ ?_⟩
    · refine ⟨⟨e.invFun (Classical.arbitrary Y)⟩, fun x₁ x₂ ↦ ?_⟩
      obtain ⟨p⟩ := PathConnectedSpace.joined (e x₁) (e x₂)
      obtain ⟨H⟩ := e.left_inv
      have h1 : Joined (e.invFun (e x₁)) x₁ :=
        ⟨⟨⟨fun t ↦ H (t, x₁), by fun_prop⟩, H.map_zero_left x₁, H.map_one_left x₁⟩⟩
      have h2 : Joined (e.invFun (e x₂)) x₂ :=
        ⟨⟨⟨fun t ↦ H (t, x₂), by fun_prop⟩, H.map_zero_left x₂, H.map_one_left x₂⟩⟩
      exact Joined.trans h1.symm (Joined.trans ⟨p.map e.invFun.continuous⟩ h2)
    · have : Subsingleton (SingularHomology ℤ Y n) := h.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℤ e n).toEquiv.subsingleton

theorem rationallyAcyclicSpace_iff_of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    RationallyAcyclicSpace X ↔ RationallyAcyclicSpace Y := by
  constructor
  · intro h
    have := h.pathConnected
    refine ⟨?_, fun n hn ↦ ?_⟩
    · refine ⟨⟨e (Classical.arbitrary X)⟩, fun y₁ y₂ ↦ ?_⟩
      obtain ⟨p⟩ := PathConnectedSpace.joined (e.invFun y₁) (e.invFun y₂)
      obtain ⟨H⟩ := e.right_inv
      have h1 : Joined (e (e.invFun y₁)) y₁ :=
        ⟨⟨⟨fun t ↦ H (t, y₁), by fun_prop⟩, H.map_zero_left y₁, H.map_one_left y₁⟩⟩
      have h2 : Joined (e (e.invFun y₂)) y₂ :=
        ⟨⟨⟨fun t ↦ H (t, y₂), by fun_prop⟩, H.map_zero_left y₂, H.map_one_left y₂⟩⟩
      exact Joined.trans h1.symm (Joined.trans ⟨p.map e.toFun.continuous⟩ h2)
    · have : Subsingleton (SingularHomology ℚ X n) := h.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).symm.toEquiv.subsingleton
  · intro h
    have := h.pathConnected
    refine ⟨?_, fun n hn ↦ ?_⟩
    · refine ⟨⟨e.invFun (Classical.arbitrary Y)⟩, fun x₁ x₂ ↦ ?_⟩
      obtain ⟨p⟩ := PathConnectedSpace.joined (e x₁) (e x₂)
      obtain ⟨H⟩ := e.left_inv
      have h1 : Joined (e.invFun (e x₁)) x₁ :=
        ⟨⟨⟨fun t ↦ H (t, x₁), by fun_prop⟩, H.map_zero_left x₁, H.map_one_left x₁⟩⟩
      have h2 : Joined (e.invFun (e x₂)) x₂ :=
        ⟨⟨⟨fun t ↦ H (t, x₂), by fun_prop⟩, H.map_zero_left x₂, H.map_one_left x₂⟩⟩
      exact Joined.trans h1.symm (Joined.trans ⟨p.map e.invFun.continuous⟩ h2)
    · have : Subsingleton (SingularHomology ℚ Y n) := h.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton

theorem trivialFirstHomologySpace_iff_of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    TrivialFirstHomologySpace X ↔ TrivialFirstHomologySpace Y :=
  ⟨fun h ↦ have := h.out; ⟨(homotopyEquivSingularHomologyEquiv ℤ e 1).symm.toEquiv.subsingleton⟩,
   fun h ↦ have := h.out; ⟨(homotopyEquivSingularHomologyEquiv ℤ e 1).toEquiv.subsingleton⟩⟩

theorem torsionFreeHomologySpace_iff_of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    TorsionFreeHomologySpace X ↔ TorsionFreeHomologySpace Y := by
  constructor
  · intro h
    refine ⟨fun n y k hk hky ↦ ?_⟩
    let φ := homotopyEquivSingularHomologyEquiv ℤ e n
    have h0 : k • φ.symm y = 0 := by rw [← map_nsmul, hky, map_zero]
    exact φ.symm.injective (by rw [map_zero]; exact h.out n (φ.symm y) k hk h0)
  · intro h
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    let φ := homotopyEquivSingularHomologyEquiv ℤ e n
    have h0 : k • φ x = 0 := by rw [← map_nsmul, hkx, map_zero]
    exact φ.injective (by rw [map_zero]; exact h.out n (φ x) k hk h0)

theorem finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    FinitelyGeneratedHomologySpace X ↔ FinitelyGeneratedHomologySpace Y := by
  constructor
  · rintro ⟨⟨N, hvan⟩, hfin⟩
    refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hvan n hn
      exact (homotopyEquivSingularHomologyEquiv ℤ e n).symm.toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℤ e n)
  · rintro ⟨⟨N, hvan⟩, hfin⟩
    refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hvan n hn
      exact (homotopyEquivSingularHomologyEquiv ℤ e n).toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℤ e n).symm

theorem eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    EulerCharacteristicZeroSpace X ↔ EulerCharacteristicZeroSpace Y := by
  constructor
  · rintro ⟨N, hvan, hfin, hsum⟩
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).symm.toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n)
    · convert hsum using 2 with n _
      rw [(homotopyEquivSingularHomologyEquiv ℚ e n).finrank_eq]
  · rintro ⟨N, hvan, hfin, hsum⟩
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm
    · convert hsum using 2 with n _
      rw [← (homotopyEquivSingularHomologyEquiv ℚ e n).finrank_eq]

/-- Multiplying by a contractible factor on the right preserves and reflects acyclicity. -/
theorem prod_acyclic_iff_of_contractible_right [ContractibleSpace Y] :
    AcyclicSpace (X × Y) ↔ AcyclicSpace X :=
  acyclicSpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight

/-- Multiplying by a contractible factor on the right preserves and reflects rational acyclicity. -/
theorem prod_rationallyAcyclic_iff_of_contractible_right [ContractibleSpace Y] :
    RationallyAcyclicSpace (X × Y) ↔ RationallyAcyclicSpace X :=
  rationallyAcyclicSpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight

/-- Multiplying by a contractible factor on the right preserves and reflects trivial first
homology. -/
theorem prod_trivialFirstHomology_iff_of_contractible_right [ContractibleSpace Y] :
    TrivialFirstHomologySpace (X × Y) ↔ TrivialFirstHomologySpace X :=
  trivialFirstHomologySpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight

/-- Multiplying by a contractible factor on the right preserves and reflects torsion-free
homology. -/
theorem prod_torsionFreeHomology_iff_of_contractible_right [ContractibleSpace Y] :
    TorsionFreeHomologySpace (X × Y) ↔ TorsionFreeHomologySpace X :=
  torsionFreeHomologySpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight

/-- Multiplying by a contractible factor on the right preserves and reflects finitely generated
homology. -/
theorem prod_finitelyGeneratedHomology_iff_of_contractible_right [ContractibleSpace Y] :
    FinitelyGeneratedHomologySpace (X × Y) ↔ FinitelyGeneratedHomologySpace X :=
  finitelyGeneratedHomologySpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight

/-- Multiplying by a contractible factor on the right preserves and reflects Euler characteristic
zero. -/
theorem prod_eulerCharacteristicZero_iff_of_contractible_right [ContractibleSpace Y] :
    EulerCharacteristicZeroSpace (X × Y) ↔ EulerCharacteristicZeroSpace X :=
  eulerCharacteristicZeroSpace_iff_of_homotopyEquiv prodHomotopyEquivOfContractibleRight

/-- Multiplying by a contractible factor on the left preserves and reflects acyclicity. -/
theorem prod_acyclic_iff_of_contractible_left [ContractibleSpace X] :
    AcyclicSpace (X × Y) ↔ AcyclicSpace Y :=
  (Homeomorph.acyclicSpace_iff (Homeomorph.prodComm X Y)).trans
    prod_acyclic_iff_of_contractible_right

/-- Multiplying by a contractible factor on the left preserves and reflects rational acyclicity. -/
theorem prod_rationallyAcyclic_iff_of_contractible_left [ContractibleSpace X] :
    RationallyAcyclicSpace (X × Y) ↔ RationallyAcyclicSpace Y :=
  (Homeomorph.rationallyAcyclicSpace_iff (Homeomorph.prodComm X Y)).trans
    prod_rationallyAcyclic_iff_of_contractible_right

/-- Multiplying by a contractible factor on the left preserves and reflects trivial first
homology. -/
theorem prod_trivialFirstHomology_iff_of_contractible_left [ContractibleSpace X] :
    TrivialFirstHomologySpace (X × Y) ↔ TrivialFirstHomologySpace Y :=
  (Homeomorph.trivialFirstHomologySpace_iff (Homeomorph.prodComm X Y)).trans
    prod_trivialFirstHomology_iff_of_contractible_right

/-- Multiplying by a contractible factor on the left preserves and reflects torsion-free
homology. -/
theorem prod_torsionFreeHomology_iff_of_contractible_left [ContractibleSpace X] :
    TorsionFreeHomologySpace (X × Y) ↔ TorsionFreeHomologySpace Y :=
  (Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm X Y)).trans
    prod_torsionFreeHomology_iff_of_contractible_right

/-- Multiplying by a contractible factor on the left preserves and reflects finitely generated
homology. -/
theorem prod_finitelyGeneratedHomology_iff_of_contractible_left [ContractibleSpace X] :
    FinitelyGeneratedHomologySpace (X × Y) ↔ FinitelyGeneratedHomologySpace Y :=
  (Homeomorph.finitelyGeneratedHomologySpace_iff (Homeomorph.prodComm X Y)).trans
    prod_finitelyGeneratedHomology_iff_of_contractible_right

/-- Multiplying by a contractible factor on the left preserves and reflects Euler characteristic
zero. -/
theorem prod_eulerCharacteristicZero_iff_of_contractible_left [ContractibleSpace X] :
    EulerCharacteristicZeroSpace (X × Y) ↔ EulerCharacteristicZeroSpace Y :=
  (Homeomorph.eulerCharacteristicZeroSpace_iff (Homeomorph.prodComm X Y)).trans
    prod_eulerCharacteristicZero_iff_of_contractible_right

end ContractibleFactorHomology

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWWhiteheadContractible
section _Consolidated_002

/-!
# Simply connected aspherical compact CW-complexes are contractible

We prove Whitehead's theorem for compact (hence finite) simply connected aspherical CW-complexes:
if `X` is a compact CW-complex that is simply connected (`π₁(X) = 0`) and aspherical
(`π_n(X) = 0` for all `n ≥ 2`), then `X` is contractible
(`cw_compact_simplyConnected_aspherical_contractible`) and therefore integrally acyclic
(`cw_compact_simplyConnected_aspherical_acyclic`).

The proof proceeds by finite induction on the `k`-skeleton `X^(k)`:
* On `X^(0)` (a finite discrete set of points), contract each 0-cell to a chosen basepoint `x₀`
  along a path using `PathConnectedSpace X`.
* Given a contraction `H_k : I × X^(k) → X` to `x₀`, for each `(k + 1)`-cell `Φ : D^(k+1) → X`
  the boundary map on `({0} × D^(k+1)) ∪ (I × ∂D^(k+1))` sends `{1} × ∂D^(k+1)` to `x₀`, defining
  an element of `π_{k+1}(X, x₀) = 0`. A null-homotopy rel boundary composed with radial projection
  from `(1, 0)` extends `H_k` continuously over `I × D^(k+1)`.
* Since `X` has finitely many cells (`cw_compact_finiteCells`), gluing over the finitely many
  compact closed cells produces a continuous contraction on `I × X^(k+1)` and, at the top
  dimension, on `I × X`.

## References

* J. H. C. Whitehead, *Combinatorial homotopy. I*, Bull. Amer. Math. Soc. 55 (1949), 213–245.
* A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002), Theorem 4.5.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

section CubeDiskHelpers

/-- Linear map from the unit cube `Fin n → I` to the closed `ℓ^∞` unit ball `closedBall 0 1`. -/
private def cubeToBall (n : ℕ) (u : Fin n → I) : Fin n → ℝ :=
  fun i ↦ 2 * (u i : ℝ) - 1

private theorem continuous_cubeToBall (n : ℕ) : Continuous (cubeToBall n) :=
  continuous_pi fun i ↦
    (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply i))).sub continuous_const

private theorem cubeToBall_mem_closedBall (n : ℕ) (u : Fin n → I) :
    cubeToBall n u ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
  rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  dsimp only [cubeToBall]
  rw [Real.norm_eq_abs, abs_le]
  have h0 : (0 : ℝ) ≤ (u i : ℝ) := (u i).property.1
  have h1 : (u i : ℝ) ≤ 1 := (u i).property.2
  exact ⟨by linarith, by linarith⟩

private theorem cubeToBall_mem_sphere_iff (n : ℕ) (u : Fin n → I) :
    cubeToBall n u ∈ Metric.sphere (0 : Fin n → ℝ) 1 ↔ u ∈ Cube.boundary (Fin n) := by
  rw [mem_sphere_zero_iff_norm, Cube.boundary]
  have hle : ‖cubeToBall n u‖ ≤ 1 :=
    mem_closedBall_zero_iff.mp (cubeToBall_mem_closedBall n u)
  constructor
  · intro hnorm
    by_contra hnot
    have hlt : ‖cubeToBall n u‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun i ↦ by
      have hi0 : u i ≠ 0 := fun h ↦ hnot ⟨i, Or.inl h⟩
      have hi1 : u i ≠ 1 := fun h ↦ hnot ⟨i, Or.inr h⟩
      have h0 : (0 : ℝ) < (u i : ℝ) :=
        lt_of_le_of_ne (u i).property.1 (fun h ↦ hi0 (Subtype.ext h.symm))
      have h1 : (u i : ℝ) < 1 :=
        lt_of_le_of_ne (u i).property.2 (fun h ↦ hi1 (Subtype.ext h))
      dsimp only [cubeToBall]
      rw [Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith, by linarith⟩
    linarith
  · rintro ⟨i, hi | hi⟩
    · refine le_antisymm hle ?_
      calc (1 : ℝ) = |2 * (u i : ℝ) - 1| := by rw [hi]; norm_num
        _ = ‖cubeToBall n u i‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖cubeToBall n u‖ := norm_le_pi_norm _ i
    · refine le_antisymm hle ?_
      calc (1 : ℝ) = |2 * (u i : ℝ) - 1| := by rw [hi]; norm_num
        _ = ‖cubeToBall n u i‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖cubeToBall n u‖ := norm_le_pi_norm _ i

/-- Clamped inverse from `Fin n → ℝ` back to `Fin n → I`. -/
private def ballToCube (n : ℕ) (v : Fin n → ℝ) : Fin n → I :=
  fun i ↦ ⟨max 0 (min 1 ((v i + 1) / 2)), le_max_left _ _,
    max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_ballToCube (n : ℕ) : Continuous (ballToCube n) :=
  continuous_pi fun i ↦
    (continuous_const.max (continuous_const.min
      (((continuous_apply i).add continuous_const).div_const 2))).subtype_mk _

private theorem cubeToBall_ballToCube {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.closedBall (0 : Fin n → ℝ) 1) :
    cubeToBall n (ballToCube n v) = v := by
  ext i
  have hi : |v i| ≤ 1 := by
    simpa only [Real.norm_eq_abs] using (norm_le_pi_norm v i).trans (mem_closedBall_zero_iff.mp hv)
  rcases abs_le.mp hi with ⟨h1, h2⟩
  simp only [cubeToBall, ballToCube]
  rw [min_eq_right (by linarith), max_eq_right (by linarith)]
  ring

private theorem ballToCube_mem_boundary_of_sphere {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    ballToCube n v ∈ Cube.boundary (Fin n) := by
  rw [← cubeToBall_mem_sphere_iff n, cubeToBall_ballToCube (Metric.sphere_subset_closedBall hv)]
  exact hv

end CubeDiskHelpers

section NullHomotopyFromPi

variable {X : Type u} [TopologicalSpace X]

/-- In a simply connected aspherical space, every `n`-loop (`n ≥ 1`) is homotopic rel boundary
to the constant loop. -/
private theorem genLoop_homotopic_const [SimplyConnectedSpace X] [AsphericalSpace X]
    (x₀ : X) (n : ℕ) (hn : 1 ≤ n) (f : GenLoop (Fin n) X x₀) :
    GenLoop.Homotopic f GenLoop.const := by
  by_cases h2 : 2 ≤ n
  · have hsub : Subsingleton (HomotopyGroup.Pi n X x₀) := AsphericalSpace.out x₀ n h2
    exact Quotient.exact (@Subsingleton.elim (HomotopyGroup.Pi n X x₀) hsub
      (Quotient.mk _ f) (Quotient.mk _ GenLoop.const))
  · have hn1 : n = 1 := by omega
    subst hn1
    let γ : Path x₀ x₀ :=
      { toFun := fun t ↦ f.val (fun _ ↦ t)
        continuous_toFun := f.val.continuous.comp (continuous_pi fun _ ↦ continuous_id)
        source' := f.property _ ⟨0, Or.inl rfl⟩
        target' := f.property _ ⟨0, Or.inr rfl⟩ }
    have hγ : γ.Homotopic (Path.refl x₀) := SimplyConnectedSpace.paths_homotopic γ (Path.refl x₀)
    obtain ⟨H⟩ := hγ
    refine ⟨{
      toContinuousMap := ⟨fun p ↦ H (p.1, p.2 0),
        H.continuous.comp (continuous_fst.prodMk ((continuous_apply 0).comp continuous_snd))⟩
      map_zero_left := fun u ↦ by
        have h : H (0, u 0) = γ (u 0) := H.map_zero_left (u 0)
        change H (0, u 0) = f.val u
        rw [h]
        change f.val (fun _ ↦ u 0) = f.val u
        congr 1; ext i; fin_cases i; rfl
      map_one_left := fun u ↦ H.map_one_left (u 0)
      prop' := fun t u hu ↦ by
        have hfu : f.val u = x₀ := f.property u hu
        obtain ⟨i, hi | hi⟩ := hu
        · have hu0 : u 0 = 0 := by fin_cases i; exact hi
          change H (t, u 0) = f.val u
          rw [hu0, hfu]
          exact (H.prop' t 0 (Or.inl rfl)).trans γ.source
        · have hu0 : u 0 = 1 := by fin_cases i; exact hi
          change H (t, u 0) = f.val u
          rw [hu0, hfu]
          exact (H.prop' t 1 (Or.inr rfl)).trans γ.target }⟩

/-- Unfold the bottom face `{0} × D^n` and side walls `I × ∂D^n` onto `D^n`. -/
private def unfoldBox (n : ℕ) (v : Fin n → ℝ) : I × (Fin n → ℝ) :=
  if ‖v‖ ≤ 1 / 2 then
    (0, (2 : ℝ) • v)
  else
    (⟨min 1 (max 0 (2 * ‖v‖ - 1)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩,
      (‖v‖⁻¹ : ℝ) • v)

private theorem unfoldBox_side_smul (n : ℕ) (t : I) {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    unfoldBox n ((((t : ℝ) + 1) / 2) • v) = (t, v) := by
  have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
  have hc_pos : 0 < ((t : ℝ) + 1) / 2 := by linarith [t.property.1]
  have hnorm : ‖(((t : ℝ) + 1) / 2) • v‖ = ((t : ℝ) + 1) / 2 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hc_pos, hv1, mul_one]
  by_cases ht0 : (t : ℝ) = 0
  · have hle : ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by rw [hnorm, ht0]; norm_num
    simp only [unfoldBox, hle, ↓reduceIte]
    apply Prod.ext
    · ext; exact ht0.symm
    · rw [ht0, smul_smul]; norm_num
  · have hgt : ¬ ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
      rw [hnorm]; push Not
      have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      linarith
    simp only [unfoldBox, hgt, ↓reduceIte]
    apply Prod.ext
    · ext
      have h2 : 2 * ‖(((t : ℝ) + 1) / 2) • v‖ - 1 = (t : ℝ) := by rw [hnorm]; ring
      change min 1 (max 0 (2 * ‖(((t : ℝ) + 1) / 2) • v‖ - 1)) = (t : ℝ)
      rw [h2, max_eq_right t.property.1, min_eq_right t.property.2]
    · change (‖(((t : ℝ) + 1) / 2) • v‖⁻¹ : ℝ) • ((((t : ℝ) + 1) / 2) • v) = v
      rw [hnorm, smul_smul, inv_mul_cancel₀ hc_pos.ne', one_smul]

/-- Assemble the boundary map on `D^n` from `g₀` on `{0} × D^n` and `gS` on `I × ∂D^n`. -/
private def assembleBoundary (n : ℕ) (g₀ : (Fin n → ℝ) → X) (gS : I × (Fin n → ℝ) → X)
    (v : Fin n → ℝ) : X :=
  if ‖v‖ ≤ 1 / 2 then g₀ ((2 : ℝ) • v) else gS (unfoldBox n v)

private theorem continuousOn_assembleBoundary (n : ℕ)
    (g₀ : (Fin n → ℝ) → X) (hg₀ : ContinuousOn g₀ (Metric.closedBall 0 1))
    (gS : I × (Fin n → ℝ) → X)
    (hgS : ContinuousOn gS (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1))
    (h0 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (0, v) = g₀ v) :
    ContinuousOn (assembleBoundary n g₀ gS) (Metric.closedBall 0 1) := by
  let D1 := Metric.closedBall (0 : Fin n → ℝ) 1 ∩ {v | ‖v‖ ≤ 1 / 2}
  let D2 := Metric.closedBall (0 : Fin n → ℝ) 1 ∩ {v | 1 / 2 ≤ ‖v‖}
  have hD1_cl : IsClosed D1 :=
    isClosed_closedBall.inter (isClosed_le continuous_norm continuous_const)
  have hD2_cl : IsClosed D2 :=
    isClosed_closedBall.inter (isClosed_le continuous_const continuous_norm)
  have hf1 : ContinuousOn (fun v ↦ g₀ ((2 : ℝ) • v)) D1 :=
    hg₀.comp (continuous_const_smul (2 : ℝ)).continuousOn fun v hv ↦ by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      have : ‖v‖ ≤ 1 / 2 := hv.2
      linarith
  let u2 : (Fin n → ℝ) → I × (Fin n → ℝ) := fun v ↦
    (⟨min 1 (max 0 (2 * ‖v‖ - 1)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩,
      (‖v‖⁻¹ : ℝ) • v)
  have hu2_cont : ContinuousOn u2 D2 := by
    refine ContinuousOn.prodMk ?_ ?_
    · exact ((continuous_const.min (continuous_const.max
        ((continuous_const.mul continuous_norm).sub continuous_const))).subtype_mk _).continuousOn
    · exact (continuous_norm.continuousOn.inv₀ (fun v hv ↦ by
        have : (1 / 2 : ℝ) ≤ ‖v‖ := hv.2; linarith)).smul continuousOn_id
  have hu2_maps : MapsTo u2 D2 (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1) := fun v hv ↦ by
    have hpos : 0 < ‖v‖ := by have : (1 / 2 : ℝ) ≤ ‖v‖ := hv.2; linarith
    refine ⟨mem_univ _, ?_⟩
    simp only [u2, mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
  have hf2 : ContinuousOn (fun v ↦ gS (u2 v)) D2 := hgS.comp hu2_cont hu2_maps
  have hcov : Metric.closedBall (0 : Fin n → ℝ) 1 = D1 ∪ D2 := by
    ext v; simp only [D1, D2, mem_union, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro hv
      rcases le_total ‖v‖ (1 / 2) with h | h
      · exact Or.inl ⟨hv, h⟩
      · exact Or.inr ⟨hv, h⟩
    · rintro (⟨hv, _⟩ | ⟨hv, _⟩) <;> exact hv
  rw [hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hD1_cl hD2_cl
  · exact hf1.congr fun v hv ↦ by
      have hle : ‖v‖ ≤ 1 / 2 := hv.2
      simp only [assembleBoundary, hle, ↓reduceIte]
  · exact hf2.congr fun v hv ↦ by
      unfold assembleBoundary
      by_cases hle : ‖v‖ ≤ 1 / 2
      · simp only [hle, ↓reduceIte]
        have hn_eq : ‖v‖ = 1 / 2 := le_antisymm hle hv.2
        have hu_eq : u2 v = (0, (2 : ℝ) • v) := by
          apply Prod.ext
          · ext; simp [u2, hn_eq]
          · simp only [u2, hn_eq]; norm_num
        have hsph : (2 : ℝ) • v ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
          rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num),
            hn_eq]; norm_num
        change g₀ ((2 : ℝ) • v) = gS (u2 v)
        rw [hu_eq, h0 _ hsph]
      · simp only [hle, ↓reduceIte, unfoldBox, u2]

/-- Radial scale `λ(t, v) = max (1 - t) ‖v‖` from the top center `(1, 0)`. -/
private def radLam (n : ℕ) (p : I × (Fin n → ℝ)) : ℝ :=
  max (1 - (p.1 : ℝ)) ‖p.2‖

private theorem continuous_radLam (n : ℕ) : Continuous (radLam n) :=
  (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).max
    (continuous_norm.comp continuous_snd)

private theorem radLam_nonneg (n : ℕ) (p : I × (Fin n → ℝ)) : 0 ≤ radLam n p :=
  le_max_of_le_right (norm_nonneg p.2)

/-- Radial parameter `s(t, v) = clamp(1 - λ(t, v)) ∈ I`. -/
private def radS (n : ℕ) (p : I × (Fin n → ℝ)) : I :=
  ⟨max 0 (min 1 (1 - radLam n p)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_radS (n : ℕ) : Continuous (radS n) :=
  (continuous_const.max (continuous_const.min
    (continuous_const.sub (continuous_radLam n)))).subtype_mk _

/-- Radial projection from `(1, 0)` onto `D^n` via the inverse of `unfoldBox`. -/
private def radU (n : ℕ) (p : I × (Fin n → ℝ)) : Fin n → ℝ :=
  if radLam n p = 0 then 0
  else if ‖p.2‖ ≤ 1 - (p.1 : ℝ) then
    ((2 * (1 - (p.1 : ℝ)))⁻¹ : ℝ) • p.2
  else
    (((2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) : ℝ) • p.2

private theorem continuousOn_radU (n : ℕ) :
    ContinuousOn (radU n) {p : I × (Fin n → ℝ) | radLam n p ≠ 0} := by
  let P1 := {p : I × (Fin n → ℝ) | radLam n p ≠ 0 ∧ ‖p.2‖ ≤ 1 - (p.1 : ℝ)}
  let P2 := {p : I × (Fin n → ℝ) | radLam n p ≠ 0 ∧ 1 - (p.1 : ℝ) ≤ ‖p.2‖}
  let A1 : I × (Fin n → ℝ) → Fin n → ℝ := fun p ↦ ((2 * (1 - (p.1 : ℝ)))⁻¹ : ℝ) • p.2
  let A2 : I × (Fin n → ℝ) → Fin n → ℝ := fun p ↦
    (((2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) : ℝ) • p.2
  have hA1 : ContinuousOn A1 P1 := by
    have hc1 : Continuous (fun p : I × (Fin n → ℝ) ↦ 2 * (1 - (p.1 : ℝ))) :=
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
    have hc1_inv : ContinuousOn (fun p : I × (Fin n → ℝ) ↦ (2 * (1 - (p.1 : ℝ)))⁻¹) P1 :=
      hc1.continuousOn.inv₀ fun p hp ↦ by
        have hpos : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp.1)
        have : 0 < 1 - (p.1 : ℝ) := by simpa [radLam, max_eq_left hp.2] using hpos
        linarith
    exact hc1_inv.smul continuousOn_snd
  have hA2 : ContinuousOn A2 P2 := by
    have hnorm_ne : ∀ p ∈ P2, ‖p.2‖ ≠ 0 := fun p hp ↦ by
      have hpos : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp.1)
      have : 0 < ‖p.2‖ := by simpa only [norm_pos_iff, ne_eq, radLam, max_eq_right hp.2] using hpos
      exact this.ne'
    have h1t : Continuous (fun p : I × (Fin n → ℝ) ↦ 1 - (p.1 : ℝ)) :=
      continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
    have hnp : Continuous (fun p : I × (Fin n → ℝ) ↦ ‖p.2‖) :=
      continuous_norm.comp continuous_snd
    have hc2 : ContinuousOn
        (fun p : I × (Fin n → ℝ) ↦ (2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) P2 :=
      (continuousOn_const.sub (h1t.continuousOn.div hnp.continuousOn hnorm_ne)).div
        (continuous_const.mul hnp).continuousOn
        (fun p hp ↦ mul_ne_zero (by norm_num) (hnorm_ne p hp))
    exact hc2.smul continuousOn_snd
  have hagree : ∀ p ∈ P1 ∩ P2, A1 p = A2 p := fun p ⟨hp1, hp2⟩ ↦ by
    have heq : ‖p.2‖ = 1 - (p.1 : ℝ) := le_antisymm hp1.2 hp2.2
    have hpos : 0 < ‖p.2‖ := by
      have : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp1.1)
      simpa only [norm_pos_iff, ne_eq, radLam, max_eq_right hp2.2] using this
    have hne : 1 - (p.1 : ℝ) ≠ 0 := heq ▸ hpos.ne'
    simp only [A1, A2, heq, div_self hne]
    congr 1; field_simp [hne]; ring
  have hcov : {q : I × (Fin n → ℝ) | radLam n q ≠ 0} = P1 ∪ P2 := by
    ext q; simp only [P1, P2, mem_union, mem_ofPred_eq]
    constructor
    · intro hq
      rcases le_total ‖q.2‖ (1 - (q.1 : ℝ)) with h | h
      · exact Or.inl ⟨hq, h⟩
      · exact Or.inr ⟨hq, h⟩
    · rintro (⟨hq, _⟩ | ⟨hq, _⟩) <;> exact hq
  rw [hcov]
  intro p hp
  have h1_at : p ∈ P1 → ContinuousWithinAt (radU n) P1 p := fun hp1 ↦
    (hA1 p hp1).congr (fun q hq ↦ by simp [radU, hq.1, hq.2, A1]) (by simp [radU, hp1.1, hp1.2, A1])
  have h2_at : p ∈ P2 → ContinuousWithinAt (radU n) P2 p := fun hp2 ↦
    (hA2 p hp2).congr
      (fun q hq ↦ by
        by_cases hq1 : ‖q.2‖ ≤ 1 - (q.1 : ℝ)
        · rw [show radU n q = A1 q by simp only [radU, hq.1, ↓reduceIte, hq1, mul_inv_rev, A1]]
          exact hagree q ⟨⟨hq.1, hq1⟩, hq⟩
        · simp only [radU, hq.1, ↓reduceIte, hq1, A2])
      (by
        by_cases hp1 : ‖p.2‖ ≤ 1 - (p.1 : ℝ)
        · rw [show radU n p = A1 p by simp only [radU, hp2.1, ↓reduceIte, hp1, mul_inv_rev, A1]]
          exact hagree p ⟨⟨hp2.1, hp1⟩, hp2⟩
        · simp only [radU, hp2.1, ↓reduceIte, hp1, A2])
  rcases hp with hp1 | hp2
  · by_cases hp2 : p ∈ P2
    · exact (h1_at hp1).union (h2_at hp2)
    · have hlt : ‖p.2‖ < 1 - (p.1 : ℝ) := lt_of_le_of_ne hp1.2 fun heq ↦ hp2 ⟨hp1.1, heq.ge⟩
      have hopen : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ ‖q.2‖ < 1 - (q.1 : ℝ)} :=
        (isOpen_ne.preimage (continuous_radLam n)).inter
          (isOpen_lt (continuous_norm.comp continuous_snd)
            (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)))
      have hsub : {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ ‖q.2‖ < 1 - (q.1 : ℝ)} ⊆ P1 :=
        fun q hq ↦ ⟨hq.1, hq.2.le⟩
      exact (((h1_at hp1).mono hsub).continuousAt (hopen.mem_nhds ⟨hp1.1, hlt⟩)).continuousWithinAt
  · by_cases hp1 : p ∈ P1
    · exact (h1_at hp1).union (h2_at hp2)
    · have hlt : 1 - (p.1 : ℝ) < ‖p.2‖ := lt_of_le_of_ne hp2.2 fun heq ↦ hp1 ⟨hp2.1, heq.ge⟩
      have hopen : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ 1 - (q.1 : ℝ) < ‖q.2‖} :=
        (isOpen_ne.preimage (continuous_radLam n)).inter
          (isOpen_lt (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
            (continuous_norm.comp continuous_snd))
      have hsub : {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ 1 - (q.1 : ℝ) < ‖q.2‖} ⊆ P2 :=
        fun q hq ↦ ⟨hq.1, hq.2.le⟩
      exact (((h2_at hp2).mono hsub).continuousAt (hopen.mem_nhds ⟨hp2.1, hlt⟩)).continuousWithinAt

/-- **Radial-cone cell extension lemma:** if `X` is simply connected and aspherical, `n ≥ 1`,
and `g₀, gS` agree on `{0} × ∂D^n` with `gS (1, ·) = x₀`, then there is a continuous homotopy
`G : I × D^n → X` extending `g₀` at `t = 0`, `x₀` at `t = 1`, and `gS` on `I × ∂D^n`. -/
private theorem exists_cell_homotopy_extension [SimplyConnectedSpace X] [AsphericalSpace X]
    (x₀ : X) (n : ℕ) (hn : 1 ≤ n)
    (g₀ : (Fin n → ℝ) → X) (hg₀ : ContinuousOn g₀ (Metric.closedBall 0 1))
    (gS : I × (Fin n → ℝ) → X)
    (hgS : ContinuousOn gS (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1))
    (h0 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (0, v) = g₀ v)
    (h1 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (1, v) = x₀) :
    ∃ G : I × (Fin n → ℝ) → X,
      ContinuousOn G (univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1) ∧
      (∀ v ∈ Metric.closedBall (0 : Fin n → ℝ) 1, G (0, v) = g₀ v) ∧
      (∀ v ∈ Metric.closedBall (0 : Fin n → ℝ) 1, G (1, v) = x₀) ∧
      (∀ (t : I), ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, G (t, v) = gS (t, v)) := by
  let B := assembleBoundary n g₀ gS
  have hB_cont : ContinuousOn B (Metric.closedBall 0 1) :=
    continuousOn_assembleBoundary n g₀ hg₀ gS hgS h0
  let loop : GenLoop (Fin n) X x₀ :=
    ⟨⟨fun u ↦ B (cubeToBall n u),
      hB_cont.comp_continuous (continuous_cubeToBall n) (cubeToBall_mem_closedBall n)⟩,
     fun u hu ↦ by
       have hsph : cubeToBall n u ∈ Metric.sphere (0 : Fin n → ℝ) 1 :=
         (cubeToBall_mem_sphere_iff n u).mpr hu
       have hn1 : ‖cubeToBall n u‖ = 1 := mem_sphere_zero_iff_norm.mp hsph
       have hnot : ¬ ‖cubeToBall n u‖ ≤ 1 / 2 := by rw [hn1]; norm_num
       change assembleBoundary n g₀ gS (cubeToBall n u) = x₀
       simp only [assembleBoundary, hnot, ↓reduceIte]
       have huf : unfoldBox n (cubeToBall n u) = (1, cubeToBall n u) := by
         simp only [unfoldBox, hnot, ↓reduceIte]
         apply Prod.ext
         · ext; change min 1 (max 0 (2 * ‖cubeToBall n u‖ - 1)) = 1; rw [hn1]; norm_num
         · change (‖cubeToBall n u‖⁻¹ : ℝ) • cubeToBall n u = cubeToBall n u
           rw [hn1, inv_one, one_smul]
       rw [huf]
       exact h1 _ hsph⟩
  obtain ⟨H⟩ := genLoop_homotopic_const x₀ n hn loop
  let G : I × (Fin n → ℝ) → X := fun p ↦ H (radS n p, ballToCube n (radU n p))
  have hG_cont : ContinuousOn G (univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1) := by
    intro p _
    by_cases h0' : radLam n p = 0
    · rw [ContinuousWithinAt]
      have hs1 : radS n p = 1 := by ext; simp only [radS, h0', sub_zero, min_self, zero_le_one,
          sup_of_le_right, Icc.mk_one, Icc.coe_one]
      have hGp : G p = x₀ := by
        change H (radS n p, ballToCube n (radU n p)) = x₀
        rw [hs1]; exact H.map_one_left _
      rw [hGp]
      intro V hV
      obtain ⟨W, U, hW_open, _, h1W, hUuniv, hWU_sub⟩ :=
        generalized_tube_lemma isCompact_singleton isCompact_univ
          (isOpen_interior.preimage H.continuous) fun q hq ↦ by
            have hq1 : q.1 = 1 := hq.1
            change H (q.1, q.2) ∈ interior V
            rw [hq1]
            have hH1 : H (1, q.2) = x₀ := H.map_one_left q.2
            rw [hH1]
            exact mem_interior_iff_mem_nhds.mpr hV
      have hmem : radS n ⁻¹' W ∈ 𝓝 p :=
        (hW_open.preimage (continuous_radS n)).mem_nhds
          (by rw [mem_preimage, hs1]; exact h1W (mem_singleton 1))
      change G ⁻¹' V ∈ 𝓝[univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1] p
      refine Filter.mem_of_superset (nhdsWithin_le_nhds hmem) fun q hq ↦ ?_
      exact interior_subset (s := V) (hWU_sub (a := (radS n q, ballToCube n (radU n q)))
        ⟨hq, hUuniv (mem_univ _)⟩)
    · have hopen_nz : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0} :=
        isOpen_ne.preimage (continuous_radLam n)
      exact (H.continuous.continuousAt.comp
        ((continuous_radS n).continuousAt.prodMk
          ((continuous_ballToCube n).continuousAt.comp
            ((continuousOn_radU n).continuousAt (hopen_nz.mem_nhds h0'))))).continuousWithinAt
  refine ⟨G, hG_cont, ?_, ?_, ?_⟩
  · intro v hv
    have hv_le : ‖v‖ ≤ 1 := mem_closedBall_zero_iff.mp hv
    have hlam1 : radLam n (0, v) = 1 := by
      simp only [radLam, Icc.coe_zero, sub_zero]
      exact max_eq_left hv_le
    have hs0 : radS n (0, v) = 0 := by ext; simp only [radS, hlam1, sub_self, zero_le_one,
        inf_of_le_right, max_self, Icc.mk_zero, Icc.coe_zero]
    have hu : radU n (0, v) = (1 / 2 : ℝ) • v := by
      have hle : ‖v‖ ≤ 1 - ((0 : I) : ℝ) := by simpa only [Icc.coe_zero, sub_zero] using hv_le
      simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hle]
      congr 1; norm_num
    change H (radS n (0, v), ballToCube n (radU n (0, v))) = g₀ v
    rw [hs0, hu]
    have hH0 : H (0, ballToCube n ((1 / 2 : ℝ) • v)) =
        loop.val (ballToCube n ((1 / 2 : ℝ) • v)) := H.map_zero_left _
    rw [hH0]
    change B (cubeToBall n (ballToCube n ((1 / 2 : ℝ) • v))) = g₀ v
    have hhalf_mem : (1 / 2 : ℝ) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      linarith
    rw [cubeToBall_ballToCube hhalf_mem]
    have hle : ‖(1 / 2 : ℝ) • v‖ ≤ 1 / 2 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]; linarith
    simp only [B, assembleBoundary, hle, ↓reduceIte, smul_smul]
    norm_num
  · intro v _
    by_cases hv0 : v = 0
    · subst hv0
      have hlam0 : radLam n (1, (0 : Fin n → ℝ)) = 0 := by simp only [radLam, Icc.coe_one,
          sub_self, norm_zero, max_self]
      have hs1 : radS n (1, (0 : Fin n → ℝ)) = 1 := by ext; simp only [radS, hlam0, sub_zero,
          min_self, zero_le_one, sup_of_le_right, Icc.mk_one, Icc.coe_one]
      change H (radS n (1, 0), _) = x₀
      rw [hs1]
      exact H.map_one_left _
    · have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv0
      have hlam_eq : radLam n (1, v) = ‖v‖ := by simp only [radLam, Icc.coe_one, sub_self,
          norm_nonneg, sup_of_le_right]
      have hnot : ¬ ‖v‖ ≤ 1 - ((1 : I) : ℝ) := by simpa only [Icc.coe_one, sub_self,
          norm_le_zero_iff] using hv0
      have hu : radU n (1, v) = (‖v‖⁻¹ : ℝ) • v := by
        simp only [radU, hlam_eq, hpos.ne', ↓reduceIte, hnot]
        congr 1; simp only [Icc.coe_one, sub_self, zero_div, sub_zero]
        have hne : ‖v‖ ≠ 0 := hpos.ne'
        field_simp [hne]
      have hsph : radU n (1, v) ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
        rw [hu, mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs,
          abs_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
      exact (H.prop' (radS n (1, v)) (ballToCube n (radU n (1, v)))
        (ballToCube_mem_boundary_of_sphere hsph)).trans
        (loop.property _ (ballToCube_mem_boundary_of_sphere hsph))
  · intro t v hv
    have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
    have hlam1 : radLam n (t, v) = 1 := by
      simp only [radLam, hv1]
      exact max_eq_right (by linarith [t.property.1])
    have hs0 : radS n (t, v) = 0 := by ext; simp only [radS, hlam1, sub_self, zero_le_one,
        inf_of_le_right, max_self, Icc.mk_zero, Icc.coe_zero]
    have hu : radU n (t, v) = (((t : ℝ) + 1) / 2) • v := by
      by_cases ht0 : (t : ℝ) = 0
      · have hle : ‖v‖ ≤ 1 - (t : ℝ) := by rw [hv1, ht0]; norm_num
        simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hle]
        congr 1; rw [ht0]; norm_num
      · have hnot : ¬ ‖v‖ ≤ 1 - (t : ℝ) := by
          rw [hv1]; push Not
          have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
          linarith
        simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hnot]
        congr 1; rw [hv1]; ring
    change H (radS n (t, v), ballToCube n (radU n (t, v))) = gS (t, v)
    rw [hs0, hu]
    have hH0 : H (0, ballToCube n ((((t : ℝ) + 1) / 2) • v)) =
        loop.val (ballToCube n ((((t : ℝ) + 1) / 2) • v)) := H.map_zero_left _
    rw [hH0]
    have hmem : (((t : ℝ) + 1) / 2) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (by linarith [t.property.1]), hv1, mul_one]
      linarith [t.property.2]
    change B (cubeToBall n (ballToCube n ((((t : ℝ) + 1) / 2) • v))) = gS (t, v)
    rw [cubeToBall_ballToCube hmem]
    by_cases ht0 : (t : ℝ) = 0
    · have hle : ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [t.property.1]), hv1,
          ht0]; norm_num
      have hB : B ((((t : ℝ) + 1) / 2) • v) = g₀ ((2 : ℝ) • ((((t : ℝ) + 1) / 2) • v)) := by
        simp only [B, assembleBoundary, hle, ↓reduceIte]
      rw [hB, smul_smul, ht0]
      have ht_eq : t = 0 := Subtype.ext ht0
      rw [ht_eq, h0 v hv]
      norm_num
    · have hnot : ¬ ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [t.property.1]), hv1, mul_one]
        push Not
        have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        linarith
      have hB : B ((((t : ℝ) + 1) / 2) • v) = gS (unfoldBox n ((((t : ℝ) + 1) / 2) • v)) := by
        simp only [B, assembleBoundary, hnot, ↓reduceIte]
      rw [hB, unfoldBox_side_smul n t hv]

end NullHomotopyFromPi

section SkeletonContraction

variable {X : Type u} [TopologicalSpace X]

/-- Finite closed pasting lemma for `ContinuousOn`. -/
private theorem continuousOn_biUnion_of_finite {α β γ : Type*} [TopologicalSpace α]
    [TopologicalSpace β] {f : α → β} {s : Set γ} (hs : s.Finite) {t : γ → Set α}
    (hcl : ∀ i ∈ s, IsClosed (t i)) (hcont : ∀ i ∈ s, ContinuousOn f (t i)) :
    ContinuousOn f (⋃ i ∈ s, t i) := by
  classical
  induction s, hs using Set.Finite.induction_on with
  | empty => simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, continuousOn_empty]
  | @insert a s' ha hs' ih =>
    rw [Set.biUnion_insert]
    exact ContinuousOn.union_of_isClosed
      (hcont a (mem_insert a s'))
      (ih (fun i hi ↦ hcl i (mem_insert_of_mem a hi)) (fun i hi ↦ hcont i (mem_insert_of_mem a hi)))
      (hcl a (mem_insert a s'))
      (hs'.isClosed_biUnion fun i hi ↦ hcl i (mem_insert_of_mem a hi))

/-- The `k`-skeleton of a CW-complex on `univ : Set X`. -/
private def skeleton [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) : Set X :=
  ⋃ (m ≤ k) (i : hCW.cell m), cwClosedCell m i

private theorem isClosed_skeleton [T2Space X] [CompactSpace X]
    [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) :
    IsClosed (skeleton (X := X) k) := by
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfin_m : (Set.Iic k).Finite := Set.finite_Iic k
  have heq : skeleton (X := X) k =
      ⋃ m ∈ Set.Iic k, ⋃ i : hCW.cell m, cwClosedCell m i := by
    ext x; simp only [skeleton, mem_iUnion, exists_prop, mem_Iic]
  rw [heq]
  refine hfin_m.isClosed_biUnion fun m _ ↦ ?_
  have hfi : Finite (hCW.cell m) :=
    Finite.of_injective (fun i : hCW.cell m ↦ (⟨m, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa only [Sigma.mk.injEq, heq_eq_eq, true_and] using h
  exact isClosed_iUnion_of_finite fun i ↦
    Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)

private theorem cellFrontier_subset_skeleton
    [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) (i : hCW.cell (k + 1)) :
    hCW.map (k + 1) i '' Metric.sphere 0 1 ⊆ skeleton (X := X) k := by
  obtain ⟨Iset, hI⟩ := hCW.mapsTo' (k + 1) i
  rintro _ ⟨v, hv, rfl⟩
  have hmem := hI hv
  simp only [mem_iUnion] at hmem
  obtain ⟨m, hm, j, _, hxj⟩ := hmem
  exact mem_iUnion₂.mpr ⟨m, Nat.lt_succ_iff.mp hm, mem_iUnion.mpr ⟨j, hxj⟩⟩

/-- Every closed `m`-cell is covered by open cells of dimension `≤ m`. -/
private theorem closedCell_subset_iUnion_openCell_le
    [hCW : Topology.CWComplex (Set.univ : Set X)] :
    ∀ (m : ℕ) (i : hCW.cell m),
      cwClosedCell m i ⊆ ⋃ (r ≤ m) (l : hCW.cell r), cwOpenCell r l := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    rintro i _ ⟨v, hv, rfl⟩
    by_cases hball : v ∈ Metric.ball (0 : Fin m → ℝ) 1
    · exact mem_iUnion₂.mpr ⟨m, le_rfl, mem_iUnion.mpr ⟨i, ⟨v, hball, rfl⟩⟩⟩
    · have hsph : v ∈ Metric.sphere (0 : Fin m → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      obtain ⟨Iset, hI⟩ := hCW.mapsTo' m i
      have hmem := hI hsph
      simp only [mem_iUnion] at hmem
      obtain ⟨r, hr, j, _, hxj⟩ := hmem
      have hih := ih r hr j hxj
      simp only [mem_iUnion] at hih
      obtain ⟨r', hr', l, hxl⟩ := hih
      exact mem_iUnion₂.mpr ⟨r', hr'.trans hr.le, mem_iUnion.mpr ⟨l, hxl⟩⟩

/-- Base case: contracting the finite 0-skeleton `X^(0)` to `x₀`. -/
private theorem exists_skeleton_contraction_zero [T2Space X] [CompactSpace X]
    [PathConnectedSpace X] [hCW : Topology.CWComplex (Set.univ : Set X)] (x₀ : X) :
    ∃ H : I × X → X,
      ContinuousOn H (univ ×ˢ skeleton (X := X) 0) ∧
      (∀ x ∈ skeleton (X := X) 0, H (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) 0, H (1, x) = x₀) := by
  classical
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfi : Finite (hCW.cell 0) :=
    Finite.of_injective (fun i : hCW.cell 0 ↦ (⟨0, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa only [Sigma.mk.injEq, heq_eq_eq, true_and] using h
  let γ (x : X) : Path x x₀ := PathConnectedSpace.somePath x x₀
  refine ⟨fun p ↦ γ p.2 p.1, ?_, fun x _ ↦ (γ x).source, fun x _ ↦ (γ x).target⟩
  have hsk0_fin : (skeleton (X := X) 0).Finite := by
    have heq : skeleton (X := X) 0 = ⋃ i : hCW.cell 0, {hCW.map 0 i 0} := by
      ext x
      simp only [skeleton, cwClosedCell, Topology.RelCWComplex.closedCell, Nat.le_zero,
        iUnion_iUnion_eq_left, mem_iUnion, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨i, v, _, rfl⟩
        refine ⟨i, congrArg (hCW.map 0 i) ?_⟩
        ext j; exact j.elim0
      · rintro ⟨i, rfl⟩
        exact ⟨i, 0, Metric.mem_closedBall_self zero_le_one, rfl⟩
    rw [heq]
    exact Set.finite_iUnion fun _ ↦ Set.finite_singleton _
  rw [show (univ : Set I) ×ˢ skeleton (X := X) 0 = ⋃ x ∈ skeleton (X := X) 0, univ ×ˢ {x} by
    ext ⟨t, y⟩; simp]
  refine continuousOn_biUnion_of_finite hsk0_fin
    (fun x _ ↦ isClosed_univ.prod isClosed_singleton) fun x _ ↦ ?_
  exact ((γ x).continuous.comp continuous_fst).continuousOn.congr fun ⟨t, y⟩ hy ↦ by
    have hyx : y = x := hy.2
    subst hyx; rfl

/-- Inductive step: extending a contraction from `X^(k)` to `X^(k + 1)`. -/
private theorem exists_skeleton_contraction_succ [T2Space X] [CompactSpace X]
    [SimplyConnectedSpace X] [AsphericalSpace X]
    [hCW : Topology.CWComplex (Set.univ : Set X)] (x₀ : X) (k : ℕ)
    (H : I × X → X)
    (hH_cont : ContinuousOn H (univ ×ˢ skeleton (X := X) k))
    (hH0 : ∀ x ∈ skeleton (X := X) k, H (0, x) = x)
    (hH1 : ∀ x ∈ skeleton (X := X) k, H (1, x) = x₀) :
    ∃ H' : I × X → X,
      ContinuousOn H' (univ ×ˢ skeleton (X := X) (k + 1)) ∧
      (∀ x ∈ skeleton (X := X) (k + 1), H' (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) (k + 1), H' (1, x) = x₀) := by
  classical
  have hcell_ext : ∀ i : hCW.cell (k + 1),
      ∃ G : I × (Fin (k + 1) → ℝ) → X,
        ContinuousOn G (univ ×ˢ Metric.closedBall 0 1) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (0, v) = hCW.map (k + 1) i v) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (1, v) = x₀) ∧
        (∀ (t : I), ∀ v ∈ Metric.sphere 0 1, G (t, v) = H (t, hCW.map (k + 1) i v)) := fun i ↦ by
    refine exists_cell_homotopy_extension x₀ (k + 1) (Nat.succ_pos k)
      (hCW.map (k + 1) i) (hCW.continuousOn (k + 1) i)
      (fun p ↦ H (p.1, hCW.map (k + 1) i p.2)) ?_ ?_ ?_
    · refine hH_cont.comp
        (continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd
          (fun p hp ↦ Metric.sphere_subset_closedBall hp.2))) ?_
      rintro ⟨t, v⟩ ⟨_, hv⟩
      exact ⟨mem_univ t, cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩⟩
    · intro v hv
      exact hH0 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
    · intro v hv
      exact hH1 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
  choose G hG_cont hG0 hG1 hGS using hcell_ext
  let H' : I × X → X := fun p ↦
    if p.2 ∈ skeleton (X := X) k then H p
    else if h : ∃ i : hCW.cell (k + 1), p.2 ∈ cwOpenCell (k + 1) i then
      G h.choose (p.1, (hCW.map (k + 1) h.choose).symm p.2)
    else x₀
  have hdisj_sk : ∀ (i : hCW.cell (k + 1)) (x : X),
      x ∈ cwOpenCell (k + 1) i → x ∉ skeleton (X := X) k := by
    intro i x hxi hsk
    simp only [skeleton, mem_iUnion] at hsk
    obtain ⟨m, hm, j, hxj⟩ := hsk
    have hcov := closedCell_subset_iUnion_openCell_le m j hxj
    simp only [mem_iUnion] at hcov
    obtain ⟨r, hr, l, hxl⟩ := hcov
    have hne : (⟨k + 1, i⟩ : Σ n, hCW.cell n) ≠ ⟨r, l⟩ := by
      intro heq
      have : k + 1 = r := congrArg Sigma.fst heq
      omega
    exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hxi hxl
  have hH'_cell : ∀ (i : hCW.cell (k + 1)) (t : I) (v : Fin (k + 1) → ℝ),
      v ∈ Metric.closedBall 0 1 → H' (t, hCW.map (k + 1) i v) = G i (t, v) := by
    intro i t v hv
    by_cases hball : v ∈ Metric.ball (0 : Fin (k + 1) → ℝ) 1
    · have hopen : hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) i := ⟨v, hball, rfl⟩
      have hnot_sk : hCW.map (k + 1) i v ∉ skeleton (X := X) k := hdisj_sk i _ hopen
      have hex : ∃ j : hCW.cell (k + 1), hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) j := ⟨i, hopen⟩
      have huniq : hex.choose = i := by
        by_contra hne
        have hne' : (⟨k + 1, hex.choose⟩ : Σ n, hCW.cell n) ≠ ⟨k + 1, i⟩ := fun h ↦
          hne (eq_of_heq (Sigma.mk.inj h).2)
        exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne')
          hex.choose_spec hopen
      simp only [H', hnot_sk, ↓reduceIte, hex, ↓reduceDIte, huniq]
      have hv_src : v ∈ (hCW.map (k + 1) i).source := by rw [hCW.source_eq]; exact hball
      rw [(hCW.map (k + 1) i).left_inv hv_src]
    · have hsph : v ∈ Metric.sphere (0 : Fin (k + 1) → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      have hsk : hCW.map (k + 1) i v ∈ skeleton (X := X) k :=
        cellFrontier_subset_skeleton k i ⟨v, hsph, rfl⟩
      simp only [H', hsk, ↓reduceIte]
      exact (hGS i t v hsph).symm
  have hH'_cont_cell : ∀ i : hCW.cell (k + 1),
      ContinuousOn H' (univ ×ˢ cwClosedCell (k + 1) i) := by
    intro i
    let Φ : (I × (Fin (k + 1) → ℝ)) → I × X := fun p ↦ (p.1, hCW.map (k + 1) i p.2)
    have hΦ_cont : ContinuousOn Φ (univ ×ˢ Metric.closedBall 0 1) :=
      continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd fun _ hp ↦ hp.2)
    have hcomp_dom : IsCompact ((univ : Set I) ×ˢ Metric.closedBall (0 : Fin (k + 1) → ℝ) 1) :=
      isCompact_univ.prod (isCompact_closedBall 0 1)
    rw [continuousOn_iff_isClosed]
    intro F hF
    let S := Φ '' ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F)
    have hpre : (univ ×ˢ cwClosedCell (k + 1) i) ∩ H' ⁻¹' F = S := by
      ext ⟨t, x⟩
      constructor
      · rintro ⟨⟨_, ⟨v, hv, rfl⟩⟩, hxF⟩
        refine ⟨(t, v), ⟨⟨mem_univ t, hv⟩, ?_⟩, rfl⟩
        change G i (t, v) ∈ F
        rw [← hH'_cell i t v hv]
        exact hxF
      · rintro ⟨⟨t', v⟩, ⟨⟨_, hv⟩, hvF⟩, hteq⟩
        rcases Prod.mk.inj hteq with ⟨rfl, rfl⟩
        refine ⟨⟨mem_univ t', ⟨v, hv, rfl⟩⟩, ?_⟩
        change H' (t', hCW.map (k + 1) i v) ∈ F
        rw [hH'_cell i t' v hv]
        exact hvF
    refine ⟨S, ?_, ?_⟩
    · have hsub_comp : IsCompact ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F) :=
        hcomp_dom.of_isClosed_subset
          ((hG_cont i).preimage_isClosed_of_isClosed (isClosed_univ.prod isClosed_closedBall) hF)
          inter_subset_left
      exact (hsub_comp.image_of_continuousOn (hΦ_cont.mono inter_subset_left)).isClosed
    · rw [← hpre]
      ext p
      simp only [mem_inter_iff, mem_preimage, mem_prod, mem_univ, true_and, and_comm, inf_le_left,
          inf_of_le_left]
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfi : Finite (hCW.cell (k + 1)) :=
    Finite.of_injective (fun i : hCW.cell (k + 1) ↦ (⟨k + 1, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa only [Sigma.mk.injEq, Nat.add_left_cancel_iff, heq_eq_eq,
          true_and] using h
  have hsk_eq : skeleton (X := X) (k + 1) =
      skeleton (X := X) k ∪ ⋃ i : hCW.cell (k + 1), cwClosedCell (k + 1) i := by
    ext x
    simp only [skeleton, mem_union, mem_iUnion]
    constructor
    · rintro ⟨m, hm, i, hxi⟩
      rcases Nat.lt_or_eq_of_le hm with hlt | rfl
      · exact Or.inl ⟨m, Nat.lt_succ_iff.mp hlt, i, hxi⟩
      · exact Or.inr ⟨i, hxi⟩
    · rintro (⟨m, hm, i, hxi⟩ | ⟨i, hxi⟩)
      · exact ⟨m, hm.trans (Nat.le_succ k), i, hxi⟩
      · exact ⟨k + 1, le_rfl, i, hxi⟩
  refine ⟨H', ?_, ?_, ?_⟩
  · rw [hsk_eq, Set.prod_union, Set.prod_iUnion]
    refine ContinuousOn.union_of_isClosed ?_ ?_
      (isClosed_univ.prod (isClosed_skeleton k))
      (isClosed_iUnion_of_finite fun i ↦ isClosed_univ.prod
        (Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)))
    · exact hH_cont.congr fun p hp ↦ by simp only [hp.2, ↓reduceIte, H']
    · rw [← biUnion_univ]
      exact continuousOn_biUnion_of_finite Set.finite_univ
        (fun i _ ↦ isClosed_univ.prod
          (Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)))
        fun i _ ↦ hH'_cont_cell i
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH0 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (0, hCW.map (k + 1) i v) = hCW.map (k + 1) i v
      rw [hH'_cell i 0 v hv, hG0 i v hv]
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH1 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (1, hCW.map (k + 1) i v) = x₀
      rw [hH'_cell i 1 v hv, hG1 i v hv]

/-- **Whitehead's theorem for compact simply connected aspherical CW-complexes:**
every compact, simply connected, aspherical CW-complex is contractible. -/
theorem cw_compact_simplyConnected_aspherical_contractible
    [hCW : CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    ContractibleSpace X := by
  have : T2Space X := hCW.t2
  obtain ⟨cw⟩ := hCW.cw
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have hfin : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  let : Fintype (Σ n, cw.cell n) := Fintype.ofFinite _
  let N : ℕ := Finset.univ.sup (fun p : Σ n, cw.cell n ↦ p.1)
  have hsk_univ : skeleton (X := X) N = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ (univ : Set X) := mem_univ x
    rw [← cw.union'] at hx
    obtain ⟨m, i, hxi⟩ := mem_iUnion₂.mp hx
    have hm : m ≤ N := Finset.le_sup (f := fun p : Σ n, cw.cell n ↦ p.1)
      (Finset.mem_univ ⟨m, i⟩)
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨i, hxi⟩⟩
  have hind : ∀ k : ℕ, ∃ H : I × X → X,
      ContinuousOn H (univ ×ˢ skeleton (X := X) k) ∧
      (∀ x ∈ skeleton (X := X) k, H (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) k, H (1, x) = x₀) := by
    intro k
    induction k with
    | zero => exact exists_skeleton_contraction_zero x₀
    | succ k ih =>
      obtain ⟨H, hHc, hH0, hH1⟩ := ih
      exact exists_skeleton_contraction_succ x₀ k H hHc hH0 hH1
  obtain ⟨H, hHc, hH0, hH1⟩ := hind N
  rw [hsk_univ, univ_prod_univ, continuousOn_univ] at hHc
  exact ⟨⟨{
    toFun := ContinuousMap.const X ()
    invFun := ContinuousMap.const Unit x₀
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ H (σ p.1, p.2),
        hHc.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by
        simp only [ContinuousMap.comp_apply, ContinuousMap.const_apply, unitInterval.symm_zero]
        exact hH1 x (by rw [hsk_univ]; exact mem_univ x)
      map_one_left := fun x ↦ by
        simp only [ContinuousMap.id_apply, unitInterval.symm_one]
        exact hH0 x (by rw [hsk_univ]; exact mem_univ x) }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Every compact, simply connected, aspherical CW-complex is integrally acyclic. -/
theorem cw_compact_simplyConnected_aspherical_acyclic
    [CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    AcyclicSpace X :=
  have : ContractibleSpace X := cw_compact_simplyConnected_aspherical_contractible
  contractible_acyclic

end SkeletonContraction

end TopologyByExample.CWComplexes

end
end _Consolidated_002
