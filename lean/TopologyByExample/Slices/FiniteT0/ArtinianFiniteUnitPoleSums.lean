/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleModels
import TopologyByExample.Theorems.SumRigidSeparation

/-!
# Moving poles on a disconnected finite order

Choose the first component larger than the second to prevent their
exchange. On the first component the two minima are marked. On the
second component the marked set is either both minima, or empty
when the component has been made rigid.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set Sum FrameOrder Moving HomeoGroups FiniteT0

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] {P : X → Prop} {Q : Y → Prop}

/-- An invariant summand admits its own order automorphism. -/
theorem split [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X]
    [Topology.IsUpperSet Y] [PreconnectedSpace X] [Finite Y]
    (h : Nat.card Y < Nat.card X) {e : Equiv.Perm (X ⊕ Y)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, ∃ g : Equiv.Perm Y, PreservesOrder f ∧ PreservesOrder g ∧
      (∀ x, e (inl x) = inl (f x)) ∧ ∀ y, e (inr y) = inr (g y) := by
  have hinv := image_range_inl_eq_of_forall_not_isClopen (X := X) (Y := Y)
    fun f hf _ ↦ h.not_ge (Nat.card_le_card_of_injective f hf.injective)
  obtain ⟨f, g, hf⟩ := sum_exists_sumCongr_of_inv hinv (toHomeomorph e he)
  exact ⟨f.toEquiv, g.toEquiv, preservesOrder_toEquiv f, preservesOrder_toEquiv g,
    fun x ↦ DFunLike.congr_fun hf (inl x), fun y ↦ DFunLike.congr_fun hf (inr y)⟩

/-- Combine marked involutions on invariant summands. -/
def sumAction [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X]
    [Topology.IsUpperSet Y] [PreconnectedSpace X] [Finite Y]
    (h : Nat.card Y < Nat.card X) (a : Action P True) (b : Action Q True) :
    Action (Sum.elim P Q) True where
  e := Equiv.sumCongr a.e b.e
  order := by
    rintro (x | y) (z | w)
    · exact inl_le_inl_iff.trans ((a.order x z).trans inl_le_inl_iff.symm)
    · exact iff_of_false not_inl_le_inr not_inl_le_inr
    · exact iff_of_false not_inr_le_inl not_inr_le_inl
    exact inr_le_inr_iff.trans ((b.order y w).trans inr_le_inr_iff.symm)
  twice := by
    rintro (x | y)
    · exact congrArg inl (a.twice x)
    exact congrArg inr (b.twice y)
  keep := by
    rintro (x | y)
    · exact a.keep x
    exact b.keep y
  move := by
    rintro (x | y) k l
    · exact a.move x k (inl_injective l)
    exact b.move y k (inr_injective l)
  support := by
    rintro _ (x | y) k
    · exact congrArg inl (a.support trivial x k)
    exact congrArg inr (b.support trivial y k)
  orbit := by
    intro _ e he z
    obtain ⟨f, g, hf, hg, hl, hr⟩ := split h he
    cases z with
    | inl x =>
      rw [hl]
      exact (a.orbit trivial f hf x).imp (congrArg inl) (congrArg inl)
    | inr y =>
      rw [hr]
      exact (b.orbit trivial g hg y).imp (congrArg inr) (congrArg inr)

theorem sumMarks {D : Prop} (a : Marks P False True False True)
    (hs : ∀ y : Y, IsMax y → ¬ IsMin y) (hm : ∀ y, Q y → IsMin y)
    (hd : (∀ y, IsMin y → Q y) ↔ D) : Marks (Sum.elim P Q) False True False D := by
  obtain ⟨x, b, c, lb, lc, mb, mc, ne, hb⟩ := a.conflict
  obtain ⟨u, hu⟩ := a.omitted
  have hh := a.kernel.mpr trivial
  refine ⟨⟨inl b, hb trivial⟩, ⟨inl u, hu⟩, ?_, iff_false_intro ?_,
    iff_true_intro ⟨inl b, isMin_inl_iff.mpr mb, hb trivial⟩,
    ⟨inl x, inl b, inl c, inl_le_inl_iff.mpr lb, inl_le_inl_iff.mpr lc, isMin_inl_iff.mpr mb,
      isMin_inl_iff.mpr mc, fun e ↦ ne (inl_injective e), hb⟩, iff_false_intro ?_, ?_⟩
  · rintro (x | y) m l
    · exact a.separate x (isMax_inl_iff.mp m) (isMin_inl_iff.mp l)
    exact hs y (isMax_inr_iff.mp m) (isMin_inr_iff.mp l)
  · rintro ⟨x | y, m, h⟩
    · exact a.high.mp ⟨x, isMax_inl_iff.mp m, h⟩
    exact hs y (isMax_inr_iff.mp m) (hm y h)
  · exact fun h ↦ ne (inl_injective (h (inl x) (inl c) (inl b) (inl_le_inl_iff.mpr lc)
      (inl_le_inl_iff.mpr lb) (isMin_inl_iff.mpr mc) (hh _ mc)
      (isMin_inl_iff.mpr mb) (hh _ mb)))
  rw [← hd]
  refine ⟨fun h y l ↦ h (inr y) (isMin_inr_iff.mpr l), ?_⟩
  rintro h (x | y) m
  · exact hh x (isMin_inl_iff.mp m)
  exact h y (isMin_inr_iff.mp m)

theorem sumNoBeat (a : NoBeat X) (b : NoBeat Y) : NoBeat (X ⊕ Y) := by
  rintro (x | y) m ⟨z | w, l, h⟩
  · exact a x (isMax_inl_iff.mp m) ⟨z, inl_lt_inl_iff.mp l,
      fun u k ↦ inl_le_inl_iff.mp (h (inl u) (inl_lt_inl_iff.mpr k))⟩
  · exact not_inr_le_inl l.le
  · exact not_inl_le_inr l.le
  exact b y (isMax_inr_iff.mp m) ⟨w, inr_lt_inr_iff.mp l,
    fun v k ↦ inr_le_inr_iff.mp (h (inr v) (inr_lt_inr_iff.mpr k))⟩

theorem apart (k r : Kind) : Prepared (k.target.sum r.target) := by
  obtain ⟨Y, _, _, _, g, -⟩ := prepare r 0
  obtain ⟨X, _, _, _, h, hm⟩ := prepare k (Nat.card (Suspension Y))
  have := Suspension.connectedSpace (V := X)
  have := Suspension.connectedSpace (V := Y)
  have hc := lt_of_lt_of_le hm (Nat.card_le_card_of_injective
    (Suspension.of : X → Suspension X) (fun _ _ ↦ Suspension.of.inj))
  have ha := sumAction hc h.action g.action
  have hb := sumMarks (minima (X := X)) (separate (X := Y)) (fun _ ↦ id)
    (iff_true_intro (fun _ ↦ id))
  refine ⟨Suspension X ⊕ Suspension Y, inferInstance, inferInstance, inferInstance,
    inferInstance, _, h.fits.sum g.toSignature Suspension.dimAtMostOneSpace, ⟨ha⟩,
    hb, sumNoBeat h.noBeatSuspension g.noBeatSuspension, ?_⟩
  exact fun l ↦ not_preconnectedSpace_sum l.1

/-- The disconnected recipe with marked minima in each component. -/
theorem apartWord (k r : Kind) {w : ℕ} {p s a l : Bool}
    (h : Matches (k.target.sum r.target) w p ∧ (l = true → a = false → s = false)) :
    Output w p s a true false l :=
  ((apart k r).realize (fun hc ↦ (Bool.false_ne_true hc).elim)
    (fun hl ha ↦ ⟨h.2 hl ha, rfl⟩)).output h.1

end TopologyByExample.FinitePoset.Extended.Poles
