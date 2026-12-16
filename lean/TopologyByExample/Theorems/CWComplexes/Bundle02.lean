/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Algebra.Category.ModuleCat.Products
public import Mathlib.Algebra.Module.Submodule.LinearMap
public import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.Defs
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Homotopy.HSpaces
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Homotopy.LocallyContractible
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Theorems.CWComplexes.Bundle02`

Consolidated from 16 module(s) to reduce build overhead.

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
      congr 1; apply Fin.ext; dsimp; omega
  right_inv := fun ⟨a, b⟩ ↦ by
    apply Prod.ext
    · ext i
      have hi : i.val < m.val := i.isLt
      simp only [hi, ↓reduceDIte]
    · ext j
      have hj : ¬(m.val + j.val < m.val) := by omega
      simp only [hj, ↓reduceDIte]
      congr 1; apply Fin.ext; dsimp; omega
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
    simp [mapProd, PartialEquiv.trans_target, Equiv.toPartialEquiv_target]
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
        have ha : a.val < m.val ∧ r - a.val = k - m.val := ⟨hm'lt, by dsimp [a, r]; omega⟩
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
        have hsub : n' = r - a.val := by dsimp [a, r]; omega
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
      have hsub : n = k - a.val := by dsimp [a, k]; omega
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
      have hsub : n = k - a.val := by dsimp [a, k]; omega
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
      simpa [map_mul] using this
    · let φ := prodFundamentalGroupMulEquiv x₀ y
      have := congrArg (fun p ↦ (φ p).2) (h.out (x₀, y) (φ.symm (1, a)) (φ.symm (1, b)))
      simpa [map_mul] using this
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
      rw [← map_mul]; simp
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
        rw [← map_pow]; simp [hgn]
      have h1 := h.out (x, y₀) (φ.symm (g, 1)) n hn hpow
      simpa using congrArg (fun p ↦ (φ p).1) h1
    · let φ := prodFundamentalGroupMulEquiv x₀ y
      have hpow : (φ.symm (1, g)) ^ n = 1 := by
        rw [← map_pow]; simp [hgn]
      have h1 := h.out (x₀, y) (φ.symm (1, g)) n hn hpow
      simpa using congrArg (fun p ↦ (φ p).2) h1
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

-- Source: TopologyByExample.Theorems.CWCoverEulerMV
section _Consolidated_002

/-!
# Additivity of Euler characteristic

The partial alternating sum in Mayer–Vietoris has a single correction term,
the signed rank of the connecting homomorphism from the next higher degree.
It vanishes once the intersection has no homology in that degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Module

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {z : ℤ}

/-- Alternating sum of Betti numbers up to and including degree `n`. -/
def partialEuler (K : Type) [Field K] (X : Type*) [TopologicalSpace X] (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1), (-1 : ℤ) ^ k * (finrank K (SingularHomology K X k) : ℤ)

/-- The homology of `X` over `K` is finite-dimensional in total, with Euler
characteristic `z`. -/
structure HasEulerOver (K : Type) [Field K] (X : Type*) [TopologicalSpace X] (z : ℤ) : Prop where
  /-- Finite Betti numbers in every degree. -/
  finite : ∀ n : ℕ, Module.Finite K (SingularHomology K X n)
  /-- Vanishing beyond some dimension. -/
  bounded : ∀ᶠ n in atTop, Subsingleton (SingularHomology K X n)
  /-- Stable alternating sum. -/
  value : ∀ᶠ n in atTop, partialEuler K X n = z

namespace HasEulerOver

variable {K : Type} [Field K]

universe u

theorem unique {w : ℤ} (h : HasEulerOver K X z) (k : HasEulerOver K X w) : z = w := by
  obtain ⟨_, hz, hw⟩ := (h.value.and k.value).exists
  exact hz.symm.trans hw

theorem of_equiv (e : ∀ n : ℕ, SingularHomology K X n ≃ₗ[K] SingularHomology K Y n)
    (h : HasEulerOver K Y z) : HasEulerOver K X z where
  finite n := by
    have := h.finite n
    exact Module.Finite.equiv (e n).symm
  bounded := h.bounded.mono fun n hn ↦ (e n).toEquiv.subsingleton
  value := h.value.mono fun n hn ↦ by
    rw [← hn]
    exact Finset.sum_congr rfl fun k _ ↦ by rw [(e k).finrank_eq]

theorem of_homeomorph (e : X ≃ₜ Y) (h : HasEulerOver K Y z) : HasEulerOver K X z :=
  of_equiv (Homeomorph.singularHomologyEquiv K e) h

theorem of_zero_higher (h0 : Module.Finite K (SingularHomology K X 0))
    (hz : (finrank K (SingularHomology K X 0) : ℤ) = z)
    (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology K X n)) : HasEulerOver K X z where
  finite n := by
    cases n with
    | zero => exact h0
    | succ n =>
      have := h _ (Nat.succ_pos n)
      exact module_finite_of_subsingleton
  bounded := (eventually_ge_atTop 1).mono h
  value := Eventually.of_forall fun n ↦ by
    induction n with
    | zero => simp [partialEuler, hz]
    | succ n ih =>
      have := h _ (Nat.succ_pos n)
      unfold partialEuler at *
      rw [Finset.sum_range_succ, ih]
      simp [Module.finrank_zero_of_subsingleton]

theorem of_acyclic [h : RationallyAcyclicSpace X] : HasEulerOver ℚ X 1 := by
  have := h.pathConnected
  let e := TopologyByExample.pathConnectedSingularHomologyZeroEquiv ℚ (X := X)
  exact of_zero_higher (Module.Finite.equiv e.symm) (by rw [e.finrank_eq]; simp) h.vanish

open AlgebraicTopology CategoryTheory in
theorem of_discrete {Z : Type u} [TopologicalSpace Z] [DiscreteTopology Z] [Finite Z] :
    HasEulerOver K Z (Nat.card Z) := by
  classical
  let := Fintype.ofFinite Z
  let e : SingularHomology K Z 0 ≃ₗ[K] (Z → ULift.{u} K) :=
    (singularHomologyFunctorZeroOfTotallyDisconnectedSpace (ModuleCat.{u} K)
      (ModuleCat.of K (ULift.{u} K)) (TopCat.of Z) ≪≫
      ModuleCat.coprodIsoDirectSum _).toLinearEquiv.trans
        (DirectSum.linearEquivFunOnFintype K Z (fun _ ↦ ULift.{u} K))
  let g : SingularHomology K Z 0 ≃ₗ[K] (Z → K) :=
    e.trans (LinearEquiv.piCongrRight fun _ ↦ ULift.moduleEquiv)
  refine of_zero_higher (Module.Finite.equiv g.symm) ?_
    (fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton K hn)
  rw [g.finrank_eq, finrank_pi, Nat.card_eq_fintype_card]

section Union

variable {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)

private lemma rank_exact {A B C : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] [Module K A] [Module K B] [Module K C] [Module.Finite K B]
    {f : A →ₗ[K] B} {g : B →ₗ[K] C} (h : Function.Exact f g) :
    finrank K (LinearMap.range g) + finrank K (LinearMap.range f) = finrank K B := by
  have he : LinearMap.ker g = LinearMap.range f := by ext x; exact h x
  rw [← he, g.finrank_range_add_finrank_ker]

include hu hv hc in
private lemma sum_formula
    (fU : ∀ n, Module.Finite K (SingularHomology K U n))
    (fV : ∀ n, Module.Finite K (SingularHomology K V n))
    (fI : ∀ n, Module.Finite K (SingularHomology K (U ∩ V : Set X) n))
    (fX : ∀ n, Module.Finite K (SingularHomology K X n)) (n : ℕ) :
    partialEuler K X n = partialEuler K U n + partialEuler K V n -
      partialEuler K (U ∩ V : Set X) n + (-1 : ℤ) ^ n *
      (finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc n)) : ℤ) := by
  have h (m : ℕ) :
      (finrank K (SingularHomology K U m) : ℤ) + finrank K (SingularHomology K V m) -
        finrank K (SingularHomology K (U ∩ V : Set X) m) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc m)) =
        finrank K (LinearMap.range (mayerVietorisOut K U V m)) := by
    have := fU m
    have := fV m
    have := fI m
    have := module_finite_prod (R := K) (A₁ := SingularHomology K U m)
      (A₂ := SingularHomology K V m)
    have hl := rank_exact (mayerVietoris_exact_left K hu hv hc m)
    have hm := rank_exact (mayerVietoris_exact_mid K hu hv hc m)
    rw [finrank_prod] at hm
    omega
  induction n with
  | zero =>
    have hh := h 0
    rw [LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero K hu hv hc),
      finrank_top] at hh
    simpa [partialEuler] using hh.symm
  | succ n ih =>
    have := fX (n + 1)
    have hr := rank_exact (mayerVietoris_exact_right K hu hv hc n)
    have hn := h (n + 1)
    have he : (finrank K (SingularHomology K X (n + 1)) : ℤ) =
        finrank K (SingularHomology K U (n + 1)) +
        (finrank K (SingularHomology K V (n + 1)) : ℤ) -
        finrank K (SingularHomology K (U ∩ V : Set X) (n + 1)) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc (n + 1))) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc n)) := by omega
    unfold partialEuler at ih ⊢
    simp only [Finset.sum_range_succ _ (n + 1), ih, he, pow_succ]
    ring

include hu hv hc in
/-- Mayer–Vietoris additivity for two open sets with finite total homology. -/
theorem union {a b c : ℤ} (hU : HasEulerOver K U a) (hV : HasEulerOver K V b)
    (hI : HasEulerOver K (U ∩ V : Set X) c) : HasEulerOver K X (a + b - c) := by
  have hX : ∀ n, Module.Finite K (SingularHomology K X n) := by
    intro n
    have := hU.finite n
    have := hV.finite n
    cases n with
    | zero => exact module_finite_prod_surjective _ (mayerVietoris_surjective_zero K hu hv hc)
    | succ n =>
      have := hI.finite n
      exact module_finite_prod_exact _ _ (mayerVietoris_exact_right K hu hv hc n)
  refine ⟨hX, ?_, ?_⟩
  · obtain ⟨m, hm⟩ := eventually_atTop.1 hI.bounded
    filter_upwards [hU.bounded, hV.bounded, eventually_gt_atTop m] with n hn hn' hs
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have := hm k (by omega)
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨w, hw⟩ := (mayerVietoris_exact_right K hu hv hc k (x - y)).mp
      (Subsingleton.elim _ _)
    rw [Subsingleton.elim w 0, map_zero] at hw
    exact sub_eq_zero.mp hw.symm
  · filter_upwards [hU.value, hV.value, hI.value, hI.bounded] with n ha hb hd hn
    rw [sum_formula hu hv hc hU.finite hV.finite hI.finite hX n, ha, hb, hd]
    rw [Module.finrank_zero_of_subsingleton]
    simp

end Union

end HasEulerOver

/-- Euler characteristic computed with rational coefficients. -/
abbrev HasEuler := HasEulerOver ℚ

end TopologyByExample.CWComplexes

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWCoverEulerPull
section _Consolidated_003

/-!
# Homotopy invariance for pullbacks of coverings

Precomposing a classifying map with a homotopy equivalence does not alter the
Euler characteristic of its pullback covering. We lift the two homotopies
separately and get injections in homology in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes.CoverEuler

universe u v w

variable {K : Type} [Field K]

private def Embeds (K : Type) [Field K] (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] : Prop :=
  ∀ n, ∃ f : SingularHomology K X n →ₗ[K] SingularHomology K Y n, Function.Injective f

private theorem dominates {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (a : C(X, Y)) (b : C(Y, X)) (h : (ContinuousMap.id X).Homotopic (b.comp a)) :
    Embeds K X Y := by
  intro n
  refine ⟨(singularHomologyMap K a n).hom, fun x y hxy ↦ ?_⟩
  have he := singularHomologyMap_congr_homotopic K h n
  rw [singularHomologyMap_id, singularHomologyMap_comp] at he
  change (𝟙 (SingularHomology K X n)) x = (𝟙 (SingularHomology K X n)) y
  rw [he]
  exact congrArg (singularHomologyMap K b n) hxy

/-- Pullback of `p` along `f`. -/
abbrev Pull {E B X : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (p : E → B) (f : C(X, B)) := {z : X × E // f z.1 = p z.2}

variable {B : Type*} [TopologicalSpace B]

private theorem forward {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (f : C(X, B)) :
    Embeds K (Pull p f) (Pull p (f.comp e.invFun)) := by
  obtain ⟨H⟩ := e.left_inv
  let F : C(I × Pull p f, B) := ⟨fun z ↦ f (H.symm (z.1, z.2.val.1)), by fun_prop⟩
  let g : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have h0 (z : Pull p f) : F (0, z) = p (g z) :=
    (congrArg f (H.symm.map_zero_left z.val.1)).trans z.property
  let L := hp.liftHomotopy F g h0
  have hL (t : I) (z : Pull p f) : f (H.symm (t, z.val.1)) = p (L (t, z)) :=
    (congrFun (hp.liftHomotopy_lifts F g h0) (t, z)).symm
  let a : C(Pull p f, Pull p (f.comp e.invFun)) :=
    ⟨fun z ↦ ⟨(e z.val.1, L (1, z)), (congrArg f (H.symm.map_one_left z.val.1)).symm.trans
      (hL 1 z)⟩, by fun_prop⟩
  let b : C(Pull p (f.comp e.invFun), Pull p f) :=
    ⟨fun z ↦ ⟨(e.invFun z.val.1, z.val.2), z.property⟩, by fun_prop⟩
  refine dominates a b ⟨?_⟩
  exact {
    toFun := fun z ↦ ⟨(H.symm (z.1, z.2.val.1), L z), hL z.1 z.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_zero_left z.val.1)
      (hp.liftHomotopy_zero F g h0 z))
    map_one_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_one_left z.val.1) rfl) }

private theorem homotopic {E : Type u} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} [TopologicalSpace X]
    {f g : C(X, B)} (h : f.Homotopic g) :
    Embeds K (Pull p f) (Pull p g) := by
  obtain ⟨H⟩ := h
  let F : C(I × Pull p f, B) := ⟨fun a ↦ H (a.1, a.2.val.1), by fun_prop⟩
  let G : C(I × Pull p g, B) := ⟨fun a ↦ H.symm (a.1, a.2.val.1), by fun_prop⟩
  let a : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  let b : C(Pull p g, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have hf (z : Pull p f) : F (0, z) = p (a z) := (H.map_zero_left _).trans z.property
  have hg (z : Pull p g) : G (0, z) = p (b z) := (H.symm.map_zero_left _).trans z.property
  let L := hp.liftHomotopy F a hf
  let M := hp.liftHomotopy G b hg
  have hl (t : I) (z : Pull p f) : p (L (t, z)) = H (t, z.val.1) :=
    congrFun (hp.liftHomotopy_lifts F a hf) (t, z)
  have hm (t : I) (z : Pull p g) : p (M (t, z)) = H (unitInterval.symm t, z.val.1) :=
    congrFun (hp.liftHomotopy_lifts G b hg) (t, z)
  let A : C(Pull p f, Pull p g) :=
    ⟨fun z ↦ ⟨(z.val.1, L (1, z)), ((hl 1 z).trans (H.map_one_left _)).symm⟩, by fun_prop⟩
  let D : C(Pull p g, Pull p f) :=
    ⟨fun z ↦ ⟨(z.val.1, M (1, z)), ((hm 1 z).trans (H.symm.map_one_left _)).symm⟩,
      by fun_prop⟩
  refine dominates A D ?_
  have hDA : D.comp A = ContinuousMap.id _ := by
    apply ContinuousMap.ext
    intro z
    have he : (fun t : I ↦ M (t, A z)) = fun t ↦ L (unitInterval.symm t, z) := by
      refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun t ↦ ?_) 0 ?_
      · exact (hm t (A z)).trans (hl _ z).symm
      · rw [unitInterval.symm_zero]
        exact hp.liftHomotopy_zero G b hg (A z)
    apply Subtype.ext
    refine Prod.ext rfl ?_
    change M (1, A z) = z.val.2
    have h1 := congrFun he 1
    rw [unitInterval.symm_one] at h1
    exact h1.trans (hp.liftHomotopy_zero F a hf z)
  rw [hDA]

/-- Pullback along a homotopy equivalence preserves finite Euler characteristic. -/
theorem transfer {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (f : C(X, B)) {z : ℤ}
    (h : HasEulerOver K (Pull p (f.comp e.invFun)) z) : HasEulerOver K (Pull p f) z := by
  classical
  apply HasEulerOver.of_equiv _ h
  intro n
  apply Classical.choice
  have := h.finite n
  obtain ⟨a, ha⟩ := forward.{u,v,w,_} (K := K) hp e f n
  obtain ⟨b, hb⟩ := forward.{u,w,v,_} (K := K) hp e.symm (f.comp e.invFun) n
  have H : ((f.comp e.invFun).comp e.toFun).Homotopic f :=
    ContinuousMap.Homotopic.comp (.refl f) e.left_inv
  obtain ⟨c, hc⟩ := homotopic (K := K) hp H n
  have hi : Function.Injective (a.comp (c.comp b)) := ha.comp (hc.comp hb)
  have hs := LinearMap.surjective_of_injective hi
  exact ⟨LinearEquiv.ofBijective a ⟨ha, fun x ↦ by
    obtain ⟨y, hy⟩ := hs x
    exact ⟨c (b y), hy⟩⟩⟩

end TopologyByExample.CWComplexes.CoverEuler

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWCoverEuler
section _Consolidated_004

/-!
# Euler characteristic of finite coverings of compact CW complexes

For a fixed target, we compute the Euler characteristic of every pullback of
every finite covering. The calculation starts with finite discrete sets, passes
through binary open covers by Mayer–Vietoris and is invariant under homotopy
equivalence. Peeling the cells one at a time reduces the result to these cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes
namespace CoverEuler

universe u v w

private def Good (B : Type u) [TopologicalSpace B] (X : Type v) [TopologicalSpace X] : Prop :=
  ∃ z : ℤ, ∀ {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B} {d : ℕ},
    IsCoveringMap p → (∀ b, Nonempty (↥(p ⁻¹' {b}) ≃ Fin d)) →
      ∀ f : C(X, B), HasEulerOver K (Pull p f) (d * z)

private theorem equiv {B : Type (max u v w)} [TopologicalSpace B]
    {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (hy : Good B Y) : Good B X := by
  obtain ⟨z, h⟩ := hy
  exact ⟨z, by
    intro K tK E tE p d hp hd f
    exact transfer.{u,v,w,_} hp e f (h hp hd _)⟩

variable {B : Type u} [TopologicalSpace B]

private theorem discrete (X : Type v) [TopologicalSpace X]
    [DiscreteTopology X] [Finite X] : Good B X := by
  classical
  refine ⟨Nat.card X, ?_⟩
  intro K tK E tE p d hp hd f
  have : DiscreteTopology (Pull p f) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
    have := (hp (p z.val.2)).discreteTopology_fiber
    let y : ↥(p ⁻¹' {p z.val.2}) := ⟨z.val.2, rfl⟩
    obtain ⟨V, hV, hye⟩ := isOpen_induced_iff.mp (isOpen_discrete ({y} : Set (p ⁻¹' {p z.val.2})))
    have heq : ({z} : Set (Pull p f)) = Subtype.val ⁻¹' (({z.val.1} : Set X) ×ˢ V) := by
      ext w
      constructor
      · rintro (rfl : w = z)
        exact ⟨rfl, show y ∈ Subtype.val ⁻¹' V by rw [hye]; exact rfl⟩
      · rintro ⟨hx, hy⟩
        change w.val.1 = z.val.1 at hx
        have h : p w.val.2 = p z.val.2 := w.property.symm.trans ((congrArg f hx).trans z.property)
        have hy' : (⟨w.val.2, h⟩ : ↥(p ⁻¹' {p z.val.2})) ∈ Subtype.val ⁻¹' V := hy
        rw [hye] at hy'
        exact Subtype.ext (Prod.ext hx (congrArg Subtype.val (show _ = y from hy')))
    rw [heq]
    exact ((isOpen_discrete _).prod hV).preimage continuous_subtypeVal
  let e (x : X) := (hd (f x)).some
  let t : Pull p f ≃ X × Fin d :=
    { toFun := fun z ↦ (z.val.1, e z.val.1 ⟨z.val.2, z.property.symm⟩)
      invFun := fun z ↦ ⟨(z.1, ((e z.1).symm z.2).val),
        Eq.symm ((e z.1).symm z.2).property⟩
      left_inv := fun z ↦ by
        apply Subtype.ext
        refine Prod.ext rfl ?_
        exact congrArg (fun a : ↥(p ⁻¹' {f z.val.1}) ↦ a.val)
          ((e z.val.1).symm_apply_apply _)
      right_inv := fun z ↦ Prod.ext rfl ((e z.1).apply_symm_apply _) }
  have : Finite (Pull p f) := Finite.of_equiv _ t.symm
  have he : (Nat.card (Pull p f) : ℤ) = d * (Nat.card X : ℤ) := by
    rw [Nat.card_congr t, Nat.card_prod, Nat.card_fin, Nat.cast_mul, mul_comm]
  rw [← he]
  exact HasEulerOver.of_discrete

private theorem contractible {B : Type (max u v)} [TopologicalSpace B] (X : Type v)
    [TopologicalSpace X] [ContractibleSpace X] : Good B X := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{v+1}
  exact equiv.{u,v,v} e (discrete _)

private theorem restrict {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B}
    {X : Type v} [TopologicalSpace X] (f : C(X, B)) (U : Set X) {z : ℤ}
    (h : ∀ g : C(U, B), HasEulerOver K (Pull p g) z) :
    HasEulerOver K ((fun z : Pull p f ↦ z.val.1) ⁻¹' U : Set (Pull p f)) z := by
  let g := f.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))
  let e : ↥((fun z : Pull p f ↦ z.val.1) ⁻¹' U) ≃ₜ Pull p g :=
    { toFun := fun z ↦ ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩
      invFun := fun z ↦ ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact HasEulerOver.of_homeomorph e (h g)

private theorem union {X : Type v} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hu' : Good B U) (hv' : Good B V) (hi : Good B (U ∩ V : Set X)) : Good B X := by
  obtain ⟨a, ha⟩ := hu'
  obtain ⟨b, hb⟩ := hv'
  obtain ⟨c, hc'⟩ := hi
  refine ⟨a + b - c, ?_⟩
  intro K tK E tE p d hp hd f
  let π : Pull p f → X := fun z ↦ z.val.1
  have hπ : Continuous π := by unfold π; fun_prop
  have hcov : π ⁻¹' U ∪ π ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  rw [mul_sub, mul_add]
  exact HasEulerOver.union (hu.preimage hπ) (hv.preimage hπ) hcov
    (restrict (K := K) f U (ha hp hd)) (restrict (K := K) f V (hb hp hd))
    (restrict f (U ∩ V) (hc' hp hd))

private theorem sphere (k : ℕ) : Good B (EuclSphere k) := by
  induction k with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    have : Finite (EuclSphere 0) := Finite.of_equiv Bool euclSphereZeroHomeomorphBool.symm.toEquiv
    exact discrete _
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (contractible.{u,0} _) (contractible.{u,0} _)
      (equiv.{u,0,0} (euclSphereInterHomotopyEquiv k) ih)

private theorem attach {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) (hA : Good B A) : Good B Y := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible.{u,u} (B := B) (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := by
      have hc : IsClosed (Aᶜ : Set Y) := by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton
      simpa using hc.isOpen_compl
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (discrete _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    refine union isClosed_singleton.isOpen_compl hv hc
      (equiv.{u,u,u} ca.puncturedHomotopyEquiv hA) hg ?_
    let e := ca.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)
    exact equiv.{u,u,0} e (sphere k)

private theorem compactCW (X : Type u) [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] : Good B X := by
  classical
  have := h.t2
  let hCW := h.cw.some
  let : Topology.CWComplex (univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good B (cells S) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact discrete _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      apply attach ca
      exact equiv.{u,u,u} (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv
        (ih _ (Finset.erase_ssubset hcs) hclosed)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, hCW.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact equiv.{u,u,u} e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

private theorem identity {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {z : ℤ} (h : HasEulerOver K (Pull p (ContinuousMap.id B)) z) :
    HasEulerOver K E z := by
  let e : E ≃ₜ Pull p (ContinuousMap.id B) :=
    { toFun := fun z ↦ ⟨(p z, z), rfl⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.symm rfl)
      continuous_toFun := (hp.continuous.prodMk continuous_id).subtype_mk _
      continuous_invFun := by fun_prop }
  exact HasEulerOver.of_homeomorph e h

end CoverEuler

open CoverEuler

universe u

/-- Euler characteristic is independent of the coefficient field and multiplies by
the number of sheets in every finite covering of a compact CW complex. -/
theorem covering_compact_cw_euler_all (X : Type u) [TopologicalSpace X] [hX : CWComplexSpace X]
    [CompactSpace X] : ∃ z : ℤ, ∀ (K : Type) [Field K], HasEulerOver K X z ∧
      ∀ {E : Type u} [TopologicalSpace E] {p : E → X} {d : ℕ}, IsCoveringMap p →
        (∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) → HasEulerOver K E (d * z) := by
  have := hX.t2
  have hid : IsCoveringMap (id : X → X) :=
    isLocalHomeomorph_iff_isCoveringMap.mp (Homeomorph.refl X).isLocalHomeomorph
  have h1 (x : X) : Nonempty (↥((id : X → X) ⁻¹' {x}) ≃ Fin 1) := by
    have : Unique ↥((id : X → X) ⁻¹' {x}) :=
      ⟨⟨⟨x, rfl⟩⟩, fun z ↦ Subtype.ext z.property⟩
    exact ⟨Equiv.ofUnique _ _⟩
  obtain ⟨z, hz⟩ := compactCW (B := X) X
  refine ⟨z, fun K _ ↦ ⟨?_, fun hp hd ↦ identity hp (hz hp hd (ContinuousMap.id X))⟩⟩
  simpa using identity hid (hz (K := K) hid h1 (ContinuousMap.id X))

/-- A compact CW complex has finite total homology over every field, with Euler
characteristic independent of the coefficient field. -/
theorem cw_compact_hasEuler_all (X : Type u) [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] : ∃ z : ℤ, ∀ (K : Type) [Field K], HasEulerOver K X z := by
  obtain ⟨z, hz⟩ := covering_compact_cw_euler_all X
  exact ⟨z, fun K _ ↦ (hz K).1⟩

/-- A finite covering of a compact CW complex multiplies rational Euler characteristic
by the number of sheets. The covering space need not come equipped with a CW structure. -/
theorem covering_compact_cw_euler {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] {p : E → X} (hp : IsCoveringMap p) {d : ℕ}
    (hd : ∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) :
    ∃ z : ℤ, HasEuler X z ∧ HasEuler E (d * z) := by
  obtain ⟨z, hz⟩ := covering_compact_cw_euler_all X
  exact ⟨z, (hz ℚ).1, (hz ℚ).2 hp hd⟩

/-- If a rationally acyclic compact CW complex and a finite covering space
are both rationally acyclic, the covering has one sheet. -/
theorem covering_acyclic_card_one {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [RationallyAcyclicSpace X] [RationallyAcyclicSpace E]
    {p : E → X} (hp : IsCoveringMap p) {d : ℕ}
    (hd : ∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) : d = 1 := by
  obtain ⟨z, h, k⟩ := covering_compact_cw_euler hp hd
  have := k.unique HasEulerOver.of_acyclic
  rw [h.unique HasEulerOver.of_acyclic, mul_one] at this
  exact_mod_cast this

end TopologyByExample.CWComplexes

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWCellEuler
section _Consolidated_005

/-!
# Euler characteristic by alternating cell count

Mayer–Vietoris for the open cell and the complement of its centre computes
the change in Euler characteristic under a single cell attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes
universe u

private lemma euler_equiv {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) {z : ℤ} (h : HasEuler Y z) : HasEuler X z :=
  HasEulerOver.of_equiv (TopologyByExample.homotopyEquivSingularHomologyEquiv ℚ e) h

private lemma euler_contractible (X : Type*) [TopologicalSpace X] [ContractibleSpace X] :
    HasEuler X 1 := by
  have := contractible_rationallyAcyclic (X := X)
  exact HasEulerOver.of_acyclic

private lemma euler_empty (X : Type*) [TopologicalSpace X] [IsEmpty X] :
    HasEuler X 0 := by
  simpa using HasEulerOver.of_discrete (K := ℚ) (Z := X)

private lemma euler_sphere (k : ℕ) : HasEuler (EuclSphere k) (1 + (-1) ^ k) := by
  induction k with
  | zero =>
    apply HasEulerOver.of_homeomorph euclSphereZeroHomeomorphBool
    simpa [Nat.card_eq_fintype_card] using HasEulerOver.of_discrete (K := ℚ) (Z := Bool)
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    rw [show (1 : ℤ) + (-1) ^ (k+1) = 1 + 1 - (1 + (-1) ^ k) by ring]
    exact HasEulerOver.union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (euler_contractible _) (euler_contractible _)
      (euler_equiv (euclSphereInterHomotopyEquiv k) ih)

private lemma euler_attach {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) {z : ℤ} (hA : HasEuler A z) :
    HasEuler Y (z + (-1) ^ d) := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := euler_contractible (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    simpa only [pow_zero, sub_zero] using
      HasEulerOver.union hu hv (union_compl_self A) hA hg (euler_empty _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    rw [show z + (-1) ^ (k+1) = z + 1 - (1 + (-1) ^ k) by ring]
    refine HasEulerOver.union isClosed_singleton.isOpen_compl hv hc
      (euler_equiv ca.puncturedHomotopyEquiv hA) hg ?_
    exact HasEulerOver.of_homeomorph ca.interHomeomorphPuncturedBall
      (euler_equiv (puncturedBallHomotopyEquivSphere k)
        (HasEulerOver.of_homeomorph (piSphereHomeomorphEuclSphere k) (euler_sphere k)))

/-- The rational Euler characteristic of a finite CW complex is the alternating
sum of the numbers of cells. -/
theorem cw_euler_cell_count {X : Type*} [TopologicalSpace X] [T2Space X]
    [cw : CWComplex (univ : Set X)] [Fintype (Σ n, cw.cell n)] :
    HasEuler X (∑ c : Σ n, cw.cell n, (-1 : ℤ) ^ c.1) := by
  classical
  let cells (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → HasEuler (cells S) (∑ c ∈ S, (-1 : ℤ) ^ c.1) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        rw [Finset.sum_empty]
        exact euler_empty _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      have h := ih _ (Finset.erase_ssubset hcs) hclosed
      rw [← Finset.sum_erase_add _ _ hcs]
      exact euler_attach ca (HasEulerOver.of_homeomorph (subcomplexSubtypeHomeomorph hsub) h)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, cw.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact HasEulerOver.of_homeomorph e.symm (aux _ (hall.symm ▸ isClosed_univ))

theorem HasEulerOver.euler_zero {X : Type*} [TopologicalSpace X] (h : HasEuler X 0) :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp h.bounded
  obtain ⟨n, hn, he⟩ := ((Filter.eventually_ge_atTop m).and h.value).exists
  exact ⟨n + 1, fun k hk ↦ hm k (by omega), h.finite, he⟩

end TopologyByExample.CWComplexes

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWCoverVanishing
section _Consolidated_006

/-!
# Bounded homology of covering spaces of compact CW complexes

For a fixed covering map, consider domains over which all its pullbacks have bounded
homology. This property passes along homotopy equivalences by homotopy lifting, and
through binary open covers by Mayer–Vietoris. This permits cell induction without
imposing any bound on the number of sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes
namespace CoverVanishing

universe u v w

private def Bounded (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∃ N : ℕ, ∀ n > N, Subsingleton (SingularHomology ℤ Z n)

private theorem dominated {Z W : Type u} [TopologicalSpace Z] [TopologicalSpace W]
    (a : C(Z, W)) (b : C(W, Z)) (h : (ContinuousMap.id Z).Homotopic (b.comp a))
    (hw : Bounded W) : Bounded Z := by
  obtain ⟨N, hN⟩ := hw
  refine ⟨N, fun n hn ↦ ⟨fun x y ↦ ?_⟩⟩
  have := hN n hn
  have he := singularHomologyMap_congr_homotopic ℤ h n
  rw [singularHomologyMap_id, singularHomologyMap_comp] at he
  change (𝟙 (SingularHomology ℤ Z n)) x = (𝟙 (SingularHomology ℤ Z n)) y
  rw [he]
  exact congrArg (singularHomologyMap ℤ b n)
    (Subsingleton.elim (singularHomologyMap ℤ a n x) (singularHomologyMap ℤ a n y))

private abbrev Pull {E B X : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (p : E → B) (f : C(X, B)) := {z : X × E // f z.1 = p z.2}

private def Good {E B : Type*} [TopologicalSpace B] [TopologicalSpace E]
    (p : E → B) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : C(X, B), Bounded (Pull p f)

variable {B : Type*} [TopologicalSpace B]

private theorem transfer {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (hy : Good p Y) : Good p X := by
  intro f
  obtain ⟨H⟩ := e.left_inv
  let F : C(I × Pull p f, B) := ⟨fun z ↦ f (H.symm (z.1, z.2.val.1)), by fun_prop⟩
  let g : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have h0 (z : Pull p f) : F (0, z) = p (g z) :=
    (congrArg f (H.symm.map_zero_left z.val.1)).trans z.property
  let L := hp.liftHomotopy F g h0
  have hL (t : I) (z : Pull p f) : f (H.symm (t, z.val.1)) = p (L (t, z)) :=
    (congrFun (hp.liftHomotopy_lifts F g h0) (t, z)).symm
  let a : C(Pull p f, Pull p (f.comp e.invFun)) :=
    ⟨fun z ↦ ⟨(e z.val.1, L (1, z)), (congrArg f (H.symm.map_one_left z.val.1)).symm.trans
      (hL 1 z)⟩, by fun_prop⟩
  let b : C(Pull p (f.comp e.invFun), Pull p f) :=
    ⟨fun z ↦ ⟨(e.invFun z.val.1, z.val.2), z.property⟩, by fun_prop⟩
  refine dominated a b ⟨?_⟩ (hy _)
  exact {
    toFun := fun z ↦ ⟨(H.symm (z.1, z.2.val.1), L z), hL z.1 z.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_zero_left z.val.1)
      (hp.liftHomotopy_zero F g h0 z))
    map_one_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_one_left z.val.1) rfl) }

variable {E : Type u} [TopologicalSpace E] {p : E → B}

private theorem discrete (hp : IsCoveringMap p) (X : Type v) [TopologicalSpace X]
    [DiscreteTopology X] : Good p X := by
  intro f
  have : DiscreteTopology (Pull p f) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
    have := (hp (p z.val.2)).discreteTopology_fiber
    let y : ↥(p ⁻¹' {p z.val.2}) := ⟨z.val.2, rfl⟩
    obtain ⟨V, hV, hye⟩ := isOpen_induced_iff.mp (isOpen_discrete ({y} : Set (p ⁻¹' {p z.val.2})))
    have heq : ({z} : Set (Pull p f)) = Subtype.val ⁻¹' (({z.val.1} : Set X) ×ˢ V) := by
      ext w
      constructor
      · rintro (rfl : w = z)
        exact ⟨rfl, show y ∈ Subtype.val ⁻¹' V by rw [hye]; exact rfl⟩
      · rintro ⟨hx, hy⟩
        change w.val.1 = z.val.1 at hx
        have h : p w.val.2 = p z.val.2 := w.property.symm.trans ((congrArg f hx).trans z.property)
        have hy' : (⟨w.val.2, h⟩ : ↥(p ⁻¹' {p z.val.2})) ∈ Subtype.val ⁻¹' V := hy
        rw [hye] at hy'
        exact Subtype.ext (Prod.ext hx (congrArg Subtype.val (show _ = y from hy')))
    rw [heq]
    exact ((isOpen_discrete _).prod hV).preimage continuous_subtypeVal
  exact ⟨0, fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton ℤ hn⟩

private theorem contractible {E : Type (max u v)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) (X : Type v) [TopologicalSpace X]
    [ContractibleSpace X] : Good p X := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{v+1}
  exact transfer.{u,v,v} hp e (discrete hp _)

private theorem restrict {X : Type v} [TopologicalSpace X] (f : C(X, B)) (U : Set X)
    (h : Good p U) :
    Bounded ((fun z : Pull p f ↦ z.val.1) ⁻¹' U : Set (Pull p f)) := by
  let g := f.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))
  let e : ↥((fun z : Pull p f ↦ z.val.1) ⁻¹' U) ≃ₜ Pull p g :=
    { toFun := fun z ↦ ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩
      invFun := fun z ↦ ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  obtain ⟨N, hN⟩ := h g
  refine ⟨N, fun n hn ↦ ?_⟩
  have := hN n hn
  exact (Homeomorph.singularHomologyEquiv ℤ e n).toEquiv.subsingleton

private theorem union {X : Type v} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hu' : Good p U) (hv' : Good p V) (hi : Good p (U ∩ V : Set X)) : Good p X := by
  intro f
  let π : Pull p f → X := fun z ↦ z.val.1
  have hπ : Continuous π := by unfold π; fun_prop
  have hcov : π ⁻¹' U ∪ π ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  obtain ⟨a, ha⟩ := restrict f U hu'
  obtain ⟨b, hb⟩ := restrict f V hv'
  obtain ⟨c, hd⟩ := restrict f (U ∩ V) hi
  refine ⟨a + b + c + 1, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' U : Set (Pull p f)) (m+1)) := ha _ (by omega)
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' V : Set (Pull p f)) (m+1)) := hb _ (by omega)
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' U ∩ π ⁻¹' V : Set (Pull p f)) m) := hd m (by omega)
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨z, hz⟩ := (mayerVietoris_exact_right ℤ (hu.preimage hπ) (hv.preimage hπ)
    hcov m (x - y)).mp (Subsingleton.elim _ _)
  rw [Subsingleton.elim z 0, map_zero] at hz
  exact sub_eq_zero.mp hz.symm

private theorem sphere (hp : IsCoveringMap p) (k : ℕ) : Good p (EuclSphere k) := by
  induction k with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    exact discrete hp _
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (contractible.{u,0} hp _) (contractible.{u,0} hp _)
      (transfer.{u,0,0} hp (euclSphereInterHomotopyEquiv k) ih)

private theorem attach (hp : IsCoveringMap p) {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) (hA : Good p A) : Good p Y := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible.{u,u} hp (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := by
      have hc : IsClosed (Aᶜ : Set Y) := by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton
      simpa using hc.isOpen_compl
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (discrete hp _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    refine union isClosed_singleton.isOpen_compl hv hc
      (transfer.{u,u,u} hp ca.puncturedHomotopyEquiv hA) hg ?_
    let e := ca.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)
    exact transfer.{u,u,0} hp e (sphere hp k)

private theorem compactCW (hp : IsCoveringMap p) (X : Type u) [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] : Good p X := by
  classical
  have := h.t2
  let hCW := h.cw.some
  let : Topology.CWComplex (univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good p (cells S) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact discrete hp _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      apply attach hp ca
      exact transfer.{u,u,u} hp (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv
        (ih _ (Finset.erase_ssubset hcs) hclosed)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, hCW.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact transfer.{u,u,u} hp e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

end CoverVanishing

open CoverVanishing
universe u

/-- The integral singular homology of any covering space of a compact CW complex
vanishes in sufficiently high degrees, with no finiteness assumption on the fibres. -/
theorem covering_compact_cw_vanishing {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] {p : E → X} (hp : IsCoveringMap p) :
    ∃ N : ℕ, ∀ n > N, Subsingleton (SingularHomology ℤ E n) := by
  let e : E ≃ₜ Pull p (ContinuousMap.id X) :=
    { toFun := fun z ↦ ⟨(p z, z), rfl⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.symm rfl)
      continuous_toFun := (hp.continuous.prodMk continuous_id).subtype_mk _
      continuous_invFun := by fun_prop }
  obtain ⟨N, hN⟩ := compactCW hp X (ContinuousMap.id X)
  refine ⟨N, fun n hn ↦ ?_⟩
  have := hN n hn
  exact (Homeomorph.singularHomologyEquiv ℤ e n).toEquiv.subsingleton

end TopologyByExample.CWComplexes

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWCyclicChains
section _Consolidated_007

/-!
# Cyclic periodicity on free permutation modules

On a free cyclic set the generator difference and the sum of the translates form
an exact periodic complex. We retain the orbit projection for use on singular chains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.CyclicChains

variable {G A B : Type*} [Group G] [MulAction G A]

/-- Translate a chain by a group element. -/
def translate (g : G) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  Finsupp.lmapDomain ℤ ℤ (g • ·)

/-- The generator difference. -/
def diff (g : G) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) := translate g - LinearMap.id

theorem translate_mul (g h : G) (x : A →₀ ℤ) :
    translate (g * h) x = translate g (translate h x) := by
  simp only [translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, Function.comp_def,
    mul_smul]

theorem translate_one (x : A →₀ ℤ) : translate (1 : G) x = x := by
  simp [translate, Finsupp.lmapDomain_apply]

theorem translate_apply (g : G) (x : A →₀ ℤ) (a : A) :
    translate g x a = x (g⁻¹ • a) := by
  have he := Finsupp.mapDomain_apply_of_injective (MulAction.injective g) x (g⁻¹ • a)
  rw [smul_inv_smul] at he
  exact he

variable {g : G} (hg : ∀ h : G, h ∈ Submonoid.powers g)
include hg in
theorem invariant {x : A →₀ ℤ} (hx : diff g x = 0) (h : G) : translate h x = x := by
  obtain ⟨n, rfl⟩ := hg h
  dsimp only
  induction n with
  | zero => rw [pow_zero, translate_one]
  | succ n ih =>
    rw [pow_succ', translate_mul, ih]
    exact sub_eq_zero.mp hx

include hg in
theorem diff_mem (x : A →₀ ℤ) (h : G) :
    translate h x - x ∈ LinearMap.range (diff g) := by
  obtain ⟨n, rfl⟩ := hg h
  dsimp only
  induction n with
  | zero => rw [pow_zero, translate_one, sub_self]; exact Submodule.zero_mem _
  | succ n ih =>
    rw [pow_succ', translate_mul, ← sub_add_sub_cancel _ (translate (g ^ n) x) x]
    exact Submodule.add_mem _ ⟨_, rfl⟩ ih

variable (π : A → B)

/-- Map a chain to its orbit space. -/
def project : (A →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ π

theorem project_surjective (hs : Function.Surjective π) : Function.Surjective (project π) := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  intro x
  refine ⟨project s x, ?_⟩
  simp only [project, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp,
    h.comp_eq_id, Finsupp.mapDomain_id]

variable (horb : ∀ a b, π a = π b ↔ ∃ h : G, h • b = a)

include horb in
theorem project_translate (h : G) (x : A →₀ ℤ) :
    project π (translate h x) = project π x := by
  have he : π ∘ (h • ·) = π := funext fun a ↦ (horb _ _).mpr ⟨h, rfl⟩
  simp only [project, translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, he]

include hg horb in
theorem ker_project (hs : Function.Surjective π) {x : A →₀ ℤ} (hx : project π x = 0) :
    x ∈ LinearMap.range (diff g) := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  suffices ∀ y, y - project s (project π y) ∈ LinearMap.range (diff g) by
    simpa [hx] using this x
  intro y
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [map_add, map_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  | single a c =>
    obtain ⟨t, ht⟩ := (horb a (s (π a))).mp (h (π a)).symm
    simpa [translate, project, Finsupp.lmapDomain_apply, ht] using
      diff_mem hg (Finsupp.single (s (π a)) c) t

variable (G) [Fintype G]

/-- Norm for a finite group action. -/
def norm : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  ∑ h : G, translate h

variable {G}

theorem diff_norm (g : G) (x : A →₀ ℤ) : diff g (norm G x) = 0 := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, norm, LinearMap.sum_apply, map_sum,
    ← translate_mul, Finset.sum_sub_distrib, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulLeft g) (fun h ↦ translate h x)

theorem norm_diff (g : G) (x : A →₀ ℤ) : norm G (diff g x) = 0 := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, norm, LinearMap.sum_apply,
    ← translate_mul, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulRight g) (fun h ↦ translate h x)

include horb in
theorem project_norm (x : A →₀ ℤ) :
    project π (norm G x) = Fintype.card G • project π x := by
  simp [norm, LinearMap.sum_apply, project_translate π horb]

include hg horb in
theorem ker_diff [IsCancelSMul G A] (hs : Function.Surjective π)
    {x : A →₀ ℤ} (hx : diff g x = 0) : x ∈ LinearMap.range (norm G) := by
  classical
  obtain ⟨s, h⟩ := hs.hasRightInverse
  let P := fun a ↦ a = s (π a)
  refine ⟨x.filter P, ?_⟩
  ext a
  obtain ⟨t, ht⟩ := (horb a (s (π a))).mp (h (π a)).symm
  have hπ (k : G) : π (k⁻¹ • a) = π a := (horb _ _).mpr ⟨_, rfl⟩
  simp only [norm, LinearMap.sum_apply, Finset.sum_apply', translate_apply]
  rw [Finset.sum_eq_single t]
  · rw [Finsupp.filter_apply_pos]
    · rw [← translate_apply, invariant hg hx]
    · unfold P
      rw [hπ, inv_smul_eq_iff, ht]
  · intro k _ hk
    apply Finsupp.filter_apply_neg
    unfold P
    rw [hπ, inv_smul_eq_iff]
    exact fun he ↦ hk (IsCancelSMul.right_cancel _ _ _ (he.symm.trans ht.symm))
  · simp

end TopologyByExample.CWComplexes.CyclicChains

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CWDispersion
section _Consolidated_008

/-!
# CW-complexes with a countable dispersion set

If deleting a countable set from a CW-complex leaves a totally disconnected space, the complex
has no cells of dimension two or more: an open `n`-cell is a copy of `ℝⁿ`, and for `n ≥ 2` the
complement of a countable set in `ℝⁿ` is connected. A CW-complex of dimension at most one is
Fréchet–Urysohn (the closure of a set is computed cell by cell, on closed intervals) and is a
Baire space (every nonempty open set meets an open edge or is an isolated vertex).

The declarations are in the namespace `TopologyByExample.CWDispersion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Metric Filter Topology Topology.RelCWComplex

