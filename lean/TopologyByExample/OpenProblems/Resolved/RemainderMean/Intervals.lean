/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import TopologyByExample.Spaces.TinyBundle006

/-!
# Rounding on a closed neighbourhood in the real remainder

Choose disjoint compact intervals escaping to infinity on the positive
ray. The hulls of subfamilies remain disjoint for disjoint index sets.
The index sets whose hulls contain a given point of the remainder form
a free ultrafilter, which records that point's interval index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RemainderMean

open Set Filter Topology

open RemainderStars PearlTopologyProceedings2

private def block (n : ℕ) : Set ℝ := Icc (3 * (n : ℝ)) (3 * (n : ℝ) + 2)

private def blocks (A : Set ℕ) := ⋃ n ∈ A, block n

private theorem locallyFinite_block : LocallyFinite block := by
  intro x
  obtain ⟨m, hm⟩ := exists_nat_gt (x + 1)
  refine ⟨Iio (x + 1), Iio_mem_nhds (show x < x + 1 by linarith), (finite_Iio m).subset ?_⟩
  rintro n ⟨y, h₂, h₁⟩
  have hy : y < x + 1 := h₁
  have hn : 3 * (n : ℝ) ≤ y := h₂.1
  exact Nat.cast_lt.mp (show (n : ℝ) < m by linarith [Nat.cast_nonneg (α := ℝ) n])

private theorem closed_blocks (A : Set ℕ) : IsClosed (blocks A) := by
  have he : blocks A = ⋃ n : A, block n := by simp [blocks, iUnion_subtype]
  rw [he]
  exact (locallyFinite_block.comp_injective (Subtype.val_injective (p := (· ∈ A)))).isClosed_iUnion
    fun _ ↦ isClosed_Icc

/-- Closure of the selected intervals in the Čech–Stone compactification. -/
def hull (A : Set ℕ) := closure (stoneCechUnit '' blocks A)

private theorem hull_union (A B : Set ℕ) : hull (A ∪ B) = hull A ∪ hull B := by
  have he : blocks (A ∪ B) = blocks A ∪ blocks B := biUnion_union A B block
  rw [hull, he, image_union, closure_union]
  rfl

private theorem hull_disjoint {A B : Set ℕ} (h : Disjoint A B) : Disjoint (hull A) (hull B) := by
  apply disjoint_stoneCech_hulls (closed_blocks A) (closed_blocks B)
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n, hn, hx₁, hx₂⟩ := mem_iUnion₂.mp hx
  obtain ⟨m, hm, hy₁, hy₂⟩ := mem_iUnion₂.mp hy
  have hne : n ≠ m := fun he ↦ disjoint_left.mp h (he ▸ hn) hm
  rcases hne.lt_or_gt with hlt | hgt
  · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast hlt
    linarith
  · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hgt
    linarith

private theorem hull_mono {A B : Set ℕ} (h : A ⊆ B) : hull A ⊆ hull B := by
  rw [← union_eq_self_of_subset_left h, hull_union]
  exact subset_union_left

private def index (y : StoneCech ℝ) (hy : y ∈ hull univ) : Ultrafilter ℕ :=
  .ofComplNotMemIff {
    sets := {A | y ∈ hull A}
    univ_sets := hy
    sets_of_superset := fun h h' ↦ hull_mono h' h
    inter_sets := by
      intro A B ha hb
      change y ∈ hull A at ha
      change y ∈ hull (A ∩ B)
      rw [← inter_union_sdiff A B, hull_union] at ha
      exact ha.resolve_right fun h ↦ disjoint_left.mp (hull_disjoint disjoint_sdiff_left) h hb
  } (by
    intro A
    change y ∉ hull Aᶜ ↔ y ∈ hull A
    have h : y ∈ hull A ∪ hull Aᶜ := by rw [← hull_union, union_compl_self]; exact hy
    exact ⟨h.resolve_right, fun ha ↦ disjoint_left.mp (hull_disjoint disjoint_compl_right) ha⟩)

/-- The Čech–Stone remainder of the real line. -/
abbrev RealStar := PearlTopologyProceedings2.StoneCechRemainder ℝ

/-- Record the interval index on the part of the remainder covered by the hull. -/
def snap (y : RealStar) (hy : y.val ∈ hull univ) : BetaNatRemainder := by
  refine ⟨index y.val hy, ?_⟩
  rcases (index y.val hy).le_cofinite_or_eq_pure with h | ⟨n, h⟩
  · exact h
  have hn : y.val ∈ hull {n} :=
    show ({n} : Set ℕ) ∈ index y.val hy by rw [h]; exact Ultrafilter.mem_pure.mpr rfl
  have he : blocks {n} = block n := by simp [blocks]
  have hc : IsClosed (stoneCechUnit '' block n) :=
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  rw [hull, he, hc.closure_eq] at hn
  exact (y.prop (image_subset_range _ _ hn)).elim

