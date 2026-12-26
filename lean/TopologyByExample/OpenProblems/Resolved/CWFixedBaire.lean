/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Theorems.CWNormal
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# CW-complexes with the fixed-point property are Baire spaces

Suppose that a nonempty open subset `W` of a CW-complex misses a countable intersection of dense
open sets. If `W` meets an open cell `e`, then `W ∩ e` is not open, since otherwise it would be a
nonempty locally compact open set. So `W ∩ e` meets the closure of a cell of larger dimension.
This gives a sequence of cells of increasing dimension and a path `g : [0, ∞) → X` that runs
through them one after the other. A closed cell meets only finitely many of these cells, so the
tails `g [n, ∞)` are closed. A partition of unity gives a continuous function `h : X → [0, ∞)`
with `h (g t) > t` for all `t`, and `g ∘ h` is a continuous map without a fixed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologyByExample.CWComplexes
open scoped NNReal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CWFixedBaire

variable {X : Type} [TopologicalSpace X]

/-- A path to infinity in a normal paracompact space excludes the fixed-point property. -/
theorem not_fixed_of_ray [NormalSpace X] [ParacompactSpace X] {g : ℝ≥0 → X} (hg : Continuous g)
    (hc : ∀ n : ℕ, IsClosed (g '' Ici (n : ℝ≥0))) (he : ⋂ n : ℕ, g '' Ici (n : ℝ≥0) = ∅) :
    ¬FixedPointProperty X := by
  intro hX
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate (s := (univ : Set X)) isClosed_univ
    (fun n : ℕ ↦ (g '' Ici (n : ℝ≥0))ᶜ) (fun n ↦ (hc n).isOpen_compl)
    (by rw [← compl_iInter, he, compl_empty])
  let h (x : X) : ℝ := ∑ᶠ n, ρ n x • ((n : ℝ) + 1)
  have hh : Continuous h := ρ.continuous_finsum_smul fun n x _ ↦ continuousAt_const
  have hlt (t : ℝ≥0) : (t : ℝ) < h (g t) := by
    refine ρ.finsum_smul_mem_convex (g := fun n _ ↦ (n : ℝ) + 1) (t := Ioi (t : ℝ))
      (mem_univ (g t)) (fun n hn ↦ ?_) (convex_Ioi _)
    have h1 : g t ∈ (g '' Ici (n : ℝ≥0))ᶜ := hρ n (subset_tsupport _ hn)
    have h2 : t < n := by
      by_contra hle
      exact h1 ⟨t, not_lt.mp hle, rfl⟩
    have h3 : (t : ℝ) < n := by exact_mod_cast h2
    change (t : ℝ) < (n : ℝ) + 1
    linarith
  obtain ⟨x, hx⟩ := hX.out (fun x ↦ g (h x).toNNReal) (hg.comp (by fun_prop))
  have h1 := hlt (h x).toNNReal
  rw [hx] at h1
  exact absurd (Real.le_coe_toNNReal (h x)) (not_le.mpr h1)

/-- Infinitely many paths, one after the other. -/
def concat {y : ℕ → X} (p : ∀ n, Path (y n) (y (n + 1))) (t : ℝ≥0) : X :=
  (p ⌊t⌋₊).extend (t - ⌊t⌋₊)

theorem concat_eq {y : ℕ → X} (p : ∀ n, Path (y n) (y (n + 1))) {n : ℕ} {t : ℝ≥0}
    (h1 : (n : ℝ≥0) ≤ t) (h2 : t ≤ n + 1) : concat p t = (p n).extend ((t : ℝ) - n) := by
  rcases h2.lt_or_eq with h | rfl
  · rw [concat, (Nat.floor_eq_iff zero_le).mpr ⟨h1, h⟩]
  · have : ⌊(n : ℝ≥0) + 1⌋₊ = n + 1 := by
      rw [← Nat.cast_succ, Nat.floor_natCast]
    rw [concat, this]
    simp

theorem locallyFinite_Icc : LocallyFinite fun n : ℕ ↦ Icc (n : ℝ≥0) (n + 1) := by
  intro t
  refine ⟨Iio (t + 1), Iio_mem_nhds (by simp), ?_⟩
  obtain ⟨N, hN⟩ := exists_nat_gt (t + 1)
  refine (finite_Iio N).subset fun n ⟨s, hs, hst⟩ ↦ ?_
  exact_mod_cast hs.1.trans_lt (lt_trans hst hN)