namespace TopologyByExample.CWDispersion

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] [Topology.CWComplex (univ : Set X)]

omit [T2Space X] in
/-- A characteristic map is injective on the open ball. -/
theorem injOn_map (n : ℕ) (i : cell (univ : Set X) n) :
    InjOn (map n i) (ball 0 1) := by
  have h := (map n i).injOn
  rwa [source_eq] at h

omit [T2Space X] in
/-- A countable dispersion set forbids cells of dimension at least two. -/
theorem isEmpty_cell_of_two_le {D : Set X} (hD : D.Countable) (htd : IsTotallyDisconnected Dᶜ)
    {n : ℕ} (hn : 2 ≤ n) : IsEmpty (cell (univ : Set X) n) := by
  refine ⟨fun i ↦ ?_⟩
  let ψ := OpenPartialHomeomorph.univUnitBall (E := Fin n → ℝ)
  have hψb : ∀ x, ψ x ∈ ball (0 : Fin n → ℝ) 1 := fun x ↦ ψ.map_source (by
    simp [ψ, OpenPartialHomeomorph.univUnitBall_source])
  have hψc : Continuous ψ := continuousOn_univ.mp (by
    simpa [ψ, OpenPartialHomeomorph.univUnitBall_source] using ψ.continuousOn)
  have hψi : Function.Injective ψ := fun x y h ↦ ψ.injOn (by
    simp [ψ, OpenPartialHomeomorph.univUnitBall_source]) (by
    simp [ψ, OpenPartialHomeomorph.univUnitBall_source]) h
  let F : (Fin n → ℝ) → X := fun x ↦ map n i (ψ x)
  have hFc : Continuous F :=
    ((continuousOn n i).mono ball_subset_closedBall).comp_continuous hψc hψb
  have hFi : Function.Injective F := fun x y h ↦ hψi (injOn_map n i (hψb x) (hψb y) h)
  have hD0 : (F ⁻¹' D).Countable := hD.preimage hFi
  have hr : 1 < Module.rank ℝ (Fin n → ℝ) := by
    rw [rank_fin_fun]
    exact_mod_cast hn
  obtain ⟨a, ha⟩ := (hD0.isPathConnected_compl_of_one_lt_rank hr).nonempty
  obtain ⟨b, hb⟩ :=
    ((hD0.insert a).isPathConnected_compl_of_one_lt_rank hr).nonempty
  have hb' : b ∉ F ⁻¹' D := fun h ↦ hb (mem_insert_of_mem a h)
  have hab : b ≠ a := by
    rintro rfl
    exact hb (mem_insert _ _)
  have hpc : IsPreconnected (F '' (F ⁻¹' D)ᶜ) :=
    (hD0.isPathConnected_compl_of_one_lt_rank hr).isConnected.isPreconnected.image F
      hFc.continuousOn
  have hsub : F '' (F ⁻¹' D)ᶜ ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  exact hab (hFi (htd _ hsub hpc (mem_image_of_mem F hb') (mem_image_of_mem F ha)))

omit [T2Space X] in
/-- The open cell of a zero-cell is its closed cell. -/
theorem openCell_zero_eq_closedCell (a : cell (univ : Set X) 0) :
    openCell 0 a = closedCell 0 a := by
  rw [openCell_zero_eq_singleton, closedCell_zero_eq_singleton]

omit [T2Space X] in
/-- The frontier of an edge misses every open edge. -/
theorem disjoint_cellFrontier_openCell (k j : cell (univ : Set X) 1) :
    Disjoint (cellFrontier 1 k) (openCell 1 j) := by
  obtain ⟨a, b, h⟩ := Topology.CWComplex.exists_cellFrontier_one_eq k
  rw [h, ← openCell_zero_eq_closedCell, ← openCell_zero_eq_closedCell]
  refine Disjoint.union_left ?_ ?_ <;>
    exact disjoint_openCell_of_ne (by simp)

omit [T2Space X] in
/-- Distinct closed edges meet an open edge only if they are the same edge. -/
theorem disjoint_closedCell_openCell {k j : cell (univ : Set X) 1} (hkj : k ≠ j) :
    Disjoint (closedCell 1 k) (openCell 1 j) := by
  rw [← cellFrontier_union_openCell_eq_closedCell]
  exact (disjoint_cellFrontier_openCell k j).union_left
    (disjoint_openCell_of_ne (by simpa using hkj))

/-- In a complex of dimension at most one, every open edge is open. -/
theorem isOpen_openCell (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n))
    (j : cell (univ : Set X) 1) : IsOpen (openCell 1 j) := by
  rw [← isClosed_compl_iff]
  refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
    (subset_univ _) fun n hn k ↦ Or.inr ?_
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · obtain rfl : n = 1 := by omega
    by_cases hkj : k = j
    · subst hkj
      have : (openCell 1 k)ᶜ ∩ closedCell 1 k = cellFrontier 1 k := by
        rw [← cellFrontier_union_openCell_eq_closedCell]
        ext y
        simp only [mem_inter_iff, mem_compl_iff, mem_union]
        constructor
        · rintro ⟨h1, h2 | h2⟩
          · exact h2
          · exact absurd h2 h1
        · intro hy
          exact ⟨fun h' ↦ (disjoint_cellFrontier_openCell k k).le_bot ⟨hy, h'⟩, Or.inl hy⟩
      rw [this]
      exact isClosed_cellFrontier
    · rw [inter_eq_right.mpr (disjoint_closedCell_openCell hkj).subset_compl_right]
      exact isClosed_closedCell
  · exact ((h n hn2).false k).elim

