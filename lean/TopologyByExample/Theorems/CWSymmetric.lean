/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedCategoryCylinder
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SymmetricQuotients
import TopologyByExample.Theorems.SemimetrizableProperties
import Mathlib.Topology.MetricSpace.Gluing

/-!
# Symmetrizable CW-complexes

A CW-complex is weakly first countable exactly when its closed cells
form a point-finite cover. Equivalently, it is symmetrizable. In one
direction, convergent sequences meet only finitely many open cells.
In the other, the quotient map from the sum of all characteristic
balls has compact fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a weakly first-countable Hausdorff space, taking sequential closures
of a compact-finite family yields a point-finite family. -/
theorem RadialMore.Weak.pointFinite_seqClosure_of_compact_finite [T2Space X]
    [h : RadialMore.Weak X] {ι : Type*} {A : ι → Set X}
    (hf : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite) (x : X) :
    {i | x ∈ seqClosure (A i)}.Finite := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  by_contra hi
  let e := Set.Infinite.natEmbedding {i | x ∈ seqClosure (A i)} hi
  have he (n : ℕ) : (B x n ∩ A (e n)).Nonempty := by
    obtain ⟨u, hu, hut⟩ := (e n).property
    obtain ⟨m, hm⟩ := (SatD.eventually_mem_of_tendsto (B := fun k y ↦ B y k)
      (fun k y ↦ hr y k) ho hut n).exists
    exact ⟨u m, hm, hu m⟩
  choose y hy using he
  have ht : Tendsto y atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U hu hx ↦ ?_
    obtain ⟨m, hm⟩ := (ho U).mp hu x hx
    exact (eventually_ge_atTop m).mono fun n hn ↦ hm (ha x hn (hy n).1)
  refine infinite_range_of_injective (Subtype.val_injective.comp e.injective)
    ((hf _ ht.isCompact_insert_range).subset ?_)
  rintro _ ⟨n, rfl⟩
  exact ⟨y n, Or.inr (mem_range_self n), (hy n).2⟩

namespace CWComplexes

section Structure

variable [T2Space X] [cw : CWComplex (univ : Set X)]

/-- Every point of a closed cell is a sequential limit from its open cell. -/
theorem cw_seqClosure_openCell (n : ℕ) (i : cw.cell n) :
    seqClosure (cwOpenCell n i) = cwClosedCell n i := by
  refine Subset.antisymm (seqClosure_subset_closure.trans ?_) ?_
  · rw [cwOpenCell, RelCWComplex.closure_openCell_eq_closedCell]
  · rintro _ ⟨v, hv, rfl⟩
    have hv' : v ∈ closure (Metric.ball (0 : Fin n → ℝ) 1) := by
      rwa [closure_ball _ one_ne_zero]
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp hv'
    refine ⟨fun m ↦ cw.map n i (u m), fun m ↦ ⟨_, hu m, rfl⟩, ?_⟩
    exact ((cw.continuousOn n i) v hv).tendsto.comp
      (tendsto_nhdsWithin_iff.mpr ⟨hut, Eventually.of_forall fun m ↦
        Metric.ball_subset_closedBall (hu m)⟩)

/-- Each point of a weakly first-countable CW-complex lies in finitely
many closed cells. -/
theorem cw_pointFinite_closedCells_of_weak [RadialMore.Weak X] (x : X) :
    {c : Σ n, cw.cell n | x ∈ cwClosedCell c.1 c.2}.Finite := by
  simp_rw [← cw_seqClosure_openCell]
  exact RadialMore.Weak.pointFinite_seqClosure_of_compact_finite
    (A := fun c : Σ n, cw.cell n ↦ cwOpenCell c.1 c.2)
    (fun _ ↦ cw_isCompact_finite_openCells) x

