/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Kuratowski
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Auxiliary facts for marked railway trees

* `subset_closure_diff`: removing finitely many points from a set dense in a set without isolated
  points keeps it dense there.
* `exists_seq_dense_tail`, `exists_seq_dense`: injective sequences with dense tails in a separable
  set without isolated points, and injective sequences with dense range in an infinite separable
  set.
* `isGδ_inter_preimage`: the preimage of a `G_δ` set under a map continuous on an open set.
* `exists_isGδ_embedding`: every nonempty completely metrizable separable space embeds in the open
  unit ball of `ℓ^∞` with `G_δ` range.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open scoped lp ENNReal

namespace TopologyByExample.MarkerBase

section Dense

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- If `D ⊆ P` is dense in `P` and no point of `P` is isolated in `P`, then removing finitely many
points from `D` keeps it dense in `P`. -/
theorem subset_closure_diff {P D G : Set X} (hPD : P ⊆ closure D)
    (hperf : ∀ p ∈ P, p ∈ closure (P \ {p})) (hG : G.Finite) : P ⊆ closure (D \ G) := by
  intro p hp
  rw [_root_.mem_closure_iff]
  intro U hU hpU
  have hU' : IsOpen (U \ (G \ {p})) := hU.sdiff (hG.subset sdiff_subset).isClosed
  obtain ⟨q, hqU, hqP, hqp⟩ := _root_.mem_closure_iff.mp (hperf p hp) _ hU' ⟨hpU, fun h ↦ h.2 rfl⟩
  have hV : IsOpen ((U \ (G \ {p})) \ {p}) := hU'.sdiff isClosed_singleton
  obtain ⟨d, ⟨⟨hdU, hdG⟩, hdp⟩, hdD⟩ := _root_.mem_closure_iff.mp (hPD hqP) _ hV ⟨hqU, hqp⟩
  exact ⟨d, hdU, hdD, fun hd ↦ hdG ⟨hd, hdp⟩⟩

/-- An enumeration of a countable set dense in a nonempty set without isolated points has dense
tails. -/
theorem exists_seq_of_countable {P D : Set X} (hP : P.Nonempty) (hDc : D.Countable)
    (hPD : P ⊆ closure D) (hperf : ∀ p ∈ P, p ∈ closure (P \ {p})) :
    ∃ a : ℕ → X, Function.Injective a ∧ range a = D ∧ ∀ p ∈ P, ∀ n, p ∈ closure (a '' Ici n) := by
  have hinf : D.Infinite := by
    intro hfin
    obtain ⟨p, hp⟩ := hP
    have h := subset_closure_diff hPD hperf (finite_singleton p) hp
    rw [((hfin.subset sdiff_subset).isClosed).closure_eq] at h
    exact h.2 rfl
  obtain ⟨_⟩ := Set.countable_infinite_iff_nonempty_denumerable.mp ⟨hDc, hinf⟩
  let e : D ≃ ℕ := Denumerable.eqv D
  refine ⟨fun n ↦ (e.symm n).val, Subtype.val_injective.comp e.symm.injective, ?_, ?_⟩
  · ext x
    constructor
    · rintro ⟨n, rfl⟩; exact (e.symm n).property
    · intro hx; exact ⟨e ⟨x, hx⟩, by simp⟩
  · intro p hp n
    refine closure_mono ?_ (subset_closure_diff hPD hperf
      ((finite_Iio n).image fun n ↦ (e.symm n).val) hp)
    rintro x ⟨hxD, hxn⟩
    refine ⟨e ⟨x, hxD⟩, ?_, by simp⟩
    by_contra hlt
    simp only [mem_Ici, not_le] at hlt
    exact hxn ⟨e ⟨x, hxD⟩, mem_Iio.mpr hlt, by simp⟩

variable [PseudoMetrizableSpace X]

/-- A nonempty separable set without isolated points carries an injective sequence avoiding a
given finite set, all of whose tails are dense in it. -/
theorem exists_seq_dense_tail {P F : Set X} (hP : P.Nonempty) (hS : IsSeparable P)
    (hperf : ∀ p ∈ P, p ∈ closure (P \ {p})) (hF : F.Finite) :
    ∃ a : ℕ → X, Function.Injective a ∧ (∀ n, a n ∈ P ∧ a n ∉ F) ∧
      ∀ p ∈ P, ∀ n, p ∈ closure (a '' Ici n) := by
  obtain ⟨D, hDsub, hDc, hdense⟩ := (hS.mono (sdiff_subset (t := F))).exists_countable_dense_subset
  have hPD : P ⊆ closure D :=
    (subset_closure_diff (subset_closure (s := P)) hperf hF).trans
      (closure_mono hdense |>.trans closure_closure.subset)
  obtain ⟨a, ha, hrange, htail⟩ := exists_seq_of_countable hP hDc hPD hperf
  refine ⟨a, ha, fun n ↦ ?_, htail⟩
  exact hDsub (hrange ▸ mem_range_self n)

