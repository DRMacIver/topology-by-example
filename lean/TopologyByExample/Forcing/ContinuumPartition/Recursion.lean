/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Colours

/-!
# Building a homogeneous set by recursion

At each stage choose a point above the stage and all earlier points.
Demand that adjoining the point gives each earlier singleton and pair
its previously chosen colour, and that the point itself has the final
colour. Fewer than κ requirements of measure one are imposed at any stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TriplePartition

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U C f g h c α r : ZFSet.{u}}

/-- Extension of the sequence r at stage α. -/
def Step (f g h c α r z : ZFSet.{u}) : Prop :=
  α ∈ z ∧ apply h z = c ∧ ∀ i ∈ α,
    apply r i ∈ z ∧ apply g (pair (apply r i) z) = apply h (apply r i) ∧
    ∀ j ∈ α, apply f (pair (apply r i) (pair (apply r j) z)) =
      apply g (pair (apply r i) (apply r j))

theorem step_definable (hf : f ∈ M) (hg : g ∈ M) (hh : h ∈ M) (hc : c ∈ M) :
    Definable3 M (Step f g h c) := by
  unfold Step
  zfdef

theorem Measure.step (m : Measure M κ U) (t : Tables M κ U C f g h c)
    (hf : f ∈ M) (ha : α ∈ κ) (hr : r ∈ M) (hrr : IsFunc α κ r) :
    ∃ z ∈ κ, Step f g h c α r z := by
  have hg := t.pairs
  have hh := t.singles
  have hm := trans m.mem ha
  refine m.witness (m.meet (m.tail ha) (m.meet t.first (m.all ha ?_ ?_)))
  · zfdef
  intro i hi
  have hiM := trans hm hi
  have hx := apply_mem_codomain hrr hi
  refine m.meet (m.tail hx) (m.meet (t.second _ hx) (m.all ha ?_ ?_))
  · zfdef
  exact fun j hj ↦ t.third _ hx _ (apply_mem_codomain hrr hj)

/-- Values of a strictly increasing internal enumeration. -/
structure Sequence (κ f g h c s : ZFSet.{u}) : Prop where
  func : IsFunc κ κ s
  above : ∀ i ∈ κ, i ∈ apply s i
  mono : ∀ j ∈ κ, ∀ i ∈ j, apply s i ∈ apply s j
  single : ∀ i ∈ κ, apply h (apply s i) = c
  double : ∀ j ∈ κ, ∀ i ∈ j, apply g (pair (apply s i) (apply s j)) = apply h (apply s i)
  triple : ∀ k ∈ κ, ∀ i ∈ k, ∀ j ∈ k,
    apply f (pair (apply s i) (pair (apply s j) (apply s k))) =
      apply g (pair (apply s i) (apply s j))

theorem Measure.sequence (m : Measure M κ U) (hc : C ∈ M) (hf : f ∈ M)
    (t : Tables M κ U C f g h c) : ∃ s ∈ M, Sequence κ f g h c s := by
  have ho := m.regular.1.1
  obtain ⟨s, hs, hstep⟩ := exists_ord_seq_of_step m.mem ho m.mem m.large
    (step_definable hf t.pairs t.singles (trans hc t.colour))
    (fun _ ha _ hr hrr _ ↦ m.step t hf ha hr hrr)
  obtain ⟨hsM, hsf⟩ := (mem_funsIn m.mem m.mem).mp hs
  have he {i j} (hj : j ∈ κ) (hi : i ∈ j) : apply (restrict s j) i = apply s i :=
    apply_restrict (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸
      ho.isTransitive _ hj hi) hi
  refine ⟨s, hsM, hsf, fun i hi ↦ (hstep i hi).1, fun j hj i hi ↦ ?_,
    fun i hi ↦ (hstep i hi).2.1, fun j hj i hi ↦ ?_, fun k hk i hi j hj ↦ ?_⟩
  · simpa only [he hj hi] using ((hstep j hj).2.2 i hi).1
  · simpa only [he hj hi] using ((hstep j hj).2.2 i hi).2.1
  simpa only [he hk hi, he hk hj] using ((hstep k hk).2.2 i hi).2.2 j hj

end TopologyByExample.Forcing.TriplePartition