/-- A CW-complex of dimension at most one is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_of_dim_le_one (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n)) :
    FrechetUrysohnSpace X := by
  refine ⟨fun s x hx ↦ ?_⟩
  let K (j : cell (univ : Set X) 1) : Set (Fin 1 → ℝ) :=
    closedBall 0 1 ∩ closure (closedBall 0 1 ∩ map 1 j ⁻¹' s)
  let A (j : cell (univ : Set X) 1) : Set X := map 1 j '' K j
  let B : Set X := s ∪ ⋃ j, A j
  have hA : ∀ j, IsClosed (A j) := fun j ↦
    (((isCompact_closedBall _ _).inter_right isClosed_closure).image_of_continuousOn
      ((continuousOn 1 j).mono inter_subset_left)).isClosed
  have hAc : ∀ j, A j ⊆ closedCell 1 j := fun j ↦ image_mono inter_subset_left
  have hB : IsClosed B := by
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n hn j ↦ Or.inr ?_
    rcases Nat.lt_or_ge n 2 with hn2 | hn2
    · obtain rfl : n = 1 := by omega
      have heq : B ∩ closedCell 1 j = A j ∪ (B ∩ cellFrontier 1 j) := by
        refine Subset.antisymm ?_ (union_subset (subset_inter
          (subset_union_of_subset_right (subset_iUnion A j) s) (hAc j))
          (inter_subset_inter_right _ (cellFrontier_subset_closedCell 1 j)))
        rintro y ⟨hyB, hyc⟩
        rw [← cellFrontier_union_openCell_eq_closedCell] at hyc
        rcases hyc with hyf | hyo
        · exact Or.inr ⟨hyB, hyf⟩
        left
        obtain ⟨t, ht, rfl⟩ := hyo
        rcases hyB with hys | hyA
        · exact ⟨t, ⟨ball_subset_closedBall ht,
            subset_closure ⟨ball_subset_closedBall ht, hys⟩⟩, rfl⟩
        obtain ⟨k, hk⟩ := mem_iUnion.mp hyA
        by_cases hkj : k = j
        · exact hkj ▸ hk
        exact ((disjoint_closedCell_openCell hkj).le_bot
          ⟨hAc k hk, mem_image_of_mem _ ht⟩).elim
      rw [heq]
      refine (hA j).union (Finite.isClosed ?_)
      refine Finite.subset ?_ inter_subset_right
      rw [cellFrontier_one_eq]
      exact (toFinite _).image _
    · exact ((h n hn2).false j).elim
  rcases closure_minimal (subset_union_left : s ⊆ B) hB hx with hxs | hxA
  · exact subset_seqClosure hxs
  obtain ⟨j, t, ⟨htb, htc⟩, rfl⟩ := mem_iUnion.mp hxA
  obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp htc
  refine ⟨fun k ↦ map 1 j (u k), fun k ↦ (hu k).2, ?_⟩
  exact ((continuousOn 1 j) t htb).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨hut, Eventually.of_forall fun k ↦ (hu k).1⟩)

/-- In a complex of dimension at most one, a countable family of dense open sets has a common
point in every open set meeting an open edge. -/
theorem inter_iInter_nonempty_of_openCell (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n))
    {f : ℕ → Set X} (hfo : ∀ m, IsOpen (f m)) (hfd : ∀ m, Dense (f m)) {V : Set X}
    (hV : IsOpen V) (j : cell (univ : Set X) 1) (hVj : (V ∩ openCell 1 j).Nonempty) :
    (V ∩ ⋂ m, f m).Nonempty := by
  let φ := map 1 j
  have hφc : ContinuousOn φ (ball 0 1) := (continuousOn 1 j).mono ball_subset_closedBall
  have htarget : φ.target = openCell 1 j := by
    rw [← φ.image_source_eq_target, source_eq]
    rfl
  have himage : ∀ W : Set (Fin 1 → ℝ), W ⊆ ball 0 1 → IsOpen W → IsOpen (φ '' W) := by
    intro W hWb hWo
    rw [φ.image_eq_target_inter_inv_preimage (by rwa [source_eq])]
    refine (continuousOn_symm 1 j).isOpen_inter_preimage ?_ hWo
    rw [htarget]
    exact isOpen_openCell h j
  let O (m : ℕ) : Set (Fin 1 → ℝ) := (ball 0 1 ∩ φ ⁻¹' f m) ∪ (closedBall 0 1)ᶜ
  have hOo : ∀ m, IsOpen (O m) := fun m ↦
    (hφc.isOpen_inter_preimage isOpen_ball (hfo m)).union isClosed_closedBall.isOpen_compl
  have hOd : ∀ m, Dense (O m) := by
    intro m
    rw [dense_iff_inter_open]
    intro W hWo ⟨w, hw⟩
    by_cases hWc : W ⊆ closedBall 0 1
    · have hWb : W ⊆ ball 0 1 := by
        rw [← interior_closedBall (0 : Fin 1 → ℝ) one_ne_zero]
        exact interior_maximal hWc hWo
      obtain ⟨_, ⟨z, hzW, rfl⟩, hzf⟩ :=
        (hfd m).inter_open_nonempty _ (himage W hWb hWo) ⟨φ w, mem_image_of_mem φ hw⟩
      exact ⟨z, hzW, Or.inl ⟨hWb hzW, hzf⟩⟩
    · obtain ⟨z, hzW, hz⟩ := not_subset.mp hWc
      exact ⟨z, hzW, Or.inr hz⟩
  have hd : Dense (⋂ m, O m) := dense_iInter_of_isOpen hOo hOd
  obtain ⟨_, hyV, t, ht, rfl⟩ := hVj
  obtain ⟨z, ⟨hzb, hzV⟩, hzO⟩ :=
    hd.inter_open_nonempty _ (hφc.isOpen_inter_preimage isOpen_ball hV) ⟨t, ht, hyV⟩
  refine ⟨φ z, hzV, mem_iInter.mpr fun m ↦ ?_⟩
  rcases mem_iInter.mp hzO m with hz | hz
  · exact hz.2
  · exact (hz (ball_subset_closedBall hzb)).elim

/-- A CW-complex of dimension at most one is a Baire space. -/
theorem baireSpace_of_dim_le_one (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n)) :
    BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨y, hyU⟩
  have hy : y ∈ ⋃ (n : ℕ) (j : cell (univ : Set X) n), openCell n j := by
    rw [Topology.CWComplex.iUnion_openCell_eq_complex]
    exact mem_univ y
  obtain ⟨n, j, hyj⟩ := mem_iUnion₂.mp hy
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · rcases Nat.lt_or_ge n 1 with hn1 | hn1
    · obtain rfl : n = 0 := by omega
      by_cases hfr : ∃ k : cell (univ : Set X) 1, y ∈ cellFrontier 1 k
      · obtain ⟨k, u, hu, rfl⟩ := hfr
        have hub : u ∈ closedBall (0 : Fin 1 → ℝ) 1 := sphere_subset_closedBall hu
        have hpre : map 1 k ⁻¹' U ∈ 𝓝[ball 0 1] u :=
          nhdsWithin_mono _ ball_subset_closedBall
            (((continuousOn 1 k) u hub).preimage_mem_nhdsWithin (hU.mem_nhds hyU))
        have hne : (𝓝[ball (0 : Fin 1 → ℝ) 1] u).NeBot := by
          rw [← mem_closure_iff_nhdsWithin_neBot, closure_ball _ one_ne_zero]
          exact hub
        obtain ⟨t, htU, htb⟩ := Filter.nonempty_of_mem (inter_mem hpre self_mem_nhdsWithin)
        exact inter_iInter_nonempty_of_openCell h hfo hfd hU k
          ⟨map 1 k t, htU, mem_image_of_mem _ htb⟩
      · push Not at hfr
        have hyo : IsOpen ({y} : Set X) := by
          rw [← isClosed_compl_iff]
          refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
            (subset_univ _) fun m hm k ↦ Or.inr ?_
          rcases Nat.lt_or_ge m 2 with hm2 | hm2
          · obtain rfl : m = 1 := by omega
            have hyk : y ∉ closedCell 1 k := by
              rw [← cellFrontier_union_openCell_eq_closedCell]
              rintro (hf | ho)
              · exact hfr k hf
              · exact (disjoint_openCell_of_ne (by simp)).le_bot ⟨hyj, ho⟩
            rw [inter_eq_right.mpr (subset_compl_singleton_iff.mpr hyk)]
            exact isClosed_closedCell
          · exact ((h m hm2).false k).elim
        refine ⟨y, hyU, mem_iInter.mpr fun m ↦ ?_⟩
        obtain ⟨z, hz, hzf⟩ := (hfd m).inter_open_nonempty _ hyo ⟨y, rfl⟩
        rw [mem_singleton_iff.mp hz] at hzf
        exact hzf
    · obtain rfl : n = 1 := by omega
      exact inter_iInter_nonempty_of_openCell h hfo hfd hU j ⟨y, hyU, hyj⟩
  · exact ((h n hn2).false j).elim