theorem continuous_concat {y : ℕ → X} (p : ∀ n, Path (y n) (y (n + 1))) :
    Continuous (concat p) := by
  refine locallyFinite_Icc.continuous ?_ (fun n ↦ isClosed_Icc) fun n ↦ ?_
  · refine eq_univ_of_forall fun t ↦ mem_iUnion.mpr
      ⟨⌊t⌋₊, Nat.floor_le zero_le, (Nat.lt_floor_add_one t).le⟩
  · refine ContinuousOn.congr (f := fun t : ℝ≥0 ↦ (p n).extend ((t : ℝ) - n)) ?_
      fun t ht ↦ concat_eq p ht.1 ht.2
    exact ((p n).continuous_extend.comp (by fun_prop)).continuousOn

section Cells

variable [T2Space X] [cw : Topology.CWComplex (univ : Set X)]

/-- A closed cell does not meet the other open cells of at least the same dimension. -/
theorem disjoint_closedCell {n m : ℕ} (i : cw.cell n) (j : cw.cell m) (hle : m ≤ n)
    (hne : (⟨m, j⟩ : Σ k, cw.cell k) ≠ ⟨n, i⟩) : Disjoint (cwClosedCell m j) (cwOpenCell n i) := by
  have hdis : Disjoint (Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j)
      (cwOpenCell n i) :=
    (Topology.CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X)) (j := i)
      (show (m : ℕ∞) ≤ n by exact_mod_cast hle)).mono_left
      (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) m j)
  rw [cwClosedCell,
    ← Topology.CWComplex.cellFrontier_union_openCell_eq_closedCell (C := (univ : Set X)) m j,
    disjoint_union_left]
  exact ⟨hdis, cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne⟩

/-- If no closed cell of larger dimension meets the part of `U` in an open cell, then this part is
open. -/
theorem isOpen_part {U : Set X} (hu : IsOpen U) {n : ℕ} (i : cw.cell n)
    (hmax : ∀ m, n < m → ∀ j : cw.cell m, Disjoint (U ∩ cwOpenCell n i) (cwClosedCell m j)) :
    IsOpen (U ∩ cwOpenCell n i) := by
  apply isClosed_compl_iff.mp
  refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
  change IsClosed (_ ∩ cwClosedCell m j)
  have hcl : IsClosed (cwClosedCell m j) := Topology.CWComplex.isClosed_closedCell
  by_cases h : (⟨m, j⟩ : Σ k, cw.cell k) = ⟨n, i⟩
  · obtain ⟨rfl, h⟩ := Sigma.mk.inj_iff.mp h
    obtain rfl := eq_of_heq h
    have hd : Disjoint (Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j)
        (cwOpenCell m j) :=
      (Topology.CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X)) (j := j)
        (show (m : ℕ∞) ≤ m from le_rfl)).mono_left
        (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) m j)
    have he : cwClosedCell m j =
        Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j ∪ cwOpenCell m j :=
      (Topology.CWComplex.cellFrontier_union_openCell_eq_closedCell (C := (univ : Set X)) m j).symm
    rw [show (U ∩ cwOpenCell m j)ᶜ ∩ cwClosedCell m j = (Uᶜ ∩ cwClosedCell m j) ∪
        Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j from by
          rw [he]
          ext x
          have hne (hx : x ∈ Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j) :
              x ∉ cwOpenCell m j := disjoint_left.mp hd hx
          simp only [mem_inter_iff, mem_union, mem_compl_iff]
          tauto]
    exact (hu.isClosed_compl.inter hcl).union Topology.CWComplex.isClosed_cellFrontier
  · have hd : Disjoint (U ∩ cwOpenCell n i) (cwClosedCell m j) := by
      rcases le_or_gt m n with hle | hlt
      · exact (disjoint_closedCell i j hle h).symm.mono_left inter_subset_right
      · exact hmax m hlt j
    rw [inter_eq_right.mpr hd.symm.subset_compl_right]
    exact hcl

