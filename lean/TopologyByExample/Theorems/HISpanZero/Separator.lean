/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Clopens
public import TopologyByExample.Theorems.HISpanZero.Colours
public import TopologyByExample.Theorems.HISpanZero.Walk
import Mathlib.Tactic.Linarith

/-!
# A finite separator from surjective semispan zero

Choose a fine walk in the second factor that visits one omitted slice of every
member of the finite clopen cover. A point off the diagonal has the upper colour
as soon as one of its clopen sets has had its slice visited. Consecutive points
over the same first coordinate keep their colour whenever both stay off the
diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X : Type*} {K : Set (X × X)}

private def row (z : X) (V : Set K) : Set X :=
  (fun x ↦ (x, z)) ⁻¹' (Subtype.val '' V)

private theorem row_closed [MetricSpace X] [CompactSpace K] {V : Set K} (hv : IsClosed V) (z : X) :
    IsClosed (row z V) :=
  (hv.isCompact.image continuous_subtypeVal).isClosed.preimage
    (continuous_id.prodMk continuous_const)

private theorem split_rows {V : Set K} {z : X} : Disjoint (row z Vᶜ) (row z V) := by
  rw [disjoint_left]
  rintro x ⟨p, hp, he⟩ ⟨q, hq, he'⟩
  exact hp ((show p = q from Subtype.ext (he.trans he'.symm)).symm ▸ hq)

/-- The second coordinate of a clopen set cannot equal its omitted slice.
Consequently the cut by the time each slice was visited is stable on adjacent rows. -/
private theorem stable {ι : Type*} {V : ι → Set K} {z : ℕ → X} {t : ι → ℕ}
    (ht : ∀ j, ∀ p ∈ V j, p.val.2 ≠ z (t j))
    {p q : K} (h : ∀ j, p ∈ V j ↔ q ∈ V j) {i : ℕ} (hq : q.val.2 = z (i + 1)) :
    (p ∈ ⋃ j : {j // t j ≤ i}, V j.val) ↔
    (q ∈ ⋃ j : {j // t j ≤ i + 1}, V j.val) := by
  constructor
  · intro hp
    obtain ⟨⟨j, hj⟩, hm⟩ := mem_iUnion.mp hp
    exact mem_iUnion.mpr ⟨⟨j, Nat.le_succ_of_le hj⟩, (h j).mp hm⟩
  · intro hq'
    obtain ⟨⟨j, hj⟩, hm⟩ := mem_iUnion.mp hq'
    have hne : t j ≠ i + 1 := fun he ↦ ht j q hm (by rw [he, hq])
    exact mem_iUnion.mpr ⟨⟨j, by omega⟩, (h j).mpr hm⟩

/-- A compact connected space of surjective semispan zero has a finite two-colour
separator along a walk of any prescribed positive mesh. -/
theorem SurjectiveSemispanZero.exists_colours [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (hs : SurjectiveSemispanZero X) {r : ℝ} (hr : 0 < r) :
    ∃ (n : ℕ) (z : ℕ → X), n % 2 = 1 ∧
      (∀ i, dist (z i) (z (i + 1)) < r) ∧
      Nonempty (Colours (fun i : Fin n ↦ Metric.closedBall (z i) (2 * r))) := by
  let K := {p : X × X | r ≤ dist p.1 p.2}
  have hk : IsCompact K := (isClosed_le continuous_const continuous_dist).isCompact
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨ι, hι, V, y, hv, hc, hm⟩ := hs.exists_slice_cover hk (by
    intro p hp he
    have h : r ≤ dist p.1 p.2 := hp
    rw [he, dist_self] at h
    exact hr.not_ge h)
  obtain ⟨δ, hδ, hu⟩ := uniform_clopens hv
  obtain ⟨n, z, ho, hz, hzy⟩ := exists_odd_walk (lt_min hδ hr) (finite_range y)
  choose t htn ht using fun j ↦ hzy (y j) (mem_range_self j)
  let U (i : ℕ) : Set K := ⋃ j : {j // t j ≤ i}, V j.val
  have hU (i : ℕ) : IsClopen (U i) := isClopen_iUnion_of_finite fun j ↦ hv j.val
  have hzt (j : ι) (p : K) (hp : p ∈ V j) : p.val.2 ≠ z (t j) := by
    rw [ht j]
    exact hm j p hp
  have hzr (i) := (lt_min_iff.mp (hz i)).2
  refine ⟨n, z, ho, hzr, ⟨fun i ↦ row (z i) (U i)ᶜ, fun i ↦ row (z i) (U i),
    fun i ↦ row_closed (hU i).compl.isClosed _, fun i ↦ row_closed (hU i).isClosed _,
    fun _ ↦ split_rows, ?_, ?_, ?_⟩⟩
  · apply eq_empty_of_forall_notMem
    rintro x ⟨p, hp, he⟩
    obtain ⟨⟨j, hj⟩, hv'⟩ := mem_iUnion.mp hp
    exact hzt j p hv' (by rw [Nat.eq_zero_of_le_zero hj, he])
  · apply eq_empty_of_forall_notMem
    rintro x ⟨p, hp, _⟩
    obtain ⟨j, hj⟩ := hc p
    exact hp (mem_iUnion.mpr ⟨⟨j, htn j⟩, hj⟩)
  · intro i x hx
    have hx' := lt_of_not_ge (mt Metric.mem_closedBall.mpr hx)
    let p : K := ⟨(x, z i), show r ≤ dist x (z i) by linarith⟩
    let q : K := ⟨(x, z (i.val + 1)), show r ≤ dist x (z (i.val + 1)) by
      linarith [hzr i, dist_triangle_right x (z i) (z (i.val + 1))]⟩
    have hpq : dist p q < δ := by
      change dist (x, z i) (x, z (i.val + 1)) < δ
      rw [Prod.dist_eq, dist_self, max_lt_iff]
      exact ⟨hδ, (lt_min_iff.mp (hz i)).1⟩
    have he : p ∈ U i ↔ q ∈ U (i.val + 1) := stable hzt (hu hpq) rfl
    by_cases h : p ∈ U i
    · exact .inr ⟨⟨p, h, rfl⟩, q, he.mp h, rfl⟩
    · exact .inl ⟨⟨p, h, rfl⟩, q, he.not.mp h, rfl⟩

end TopologyByExample.HISpanZero