theorem continuous_snap : Continuous
    (fun y : {y : RealStar // y.val ∈ hull univ} ↦ snap y.val y.prop) := by
  apply continuous_iff_continuousAt.mpr
  intro y
  apply tendsto_nhds.mpr
  intro U hU hy
  obtain ⟨A, ha, hs⟩ := exists_star_subset hU hy
  have hc : IsClosed (hull Aᶜ) := isClosed_closure
  have ho : IsOpen {z : {z : RealStar // z.val ∈ hull univ} | z.val.val ∉ hull Aᶜ} :=
    hc.isOpen_compl.preimage (continuous_subtypeVal.comp continuous_subtypeVal)
  have hn : y.val.val ∉ hull Aᶜ :=
    disjoint_left.mp (hull_disjoint disjoint_compl_right) (show y.val.val ∈ hull A from ha)
  filter_upwards [ho.mem_nhds hn] with z hz
  apply hs
  change A ∈ (snap z.val z.prop).val
  exact Ultrafilter.compl_notMem_iff.mp hz

private def center (n : ℕ) := 3 * (n : ℝ) + 1

private theorem center_mem (n : ℕ) : center n ∈ interior (block n) := by
  apply mem_interior_iff_mem_nhds.mpr
  exact Icc_mem_nhds (by unfold center; linarith) (by unfold center; linarith)

private noncomputable def liftCenter (p : BetaNatRemainder) :=
  Ultrafilter.extend (stoneCechUnit ∘ center) p.val

private theorem lift_limit (p : BetaNatRemainder) :
    Tendsto (stoneCechUnit ∘ center) (p.val : Filter ℕ) (𝓝 (liftCenter p)) :=
  ultrafilter_extend_eq_iff.mp rfl

private theorem lift_mem {p : BetaNatRemainder} {A : Set ℕ} (h : A ∈ p.val) :
    liftCenter p ∈ hull A := by
  apply mem_closure_of_tendsto (lift_limit p)
  filter_upwards [h] with n hn
  exact ⟨_, mem_iUnion₂.mpr ⟨n, hn, interior_subset (center_mem n)⟩, rfl⟩

/-- The map on remainders induced by sending each integer to its interval centre. -/
noncomputable def includeNat (p : BetaNatRemainder) : RealStar := by
  refine ⟨liftCenter p, ?_⟩
  rintro ⟨x, hx⟩
  obtain ⟨m, hm⟩ := exists_nat_gt x
  have hd : Disjoint {x} (blocks (Ici m)) := by
    apply disjoint_singleton_left.mpr
    intro h
    obtain ⟨n, hn, h₁, _⟩ := mem_iUnion₂.mp h
    have h₂ : (m : ℝ) ≤ n := Nat.cast_le.mpr hn
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have hs : Ici m ∈ p.val := p.prop (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop _)
  exact disjoint_left.mp (disjoint_stoneCech_hulls isClosed_singleton (closed_blocks _) hd)
    (subset_closure ⟨x, rfl, hx⟩) (lift_mem hs)

theorem continuous_includeNat : Continuous includeNat :=
  ((continuous_ultrafilter_extend _).comp continuous_subtypeVal).subtype_mk _

theorem snap_includeNat (p : BetaNatRemainder) (h) : snap (includeNat p) h = p :=
  Subtype.ext (Ultrafilter.eq_of_le fun _ ha ↦ lift_mem ha)

theorem includeNat_nhds (p : BetaNatRemainder) :
    {y : RealStar | y.val ∈ hull univ} ∈ 𝓝 (includeNat p) := by
  let T := (interior (blocks univ))ᶜ
  have hs : IsClosed (range center) := by
    rw [← iUnion_singleton_eq_range]
    exact (locallyFinite_block.subset fun n ↦
      singleton_subset_iff.mpr (interior_subset (center_mem n))).isClosed_iUnion
        fun _ ↦ isClosed_singleton
  have hd : Disjoint (range center) T := by
    apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ hn
    have h : block n ⊆ blocks univ := fun _ h ↦ mem_iUnion₂.mpr ⟨n, mem_univ n, h⟩
    exact hn (interior_mono h (center_mem n))
  have hc : (includeNat p).val ∈ closure (stoneCechUnit '' range center) :=
    mem_closure_of_tendsto (lift_limit p)
      (Eventually.of_forall fun n ↦ ⟨center n, mem_range_self n, rfl⟩)
  have hn : (includeNat p).val ∉ closure (stoneCechUnit '' T) :=
    disjoint_left.mp (disjoint_stoneCech_hulls hs isOpen_interior.isClosed_compl hd) hc
  have hU : IsOpen {y : RealStar | y.val ∉ closure (stoneCechUnit '' T)} :=
    isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  have ho := hU.mem_nhds hn
  refine mem_of_superset ho fun y hy ↦ ?_
  have h : y.val ∈ closure (stoneCechUnit '' blocks univ) ∪ closure (stoneCechUnit '' T) := by
    rw [← closure_union, ← image_union]
    apply closure_mono (s := range stoneCechUnit) _ (denseRange_stoneCechUnit y.val)
    rintro _ ⟨x, rfl⟩
    exact ⟨x, (Classical.em (x ∈ interior (blocks univ))).imp (fun h ↦ interior_subset h) id, rfl⟩
  exact h.resolve_right hy

end TopologyByExample.OpenProblems.Resolved.RemainderMean