/-- A point-finite family of closed cells gives symmetrizability through
the quotient from the disjoint sum of characteristic balls. -/
theorem cw_symmetrizable_of_pointFinite_closedCells
    (hf : ∀ x, {c : Σ n, cw.cell n | x ∈ cwClosedCell c.1 c.2}.Finite) :
    Develop.Symmetrizable X := by
  let D (c : Σ n, cw.cell n) := Metric.closedBall (0 : Fin c.1 → ℝ) 1
  let f (c : Σ n, cw.cell n) (v : D c) := cw.map c.1 c.2 v.val
  let q : (Σ c, D c) → X := fun p ↦ f p.1 p.2
  have hq : IsQuotientMap q := by
    refine ⟨isCoinducing_iff.mpr fun U ↦ ?_, fun x ↦ ?_⟩
    · rw [isOpen_sigma_iff, cw_isOpen_iff_preimage_closedBall]
      exact ⟨fun h n i ↦ h ⟨n, i⟩, fun h c ↦ h c.1 c.2⟩
    · obtain ⟨n, i, v, hv, he⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ x))
      exact ⟨⟨⟨n, i⟩, v, hv⟩, he⟩
  let : MetricSpace (Σ c, D c) := Metric.Sigma.metricSpace
  refine Develop.Symmetrizable.of_compact_fibres hq fun x ↦ ?_
  have he : q ⁻¹' {x} = {c : Σ n, cw.cell n | x ∈ cwClosedCell c.1 c.2}.sigma
      (fun c ↦ f c ⁻¹' {x}) := by
    ext ⟨c, v⟩
    exact ⟨fun h ↦ ⟨⟨v, v.property, h⟩, h⟩, And.right⟩
  rw [he]
  refine Set.isCompact_sigma (hf x) fun c _ ↦ ?_
  exact (isClosed_singleton.preimage (cw.continuousOn c.1 c.2).domRestrict).isCompact

/-- A CW-complex is symmetrizable exactly when the closed cells of the
given structure form a point-finite family. -/
theorem cw_symmetrizable_iff_pointFinite_closedCells :
    Develop.Symmetrizable X ↔ ∀ x, {c : Σ n, cw.cell n | x ∈ cwClosedCell c.1 c.2}.Finite := by
  refine ⟨fun _ ↦ ?_, cw_symmetrizable_of_pointFinite_closedCells⟩
  have := RadialMore.weak_symm (X := X)
  exact cw_pointFinite_closedCells_of_weak

end Structure

variable [h : CWComplexSpace X]

/-- Symmetrizability and weak first countability coincide for CW-complexes. -/
theorem cw_symmetrizable_iff_weak : Develop.Symmetrizable X ↔ RadialMore.Weak X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  exact ⟨fun _ ↦ RadialMore.weak_symm,
    fun _ ↦ cw_symmetrizable_of_pointFinite_closedCells cw_pointFinite_closedCells_of_weak⟩

/-- For a CW-complex semimetrizability is equivalent to local compactness. -/
theorem cw_semimetrizable_iff_locallyCompact : Develop.Semi X ↔ LocallyCompactSpace X := by
  have : T2Space X := h.t2
  constructor
  · intro hs
    have := Develop.semi_first (X := X)
    exact cw_locallyCompact_of_fanTightness FanTightness.of_firstCountable.of_strong
  · intro hl
    have := cw_firstCountable_of_locallyCompact (X := X)
    have : Develop.Symmetrizable X := cw_symmetrizable_iff_weak.mpr RadialMore.weak_first
    exact SatD.frechet_t2_symmetrizable_semi

/-- Within symmetrizable CW-complexes the Fréchet–Urysohn property
characterizes local compactness. -/
theorem cw_frechet_iff_locallyCompact_of_symmetrizable [Develop.Symmetrizable X] :
    FrechetUrysohnSpace X ↔ LocallyCompactSpace X := by
  have : T2Space X := h.t2
  refine ⟨fun _ ↦ cw_semimetrizable_iff_locallyCompact.mp
    SatD.frechet_t2_symmetrizable_semi, fun _ ↦ ?_⟩
  have := cw_firstCountable_of_locallyCompact (X := X)
  infer_instance

end CWComplexes

end TopologyByExample