end TopologyByExample.CWDispersion

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CWEulerProduct
section _Consolidated_009

/-!
# The Euler characteristic of a product with a compact CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes

namespace EulerProduct


variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {K : Type} [Field K] {z : ℤ}

private def Good (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (K : Type) [Field K] (z : ℤ) :=
  ∃ a : ℤ, HasEulerOver K X a ∧ HasEulerOver K (X × Y) (a * z)

private theorem equiv (f : ContinuousMap.HomotopyEquiv X Z) (h : Good Z Y K z) :
    Good X Y K z := by
  obtain ⟨a, ha, hp⟩ := h
  exact ⟨a, HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv K f) ha,
    HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv K (homotopyEquivProdRight f)) hp⟩

private theorem empty (X : Type) [TopologicalSpace X] [IsEmpty X] : Good X Y K z := by
  refine ⟨0, ?_, ?_⟩
  · simpa using HasEulerOver.of_discrete (K := K) (Z := X)
  · simpa using HasEulerOver.of_discrete (K := K) (Z := X × Y)

private theorem contractible (X : Type) [TopologicalSpace X] [ContractibleSpace X]
    (h : HasEulerOver K Y z) : Good X Y K z := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X Unit
  refine ⟨1, HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv K e) ?_, ?_⟩
  · simpa using HasEulerOver.of_discrete (K := K) (Z := Unit)
  · rw [one_mul]
    exact HasEulerOver.of_equiv
      (homotopyEquivSingularHomologyEquiv K (prodContractibleSndHomotopyEquiv X Y)) h

private theorem union {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hU : Good U Y K z) (hV : Good V Y K z) (hI : Good (U ∩ V : Set X) Y K z) :
    Good X Y K z := by
  obtain ⟨a, ha, hp⟩ := hU
  obtain ⟨b, hb, hq⟩ := hV
  obtain ⟨c, hh, hr⟩ := hI
  refine ⟨a + b - c, HasEulerOver.union hu hv hc ha hb hh, ?_⟩
  rw [sub_mul, add_mul]
  have hu' : IsOpen (U ×ˢ (univ : Set Y)) := hu.prod isOpen_univ
  have hv' : IsOpen (V ×ˢ (univ : Set Y)) := hv.prod isOpen_univ
  refine HasEulerOver.union hu' hv' ?_ (HasEulerOver.of_homeomorph (prodSetUnivHomeomorph U) hp)
    (HasEulerOver.of_homeomorph (prodSetUnivHomeomorph V) hq) ?_
  · rw [← union_prod, hc, univ_prod_univ]
  · rw [prod_inter_prod, inter_self]
    exact HasEulerOver.of_homeomorph (prodSetUnivHomeomorph _) hr

private theorem sphere (h : HasEulerOver K Y z) (k : ℕ) : Good (EuclSphere k) Y K z := by
  induction k with
  | zero =>
    apply equiv euclSphereZeroHomeomorphBool.toHomotopyEquiv
    let U := ({false} : Set Bool)
    let V := ({true} : Set Bool)
    have : IsEmpty ↥(U ∩ V) := ⟨fun x ↦ Bool.false_ne_true
      (Eq.trans (Eq.symm (show x.val = false from x.property.1)) x.property.2)⟩
    refine union (isOpen_discrete U) (isOpen_discrete V) ?_ (contractible _ h)
      (contractible _ h) (empty _)
    exact eq_univ_of_forall fun b ↦ by cases b <;> simp [U, V]
  | succ n ih =>
    have := euclSphereLower_contractible n
    have := euclSphereUpper_contractible n
    exact union (isOpen_euclSphereLower n) (isOpen_euclSphereUpper n)
      (euclSphereLower_union_upper n) (contractible _ h) (contractible _ h)
      (equiv (euclSphereInterHomotopyEquiv n) ih)

private theorem attach [T2Space X] {A : Set X} {d : ℕ} (ca : CellAttach X A d)
    (hA : Good A Y K z) (h : HasEulerOver K Y z) : Good X Y K z := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible (Aᶜ : Set X) h
  cases d with
  | zero =>
    have hu : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
    have : IsEmpty ↥(A ∩ Aᶜ : Set X) := ⟨fun t ↦ t.property.2 t.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (empty _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set X) := by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x = ca.center
      · subst x; exact Or.inr ca.center_mem_compl
      exact Or.inl hx
    refine union isClosed_singleton.isOpen_compl hv hc (equiv ca.puncturedHomotopyEquiv hA) hg ?_
    exact equiv ca.interHomeomorphPuncturedBall.toHomotopyEquiv
      (equiv (puncturedBallHomotopyEquivSphere k)
        (equiv (piSphereHomeomorphEuclSphere k).toHomotopyEquiv (sphere h k)))

