/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.GridProperties

/-!
# The real line with a sticky point

`TopologyByExample.LineWithStickyPoint` is the real line with one extra isolated point `p` that
lies in every neighbourhood of `0`. We realise it as the subspace `{q : ℝ × Prop | q.2 → q.1 = 0}`
of the product of the real line with Sierpiński space `Prop`: the points are `(x, False)` for
real `x` and `(0, True)`, the extra point.

* The homotopy `(t, (x, P)) ↦ ((1 - t) x, P ∧ t < 1)` contracts the space to `(0, False)`
  (`TopologyByExample.LineWithStickyPoint.contractibleSpace`).
* The first coordinate is an unbounded continuous real function, so the space is not
  pseudocompact (`TopologyByExample.LineWithStickyPoint.not_pseudocompactSpace`).
* The extra point is open, so an injective path ending there would make `{1}` open in `[0, 1]`;
  hence there is no injective path from `(0, False)` to `(0, True)`
  (`TopologyByExample.LineWithStickyPoint.not_injectivelyPathConnectedSpace`).

The example is elementary and is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

/-- The real line with an extra open point clinging to `0`, as a subspace of `ℝ × Prop`. -/
def LineWithStickyPoint : Type := {q : ℝ × Prop // q.2 → q.1 = 0}

namespace LineWithStickyPoint

instance : TopologicalSpace LineWithStickyPoint := instTopologicalSpaceSubtype

/-- The point `(0, False)`, the end of the contraction. -/
def zero : LineWithStickyPoint := ⟨(0, False), fun _ ↦ rfl⟩

/-- The extra point `(0, True)`. -/
def extra : LineWithStickyPoint := ⟨(0, True), fun _ ↦ rfl⟩

lemma eq_extra_iff (q : LineWithStickyPoint) : q = extra ↔ q.val.2 := by
  constructor
  · rintro rfl
    exact trivial
  · intro h
    exact Subtype.ext (Prod.ext (q.property h) (eq_true h))

lemma isOpen_singleton_extra : IsOpen ({extra} : Set LineWithStickyPoint) := by
  have : ({extra} : Set LineWithStickyPoint) = {q | q.val.2} := by
    ext q
    exact eq_extra_iff q
  rw [this, ← continuous_Prop]
  exact continuous_snd.comp continuous_subtypeVal

/-- The real coordinate, a continuous function. -/
def coord : C(LineWithStickyPoint, ℝ) :=
  ⟨fun q ↦ q.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The contraction of the space to `zero`. -/
def contraction : ContinuousMap.Homotopy (ContinuousMap.id LineWithStickyPoint)
    (ContinuousMap.const LineWithStickyPoint zero) where
  toFun p := ⟨((1 - (p.1 : ℝ)) * p.2.val.1, p.2.val.2 ∧ (p.1 : ℝ) < 1), fun h ↦ by
    rw [p.2.property h.1, mul_zero]⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))
    · have h1 : Continuous fun p : I × LineWithStickyPoint ↦ p.2.val.2 :=
        continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)
      rw [continuous_Prop]
      exact (continuous_Prop.1 h1).inter
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)
  map_zero_left q := by
    refine Subtype.ext (Prod.ext ?_ ?_)
    · simp
    · simp
  map_one_left q := by
    change _ = zero
    refine Subtype.ext (Prod.ext ?_ ?_)
    · simp [zero]
    · simp [zero]

theorem contractibleSpace : ContractibleSpace LineWithStickyPoint :=
  (contractible_iff_id_nullhomotopic _).2 ⟨zero, ⟨contraction⟩⟩

theorem not_pseudocompactSpace : ¬PseudocompactSpace LineWithStickyPoint := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range coord
  have := hM ⟨⟨(M + 1, False), fun h ↦ h.elim⟩, rfl⟩
  change M + 1 ≤ M at this
  linarith

theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace LineWithStickyPoint := by
  intro h
  have hne : zero ≠ extra := fun h ↦ by
    simpa [zero] using (eq_extra_iff zero).1 h
  obtain ⟨γ, hγ⟩ := h.exists_injective_path zero extra hne
  have hpre : γ ⁻¹' {extra} = {1} := by
    ext t
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro ht
      exact hγ (ht.trans γ.target.symm)
    · rintro rfl
      exact γ.target
  have hclopen : IsClopen ({1} : Set I) :=
    ⟨isClosed_singleton, hpre ▸ isOpen_singleton_extra.preimage γ.continuous⟩
  rcases isClopen_iff.1 hclopen with h1 | h1
  · exact (singleton_nonempty _).ne_empty h1
  · have : (0 : I) ∈ ({1} : Set I) := h1 ▸ mem_univ 0
    exact zero_ne_one (mem_singleton_iff.1 this)

end LineWithStickyPoint

end TopologyByExample
