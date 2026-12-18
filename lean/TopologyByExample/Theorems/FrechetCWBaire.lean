/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.StarMetrization
import all TopologyByExample.Spaces.StarMetrization

/-!
# Fréchet–Urysohn CW-complexes are Baire spaces

Let `X` be a CW-complex and write `Hₙ` for the union of the open cells of dimension greater
than `n`. A compact set meets only finitely many cells, so it misses `Hₙ` for large `n`.

Suppose that `X` is Fréchet–Urysohn and that `V` is a nonempty open set in which every `Hₙ` is
dense. Take `x ∈ V`, a sequence `bₙ → x` in `V \ {x}`, and for each `n` a sequence `aₙₘ → bₙ`
in `(V ∩ Hₙ) \ {x, bₙ}`. Then `x` lies in the closure of the set of all `aₙₘ`, so a sequence of
these points converges to `x`. That sequence and `x` form a compact set, which misses some `H_D`,
so the sequence uses only the rows `n < D`. The closure of those finitely many rows consists of
the rows together with the limits `bₙ`, which does not contain `x`: a contradiction.

So every nonempty open set `V` has a nonempty open part `U` that meets only cells of dimension at
most some `N`. The part of `U` in a cell of largest dimension meeting `U` is open and lies in a
compact closed cell, so it is a nonempty locally compact open set. Hence `X` is a Baire space,
and there is no Fréchet–Urysohn CW-complex that is not a Baire space.

The declarations are in the namespace `TopologyByExample.FrechetCWBaire`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.CWComplexes

namespace TopologyByExample.FrechetCWBaire

variable {X : Type*} [TopologicalSpace X]

/-- The union of the open cells of dimension greater than `n`. -/
def high [cw : Topology.CWComplex (univ : Set X)] (n : ℕ) : Set X :=
  ⋃ (k : ℕ) (_ : n < k) (i : cw.cell k), cwOpenCell k i

/-- The sets `high n` decrease with `n`. -/
theorem high_anti [Topology.CWComplex (univ : Set X)] {m n : ℕ} (h : m ≤ n) :
    high (X := X) n ⊆ high m := by
  intro y hy
  simp only [high, mem_iUnion] at hy ⊢
  obtain ⟨k, hk, i, hi⟩ := hy
  exact ⟨k, lt_of_le_of_lt h hk, i, hi⟩

/-- A compact set misses all cells of large dimension. -/
theorem exists_disjoint_high [T2Space X] [cw : Topology.CWComplex (univ : Set X)] {K : Set X}
    (hK : IsCompact K) : ∃ D, Disjoint K (high D) := by
  obtain ⟨D, hD⟩ := ((cw_isCompact_finite_openCells hK).image Sigma.fst).bddAbove
  refine ⟨D, disjoint_left.mpr fun y hyK hy ↦ ?_⟩
  simp only [high, mem_iUnion] at hy
  obtain ⟨k, hk, i, hi⟩ := hy
  exact absurd (hD ⟨⟨k, i⟩, ⟨y, hyK, hi⟩, rfl⟩) (not_le.mpr hk)

/-- If every `high n` is dense in `V`, each point of `V` is a limit of points of `V ∩ high n`
avoiding a given compact set. -/
theorem mem_closure_sdiff [T2Space X] [Topology.CWComplex (univ : Set X)] {V K : Set X}
    (hV : ∀ n, V ⊆ closure (V ∩ high n)) (hK : IsCompact K) {b : X} (hb : b ∈ V) (n : ℕ) :
    b ∈ closure ((V ∩ high n) \ K) := by
  obtain ⟨D, hD⟩ := exists_disjoint_high hK
  refine mem_closure_iff.mpr fun o ho hbo ↦ ?_
  obtain ⟨y, hyo, hyV, hy⟩ := mem_closure_iff.mp (hV (max n D) hb) o ho hbo
  exact ⟨y, hyo, ⟨hyV, high_anti (le_max_left _ _) hy⟩,
    fun hyK ↦ disjoint_left.mp hD hyK (high_anti (le_max_right _ _) hy)⟩