omit [T1Space X] in
/-- An infinite separable set carries an injective sequence with dense range. -/
theorem exists_seq_dense {P : Set X} (hP : P.Infinite) (hS : IsSeparable P) :
    ∃ a : ℕ → X, Function.Injective a ∧ (∀ n, a n ∈ P) ∧ P ⊆ closure (range a) := by
  obtain ⟨D, hDsub, hDc, hdense⟩ := hS.exists_countable_dense_subset
  let f : ℕ ↪ P := hP.natEmbedding P
  let D' : Set X := D ∪ range fun n ↦ (f n).val
  have hD'c : D'.Countable := hDc.union (countable_range _)
  have hD'i : D'.Infinite := fun h ↦ infinite_range_of_injective
    (Subtype.val_injective.comp f.injective) (h.subset subset_union_right)
  obtain ⟨_⟩ := Set.countable_infinite_iff_nonempty_denumerable.mp ⟨hD'c, hD'i⟩
  let e : D' ≃ ℕ := Denumerable.eqv D'
  have hrange : range (fun n ↦ (e.symm n).val) = D' := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩; exact (e.symm n).property
    · intro hx; exact ⟨e ⟨x, hx⟩, by simp⟩
  refine ⟨fun n ↦ (e.symm n).val, Subtype.val_injective.comp e.symm.injective, fun n ↦ ?_, ?_⟩
  · rcases (e.symm n).property with h | ⟨k, hk⟩
    · exact hDsub h
    · change (e.symm n).val ∈ P
      rw [← hk]; exact (f k).property
  · rw [hrange]
    exact hdense.trans (closure_mono subset_union_left)

end Dense

/-- The preimage of a `G_δ` set under a map continuous on an open set, intersected with that set,
is `G_δ`. -/
theorem isGδ_inter_preimage {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {O : Set X}
    {g : X → Y} {C : Set Y} (hO : IsOpen O) (hg : ContinuousOn g O) (hC : IsGδ C) :
    IsGδ (O ∩ g ⁻¹' C) := by
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hC
  rw [preimage_iInter, inter_iInter]
  exact IsGδ.iInter_of_isOpen fun n ↦ hg.isOpen_inter_preimage hO (hU n)

/-- Every nonempty completely metrizable separable space embeds in the open unit ball of `ℓ^∞`
with `G_δ` range. -/
theorem exists_isGδ_embedding (X : Type*) [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    [SeparableSpace X] [Nonempty X] :
    ∃ f : X → ℓ^∞(ℕ, ℝ), Topology.IsEmbedding f ∧ IsGδ (range f) ∧ ∀ x, ‖f x‖ < 1 := by
  let := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  have hk := (kuratowskiEmbedding.isometry X).isClosedEmbedding
  let u : ℓ^∞(ℕ, ℝ) ≃ₜ ball (0 : ℓ^∞(ℕ, ℝ)) 1 := Homeomorph.unitBall
  refine ⟨fun x ↦ (u (kuratowskiEmbedding X x)).val,
    Topology.IsEmbedding.subtypeVal.comp (u.isEmbedding.comp hk.isEmbedding), ?_, fun x ↦ ?_⟩
  · have heq : range (fun x ↦ (u (kuratowskiEmbedding X x)).val) =
        ball 0 1 ∩ OpenPartialHomeomorph.univUnitBall.symm ⁻¹' range (kuratowskiEmbedding X) := by
      ext y
      constructor
      · rintro ⟨x, rfl⟩
        refine ⟨(u _).property, x, ?_⟩
        change _ = OpenPartialHomeomorph.univUnitBall.symm
          (OpenPartialHomeomorph.univUnitBall (kuratowskiEmbedding X x))
        rw [OpenPartialHomeomorph.univUnitBall.left_inv (mem_univ _)]
      · rintro ⟨hy, x, hx⟩
        refine ⟨x, ?_⟩
        change OpenPartialHomeomorph.univUnitBall (kuratowskiEmbedding X x) = y
        rw [hx]
        exact OpenPartialHomeomorph.univUnitBall.right_inv hy
    rw [heq]
    exact isGδ_inter_preimage isOpen_ball
      OpenPartialHomeomorph.univUnitBall.continuousOn_symm hk.isClosed_range.isGδ
  · exact mem_ball_zero_iff.mp (u _).property

end TopologyByExample.MarkerBase