omit [T2Space X] in
/-- A path in a closed cell to a point of the open cell. -/
theorem exists_path {n : ℕ} (i : cw.cell n) {a b : X} (ha : a ∈ cwClosedCell n i)
    (hb : b ∈ cwOpenCell n i) :
    ∃ p : Path a b, ∀ t : I, 0 < t → p t ∈ cwOpenCell n i := by
  obtain ⟨u, hu, rfl⟩ := ha
  obtain ⟨v, hv, rfl⟩ := hb
  have hm (t : I) : (1 - (t : ℝ)) • u + (t : ℝ) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 :=
    convex_closedBall _ _ hu (Metric.ball_subset_closedBall hv)
      (sub_nonneg.mpr t.property.2) t.property.1 (by ring)
  refine ⟨⟨⟨fun t ↦ cw.map n i ((1 - (t : ℝ)) • u + (t : ℝ) • v), ?_⟩, ?_, ?_⟩, fun t ht ↦ ?_⟩
  · exact (cw.continuousOn n i).comp_continuous (by fun_prop) hm
  · simp; rfl
  · simp; rfl
  · refine ⟨_, ?_, rfl⟩
    rw [mem_ball_zero_iff] at hv ⊢
    rw [mem_closedBall_zero_iff] at hu
    have ht' : (0 : ℝ) < t := ht
    have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
    calc ‖(1 - (t : ℝ)) • u + (t : ℝ) • v‖ ≤ ‖(1 - (t : ℝ)) • u‖ + ‖(t : ℝ) • v‖ :=
          norm_add_le _ _
      _ = (1 - (t : ℝ)) * ‖u‖ + t * ‖v‖ := by
          rw [norm_smul, norm_smul, Real.norm_of_nonneg ht1, Real.norm_of_nonneg ht'.le]
      _ < 1 := by nlinarith

/-- A sequence of cells of increasing dimension, each meeting the closure of the next one, gives
a path to infinity. -/
theorem not_fixed_of_cells [NormalSpace X] [ParacompactSpace X] (c : ℕ → Σ n, cw.cell n)
    (hc : StrictMono fun n ↦ (c n).1)
    (h : ∀ n, (cwOpenCell (c n).1 (c n).2 ∩ cwClosedCell (c (n + 1)).1 (c (n + 1)).2).Nonempty) :
    ¬FixedPointProperty X := by
  choose y hy hy' using h
  choose p hp using fun n ↦ exists_path (c (n + 1)).2 (hy' n) (hy (n + 1))
  have hinj : Function.Injective c := fun a b hab ↦ hc.injective (congrArg Sigma.fst hab)
  have hmem {n : ℕ} {t : ℝ≥0} (h1 : (n : ℝ≥0) < t) (h2 : t ≤ n + 1) :
      concat p t ∈ cwOpenCell (c (n + 1)).1 (c (n + 1)).2 := by
    have h1' : (n : ℝ) < t := by exact_mod_cast h1
    have h2' : (t : ℝ) ≤ n + 1 := by exact_mod_cast h2
    rw [concat_eq p h1.le h2, Path.extend_apply _ ⟨by linarith, by linarith⟩]
    exact hp n _ (Subtype.mk_lt_mk.mpr (by simpa using h1'))
  have hfin {K : Set X} (hK : IsCompact K) : ∃ N : ℕ, ∀ t : ℝ≥0, concat p t ∈ K → t ≤ N := by
    obtain ⟨N, hN⟩ := ((cw_isCompact_finite_openCells hK).preimage hinj.injOn).bddAbove
    refine ⟨N, fun t ht ↦ ?_⟩
    by_contra hlt
    have hpos : 0 < t := lt_of_le_of_lt zero_le (not_le.mp hlt)
    obtain ⟨n, hn⟩ : ∃ n : ℕ, ⌈t⌉₊ = n + 1 :=
      Nat.exists_eq_succ_of_ne_zero (Nat.ceil_pos.mpr hpos).ne'
    have h1 : (n : ℝ≥0) < t := Nat.lt_ceil.mp (by omega)
    have h2 : t ≤ n + 1 := by
      have := Nat.le_ceil t
      rw [hn] at this
      exact_mod_cast this
    have h3 : n + 1 ≤ N := hN ⟨_, ht, hmem h1 h2⟩
    exact hlt (h2.trans (by exact_mod_cast h3))
  have hcont := continuous_concat p
  refine not_fixed_of_ray hcont (fun n ↦ ?_) ?_
  · refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
    change IsClosed (_ ∩ cwClosedCell m j)
    have hK : IsCompact (cwClosedCell m j) := Topology.CWComplex.isCompact_closedCell
    obtain ⟨N, hN⟩ := hfin hK
    have he : concat p '' Ici (n : ℝ≥0) ∩ cwClosedCell m j =
        concat p '' Icc (n : ℝ≥0) N ∩ cwClosedCell m j := by
      ext x
      constructor
      · rintro ⟨⟨t, ht, rfl⟩, hx⟩
        exact ⟨⟨t, ⟨ht, hN t hx⟩, rfl⟩, hx⟩
      · rintro ⟨⟨t, ht, rfl⟩, hx⟩
        exact ⟨⟨t, ht.1, rfl⟩, hx⟩
    rw [he]
    exact (isCompact_Icc.image hcont).isClosed.inter hK.isClosed
  · refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨N, hN⟩ := hfin (isCompact_singleton (x := x))
    obtain ⟨t, ht, htx⟩ := mem_iInter.mp hx (N + 1)
    have h1 := hN t htx
    have h2 : ((N + 1 : ℕ) : ℝ≥0) ≤ N := le_trans ht h1
    have h3 : N + 1 ≤ N := by exact_mod_cast h2
    omega

end Cells

/-- Every CW-complex with the fixed-point property is a Baire space. -/
theorem baireSpace [h : CWComplexSpace X] (hX : FixedPointProperty X) : BaireSpace X := by
  have : T2Space X := h.t2
  have : ParacompactSpace X := cw_paracompact
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun W hW hne ↦ ?_⟩
  by_contra hempty
  have step (c : {c : Σ n, cw.cell n // (W ∩ cwOpenCell c.1 c.2).Nonempty}) :
      ∃ d : {c : Σ n, cw.cell n // (W ∩ cwOpenCell c.1 c.2).Nonempty}, c.val.1 < d.val.1 ∧
        (cwOpenCell c.val.1 c.val.2 ∩ cwClosedCell d.val.1 d.val.2).Nonempty := by
    obtain ⟨⟨n, i⟩, hi⟩ := c
    by_contra hno
    have hv : IsOpen (W ∩ cwOpenCell n i) := by
      refine isOpen_part hW i fun m hm j ↦ ?_
      by_contra hj
      obtain ⟨y, ⟨hyW, hyi⟩, hyj⟩ := not_disjoint_iff.mp hj
      refine hno ⟨⟨⟨m, j⟩, ?_⟩, hm, y, hyi, hyj⟩
      rw [cwClosedCell, ← Topology.RelCWComplex.closure_openCell_eq_closedCell] at hyj
      exact mem_closure_iff.mp hyj W hW hyW
    refine hempty ?_
    let V := W ∩ cwOpenCell n i
    have hs : V ⊆ cwClosedCell n i := inter_subset_right.trans
      (Topology.CWComplex.openCell_subset_closedCell _ _)
    have : CompactSpace (cwClosedCell n i) :=
      isCompact_iff_compactSpace.mp Topology.CWComplex.isCompact_closedCell
    have : LocallyCompactSpace V :=
      (IsOpenEmbedding.inclusion hs (hv.preimage continuous_subtypeVal)).locallyCompactSpace
    have : Nonempty V := hi.to_subtype
    obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
      (continuous_subtypeVal (p := (· ∈ V)))) (fun n ↦
        (hd n).preimage hv.isOpenMap_subtypeVal)).nonempty
    exact ⟨y.val, y.property.1, mem_iInter.mpr (fun n ↦ mem_iInter.mp hy n)⟩
  obtain ⟨x, hx⟩ := hne
  have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
    Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
    x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
  choose s hs hs' using step
  let c (k : ℕ) := s^[k] ⟨⟨n, i⟩, x, hx, hi⟩
  have hcs (k : ℕ) : c (k + 1) = s (c k) := Function.iterate_succ_apply' _ _ _
  refine not_fixed_of_cells (fun k ↦ (c k).val) (strictMono_nat_of_lt_succ fun k ↦ ?_)
    (fun k ↦ ?_) hX
  · rw [hcs]; exact hs _
  · rw [hcs]; exact hs' _

/-- Every CW-complex with the fixed-point property is a Baire space. -/
public theorem op9076 : ¬FrontierMined.Curated100Frontier9076 := by
  rintro ⟨X, _, h, hX, hb⟩
  exact hb (baireSpace hX)

/-- No CW-complex with the fixed-point property is meagre in itself. -/
public theorem op8531 : ¬FrontierMined.Curated100Frontier8531 := by
  rintro ⟨X, _, h, hX, hb⟩
  have := baireSpace hX
  obtain ⟨x, -⟩ := hX.out id continuous_id
  have : Nonempty X := ⟨x⟩
  exact hb (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)

end TopologyByExample.OpenProblems.Resolved.CWFixedBaire