private theorem finiteCW [hX : CWComplexSpace X] [CompactSpace X] (h : HasEulerOver K Y z) :
    Good X Y K z := by
  classical
  have : T2Space X := hX.t2
  obtain ⟨hCW⟩ := hX.cw
  let cw : CWComplex (Set.univ : Set X) := hCW
  have hc := cw_compact_finiteCells (X := X)
  rw [CWComplex.finite_iff_finite_cells] at hc
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let cells (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good (cells S) Y K z := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact empty _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hS
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      have hi := ih _ (Finset.erase_ssubset hcs) hclosed
      exact attach ca (equiv (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv hi) h
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, cw.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact equiv e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

end EulerProduct

/-- Multiplicativity of Euler characteristic when one factor is a compact CW complex. -/
theorem HasEulerOver.prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [CompactSpace X] {K : Type} [Field K] {a b : ℤ}
    (hx : HasEulerOver K X a) (hy : HasEulerOver K Y b) :
    HasEulerOver K (X × Y) (a * b) := by
  obtain ⟨c, hc, h⟩ := EulerProduct.finiteCW (X := X) hy
  rwa [hx.unique hc]


/-- Rational Euler zero agrees with vanishing of the stable alternating sum. -/
theorem HasEulerOver.zero_iff {X : Type*} [TopologicalSpace X] {z : ℤ} (h : HasEuler X z) :
    EulerCharacteristicZeroSpace X ↔ z = 0 := by
  constructor
  · intro he
    obtain ⟨N, hN, _, hs⟩ := he.out
    obtain ⟨n, hn, hval⟩ := ((Filter.eventually_ge_atTop N).and h.value).exists
    rw [← hval, ← hs]
    symm
    apply Finset.sum_subset (Finset.range_mono (show N ≤ n + 1 by omega))
    intro k _ hk
    have : Subsingleton (SingularHomology ℚ X k) := hN k (not_lt.mp (mt Finset.mem_range.mpr hk))
    simp [Module.finrank_zero_of_subsingleton]
  · rintro rfl
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp h.bounded
    obtain ⟨n, hn, he⟩ := ((Filter.eventually_ge_atTop m).and h.value).exists
    exact ⟨n + 1, fun k hk ↦ hm k (by omega), h.finite, he⟩

/-- A product of compact CW complexes has Euler characteristic zero if and only
if one of its factors does. -/
theorem prod_euler_iff (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X] [CompactSpace Y] :
    EulerCharacteristicZeroSpace (X × Y) ↔
      EulerCharacteristicZeroSpace X ∨ EulerCharacteristicZeroSpace Y := by
  obtain ⟨a, hx⟩ := cw_compact_hasEuler_all X
  obtain ⟨b, hy⟩ := cw_compact_hasEuler_all Y
  rw [((hx ℚ).prod (hy ℚ)).zero_iff, (hx ℚ).zero_iff, (hy ℚ).zero_iff, mul_eq_zero]

end TopologyByExample.CWComplexes

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CWLabelCover
section _Consolidated_010

/-!
# Displacement and local labels on a compact CW complex

Use a shrinking of a finite ball cover of bounded order. A Lebesgue number
allows a point to be labelled by a set containing a whole ball around it.
Thus the labels of any small cluster are among the sets containing its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem cover {d : ℕ} (hd : CoveringDimLe X d) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (m : ℕ) (b : Fin m → X) (v : X → Fin m) (r : ℝ), 0 < r ∧
      (∀ x y, dist x y < r → dist x (b (v y)) < δ) ∧
      ∀ x, (v '' ball x r).ncard ≤ d + 1 := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ ball x δ)
    (fun _ ↦ isOpen_ball) (fun x _ ↦ Set.mem_iUnion.mpr ⟨x, mem_ball_self hδ⟩)
  let b : Fin (Fintype.card s) → X := fun i ↦ (Fintype.equivFin s).symm i
  have hc : (⋃ i, ball (b i) δ) = Set.univ := by
    refine Set.eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hx⟩ := Set.mem_iUnion₂.mp (hs (Set.mem_univ x))
    exact Set.mem_iUnion.mpr ⟨Fintype.equivFin s ⟨y, hy⟩, by simpa [b] using hx⟩
  obtain ⟨V, hVo, hsub, hcov, hord⟩ := hd _ _ (fun _ ↦ isOpen_ball) hc
  obtain ⟨r, hr, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hVo hcov.ge
  choose v hv using fun y : X ↦ hball y (Set.mem_univ y)
  refine ⟨_, b, v, r, hr, fun x y h ↦ hsub _ (hv y h), fun x ↦ ?_⟩
  refine (Set.ncard_le_ncard ?_).trans (hord x)
  rintro _ ⟨y, hy, rfl⟩
  exact hv y (mem_ball_comm.mp hy)

private theorem displacement (f : C(X, X)) (hf : ∀ x, f x ≠ x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, r ≤ dist (f x) x := by
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨1, zero_lt_one, isEmptyElim⟩
  | inr h =>
    obtain ⟨x, _, hx⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty
      (f.continuous.dist continuous_id).continuousOn
    exact ⟨_, dist_pos.mpr (hf x), fun y ↦ hx (Set.mem_univ y)⟩

/-- A fixed-point-free map moves each point a uniformly positive distance. At any
scale `δ`, pick labels approximating the points to that scale, so that at most
`d + 1` labels occur in any sufficiently small ball, independently of `δ`. -/
theorem label_cover [CWComplexSpace X] (f : C(X, X)) (hf : ∀ x, f x ≠ x) :
    ∃ ε : ℝ, 0 < ε ∧ (∀ x, ε ≤ dist x (f x)) ∧ ∃ d : ℕ, ∀ δ : ℝ, 0 < δ →
      ∃ (m : ℕ) (b : Fin m → X) (v : X → Fin m) (r : ℝ), 0 < r ∧
        ∀ n : ℕ, ∀ w : Fin (n + 1) → Fin m, StrictMono w → ∀ y : X,
          (∀ i, ∃ z, dist z y < r ∧ v z = w i) → n ≤ d ∧ ∀ i, dist (b (w i)) y < δ := by
  obtain ⟨ε, hε, hmove⟩ := displacement f hf
  obtain ⟨d, hd⟩ := (cw_compact_finiteDimensional (X := X)).out
  refine ⟨ε, hε, fun x ↦ by rw [dist_comm]; exact hmove x, d, fun δ hδ ↦ ?_⟩
  obtain ⟨m, b, v, r, hr, hclose, hcount⟩ := cover hd hδ
  refine ⟨m, b, v, r, hr, fun n w hw y hy ↦ ⟨?_, fun i ↦ ?_⟩⟩
  · have hsub : Set.range w ⊆ v '' ball y r := by
      rintro _ ⟨i, rfl⟩
      exact hy i
    have hle := (Set.ncard_le_ncard hsub).trans (hcount y)
    simpa [Set.ncard_range_of_injective hw.injective] using hle
  · obtain ⟨z, hz, hv⟩ := hy i
    rw [← hv, dist_comm]
    exact hclose y z (by rwa [dist_comm])

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CWLocalContraction
section _Consolidated_011

/-!
# Uniform local contractibility of compact metrizable CW complexes

At an attaching point the radial deformation fixes the point at every time.
Compactness of the time interval gives a neighbourhood whose entire deformation
lies in any prescribed larger neighbourhood. Follow the deformation with a
local contraction in the previous subcomplex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def LocalContractionAt (x : X) : Prop :=
  ∀ U : Set X, U ∈ 𝓝 x → ∃ (V : Set X) (hVU : V ⊆ U),
    V ∈ 𝓝 x ∧ (ContinuousMap.inclusion hVU).Nullhomotopic

private lemma contraction_embedding {f : X → Y} (hf : IsOpenEmbedding f)
    {x : X} (h : LocalContractionAt x) : LocalContractionAt (f x) := by
  intro U hu
  obtain ⟨V, hVU, hv, hc⟩ := h (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hu)
  have hsub : f '' V ⊆ U := image_subset_iff.mpr hVU
  refine ⟨f '' V, hsub, ?_, ?_⟩
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
    exact Filter.mem_of_superset ((hf.isOpenMap W ho).mem_nhds (mem_image_of_mem _ hx))
      (image_mono hw)
  · let e := hf.toIsEmbedding.homeomorphImage V
    let g : C((f ⁻¹' U : Set X), U) :=
      ⟨fun a ↦ ⟨f a.val, a.property⟩, (hf.continuous.comp continuous_subtypeVal).subtype_mk _⟩
    have heq : ContinuousMap.inclusion hsub =
        g.comp ((ContinuousMap.inclusion hVU).comp e.symm.toContinuousMap) := by
      apply ContinuousMap.ext
      intro a
      exact Subtype.ext (congrArg (fun y : f '' V ↦ y.val) (e.apply_symm_apply a).symm)
    rw [heq]
    exact (hc.comp_left _).comp_right _

private lemma contraction_equiv (e : X ≃ₜ Y) (h : LocallyContractibleSpace Y) :
    LocallyContractibleSpace X := by
  intro x
  simpa only [LocalContractionAt, e.symm_apply_apply] using
    (contraction_embedding e.symm.isOpenEmbedding (x := e x) (h (e x)))

private lemma contraction_fixed {f : C(X, Y)} {r : C(Y, X)}
    (H : C(I × Y, Y)) (h0 : ∀ y, H (0, y) = y) (h1 : ∀ y, H (1, y) = f (r y))
    (x : X) (hr : r (f x) = x) (hfix : ∀ t, H (t, f x) = f x)
    (h : LocalContractionAt x) : LocalContractionAt (f x) := by
  intro U hu
  obtain ⟨W, hw, hn, hc⟩ := h (f ⁻¹' U) (f.continuous.continuousAt.preimage_mem_nhds hu)
  have ht : univ ×ˢ {f x} ⊆ H ⁻¹' interior U := by
    rintro ⟨t, y⟩ ⟨_, hy⟩
    change y = f x at hy
    change H (t, y) ∈ interior U
    rw [hy, hfix]
    exact mem_interior_iff_mem_nhds.mpr hu
  obtain ⟨T, V, _, ho, hT, hV, hTV⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (isOpen_interior.preimage H.continuous) ht
  let S := V ∩ r ⁻¹' W
  have hs : S ∈ 𝓝 (f x) := Filter.inter_mem (ho.mem_nhds (hV rfl))
    (r.continuous.continuousAt.preimage_mem_nhds (hr.symm ▸ hn))
  have hH (t : I) (y : S) : H (t, y) ∈ U :=
    interior_subset (hTV (a := (t, y.val)) ⟨hT (mem_univ _), y.property.1⟩)
  have hsub : S ⊆ U := fun y hy ↦ h0 y ▸ hH 0 ⟨y, hy⟩
  let a : C(S, W) :=
    ⟨fun y ↦ ⟨r y.val, y.property.2⟩, (r.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let b : C((f ⁻¹' U : Set X), U) :=
    ⟨fun y ↦ ⟨f y.val, y.property⟩, (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨z, hz⟩ := (hc.comp_left a).comp_right b
  refine ⟨S, hsub, hs, z, ContinuousMap.Homotopic.trans ?_ hz⟩
  exact ⟨{
    toFun := fun p ↦ ⟨H (p.1, p.2.val), hH p.1 p.2⟩
    continuous_toFun := (H.continuous.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (h0 y.val)
    map_one_left := fun y ↦ Subtype.ext (h1 y.val) }⟩

private lemma attach_local [T2Space Y] {A : Set Y} {n : ℕ} (ca : CellAttach Y A n)
    (h : LocallyContractibleSpace A) : LocallyContractibleSpace Y := by
  intro y
  by_cases hy : y ∈ A
  · cases n with
    | zero =>
      have hA : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
      exact contraction_embedding hA.isOpenEmbedding_subtypeVal (x := ⟨y, hy⟩) (h _)
    | succ k =>
      let P : Set Y := {ca.center}ᶜ
      have hp : A ⊆ P := fun _ ha he ↦ ca.center_mem_compl (he ▸ ha)
      obtain ⟨H, h0, h1, hfix⟩ := ca.puncturedStrongDeformationRetract
      let r : C(P, A) := ⟨fun u ↦ ⟨(H (1, u)).val, h1 u⟩,
        (continuous_subtypeVal.comp (H.continuous.comp
          (continuous_const.prodMk continuous_id))).subtype_mk _⟩
      let a : A := ⟨y, hy⟩
      let p := ContinuousMap.inclusion hp a
      exact contraction_embedding isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
        (x := p) (contraction_fixed (f := ContinuousMap.inclusion hp) (r := r)
          H h0 (fun _ ↦ rfl) a (Subtype.ext (congrArg (fun u : P ↦ u.val) (hfix 1 p hy)))
          (fun t ↦ hfix t p hy) (h _))
  · have : StronglyLocallyContractibleSpace (Fin n → ℝ) :=
      .of_bases (fun x ↦ Metric.nhds_basis_ball (x := x))
        fun x _ hr ↦ (convex_ball x _).contractibleSpace ⟨x, Metric.mem_ball_self hr⟩
    have := (Metric.isOpen_ball (x := (0 : Fin n → ℝ)) (ε := 1)).stronglyLocallyContractibleSpace
    have hh := contraction_equiv ca.eBall.symm
      StronglyLocallyContractibleSpace.locallyContractible
    exact contraction_embedding ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal
      (x := ⟨y, hy⟩) (hh _)

/-- Every compact CW complex is locally contractible. -/
theorem cw_compact_locallyContractible [h : CWComplexSpace X] [CompactSpace X] :
    LocallyContractibleSpace X := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) :=
    CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  have aux : ∀ S : Finset (Σ n, cw.cell n), IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      LocallyContractibleSpace (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      by_cases hn : S.Nonempty
      · obtain ⟨c, hc, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hS
        have hsub : (⋃ i ∈ S.erase c, cwOpenCell i.1 i.2) ⊆ (⋃ i ∈ S, cwOpenCell i.1 i.2) :=
          iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase hi) hx
        exact attach_local ca (contraction_equiv
          (subcomplexSubtypeHomeomorph hsub) (ih _ (Finset.erase_ssubset hc) hc'))
      · rintro ⟨y, hy⟩
        simp [Finset.not_nonempty_iff_eq_empty.mp hn] at hy
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, cw.cell n)), cwOpenCell c.1 c.2) = univ := by
    ext x
    simp only [Finset.mem_univ, iUnion_true, mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by
      exact (show (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ from
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi⟩
  have hs := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at hs
  exact contraction_equiv (Homeomorph.Set.univ X).symm hs


/-- In a compact metrizable CW complex, sufficiently small balls contract
inside the prescribed larger balls about the same centres. -/
theorem uniform_local_contraction {Z : Type*} [MetricSpace Z] [CompactSpace Z]
    [CWComplexSpace Z] {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : Z, ∃ h : Metric.ball x δ ⊆ Metric.ball x ε,
      (ContinuousMap.inclusion h).Nullhomotopic := by
  have hp := half_pos hε
  choose V hs hv hc using fun y : Z ↦ cw_compact_locallyContractible y _
    (Metric.ball_mem_nhds y hp)
  have hcov : univ ⊆ ⋃ y : Z, interior (V y) :=
    fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hv y)⟩
  obtain ⟨δ, hδ, HD⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun _ ↦ isOpen_interior) hcov
  refine ⟨δ, hδ, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := HD x (mem_univ _)
  have hxy := Metric.mem_ball.mp (hs y (interior_subset (hy (Metric.mem_ball_self hδ))))
  have ha : Metric.ball x δ ⊆ V y := hy.trans interior_subset
  have hb : Metric.ball y (ε / 2) ⊆ Metric.ball x ε := by
    intro z hz
    rw [Metric.mem_ball] at hz ⊢
    linarith [dist_triangle z y x, dist_comm y x]
  exact ⟨ha.trans ((hs y).trans hb), ((hc y).comp_left (ContinuousMap.inclusion ha)).comp_right
    (ContinuousMap.inclusion hb)⟩

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CWLocalCycles
section _Consolidated_012

/-!
# Augmented rational cycles and control of their support

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

/-- A cycle in the augmented singular chain complex over the rationals. -/
def IsCycle {X : Type*} [TopologicalSpace X] : ∀ n, ConcreteChain ℚ X n → Prop
  | 0, z => (Finsupp.lsum ℚ (fun _ ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ)) z : ℚ) = 0
  | n + 1, z => concreteBoundary ℚ X n z = 0

/-- Every simplex appearing with nonzero coefficient lies in the indicated open ball. -/
def Near {X : Type*} [MetricSpace X] {n : ℕ} (x : X) (r : ℝ) (z : ConcreteChain ℚ X n) : Prop :=
  ∀ s ∈ z.support, ∀ t, dist (s t) x < r

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CWNormal
section _Consolidated_013

/-!
# Paracompactness of CW-complexes

For a neighbourhood assignment we construct a family of functions subordinate to it.
Each closed cell meets only finitely many nonzero coordinates. We extend across
a cell by Tietze's theorem, using compactness to retain finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CWComplexes

namespace Refinement

variable {X : Type*} [TopologicalSpace X]
  {U : X → Set X} {f g : X → X → ℝ} {s t : Set X}

private def active (f : X → X → ℝ) (s : Set X) := {a | ∃ x ∈ s, f a x ≠ 0}

private structure Good (U : X → Set X) (f : X → X → ℝ) (s : Set X) : Prop where
  cont : ∀ a, ContinuousOn (f a) s
  sub : ∀ a x, x ∈ s → x ∉ U a → f a x = 0
  cover : ∀ x ∈ s, ∃ a, 1 < f a x
  fin : (active f s).Finite

private theorem Good.mono (h : Good U f s) (ht : t ⊆ s) : Good U f t :=
  ⟨fun a ↦ (h.cont a).mono ht, fun a x hx ↦ h.sub a x (ht hx),
    fun x hx ↦ h.cover x (ht hx),
    h.fin.subset fun _ ⟨x,hx,he⟩ ↦ ⟨x,ht hx,he⟩⟩

private theorem Good.congr (h : Good U f s) (he : ∀ a, EqOn (g a) (f a) s) :
    Good U g s := by
  refine ⟨fun a ↦ (h.cont a).congr (he a), fun a x hx hU ↦ (he a hx).trans (h.sub a x hx hU),
    fun x hx ↦ ?_, h.fin.subset ?_⟩
  · obtain ⟨a,ha⟩ := h.cover x hx
    exact ⟨a, (he a hx).symm ▸ ha⟩
  · rintro a ⟨x,hx,hne⟩
    exact ⟨x,hx,fun e ↦ hne ((he a hx).trans e)⟩

private theorem Good.union (hs : Good U f s) (ht : Good U f t)
    (hcs : IsClosed s) (hct : IsClosed t) : Good U f (s ∪ t) := by
  refine ⟨fun a ↦ (hs.cont a).union_of_isClosed (ht.cont a) hcs hct,
    fun a x hx ↦ hx.elim (hs.sub a x) (ht.sub a x),
    fun x hx ↦ hx.elim (hs.cover x) (ht.cover x), (hs.fin.union ht.fin).subset ?_⟩
  rintro a ⟨x,hx,he⟩
  exact hx.elim (fun h ↦ Or.inl ⟨x,h,he⟩) (fun h ↦ Or.inr ⟨x,h,he⟩)

private theorem Good.biUnion {ι : Type*} {A : Set ι} {S : ι → Set X}
    (ha : A.Finite) (hc : ∀ i ∈ A, IsClosed (S i))
    (hg : ∀ i ∈ A, Good U f (S i)) : Good U f (⋃ i ∈ A, S i) := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty]
    exact ⟨fun _ ↦ continuousOn_empty _, by simp, by simp, by simp [active]⟩
  | @insert i A _ hf ih =>
    rw [biUnion_insert]
    exact (hg i (mem_insert _ _)).union
      (ih (fun j hj ↦ hc j (mem_insert_of_mem _ hj))
        (fun j hj ↦ hg j (mem_insert_of_mem _ hj))) (hc i (mem_insert _ _))
      (hf.isClosed_biUnion fun j hj ↦ hc j (mem_insert_of_mem _ hj))

variable [T2Space X]

private theorem extend_real (ht : IsCompact t) (hs : IsClosed s) {u : X → ℝ}
    (hu : ContinuousOn u s) : ∃ v : X → ℝ, ContinuousOn v t ∧ EqOn v u (t ∩ s) := by
  classical
  have : CompactSpace t := isCompact_iff_compactSpace.mp ht
  let A := (Subtype.val : t → X) ⁻¹' s
  have hc : IsClosed A := hs.preimage continuous_subtypeVal
  let w : ContinuousMap A ℝ := ⟨fun x ↦ u x.val.val, hu.comp_continuous
    (continuous_subtypeVal.comp continuous_subtypeVal) (fun x ↦ x.property)⟩
  obtain ⟨v,hv⟩ := ContinuousMap.exists_restrict_eq hc w
  let g (x : X) := if h : x ∈ t then v ⟨x,h⟩ else 0
  have hg (x : t) : g x.val = v x := dite_eq_left x.property
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr
    (v.continuous.congr fun x ↦ (hg x).symm), ?_⟩
  intro x hx
  exact (hg ⟨x,hx.1⟩).trans (DFunLike.congr_fun hv (⟨⟨x,hx.1⟩,hx.2⟩ : A))

private theorem extend_coordinate (ht : IsCompact t) (hs : IsClosed s)
    (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) (h : Good U f s) (a : X) :
    ∃ v : X → ℝ, ContinuousOn v t ∧ EqOn v (f a) (s ∩ t) ∧
      (∀ x ∈ t, x ∉ U a → v x = 0) ∧ (a ∈ t → a ∉ s → 1 < v a) := by
  classical
  let u (x : X) := if x ∈ s then f a x else if x = a then (2 : ℝ) else 0
  have hu : EqOn u (f a) s := fun _ hx ↦ ite_eq_left hx
  have hz : EqOn u (fun _ ↦ 0) (U a)ᶜ := by
    intro x hx
    have hn : x ≠ a := fun e ↦ hx (e.symm ▸ ha a)
    unfold u
    split
    · exact h.sub a x (by assumption) hx
    · rfl
  obtain ⟨v,hv,he⟩ := extend_real ht ((hs.union (ho a).isClosed_compl).union
    (isClosed_singleton (x := a))) ((((h.cont a).congr hu).union_of_isClosed
      (continuousOn_const.congr hz) hs (ho a).isClosed_compl).union_of_isClosed
        (continuousOn_singleton _ _) (hs.union (ho a).isClosed_compl) isClosed_singleton)
  refine ⟨v,hv,fun x hx ↦ (he ⟨hx.2,Or.inl (Or.inl hx.1)⟩).trans (hu hx.1),
    fun x hx hn ↦ (he ⟨hx,Or.inl (Or.inr hn)⟩).trans (hz hn), fun hx hn ↦ ?_⟩
  rw [he (show a ∈ _ from ⟨hx,Or.inr rfl⟩)]
  simp [u, hn]

private theorem extend_good (ht : IsCompact t) (hs : IsClosed s)
    (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) (h : Good U f s) :
    ∃ g, Good U g t ∧ ∀ a, EqOn (g a) (f a) (s ∩ t) := by
  classical
  choose v hv he hz hg using extend_coordinate ht hs ho ha h
  have : CompactSpace t := isCompact_iff_compactSpace.mp ht
  let V (a : X) := {x : t | 1 < v a x.val}
  have hvo (a : X) : IsOpen (V a) :=
    isOpen_lt continuous_const (hv a).domRestrict
  have hcov : univ ⊆ ⋃ a, V a := by
    intro x _
    by_cases hx : x.val ∈ s
    · obtain ⟨a,hax⟩ := h.cover x.val hx
      refine mem_iUnion.mpr ⟨a, ?_⟩
      change 1 < v a x.val
      rwa [he a ⟨hx,x.property⟩]
    exact mem_iUnion.mpr ⟨x.val, hg _ x.property hx⟩
  obtain ⟨F,hF⟩ := isCompact_univ.elim_finite_subcover V hvo hcov
  let A := (F : Set X) ∪ active f s
  let g (a : X) := if a ∈ A then v a else fun _ ↦ 0
  refine ⟨g, ⟨fun a ↦ ?_, fun a x hx hn ↦ ?_, fun x hx ↦ ?_,
    (F.finite_toSet.union h.fin).subset ?_⟩, fun a x hx ↦ ?_⟩
  · unfold g
    split
    · exact hv a
    · exact continuousOn_const
  · unfold g
    split
    · exact hz a x hx hn
    · rfl
  · obtain ⟨a,ha,hv'⟩ := mem_iUnion₂.mp (hF (mem_univ (⟨x,hx⟩ : t)))
    exact ⟨a, by unfold g; rw [ite_eq_left (show a ∈ A from Or.inl ha)]; exact hv'⟩
  · rintro a ⟨x,_,hne⟩
    by_contra hna
    exact hne (by unfold g; rw [ite_eq_right (show a ∉ A from hna)])
  · unfold g
    split
    · exact he a hx
    next hn => exact (not_ne_iff.mp fun hne ↦ hn (Or.inr ⟨x,hx.1,hne⟩)).symm

variable [cw : Topology.CWComplex (univ : Set X)]

private def Stage (U : X → Set X) (f : X → X → ℝ) (n : ℕ) : Prop :=
  ∀ m < n, ∀ j : cw.cell m, Good U f (cwClosedCell m j)

private abbrev boundary (n : ℕ) (i : cw.cell n) :=
  Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i

private theorem Stage.boundary_good {n : ℕ} (hf : Stage U f n) (i : cw.cell n) :
    Good U f (boundary n i) := by
  obtain ⟨I,hI⟩ := Topology.CWComplex.cellFrontier_subset_finite_closedCell
    (C := (univ : Set X)) n i
  have hg : Good U f (⋃ m ∈ Iio n, ⋃ j ∈ (I m : Set (cw.cell m)), cwClosedCell m j) :=
    Good.biUnion (finite_Iio n) (fun m _ ↦ (I m).finite_toSet.isClosed_biUnion
      fun j _ ↦ Topology.CWComplex.isClosed_closedCell)
        (fun m hm ↦ Good.biUnion (I m).finite_toSet
          (fun j _ ↦ Topology.CWComplex.isClosed_closedCell) (fun j _ ↦ hf m hm j))
  exact hg.mono hI

private theorem Stage.step {n : ℕ} (hf : Stage U f n)
    (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) :
    ∃ g, Stage U g (n+1) ∧ ∀ m < n, ∀ j : cw.cell m, ∀ a,
      EqOn (g a) (f a) (cwClosedCell m j) := by
  classical
  choose v hv he using fun i : cw.cell n ↦ extend_good (t := cwClosedCell n i)
    Topology.CWComplex.isCompact_closedCell Topology.CWComplex.isClosed_cellFrontier
      ho ha (hf.boundary_good i)
  let g (a x : X) := if e : ∃ i : cw.cell n, x ∈ cwOpenCell n i then v e.choose a x else f a x
  have hfix {s : Set X} (hs : ∀ i : cw.cell n, Disjoint s (cwOpenCell n i)) (a : X) :
      EqOn (g a) (f a) s := by
    intro x hx
    exact dite_eq_right fun ⟨i,hi⟩ ↦ disjoint_left.mp (hs i) hx hi
  have hlow (m) (hm : m < n) (j : cw.cell m) (a : X) :
      EqOn (g a) (f a) (cwClosedCell m j) :=
    hfix (fun i ↦ (Topology.CWComplex.disjoint_skeleton_openCell (C := (univ : Set X))
      (j := i) (show (m : ℕ∞) < n by exact_mod_cast hm)).mono_left
        (Topology.CWComplex.closedCell_subset_skeleton (C := (univ : Set X)) m j)) a
  refine ⟨g, ?_, hlow⟩
  intro m hm i
  rcases (Nat.le_of_lt_succ hm).eq_or_lt with rfl | hlt
  · apply (hv i).congr
    intro a x hx
    have hcell : cwClosedCell m i = boundary m i ∪ cwOpenCell m i :=
      (Topology.CWComplex.cellFrontier_union_openCell_eq_closedCell
        (C := (univ : Set X)) m i).symm
    rcases (show x ∈ boundary m i ∪ cwOpenCell m i by rwa [← hcell]) with hb | hi
    · refine Eq.trans (hfix (s := boundary m i) ?_ a hb) (he i a ⟨hb,hx⟩).symm
      intro j
      exact (Topology.CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X))
        (j := j) (show (m : ℕ∞) ≤ m from le_rfl)).mono_left
          (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) m i)
    · have e : ∃ i : cw.cell m, x ∈ cwOpenCell m i := ⟨i,hi⟩
      have heq : e.choose = i := by
        by_contra hne
        exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨m,e.choose⟩)
          (mem_univ ⟨m,i⟩) (by simpa using hne)) e.choose_spec hi
      unfold g
      rw [dite_eq_left e, heq]
  · exact (hf m hlt i).congr (hlow m hlt i)

omit [T2Space X] in
private theorem cell_cover (x : X) : ∃ m, ∃ j : cw.cell m, x ∈ cwClosedCell m j :=
  mem_iUnion₂.mp (show x ∈ ⋃ m, ⋃ j : cw.cell m, cwClosedCell m j from
    (show (⋃ m, ⋃ j : cw.cell m, cwClosedCell m j) = univ from cw.union').symm ▸ mem_univ x)

private theorem exists_good (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) :
    ∃ f, ∀ m, ∀ j : cw.cell m, Good U f (cwClosedCell m j) := by
  classical
  let F : ∀ n : ℕ, {f : X → X → ℝ // Stage U f n} := Nat.rec
    ⟨fun _ _ ↦ 0, fun m hm ↦ (Nat.not_lt_zero m hm).elim⟩
    (fun _ s ↦ ⟨(s.property.step ho ha).choose, (s.property.step ho ha).choose_spec.1⟩)
  have hstable (m) (j : cw.cell m) (a : X) {k} (hk : m+1 ≤ k) :
      EqOn ((F k).val a) ((F (m+1)).val a) (cwClosedCell m j) := by
    induction k, hk using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ k hk ih => exact (((F k).property.step ho ha).choose_spec.2 m hk j a).trans ih
  choose dim cell hc using cell_cover (X := X)
  refine ⟨fun a x ↦ (F (dim x + 1)).val a x, fun m j ↦
    ((F (m+1)).property m m.lt_succ_self j).congr ?_⟩
  intro a x hx
  exact (hstable (dim x) (cell x) a (le_max_left _ (m+1)) (hc x)).symm.trans
    (hstable m j a (le_max_right _ _) hx)

private theorem closed_union (hf : ∀ m, ∀ j : cw.cell m, Good U f (cwClosedCell m j))
    (I : Set X) : IsClosed (⋃ a ∈ I, {x | 1 ≤ f a x}) := by
  refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
  let C := cwClosedCell m j
  have he : (⋃ a ∈ I, {x | 1 ≤ f a x}) ∩ C =
      ⋃ a ∈ I ∩ active f C, (C ∩ f a ⁻¹' Ici 1) := by
    ext x
    constructor
    · rintro ⟨hx,hc⟩
      obtain ⟨a,ha,hax⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨a,⟨ha,x,hc,(lt_of_lt_of_le zero_lt_one hax).ne'⟩,hc,hax⟩
    · intro hx
      obtain ⟨a,ha,hc,hax⟩ := mem_iUnion₂.mp hx
      exact ⟨mem_iUnion₂.mpr ⟨a,ha.1,hax⟩,hc⟩
  change IsClosed (_ ∩ C)
  rw [he]
  exact ((hf m j).fin.inter_of_right I).isClosed_biUnion fun a _ ↦
    ((hf m j).cont a).preimage_isClosed_of_isClosed Topology.CWComplex.isClosed_closedCell
      isClosed_Ici

end Refinement

open Refinement

variable {X : Type*} [TopologicalSpace X]

/-- Every CW-complex is paracompact. -/
theorem cw_paracompact [h : CWComplexSpace X] : ParacompactSpace X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  constructor
  intro α S ho hcov
  choose idx hidx using iUnion_eq_univ_iff.mp hcov
  obtain ⟨f,hf⟩ := exists_good (fun a ↦ ho (idx a)) hidx
  let V (a : X) := {x | 1 < f a x}
  refine ⟨X, V, fun a ↦ ?_, iUnion_eq_univ_iff.mpr ?_, fun x ↦ ?_,
    fun a ↦ ⟨idx a, ?_⟩⟩
  · rw [cw_isOpen_iff_preimage_closedBall]
    intro n i
    exact isOpen_lt continuous_const (((hf n i).cont a).comp_continuous
      (cw.continuousOn n i).domRestrict fun x ↦ ⟨x.val,x.property,rfl⟩)
  · intro x
    obtain ⟨m,j,hx⟩ := cell_cover x
    exact (hf m j).cover x hx
  · obtain ⟨m,j,hx⟩ := cell_cover x
    let A := active f (cwClosedCell m j)
    refine ⟨_, (closed_union hf Aᶜ).isOpen_compl.mem_nhds ?_, (hf m j).fin.subset ?_⟩
    · intro hmem
      obtain ⟨a,ha,hax⟩ := mem_iUnion₂.mp hmem
      exact ha ⟨x,hx,(lt_of_lt_of_le zero_lt_one hax).ne'⟩
    · rintro a ⟨y,hy,hny⟩
      by_contra hn
      exact hny (mem_iUnion₂.mpr ⟨a,hn,le_of_lt (show 1 < f a y from hy)⟩)
  · intro x hx
    obtain ⟨m,j,hc⟩ := cell_cover x
    by_contra hn
    exact (lt_trans zero_lt_one (show 1 < f a x from hx)).ne' ((hf m j).sub a x hc hn)

private theorem sigmaCompact_cell [cw : Topology.CWComplex (univ : Set X)]
    {U : Set X} (hu : IsOpen U) (c : Σ n, cw.cell n) :
    IsSigmaCompact (cwOpenCell c.1 c.2 ∩ U) := by
  let g := cw.map c.1 c.2
  let B := Metric.ball (0 : Fin c.1 → ℝ) 1
  have hc : ContinuousOn g B := (cw.continuousOn _ _).mono Metric.ball_subset_closedBall
  have ho := hc.isOpen_inter_preimage Metric.isOpen_ball hu
  have : LocallyCompactSpace (B ∩ g ⁻¹' U : Set (Fin c.1 → ℝ)) :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have hs : IsSigmaCompact (B ∩ g ⁻¹' U) := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  have him := hs.image_of_continuousOn (hc.mono inter_subset_left)
  rw [image_inter_preimage] at him
  exact him

/-- Every CW-complex is perfectly normal. -/
theorem cw_perfectlyNormal [h : CWComplexSpace X] : PerfectlyNormalSpace X := by
  classical
  have : T2Space X := h.t2
  have : ParacompactSpace X := cw_paracompact
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  refine ⟨fun S hs ↦ ?_⟩
  choose K hK hcov using sigmaCompact_cell hs.isOpen_compl
  let D (k : ℕ) := ⋃ c, K c k
  have hsub (c : Σ n, cw.cell n) (k) : K c k ⊆ cwOpenCell c.1 c.2 ∩ Sᶜ :=
    (subset_iUnion (K c) k).trans (hcov c).subset
  have hcl (k) : IsClosed (D k) := by
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ Or.inl ?_
    have he : D k ∩ cwOpenCell n i = K ⟨n,i⟩ k := by
      apply Subset.antisymm
      · rintro x ⟨hx,hi⟩
        obtain ⟨c,hc⟩ := mem_iUnion.mp hx
        have heq : c = ⟨n,i⟩ := by
          by_contra hne
          exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ c)
            (mem_univ (⟨n,i⟩ : Σ k, cw.cell k)) hne)
            (hsub c k hc).1 hi
        exact heq ▸ hc
      · exact fun _ hx ↦ ⟨mem_iUnion.mpr ⟨⟨n,i⟩,hx⟩,(hsub ⟨n,i⟩ k hx).1⟩
    rw [he]
    exact (hK _ _).isClosed
  have heq : (⋃ k, D k) = Sᶜ := by
    unfold D
    rw [iUnion_comm]
    simp_rw [hcov]
    rw [← iUnion_inter, iUnion_sigma]
    have he : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    rw [he, univ_inter]
  exact isGδ_iff_eq_iInter_nat.mpr ⟨fun k ↦ (D k)ᶜ, fun k ↦ (hcl k).isOpen_compl,
    by rw [← compl_iUnion, heq, compl_compl]⟩

end TopologyByExample.CWComplexes

namespace TopologyByExample

/-- Paracompactness is hereditary in a perfectly normal space. -/
theorem hereditarilyParacompact_of_paracompact_perfectlyNormal {X : Type*}
    [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun α U ho hc ↦ ?_⟩⟩
  choose V hVo hVe using fun i ↦ isOpen_induced_iff.mp (ho i)
  obtain ⟨G,hGo,hGe⟩ :=
    (PerfectlyNormalSpace.closed_gdelta (isOpen_iUnion hVo).isClosed_compl).eq_iInter_nat
  let F (n) := (G n)ᶜ
  have hF : (⋃ n, F n) = ⋃ i, V i := by
    unfold F
    rw [← compl_iInter, ← hGe, compl_compl]
  choose W hWo hWc hWf hWs using fun n ↦ precise_refinement_set (hGo n).isClosed_compl V
    hVo ((subset_iUnion F n).trans hF.subset)
  choose A hAo hAF hAW using fun n ↦ normal_exists_closure_subset (hGo n).isClosed_compl
    (isOpen_iUnion (hWo n)) (hWc n)
  let D (n : ℕ) := ⋃ k ∈ Iio n, closure (A k)
  let B (p : ℕ × α) := (Subtype.val : S → X) ⁻¹' (W p.1 p.2 \ D p.1)
  have hmem (x : S) : x.val ∈ ⋃ n, F n := by
    rw [hF]
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hc x
    exact mem_iUnion.mpr ⟨i, show x ∈ (Subtype.val : S → X) ⁻¹' V i by rwa [hVe]⟩
  refine ⟨ℕ × α,B,fun p ↦ ?_,iUnion_eq_univ_iff.mpr ?_,fun x ↦ ?_,
    fun p ↦ ⟨p.2, ?_⟩⟩
  · exact ((hWo _ _).sdiff ((finite_Iio p.1).isClosed_biUnion
      fun k _ ↦ isClosed_closure (s := A k))).preimage continuous_subtypeVal
  · intro x
    have he : ∃ n, x.val ∈ ⋃ i, W n i := by
      obtain ⟨n,hn⟩ := mem_iUnion.mp (hmem x)
      exact ⟨n,hWc n hn⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (Nat.find_spec he)
    refine ⟨⟨Nat.find he,i⟩,hi,?_⟩
    intro hd
    obtain ⟨k,hk,hx⟩ := mem_iUnion₂.mp hd
    exact Nat.find_min he hk (hAW k hx)
  · obtain ⟨n,hn⟩ := mem_iUnion.mp (hmem x)
    choose T hT hf using fun m ↦ hWf m x.val
    have ht : A n ∩ (⋂ m ∈ Iic n, T m) ∈ 𝓝 x.val := inter_mem
      ((hAo n).mem_nhds (hAF n hn)) ((biInter_mem (finite_Iic n)).mpr fun m _ ↦ hT m)
    refine ⟨_, continuous_subtypeVal.continuousAt ht, ((finite_Iic n).biUnion
      (fun m _ ↦ (hf m).image (Prod.mk m))).subset ?_⟩
    rintro ⟨m,i⟩ ⟨y,⟨hy,hny⟩,hay,hty⟩
    have hmn : m ≤ n := le_of_not_gt fun hnm ↦ hny
      (mem_iUnion₂.mpr ⟨n,hnm,subset_closure hay⟩)
    exact mem_iUnion₂.mpr ⟨m,hmn,i,⟨y.val,hy,mem_iInter₂.mp hty m hmn⟩,rfl⟩
  · rw [← hVe]
    exact fun _ hx ↦ hWs _ _ hx.1

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CWOpenContraction
section _Consolidated_014

/-!
# Open contractible neighbourhoods in arbitrary CW complexes

In the cell of the basepoint use a small ball. In higher dimensions attach radial
collars whose outward segments lie in the supplied neighbourhood. Deform each collar
during a time window reserved for its dimension and then follow the previously
constructed contraction. The weak topology applies to maps into the path space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Set Topology Metric NormedSpace
open scoped unitInterval

namespace TopologyByExample.CWOpenContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

@[ext] private structure Route (X : Type*) where
  active : Prop
  walk : I → X

private def test (P : X → Route X) (W : Set C(I, X)) : Set X :=
  {y | (P y).active ∧ ∃ p ∈ W, ⇑p = (P y).walk}

private structure Good (P : X → Route X) (K : Set X) : Prop where
  path : ∀ y ∈ K, (P y).active → Continuous (P y).walk
  closed : ∀ W : Set C(I, X), IsOpen W → IsClosed (K \ test P W)

variable {P : X → Route X} {K : Set X}

private lemma Good.domain (h : Good P K) {f : Y → X} (hf : Continuous f)
    (hk : ∀ y, f y ∈ K) : IsOpen {y | (P (f y)).active} := by
  have hc := (h.closed _ isOpen_univ).preimage hf
  convert hc.isOpen_compl using 1
  ext y
  simp only [mem_ofPred_eq, mem_compl_iff, mem_preimage, mem_sdiff, hk, true_and, not_not]
  exact ⟨fun hy ↦ ⟨hy, ⟨_, h.path _ (hk y) hy⟩, trivial, rfl⟩, And.left⟩

private lemma Good.walk (h : Good P K) {f : Y → X} (hf : Continuous f)
    (hk : ∀ y, f y ∈ K) (ha : ∀ y, (P (f y)).active) :
    Continuous (fun z : Y × I ↦ (P (f z.1)).walk z.2) := by
  let g (y : Y) : C(I, X) := ⟨_, h.path _ (hk y) (ha y)⟩
  have hg : Continuous g := by
    apply continuous_def.mpr
    intro W hw
    convert ((h.closed W hw).preimage hf).isOpen_compl using 1
    ext y
    simp only [mem_compl_iff, mem_preimage, mem_sdiff, hk, true_and, not_not]
    exact ⟨fun hy ↦ ⟨ha y, g y, hy, rfl⟩, fun ⟨_, p, hp, he⟩ ↦
      (show p = g y from DFunLike.coe_injective he) ▸ hp⟩
  exact (hg.comp continuous_fst).eval continuous_snd

private lemma good_image [T2Space X] [CompactSpace Y] {f : Y → X} (hf : Continuous f)
    (hdom : IsOpen {y | (P (f y)).active})
    (hrun : Continuous (fun z : {y | (P (f y)).active} × I ↦ (P (f z.1.val)).walk z.2)) :
    Good P (range f) := by
  let A := {y | (P (f y)).active}
  let g : C(A, C(I, X)) := (⟨_, hrun⟩ : C(A × I, X)).curry
  constructor
  · rintro _ ⟨y, rfl⟩ hy
    exact (g ⟨y, hy⟩).continuous
  intro W hw
  let B := Subtype.val '' (g ⁻¹' W)
  have ho : IsOpen B := hdom.isOpenMap_subtypeVal _ (hw.preimage g.continuous)
  have he : range f \ test P W = f '' Bᶜ := by
    ext x
    constructor
    · rintro ⟨⟨y, rfl⟩, hn⟩
      refine ⟨y, ?_, rfl⟩
      rintro ⟨a, ha, rfl⟩
      exact hn ⟨a.property, g a, ha, rfl⟩
    rintro ⟨y, hy, rfl⟩
    refine ⟨mem_range_self y, ?_⟩
    rintro ⟨ha, p, hp, he⟩
    have heq : p = g ⟨y, ha⟩ := DFunLike.coe_injective he
    exact hy ⟨⟨y, ha⟩, by rw [mem_preimage, ← heq]; exact hp, rfl⟩
  rw [he]
  exact (ho.isClosed_compl.isCompact.image hf).isClosed

private def delay (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

private lemma delay_pos (n : ℕ) : 0 < delay n := by unfold delay; positivity

private lemma delay_mono : Antitone delay :=
  antitone_nat_of_succ_le fun n ↦ by
    have := delay_pos n
    rw [delay, pow_succ]
    unfold delay at *
    linarith

private def tick (n : ℕ) (t : I) : I :=
  Set.projIcc 0 1 zero_le_one ((t.val - delay (n + 1)) / delay (n + 1))

private lemma tick_continuous (n : ℕ) : Continuous (tick n) :=
  continuous_projIcc.comp (show Continuous fun t : I ↦
    (t.val - delay (n + 1)) / delay (n + 1) by fun_prop)

private lemma tick_zero {n : ℕ} {t : I} (h : (t : ℝ) ≤ delay (n + 1)) : tick n t = 0 := by
  apply Set.projIcc_of_le_left
  exact div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (delay_pos _).le

private lemma tick_one {n : ℕ} {t : I} (h : delay n ≤ (t : ℝ)) : tick n t = 1 := by
  apply Set.projIcc_of_right_le
  rw [le_div_iff₀ (delay_pos _)]
  unfold delay at *
  rw [pow_succ]
  linarith

private abbrev E (n : ℕ) := Fin n → ℝ

private def radial {n : ℕ} (v : E n) (t : I) := max ‖v‖ (t : ℝ) • normalize v

private lemma radial_zero {n : ℕ} (v : E n) : radial v 0 = v := by
  simp [radial, norm_smul_normalize]

private lemma radial_one {n : ℕ} {v : E n} (hv : v ∈ closedBall (0 : E n) 1) :
    radial v 1 = normalize v := by
  simp [radial, max_eq_right (mem_closedBall_zero_iff.mp hv)]

private lemma radial_sphere {n : ℕ} {v : E n} (hv : v ∈ sphere (0 : E n) 1) (t : I) :
    radial v t = v := by
  have h := mem_sphere_zero_iff_norm.mp hv
  rw [radial, h, max_eq_left t.property.2, one_smul, normalize_eq_self_of_norm_eq_one h]

private lemma radial_norm {n : ℕ} {v : E n} (hv : v ≠ 0) (t : I) :
    ‖radial v t‖ = max ‖v‖ (t : ℝ) := by
  rw [radial, norm_smul, norm_normalize_eq_one_iff.mpr hv, mul_one, Real.norm_of_nonneg]
  exact le_max_of_le_left (norm_nonneg v)

private lemma radial_mem {n : ℕ} {v : E n} (hv : v ≠ 0)
    (hb : v ∈ closedBall (0 : E n) 1) (t : I) : radial v t ∈ closedBall (0 : E n) 1 := by
  rw [mem_closedBall_zero_iff, radial_norm hv]
  exact max_le (mem_closedBall_zero_iff.mp hb) t.property.2

private lemma radial_dir {n : ℕ} {v : E n} (hv : v ≠ 0) (t : I) :
    normalize (radial v t) = normalize v :=
  by
    unfold radial
    rw [normalize_smul_of_pos (lt_max_of_lt_left (norm_pos_iff.mpr hv)), normalize_normalize]

private lemma radial_more {n : ℕ} {v : E n} (hv : v ≠ 0) (s t : I) :
    radial (radial v s) t = radial v (max s t) := by
  change max ‖radial v s‖ _ • normalize (radial v s) = _
  rw [radial_norm hv, radial_dir hv, max_assoc]
  rfl

open Topology.CWComplex

variable [CWComplex (univ : Set X)]

private abbrev Index (X : Type*) [TopologicalSpace X] [CWComplex (univ : Set X)] (n : ℕ) :=
  cell (univ : Set X) n

private abbrev phi {n : ℕ} (j : Index X n) := RelCWComplex.map n j

private theorem owner_exists (x : X) :
    ∃ a : Σ n, Index X n, x ∈ openCell a.1 a.2 := by
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    (show x ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  exact ⟨⟨n, i⟩, hi⟩

private def owner (x : X) := (owner_exists x).choose

private theorem owner_eq {x : X} {n : ℕ} {i : Index X n} (hx : x ∈ openCell n i) :
    owner x = ⟨n, i⟩ :=
  CWComplex.eq_of_not_disjoint_openCell
    (not_disjoint_iff.mpr ⟨x, (owner_exists x).choose_spec, hx⟩)

section Boundary

variable [T2Space X]

private lemma lower {n : ℕ} {y : X} (hy : y ∈ skeletonLT (univ : Set X) n) :
    (owner y).1 < n := by
  obtain ⟨m, hm, i, hi⟩ := CWComplex.mem_skeletonLT_iff.mp hy
  rw [owner_eq hi]
  exact ENat.natCast_lt_natCast.mp hm

private lemma boundary {n : ℕ} (i : Index X n) {v : E n} (hv : v ≠ 0) :
    phi i (normalize v) ∈ skeletonLT (univ : Set X) n :=
  cellFrontier_subset_skeletonLT n i
    ⟨_, mem_sphere_zero_iff_norm.mpr (norm_normalize_eq_one_iff.mpr hv), rfl⟩

end Boundary

private lemma inverse_mem {n : ℕ} {i : Index X n} {x : X} (hx : x ∈ openCell n i) :
    (phi i).symm x ∈ ball (0 : E n) 1 ∧ phi i ((phi i).symm x) = x := by
  obtain ⟨v, hv, rfl⟩ := hx
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  simp only [phi] at he ⊢
  rw [he]
  exact ⟨hv, rfl⟩

private structure Seed (X : Type*) [TopologicalSpace X] where
  x : X
  U : Set X
  mem : x ∈ U
  op : IsOpen U

variable (b : Seed X) {n : ℕ}

private lemma small_exists (i : Index X n) :
    ∃ A : Set (E n), IsOpen A ∧ Convex ℝ A ∧ A ⊆ ball 0 1 ∧ MapsTo (phi i) A b.U ∧
      (b.x ∈ openCell n i → (phi i).symm b.x ∈ A) ∧ (A.Nonempty → b.x ∈ openCell n i) := by
  by_cases h : b.x ∈ openCell n i
  · obtain ⟨hv, he⟩ := inverse_mem h
    have hc := (RelCWComplex.continuousOn n i).continuousAt
      (Filter.mem_of_superset (isOpen_ball.mem_nhds hv) ball_subset_closedBall)
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp
      (Filter.inter_mem (isOpen_ball.mem_nhds hv)
        (hc.preimage_mem_nhds (b.op.mem_nhds (he.symm ▸ b.mem))))
    exact ⟨_, isOpen_ball, convex_ball _ _, hs.trans inter_subset_left,
      hs.trans inter_subset_right, fun _ ↦ mem_ball_self hr, fun _ ↦ h⟩
  exact ⟨∅, isOpen_empty, convex_empty, empty_subset _, mapsTo_empty _ _, fun he ↦ (h he).elim,
    fun he ↦ (not_nonempty_empty he).elim⟩

private def small (i : Index X n) := (small_exists b i).choose

private def line (v w : E n) (t : I) := (1 - (t : ℝ)) • v + (t : ℝ) • w

private def seedRoute (i : Index X n) (v : E n) : Route X :=
  ⟨v ∈ small b i, fun t ↦ phi i (line v ((phi i).symm b.x) (tick n t))⟩

private def collar (i : Index X n) (v : E n) (q : Route X) : Route X :=
  ⟨v ≠ 0 ∧ q.active ∧ ∀ s, phi i (radial v s) ∈ b.U,
    fun t ↦ if t.val ≤ delay n then phi i (radial v (tick n t)) else q.walk t⟩

private def plan [T2Space X] (y : X) : Route X :=
  let i := (owner y).2
  let v := (phi i).symm y
  if (owner y).1 ≤ (owner b.x).1 then seedRoute b i v
  else if _hv : v ≠ 0 then collar b i v (plan (phi i (normalize v)))
  else ⟨False, fun _ ↦ y⟩
termination_by (owner y).1
decreasing_by exact lower (boundary i _hv)

variable [T2Space X]

private lemma plan_eq (i : Index X n) {v : E n} (hv : v ∈ ball (0 : E n) 1) :
    plan b (phi i v) =
      if n ≤ (owner b.x).1 then seedRoute b i v
      else if v ≠ 0 then collar b i v (plan b (phi i (normalize v)))
      else ⟨False, fun _ ↦ phi i v⟩ := by
  classical
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  rw [plan, ho]
  simp only [he, dite_eq_ite]

private lemma core_eq (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ ball (0 : E n) 1) :
    plan b (phi i v) = seedRoute b i v := by
  rw [plan_eq b i hv, ite_eq_left hn]

private lemma core_active (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ ball (0 : E n) 1) :
    (plan b (phi i v)).active ↔ v ∈ small b i := by
  rw [core_eq b i hn hv]
  rfl

private lemma collar_eq (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ ball (0 : E n) 1) (hne : v ≠ 0) :
    plan b (phi i v) = collar b i v (plan b (phi i (normalize v))) := by
  rw [plan_eq b i hv, ite_eq_right (not_le.mpr hn), ite_eq_left hne]

private lemma seed_mem : (plan b b.x).active := by
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    (show b.x ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  obtain ⟨hv, he⟩ := inverse_mem hi
  have hn : n ≤ (owner b.x).1 := by rw [owner_eq hi]
  have hh := (core_active b i hn hv).mpr ((small_exists b i).choose_spec.2.2.2.2.1 hi)
  rwa [he] at hh

private lemma inactive {y : X} (hy : (owner y).1 < (owner b.x).1) :
    ¬(plan b y).active := by
  obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
    (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  rw [ho] at hy
  intro ha
  have hx := (small_exists b i).choose_spec.2.2.2.2.2 ⟨v, (core_active b i hy.le hv).mp ha⟩
  rw [owner_eq hx] at hy
  exact (Nat.lt_irrefl _) hy

private lemma stationary {y : X} {t : I} (ht : t.val ≤ delay ((owner y).1 + 1)) :
    (plan b y).walk t = y := by
  obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
    (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  rw [owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩] at ht
  change t.val ≤ delay (n + 1) at ht
  have ht' := ht.trans (delay_mono (Nat.le_succ n))
  rw [plan_eq b i hv]
  split
  · simp [seedRoute, line, tick_zero ht]
  split
  · simp [collar, ht', tick_zero ht, radial_zero]
  rfl

private lemma seed_lift (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    (plan b (phi i v)).active ↔ v ∈ small b i := by
  by_cases h : v ∈ ball (0 : E n) 1
  · exact core_active b i hn h
  have hs : v ∈ sphere (0 : E n) 1 :=
    mem_sphere_zero_iff_norm.mpr ((mem_closedBall_zero_iff.mp hv).antisymm
      (not_lt.mp (mt mem_ball_zero_iff.mpr h)))
  have hl := lower (cellFrontier_subset_skeletonLT n i ⟨v, hs, rfl⟩)
  exact iff_of_false (inactive b (hl.trans_le hn))
    (fun hm ↦ h ((small_exists b i).choose_spec.2.2.1 hm))

private lemma active_mem {y : X} (hy : (plan b y).active) : y ∈ b.U := by
  obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
    (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  rw [plan_eq b i hv] at hy
  split at hy
  · exact (small_exists b i).choose_spec.2.2.2.1 hy
  split at hy
  · have h := hy.2.2 0
    rwa [radial_zero] at h
  exact hy.elim

private lemma collar_lift (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) (hne : v ≠ 0) :
    plan b (phi i v) = collar b i v (plan b (phi i (normalize v))) := by
  by_cases h : v ∈ ball (0 : E n) 1
  · exact collar_eq b i hn h hne
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hs := mem_sphere_zero_iff_norm.mpr he
  have hl : (owner (phi i v)).1 < n :=
    lower (cellFrontier_subset_skeletonLT n i ⟨v, hs, rfl⟩)
  rw [normalize_eq_self_of_norm_eq_one he]
  apply Route.ext
  · change _ = (v ≠ 0 ∧ _ ∧ ∀ s, phi i (radial v s) ∈ b.U)
    exact propext ⟨fun ha ↦ ⟨hne, ha, fun t ↦ by rw [radial_sphere hs]; exact active_mem b ha⟩,
      fun ha ↦ ha.2.1⟩
  funext t
  simp only [collar, radial_sphere hs]
  split
  · exact stationary b (‹t.val ≤ delay n›.trans (delay_mono hl))
  rfl

private lemma collar_active (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    (plan b (phi i v)).active ↔
      v ≠ 0 ∧ (plan b (phi i (normalize v))).active ∧ ∀ s, phi i (radial v s) ∈ b.U := by
  by_cases h : v ≠ 0
  · rw [collar_lift b i hn hv h]
    rfl
  rw [not_ne_iff.mp h, plan_eq b i (mem_ball_self one_pos)]
  simp [not_le.mpr hn]

omit [T2Space X] in
private lemma line_mem (i : Index X n) {v : E n} (hv : v ∈ small b i) (t : I) :
    line v ((phi i).symm b.x) t ∈ small b i := by
  obtain ⟨_, hcv, _, _, h₁, h₂⟩ := (small_exists b i).choose_spec
  exact hcv hv (h₁ (h₂ ⟨_, hv⟩)) (sub_nonneg.mpr t.property.2) t.property.1
    (sub_add_cancel _ _)

private lemma stays (y : X) (h : (plan b y).active) :
    (plan b y).walk 1 = b.x ∧ ∀ t, (plan b ((plan b y).walk t)).active := by
  induction y using (measure (fun z : X ↦ (owner z).1)).wf.induction with
  | h y ih =>
    obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
      (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
        by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
    have hd : delay n ≤ (1 : I).val := delay_mono (Nat.zero_le n) |>.trans (by simp [delay])
    by_cases hn : n ≤ (owner b.x).1
    · have ha := (core_active b i hn hv).mp h
      rw [core_eq b i hn hv]
      constructor
      · have hx := (small_exists b i).choose_spec.2.2.2.2.2 ⟨_, ha⟩
        simpa [seedRoute, line, tick_one hd] using (inverse_mem hx).2
      intro t
      have ht := line_mem b i ha (tick n t)
      exact (core_active b i hn ((small_exists b i).choose_spec.2.2.1 ht)).mpr ht
    have hl := not_le.mp hn
    obtain ⟨hne, hp, hu⟩ := (collar_active b i hl (ball_subset_closedBall hv)).mp h
    have he : (owner (phi i (normalize v))).1 < (owner (phi i v)).1 := by
      rw [owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩]
      exact lower (boundary i hne)
    obtain ⟨hend, hrest⟩ := ih _ he hp
    rw [collar_eq b i hl hv hne]
    constructor
    · have hlt : delay n < (1 : I).val := by
        have h₁ : 1 ≤ n := Nat.succ_le_of_lt ((Nat.zero_le _).trans_lt hl)
        exact (delay_mono h₁).trans_lt (by norm_num [delay])
      simpa only [collar, ite_eq_right (not_le.mpr hlt)] using hend
    intro t
    simp only [collar]
    split
    · apply (collar_active b i hl (radial_mem hne (ball_subset_closedBall hv) _)).mpr
      rw [radial_dir hne]
      refine ⟨norm_pos_iff.mp ?_, hp, fun s ↦ ?_⟩
      · rw [radial_norm hne]
        exact lt_max_of_lt_left (norm_pos_iff.mpr hne)
      rw [radial_more hne]
      exact hu _
    exact hrest _


private abbrev Disk (n : ℕ) := closedBall (0 : E n) 1

private def chart (i : Index X n) (v : Disk n) := phi i v.val

omit [T2Space X] in
private lemma chart_cont (i : Index X n) : Continuous (chart i) :=
  (RelCWComplex.continuousOn n i).comp_continuous continuous_subtypeVal fun v ↦ v.property

omit [T2Space X] in
private lemma chart_range (i : Index X n) : closedCell n i = range (chart i) := by
  ext x
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact ⟨⟨v, hv⟩, rfl⟩
  rintro ⟨v, rfl⟩
  exact ⟨_, v.property, rfl⟩

private abbrev Chosen (i : Index X n) := {v | (plan b (chart i v)).active}

private lemma good_base (i : Index X n) (hn : n ≤ (owner b.x).1) :
    Good (plan b) (closedCell n i) := by
  rw [chart_range]
  apply good_image (chart_cont i)
  · convert (small_exists b i).choose_spec.1.preimage
      (continuous_subtypeVal (p := fun v ↦ v ∈ closedBall (0 : E n) 1)) using 1
    ext v
    exact seed_lift b i hn v.property
  let A := Chosen b i
  have ha (v : A) : v.val.val ∈ small b i := (seed_lift b i hn v.val.property).mp v.property
  have hsub := (small_exists b i).choose_spec.2.2.1
  let f (z : A × I) := line z.1.val.val ((phi i).symm b.x) (tick n z.2)
  have hf : Continuous f := by
    have := tick_continuous n
    unfold f line
    fun_prop
  have hm (z : A × I) : f z ∈ closedBall (0 : E n) 1 :=
    ball_subset_closedBall (hsub (line_mem b i (ha z.1) _))
  apply ((RelCWComplex.continuousOn n i).comp_continuous hf hm).congr
  intro z
  change phi i (f z) = (plan b (phi i z.1.val.val)).walk z.2
  rw [core_eq b i hn (hsub (ha z.1))]
  rfl

private lemma direction_cont {f : Y → E n} (hf : Continuous f) (hne : ∀ y, f y ≠ 0) :
    Continuous (fun y ↦ normalize (f y)) :=
  (hf.norm.inv₀ (fun y ↦ norm_ne_zero_iff.mpr (hne y))).smul hf

private lemma radial_cont {f : Y → E n} (hf : Continuous f) (hne : ∀ y, f y ≠ 0)
    {s : Y → I} (hs : Continuous s) : Continuous (fun y ↦ radial (f y) (s y)) :=
  (hf.norm.max (continuous_subtypeVal.comp hs)).smul (direction_cont hf hne)

omit [T2Space X] in
private lemma target_cont (i : Index X n) {f : Y → E n} (hf : Continuous f)
    (hne : ∀ y, f y ≠ 0) : Continuous (fun y ↦ phi i (normalize (f y))) :=
  (RelCWComplex.continuousOn n i).comp_continuous (direction_cont hf hne) fun y ↦
    mem_closedBall_zero_iff.mpr (norm_normalize_eq_one_iff.mpr (hne y)).le

private lemma good_collar_open (i : Index X n) (hn : (owner b.x).1 < n)
    (h : Good (plan b) (skeletonLT (univ : Set X) n)) : IsOpen (Chosen b i) := by
  let D := {v : Disk n | v.val ≠ 0}
  have ho : IsOpen D := isOpen_ne_fun continuous_subtypeVal continuous_const
  let f (v : D) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have he (v : D) : f v ≠ 0 := v.property
  have hc := h.domain (target_cont i hf he) fun v ↦ boundary i (he v)
  have hr : Continuous (fun z : D × I ↦ phi i (radial (f z.1) z.2)) :=
    (RelCWComplex.continuousOn n i).comp_continuous
      (radial_cont (hf.comp continuous_fst) (fun z ↦ he z.1) continuous_snd)
      fun z ↦ radial_mem (he z.1) z.1.val.property z.2
  have hu : IsOpen {v : D | ∀ s, phi i (radial (f v) s) ∈ b.U} := by
    convert (isClosedMap_fst_of_compactSpace _ (b.op.isClosed_compl.preimage hr)).isOpen_compl
      using 1
    ext v
    simp [mem_image]
  convert ho.isOpenMap_subtypeVal _ (hc.inter hu) using 1
  ext v
  rw [show v ∈ Chosen b i ↔ _ from collar_active b i hn v.property]
  exact ⟨fun hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩, by
    rintro ⟨w, hw, rfl⟩
    exact ⟨w.property, hw⟩⟩

private lemma good_collar (i : Index X n) (hn : (owner b.x).1 < n)
    (h : Good (plan b) (skeletonLT (univ : Set X) n)) :
    Good (plan b) (closedCell n i) := by
  rw [chart_range]
  apply good_image (chart_cont i) (good_collar_open b i hn h)
  let A := Chosen b i
  let f (v : A) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have ha (v : A) := (collar_active b i hn v.val.property).mp v.property
  have he (v : A) : f v ≠ 0 := (ha v).1
  have hp := h.walk (target_cont i hf he) (fun v ↦ boundary i (he v)) fun v ↦ (ha v).2.1
  have hr : Continuous (fun z : A × I ↦ phi i (radial (f z.1) (tick n z.2))) :=
    (RelCWComplex.continuousOn n i).comp_continuous
      (radial_cont (hf.comp continuous_fst) (fun z ↦ he z.1)
        ((tick_continuous n).comp continuous_snd))
      fun z ↦ radial_mem (he z.1) z.1.val.property _
  have hw := hr.if_le hp (continuous_subtypeVal.comp continuous_snd)
    (continuous_const (y := delay n)) (by
      intro z hz
      change z.2.val = delay n at hz
      rw [tick_one hz.ge, radial_one z.1.val.property]
      exact (stationary b (hz.le.trans (delay_mono (lower (boundary i (he z.1)))))).symm)
  apply hw.congr
  intro z
  unfold chart
  rw [collar_lift b i hn z.1.val.property (he z.1)]
  rfl

private lemma good_of_cells (S : Set X)
    (hc : ∀ m (j : Index X m), (S ∩ openCell m j).Nonempty →
      closedCell m j ⊆ S ∧ Good (plan b) (closedCell m j)) :
    Good (plan b) S := by
  constructor
  · intro y hy
    have hv : y ∈ openCell (owner y).1 (owner y).2 := (owner_exists y).choose_spec
    exact (hc _ _ ⟨y, hy, hv⟩).2.path y (openCell_subset_closedCell _ _ hv)
  intro W hw
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
    (C := (univ : Set X)) (subset_univ _)
  intro n _ j
  by_cases h : (S ∩ openCell n j).Nonempty
  · obtain ⟨hs, hg⟩ := hc n j h
    right
    convert hg.closed W hw using 1
    ext y
    exact ⟨fun ⟨⟨_, ht⟩, hy⟩ ↦ ⟨hy, ht⟩, fun ⟨hy, ht⟩ ↦ ⟨⟨hs hy, ht⟩, hy⟩⟩
  exact .inl (Set.disjoint_left.mpr fun y hy hc ↦ h ⟨y, hy.1, hc⟩)

private lemma every_cell (n : ℕ) (i : Index X n) : Good (plan b) (closedCell n i) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n ≤ (owner b.x).1
    · exact good_base b i hn
    apply good_collar b i (not_le.mp hn)
    apply good_of_cells
    rintro m j ⟨y, hy, hj⟩
    have hm := lower hy
    rw [owner_eq hj] at hm
    change m < n at hm
    refine ⟨(closedCell_subset_skeletonLT m j).trans (skeletonLT_mono ?_), ih _ hm j⟩
    norm_cast

private theorem neighbourhood (x : X) {S : Set X} (hs : S ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsOpen V ∧ V ⊆ S ∧ ContractibleSpace V := by
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  let a : Seed X := ⟨x, U, hx, hu⟩
  let V := {y | (plan a y).active}
  have hv : Good (plan a) univ :=
    good_of_cells a univ fun n j _ ↦ ⟨subset_univ _, every_cell a n j⟩
  have ho : IsOpen V := hv.domain continuous_id fun y ↦ mem_univ _
  have he : x ∈ V := seed_mem a
  refine ⟨V, ho.mem_nhds he, ho, fun _ h ↦ hus (active_mem a h), ?_⟩
  have hr := hv.walk (continuous_subtypeVal (p := fun y ↦ y ∈ V)) (fun _ ↦ mem_univ _)
    fun y ↦ y.property
  apply (contractible_iff_id_nullhomotopic V).mpr
  refine ⟨⟨x, he⟩, ⟨?_⟩⟩
  exact {
    toFun := fun z ↦ ⟨(plan a z.2.val).walk z.1, (stays a _ z.2.property).2 z.1⟩
    continuous_toFun := (hr.comp continuous_swap).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (stationary a (delay_pos _).le)
    map_one_left := fun y ↦ Subtype.ext (stays a _ y.property).1 }

/-- Every CW complex has a basis of open contractible sets. -/
public theorem locallyContractible {Z : Type*} [TopologicalSpace Z] [h : CWComplexSpace Z] :
    LocalHomotopy.LocalContractible Z := by
  have := h.t2
  obtain ⟨hc⟩ := h.cw
  exact fun x _ hx ↦ neighbourhood x hx

end TopologyByExample.CWOpenContraction

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CWMonotoneNormal
section _Consolidated_015

/-!
# Monotone normality of CW complexes

A neighbourhood on a cell extends radially into higher cells. The available
radius inside the original open set controls the extension, giving the cross
membership property by comparing distances at a common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Set Topology Metric NormedSpace
open Topology.CWComplex

namespace TopologyByExample
namespace CWMonotoneNormal

open CWOpenContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable [CWComplex (univ : Set X)] {n : ℕ} (b : Seed X)

private def safe (i : Index X n) (v : E n) (d : ℝ) : Prop :=
  ∃ (w : E n) (r : ℝ), dist v w + d < r ∧
    MapsTo (phi i) (ball w r ∩ closedBall 0 1) b.U

private lemma use_safe {i : Index X n} {v w : E n} {d : ℝ} (h : safe b i v d)
    (hw : w ∈ closedBall (0 : E n) 1) (hd : dist v w ≤ d) : phi i w ∈ b.U := by
  obtain ⟨p, r, hr, hsub⟩ := h
  apply hsub
  refine ⟨mem_ball.mpr ?_, hw⟩
  linarith [dist_triangle w v p, dist_comm w v]

private lemma safe_zero {i : Index X n} {v : E n} (hv : v ∈ closedBall (0 : E n) 1)
    (h : phi i v ∈ b.U) : safe b i v 0 := by
  have hh := (RelCWComplex.continuousOn n i) v hv (b.op.mem_nhds h)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhdsWithin_iff.mp hh
  exact ⟨v, r, by simpa using hr, hs⟩

private lemma safe_open (i : Index X n) {f : Y → E n} (hf : Continuous f)
    {d : Y → ℝ} (hd : Continuous d) : IsOpen {y | safe b i (f y) (d y)} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro y ⟨p, r, hr, h⟩
  exact ⟨_, fun z hz ↦ ⟨p, r, hz, h⟩,
    isOpen_lt ((hf.dist continuous_const).add hd) continuous_const, hr⟩

private def fresh (i : Index X n) (v : E n) : Prop :=
  b.x ∈ openCell n i ∧ dist v ((phi i).symm b.x) < 1 - ‖v‖ ∧
    safe b i v (dist v ((phi i).symm b.x))

private def accept [T2Space X] (z : X) : Prop :=
  let i := (owner z).2
  let v := (phi i).symm z
  if (owner z).1 ≤ (owner b.x).1 then fresh b i v
  else if _hv : v ≠ 0 then
    safe b i v (1 - ‖v‖) ∧ accept (phi i (normalize v))
  else False
termination_by (owner z).1
decreasing_by exact lower (boundary i _hv)

variable [T2Space X]

private lemma step (i : Index X n) {v : E n} (hv : v ∈ ball (0 : E n) 1) :
    accept b (phi i v) ↔
      if n ≤ (owner b.x).1 then fresh b i v
      else v ≠ 0 ∧ safe b i v (1 - ‖v‖) ∧ accept b (phi i (normalize v)) := by
  classical
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  rw [accept, ho]
  simp only [he, dite_eq_ite]
  split
  · rfl
  split <;> simp_all

private lemma mem (z : X) (h : accept b z) : z ∈ b.U := by
  let i := (owner z).2
  have hz : z ∈ openCell (owner z).1 i := (owner_exists z).choose_spec
  obtain ⟨v, hv, he⟩ := hz
  rw [← he, step b i hv] at h
  rw [← he]
  split at h
  · exact use_safe b h.2.2 (ball_subset_closedBall hv)
      ((dist_self v).trans_le dist_nonneg)
  exact use_safe b h.2.1 (ball_subset_closedBall hv)
    ((dist_self v).trans_le (sub_nonneg.mpr (mem_ball_zero_iff.mp hv).le))

private lemma rank (z : X) (h : accept b z) : (owner b.x).1 ≤ (owner z).1 := by
  by_contra! he
  have hz : z ∈ openCell (owner z).1 (owner z).2 := (owner_exists z).choose_spec
  obtain ⟨v, hv, hl⟩ := hz
  have hs := (step b (owner z).2 hv).mp (hl.symm ▸ h)
  rw [ite_eq_left he.le] at hs
  have hm := congrArg Sigma.fst (owner_eq hs.1)
  exact he.ne hm.symm

private lemma centre : accept b b.x := by
  have h : b.x ∈ openCell (owner b.x).1 (owner b.x).2 := (owner_exists b.x).choose_spec
  obtain ⟨hv, he⟩ := inverse_mem h
  have hs := safe_zero b (i := (owner b.x).2) (ball_subset_closedBall hv)
    (he.symm ▸ b.mem)
  have hd := mem_ball_zero_iff.mp hv
  have ha : accept b (phi (owner b.x).2 ((phi (owner b.x).2).symm b.x)) := by
    rw [step b _ hv, ite_eq_left le_rfl]
    exact ⟨h, by rw [dist_self]; linarith, by rwa [dist_self]⟩
  rwa [he] at ha

private lemma seed_pull (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    accept b (phi i v) ↔ fresh b i v := by
  by_cases h : v ∈ ball (0 : E n) 1
  · rw [step b i h, ite_eq_left hn]
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hl : (owner (phi i v)).1 < n :=
    lower (cellFrontier_subset_skeletonLT n i ⟨v, mem_sphere_zero_iff_norm.mpr he, rfl⟩)
  exact iff_of_false (fun h ↦ (hl.trans_le hn).not_ge (rank b _ h)) fun h ↦ by
    have := h.2.1
    linarith [dist_nonneg (x := v) (y := (phi i).symm b.x)]

private lemma collar_pull (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    accept b (phi i v) ↔ v ≠ 0 ∧ safe b i v (1 - ‖v‖) ∧ accept b (phi i (normalize v)) := by
  by_cases h : v ∈ ball (0 : E n) 1
  · rw [step b i h, ite_eq_right hn.not_ge]
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hne : v ≠ 0 := norm_ne_zero_iff.mp (by rw [he]; exact one_ne_zero)
  rw [normalize_eq_self_of_norm_eq_one he, he, sub_self]
  exact ⟨fun h ↦ ⟨hne, safe_zero b hv (mem b _ h), h⟩, fun h ↦ h.2.2⟩

private lemma seed_open (i : Index X n) (hn : n ≤ (owner b.x).1) :
    IsOpen {v : Disk n | accept b (chart i v)} := by
  have hd : Continuous (fun v : Disk n ↦ dist v.val ((phi i).symm b.x)) :=
    continuous_subtypeVal.dist continuous_const
  have ho : IsOpen {v : Disk n | b.x ∈ openCell n i} := isOpen_const
  convert ho.inter ((isOpen_lt hd (continuous_const.sub continuous_subtypeVal.norm)).inter
    (safe_open b i continuous_subtypeVal hd)) using 1
  · ext v
    exact seed_pull b i hn v.property

private lemma collar_open (i : Index X n) (hn : (owner b.x).1 < n)
    (h : IsClosed (skeletonLT (univ : Set X) n \ {x | accept b x} : Set X)) :
    IsOpen {v : Disk n | accept b (chart i v)} := by
  let D := {v : Disk n | v.val ≠ 0}
  have ho : IsOpen D := isOpen_ne_fun continuous_subtypeVal continuous_const
  let f (v : D) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have he (v : D) : f v ≠ 0 := v.property
  have hc : IsOpen {v : D | accept b (phi i (normalize (f v)))} := by
    convert (h.preimage (target_cont i hf he)).isOpen_compl using 1
    ext v
    have hb : phi i (normalize (f v)) ∈ skeletonLT (univ : Set X) n := boundary i (he v)
    simp [hb]
  have hs : IsOpen {v : D | safe b i (f v) (1 - ‖f v‖)} :=
    safe_open b i hf (continuous_const.sub hf.norm)
  convert ho.isOpenMap_subtypeVal _ (hs.inter hc) using 1
  ext v
  rw [show v ∈ {w | accept b (chart i w)} ↔ _ from collar_pull b i hn v.property]
  exact ⟨fun h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩, by
    rintro ⟨w, hw, rfl⟩
    exact ⟨w.property, hw⟩⟩

private lemma of_cells (S : Set X)
    (h : ∀ m (j : Index X m), (S ∩ openCell m j).Nonempty →
      closedCell m j ⊆ S ∧ IsClosed (closedCell m j \ {x | accept b x})) :
    IsClosed (S \ {x | accept b x}) := by
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
    (C := (univ : Set X)) (subset_univ _)
  intro n _ j
  by_cases he : (S ∩ openCell n j).Nonempty
  · obtain ⟨hs, hg⟩ := h n j he
    right
    convert hg using 1
    ext y
    exact ⟨fun ⟨⟨_, ht⟩, hy⟩ ↦ ⟨hy, ht⟩, fun ⟨hy, ht⟩ ↦ ⟨⟨hs hy, ht⟩, hy⟩⟩
  exact .inl (Set.disjoint_left.mpr fun y hy hc ↦ he ⟨y, hy.1, hc⟩)

private lemma each (n : ℕ) (i : Index X n) : IsClosed (closedCell n i \ {x | accept b x}) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have ho : IsOpen {v : Disk n | accept b (chart i v)} := by
      by_cases hn : n ≤ (owner b.x).1
      · exact seed_open b i hn
      apply collar_open b i (not_le.mp hn)
      apply of_cells
      rintro m j ⟨y, hy, hj⟩
      have hm := lower hy
      rw [owner_eq hj] at hm
      change m < n at hm
      refine ⟨(closedCell_subset_skeletonLT m j).trans (skeletonLT_mono ?_), ih _ hm j⟩
      norm_cast
    convert (ho.isClosed_compl.isCompact.image (chart_cont i)).isClosed using 1
    rw [chart_range]
    ext y
    constructor
    · rintro ⟨⟨v, rfl⟩, hv⟩
      exact ⟨v, hv, rfl⟩
    rintro ⟨v, hv, rfl⟩
    exact ⟨mem_range_self _, hv⟩

private lemma open_set : IsOpen {x | accept b x} := by
  have h := of_cells b univ fun n i _ ↦ ⟨subset_univ _, each b n i⟩
  rw [← compl_eq_univ_sdiff] at h
  exact isClosed_compl_iff.mp h


omit [T2Space X] in
private lemma hit (c : Seed X) {i : Index X n} {v : E n} {d : ℝ}
    (h : fresh b i v) (hs : safe c i v d) (hd : dist v ((phi i).symm b.x) ≤ d) :
    b.x ∈ c.U := by
  obtain ⟨hv, he⟩ := inverse_mem h.1
  exact he ▸ use_safe c hs (ball_subset_closedBall hv) hd

private lemma cross (c : Seed X) (z : X) (hb : accept b z) (hc : accept c z) :
    b.x ∈ c.U ∨ c.x ∈ b.U := by
  let i := (owner z).2
  have hz : z ∈ openCell (owner z).1 i := (owner_exists z).choose_spec
  obtain ⟨v, hv, he⟩ := hz
  have hb' := (step b i hv).mp (he.symm ▸ hb)
  have hc' := (step c i hv).mp (he.symm ▸ hc)
  split at hb' <;> split at hc'
  · rcases le_total (dist v ((phi i).symm b.x)) (dist v ((phi i).symm c.x)) with h | h
    · exact Or.inl (hit b c hb' hc'.2.2 h)
    exact Or.inr (hit c b hc' hb'.2.2 h)
  · exact Or.inl (hit b c hb' hc'.2.1 hb'.2.1.le)
  · exact Or.inr (hit c b hc' hb'.2.1 hc'.2.1.le)
  have hlt : (owner (phi i (normalize v))).1 < (owner z).1 := lower (boundary i hb'.1)
  exact cross c _ hb'.2.2 hc'.2.2
termination_by (owner z).1
decreasing_by exact hlt

private lemma operator : MonotonicallyNormalSpace X := by
  classical
  let m (x : X) (U : Set X) :=
    if h : IsOpen U ∧ x ∈ U then {z | accept ⟨x, U, h.2, h.1⟩ z} else ∅
  refine ⟨m, ?_, ?_⟩
  · intro x U ho hx
    unfold m
    rw [dite_eq_left (show IsOpen U ∧ x ∈ U from ⟨ho,hx⟩)]
    exact ⟨open_set _, centre _⟩
  intro x U ho hx y V hp hy h
  unfold m at h
  rw [dite_eq_left (show IsOpen U ∧ x ∈ U from ⟨ho,hx⟩),
    dite_eq_left (show IsOpen V ∧ y ∈ V from ⟨hp,hy⟩)] at h
  obtain ⟨z, hz, hz'⟩ := h
  exact cross ⟨x,U,hx,ho⟩ ⟨y,V,hy,hp⟩ z hz hz'

/-- Every CW complex is monotonically normal. -/
public theorem monotoneNormal {Z : Type*} [TopologicalSpace Z] [h : CWComplexSpace Z] :
    MonotonicallyNormalSpace Z := by
  have := h.t2
  obtain ⟨hc⟩ := h.cw
  exact operator

end CWMonotoneNormal

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CWSphereProduct
section _Consolidated_016

/-!
# Künneth splitting for products with spheres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.CWComplexes.SphereProd

variable (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y]

/-- Homology of the second factor shifted up by the dimension of the sphere. -/
def Extra : ℕ → ℕ → ModuleCat.{0} R
  | 0, n => SingularHomology R Y n
  | _ + 1, 0 => ModuleCat.of R PUnit.{1}
  | k + 1, n + 1 => Extra k n

/-- A splitting with projection given by the second coordinate of the product. -/
def Splitting (k n : ℕ) :=
  ∃ e : (SingularHomology R Y n × Extra R Y k n) ≃ₗ[R]
      SingularHomology R (EuclSphere k × Y) n,
    ∀ a b, singularHomologyMap R ContinuousMap.snd n (e (a, b)) = a

private theorem step (k n : ℕ) (ih : ∀ m, Splitting R Y k m) :
    Splitting R Y (k + 1) (n + 1) := by
  classical
  choose E hE using ih
  let X := EuclSphere (k + 1) × Y
  let U : Set X := euclSphereLower k ×ˢ Set.univ
  let V : Set X := euclSphereUpper k ×ˢ Set.univ
  have hU : IsOpen U := (isOpen_euclSphereLower k).prod isOpen_univ
  have hV : IsOpen V := (isOpen_euclSphereUpper k).prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨x, y⟩
    have hx : x ∈ euclSphereLower k ∪ euclSphereUpper k := by
      rw [euclSphereLower_union_upper k]; trivial
    rcases hx with h1 | h2
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨h1, trivial⟩⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨h2, trivial⟩⟩
  have : ContractibleSpace (euclSphereLower k : Set (EuclSphere (k + 1))) :=
    euclSphereLower_contractible k
  have : ContractibleSpace (euclSphereUpper k : Set (EuclSphere (k + 1))) :=
    euclSphereUpper_contractible k
  let hEqU : ContinuousMap.HomotopyEquiv (U : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) (euclSphereLower k)).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (euclSphereLower k : Set (EuclSphere (k + 1))) Y)
  let hEqV : ContinuousMap.HomotopyEquiv (V : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) (euclSphereUpper k)).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (euclSphereUpper k : Set (EuclSphere (k + 1))) Y)
  let eU : ∀ m : ℕ, SingularHomology R (U : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqU m
  let eV : ∀ m : ℕ, SingularHomology R (V : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqV m
  let homeoUV : (U ∩ V : Set X) ≃ₜ
      ((euclSphereLower k ∩ euclSphereUpper k : Set (EuclSphere (k + 1))) × Y) :=
    { toFun := fun x ↦ (⟨x.val.1, x.property.1.1, x.property.2.1⟩, x.val.2)
      invFun := fun p ↦
        ⟨(p.1.val, p.2), ⟨p.1.property.1, trivial⟩, ⟨p.1.property.2, trivial⟩⟩
      left_inv := fun ⟨⟨_, _⟩, ⟨_, _⟩, ⟨_, _⟩⟩ ↦ rfl
      right_inv := fun ⟨⟨_, _, _⟩, _⟩ ↦ rfl
      continuous_toFun :=
        (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
          (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun := Continuous.subtype_mk
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _ }
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (EuclSphere k × Y) :=
    homeoUV.toHomotopyEquiv.trans (homotopyEquivProdRight (euclSphereInterHomotopyEquiv k))
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × Extra R Y k m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (E m).trans (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : Extra R Y k m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (E m (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) (E m (a, b)) = a
    rw [hval]
    exact hE m a b
  have hmvIn_snd : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : Extra R Y k m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -a := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (E m (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m (E m (a, b)))) =
      -a
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) (E m (a, b)) = a
    rw [hval]
    exact hE m a b
  have hsnd_out : ∀ (u : SingularHomology R (U : Set X) (n + 1))
      (v : SingularHomology R (V : Set X) (n + 1)),
      singularHomologyMap R ContinuousMap.snd (n + 1) (mayerVietorisOut R U V (n + 1) (u, v)) =
        eU (n + 1) u + eV (n + 1) v := by
    intro u v
    rw [mayerVietorisOut_apply, map_add]
    have h1 : singularHomologyMap R (mvInclUToX U) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqU.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpU_eq]
    have h2 : singularHomologyMap R (mvInclVToX V) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqV.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpV_eq]
    have hu := congrArg (fun f ↦ f u) h1
    have hv := congrArg (fun f ↦ f v) h2
    exact congrArg₂ (· + ·) hu hv
  let pMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y (n + 1) :=
    (singularHomologyMap R ContinuousMap.snd (n + 1)).hom
  let qMap : SingularHomology R X (n + 1) →ₗ[R] Extra R Y k n :=
    ((LinearMap.snd R (SingularHomology R Y n) (Extra R Y k n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × Extra R Y k n :=
    pMap.prod qMap
  suffices hφ : Function.Bijective Φ by
    let f := LinearEquiv.ofBijective Φ hφ
    refine ⟨f.symm, fun a b ↦ ?_⟩
    exact congrArg Prod.fst (f.apply_symm_apply (a, b))
  constructor
  · -- Injectivity of `Φ`.
    intro z₁ z₂ hz
    have h0 : Φ (z₁ - z₂) = 0 := by rw [map_sub, hz, sub_self]
    suffices hsub : z₁ - z₂ = 0 from sub_eq_zero.mp hsub
    set z := z₁ - z₂
    have hp0 : pMap z = 0 := congrArg Prod.fst h0
    have hq0 : qMap z = 0 := congrArg Prod.snd h0
    have hδ0 : mayerVietorisBoundary R hU hV hUV n z = 0 := by
      rcases hab : (eUV n).symm (mayerVietorisBoundary R hU hV hUV n z) with ⟨a, b⟩
      have hδeq : mayerVietorisBoundary R hU hV hUV n z = eUV n (a, b) := by
        rw [← hab, LinearEquiv.apply_symm_apply]
      have hb0 : b = 0 := by
        have hq : qMap z = b := by simp [qMap, hab]
        rw [← hq, hq0]
      have hin0 : mayerVietorisIn R U V n (eUV n (a, b)) = 0 := by
        rw [← hδeq]
        exact (mayerVietoris_exact_left R hU hV hUV n _).mpr ⟨z, rfl⟩
      have ha0 : a = 0 := by
        have hf := congrArg (fun p ↦ eU n p.1) hin0
        rw [hmvIn_fst n a b] at hf
        simpa using hf
      rw [hδeq, ha0, hb0]
      exact map_zero (eUV n)
    obtain ⟨⟨u, v⟩, huv⟩ := (mayerVietoris_exact_right R hU hV hUV n z).mp hδ0
    have hsum : eU (n + 1) u + eV (n + 1) v = 0 := by
      have hp := hsnd_out u v
      rw [huv] at hp
      exact hp.symm.trans hp0
    have heq : mayerVietorisIn R U V (n + 1) (eUV (n + 1) (eU (n + 1) u, 0)) = (u, v) := by
      apply Prod.ext
      · apply (eU (n + 1)).injective
        rw [hmvIn_fst (n + 1) (eU (n + 1) u) 0]
      · apply (eV (n + 1)).injective
        rw [hmvIn_snd (n + 1) (eU (n + 1) u) 0]
        exact (eq_neg_of_add_eq_zero_right hsum).symm
    rw [← huv]
    exact (mayerVietoris_exact_mid R hU hV hUV (n + 1) (u, v)).mpr
      ⟨eUV (n + 1) (eU (n + 1) u, 0), heq⟩
  · -- Surjectivity of `Φ`.
    rintro ⟨y₁, y₀⟩
    have hin0 : mayerVietorisIn R U V n (eUV n (0, y₀)) = 0 := by
      apply Prod.ext
      · apply (eU n).injective
        rw [hmvIn_fst n 0 y₀, Prod.fst_zero, map_zero]
      · apply (eV n).injective
        rw [hmvIn_snd n 0 y₀, neg_zero, Prod.snd_zero, map_zero]
    obtain ⟨z₀, hz₀⟩ :=
      (mayerVietoris_exact_left R hU hV hUV n (eUV n (0, y₀))).mp hin0
    let z := z₀ + mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)
    refine ⟨z, Prod.ext ?_ ?_⟩
    · change pMap z = y₁
      dsimp only [z, pMap]
      rw [map_add]
      change pMap z₀ + singularHomologyMap R ContinuousMap.snd (n + 1)
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = y₁
      rw [hsnd_out, LinearEquiv.apply_symm_apply, map_zero, add_zero, add_sub_cancel]
    · change qMap z = y₀
      have hδout : mayerVietorisBoundary R hU hV hUV n
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = 0 :=
        (mayerVietoris_exact_right R hU hV hUV n _).mpr ⟨_, rfl⟩
      simp only [z, qMap, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, map_add, hδout,
        map_zero, add_zero, hz₀, LinearEquiv.symm_apply_apply, LinearMap.snd_apply]

private theorem base (n : ℕ) : Splitting R Y 0 n := by
  let H : Type := SingularHomology R Y n
  let idH := LinearEquiv.refl R H
  let e : (H × H) ≃ₗ[R] H × H :=
    (LinearEquiv.prodComm R H H).trans (idH.skewProd idH (-LinearMap.id))
  let f := (euclSphereZeroHomeomorphBool.symm.prodCongr (Homeomorph.refl Y)).toHomotopyEquiv
  let ind := homotopyEquivSingularHomologyEquiv R f n
  refine ⟨(e.trans (boolProdSingularHomologyEquiv R Y n)).trans ind, fun a b ↦ ?_⟩
  change SingularHomology R Y n at b
  let z := boolProdSingularHomologyEquiv R Y n (b, a + -b)
  have hf : singularHomologyMap R f.toFun n ≫ singularHomologyMap R ContinuousMap.snd n =
      singularHomologyMap R ContinuousMap.snd n := by
    rw [← singularHomologyMap_comp]
    rfl
  change (singularHomologyMap R f.toFun n ≫ singularHomologyMap R ContinuousMap.snd n) z = a
  rw [hf]
  dsimp only [z]
  rw [singularHomologyMap_snd_boolProd_equiv]
  abel

/-- Mayer–Vietoris over the two punctured spheres gives the splitting, with the
first coordinate induced by projection onto the second factor. -/
theorem splitting [PathConnectedSpace Y] (k n : ℕ) : Splitting R Y k n := by
  induction k generalizing n with
  | zero => exact base R Y n
  | succ k ih =>
    cases n with
    | succ n => exact step R Y k n ih
    | zero =>
      have : PathConnectedSpace (EuclSphere (k + 1)) := euclSphere_pathConnected k
      let e := (TopologyByExample.pathConnectedSingularHomologyZeroEquiv R (X := Y)).trans
        (TopologyByExample.pathConnectedSingularHomologyZeroEquiv R
          (X := EuclSphere (k + 1) × Y)).symm
      let : Unique (Extra R Y (k + 1) 0) := inferInstanceAs (Unique PUnit.{1})
      refine ⟨LinearEquiv.prodUnique.trans e, fun a b ↦ ?_⟩
      apply (TopologyByExample.pathConnectedSingularHomologyZeroEquiv R).injective
      rw [pathConnectedSingularHomologyZeroEquiv_apply, singularHomologyZeroAug_naturality]
      exact LinearEquiv.apply_symm_apply
        (TopologyByExample.pathConnectedSingularHomologyZeroEquiv R) _

theorem torsionFree [PathConnectedSpace Y] [h : TorsionFreeHomologySpace Y] (k : ℕ) :
    TorsionFreeHomologySpace (EuclSphere k × Y) := by
  have he (n : ℕ) (x : Extra ℤ Y k n) (r : ℕ) (hr : r ≠ 0) (hz : r • x = 0) : x = 0 := by
    induction k generalizing n with
    | zero => exact h.out n x r hr hz
    | succ k ih =>
      cases n with
      | zero => exact @Subsingleton.elim PUnit.{1} _ _ _
      | succ n => exact ih n x hz
  refine ⟨fun n x r hr hz ↦ ?_⟩
  obtain ⟨f, _⟩ := splitting ℤ Y k n
  have hp : r • f.symm x = 0 := by rw [← map_nsmul, hz, map_zero]
  apply f.symm.injective
  rw [map_zero]
  exact Prod.ext (h.out n _ r hr (congrArg Prod.fst hp)) (he n _ r hr (congrArg Prod.snd hp))

end TopologyByExample.CWComplexes.SphereProd

end

end _Consolidated_016