/-- In a Fréchet–Urysohn CW-complex, cells of large dimension are not dense in a nonempty open
set. -/
theorem exists_not_subset_closure_high [T2Space X] [FrechetUrysohnSpace X]
    [Topology.CWComplex (univ : Set X)] {V : Set X} (hne : V.Nonempty) :
    ∃ n, ¬ V ⊆ closure (V ∩ high n) := by
  by_contra! hV
  obtain ⟨x, hx⟩ := hne
  obtain ⟨b, hbm, hbx⟩ := mem_closure_iff_seq_limit.mp
    (mem_closure_sdiff hV (isCompact_singleton (x := x)) hx 0)
  choose a ham hab using fun n ↦ mem_closure_iff_seq_limit.mp
    (mem_closure_sdiff hV ((isCompact_singleton (x := x)).insert (b n)) (hbm n).1.1 n)
  let A := ⋃ n, range (a n)
  have hxA : x ∈ closure A := by
    have hb : range b ⊆ closure A := by
      rintro _ ⟨n, rfl⟩
      exact closure_mono (subset_iUnion (fun n ↦ range (a n)) n)
        (mem_closure_of_tendsto (hab n) (Eventually.of_forall fun m ↦ mem_range_self m))
    exact closure_minimal hb isClosed_closure
      (mem_closure_of_tendsto hbx (Eventually.of_forall fun n ↦ mem_range_self n))
  obtain ⟨u, huA, hux⟩ := mem_closure_iff_seq_limit.mp hxA
  obtain ⟨D, hD⟩ := exists_disjoint_high hux.isCompact_insert_range
  have hsub : range u ⊆ ⋃ n ∈ Iio D, range (a n) := by
    rintro _ ⟨k, rfl⟩
    obtain ⟨n, m, hm⟩ : ∃ n m, a n m = u k := by simpa [A] using huA k
    have hn : n < D := not_le.mp fun hle ↦ disjoint_left.mp hD
      (mem_insert_of_mem _ (mem_range_self k)) (hm ▸ high_anti hle (ham n m).1.2)
    exact mem_biUnion hn ⟨m, hm⟩
  have hx' : x ∈ closure (⋃ n ∈ Iio D, range (a n)) := closure_mono hsub
    (mem_closure_of_tendsto hux (Eventually.of_forall fun k ↦ mem_range_self k))
  rw [(finite_Iio D).closure_biUnion] at hx'
  obtain ⟨n, -, hxn⟩ := mem_iUnion₂.mp hx'
  have hcl : closure (range (a n)) ⊆ insert (b n) (range (a n)) :=
    closure_minimal (subset_insert _ _) (hab n).isCompact_insert_range.isClosed
  rcases hcl hxn with h | ⟨m, hm⟩
  · exact (hbm n).2 (h ▸ rfl)
  · exact (ham n m).2 (Or.inr hm)

/-- Every Fréchet–Urysohn CW-complex is a Baire space. -/
theorem baireSpace [h : CWComplexSpace X] [FrechetUrysohnSpace X] : BaireSpace X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U₀ hu₀ hne₀ ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_not_subset_closure_high hne₀
  obtain ⟨x, hxU, hx⟩ := not_subset.mp hN
  have hx' := mt mem_closure_iff.mpr hx
  push Not at hx'
  obtain ⟨o, hoo, hxo, hdisj⟩ := hx'
  let U := o ∩ U₀
  have hu : IsOpen U := hoo.inter hu₀
  let dims := {m : ℕ | ∃ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty}
  have hb : BddAbove dims := by
    refine ⟨N, fun m ⟨j, y, hyU, hyj⟩ ↦ not_lt.mp fun hgt ↦ ?_⟩
    refine eq_empty_iff_forall_notMem.mp hdisj y ⟨hyU.1, hyU.2, ?_⟩
    simp only [high, mem_iUnion]
    exact ⟨m, hgt, j, hyj⟩
  have hne : dims.Nonempty := by
    have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
      x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
    exact ⟨n, i, x, ⟨hxo, hxU⟩, hi⟩
  obtain ⟨i, hi⟩ := Nat.sSup_mem hne hb
  let V := U ∩ cwOpenCell (sSup dims) i
  have hv : IsOpen V := open_inter_of_max hu i fun m j hj ↦ le_csSup hb ⟨j, hj⟩
  have hs : V ⊆ cwClosedCell (sSup dims) i := inter_subset_right.trans
    (Topology.CWComplex.openCell_subset_closedCell _ _)
  have : CompactSpace (cwClosedCell (sSup dims) i) :=
    isCompact_iff_compactSpace.mp Topology.CWComplex.isCompact_closedCell
  have : LocallyCompactSpace V :=
    (IsOpenEmbedding.inclusion hs (hv.preimage continuous_subtypeVal)).locallyCompactSpace
  have : Nonempty V := hi.to_subtype
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
    (continuous_subtypeVal (p := (· ∈ V)))) (fun n ↦
      (hd n).preimage hv.isOpenMap_subtypeVal)).nonempty
  exact ⟨y.val, y.property.1.2, mem_iInter.mpr (fun n ↦ mem_iInter.mp hy n)⟩

end TopologyByExample.FrechetCWBaire
