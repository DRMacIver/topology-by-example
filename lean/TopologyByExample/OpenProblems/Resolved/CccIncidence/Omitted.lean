/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Large

/-!
# Projecting an unsafe promise

When adding a label to the safe family is impossible, the offending
promise projects to a legal promise on the original family. A tuple
that is banned by the full promise records a bound above which the
omitted point must be forbidden whenever the projected tuple is allowed.
This is the omitted-coordinate argument of *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {Y X F : ZFSet.{u}}

variable (D : SpaceData V)

/-- Each test of the larger family projects to one of the smaller family, with
the support restricted to the smaller set of labels. -/
structure Restricts : Prop where
  /-- Only labels of the original table are used. -/
  subset : D.I ⊆ T.I
  /-- The same closed filters are used. -/
  core : ∀ j ∈ D.I, ∀ β ∈ aleph1In V, ∀ x ∈ aleph1In V,
    D.InCore j β x ↔ T.InCore j β x
  /-- The same small sets are used. -/
  ideal : ∀ j ∈ D.I, ∀ s ∈ sections V, ZFSet.pair j s ∈ D.ideal → ZFSet.pair j s ∈ T.ideal
  /-- Restricting the support and the forbidden set gives a legal row. -/
  rule : ∀ i ∈ T.I, i ∉ D.I → ∀ u ∈ D.supports, ∀ β ∈ aleph1In V, ∀ r ∈ T.scheme.sets,
    ZFSet.pair (insert i u) (ZFSet.pair β r) ∈ T.rules →
      ZFSet.pair u (ZFSet.pair β (r ∩ D.points)) ∈ D.rules

/-- Every legal test eventually sees a point of a set whose closure belongs to
the filter. We use the equivalent contrapositive with smallness as the conclusion. -/
def Detects (i : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, A ⊆ aleph1In V → IsCountableIn V A →
    (∀ γ ∈ aleph1In V, ∃ β ∈ aleph1In V, γ ∈ β ∧ ∃ u ∈ T.supports, i ∈ u ∧
      ∃ r ∈ T.scheme.sets, ZFSet.pair u (ZFSet.pair β r) ∈ T.rules ∧
        ∀ x ∈ A, ZFSet.pair i x ∈ r) →
      ∃ s ∈ sections V, ZFSet.pair i s ∈ T.ideal ∧ A ⊆ s

/-- The tuple Y together with x at i is banned from the list after α. -/
def Banned (i f Y x α : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In V, α ∈ β → ∀ r ∈ T.scheme.sets, ZFSet.pair β r ∈ f →
    (∀ t ∈ Y, t ∉ r) → ZFSet.pair i x ∈ r

/-- Banned tuples meet every sufficiently deep product of filter members. -/
def Obstructs (i f : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, ∃ Y ∈ D.scheme.sets, Set.Finite {t | t ∈ Y} ∧ D.Fits D.I γ Y ∧
    ∃ x ∈ aleph1In V, T.InCore i γ x ∧ ∃ α ∈ aleph1In V, T.Banned i f Y x α

/-- Project every test by intersecting its forbidden set with the retained points. -/
def project (f : ZFSet.{u}) := ZFSet.sep (fun t ↦ ∃ β ∈ aleph1In V, ∃ r ∈ T.scheme.sets,
    ∃ z ∈ D.scheme.sets, t = ZFSet.pair β z ∧ ZFSet.pair β r ∈ f ∧
      ∀ y ∈ D.points, y ∈ z ↔ y ∈ r) D.scheme.rows

/-- The projected list belongs to the smaller table's list space. -/
theorem project_mem (hf : f ∈ T.scheme.lists) : T.project D f ∈ D.scheme.lists := by
  have hv := trans T.scheme.lists_mem hf
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hs := T.scheme.sets_mem
  have ht := D.scheme.sets_mem
  have hx := D.points_mem
  exact (mem_powersetIn D.scheme.rows_mem).mpr
    ⟨sep_mem_of_definable (by zfdef) D.scheme.rows_mem, ZFSet.sep_subset⟩

/-- A projected row has a lift with the same ordinal index. -/
theorem lift_row (hm : ZFSet.pair β z ∈ T.project D f) :
    ∃ r ∈ T.scheme.sets, ZFSet.pair β r ∈ f ∧ z = r ∩ D.points := by
  obtain ⟨-, γ, -, r, hr, y, hy, e, hf, h⟩ := ZFSet.mem_sep.mp hm
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  refine ⟨r, hr, hf, ZFSet.ext fun t ↦ ?_⟩
  rw [ZFSet.mem_inter]
  constructor
  · intro ht
    have hx := (D.scheme.mem_sets.mp hy).2 ht
    exact ⟨(h t hx).mp ht, hx⟩
  exact fun hh ↦ (h _ hh.2).mpr hh.1

/-- The projected list is a legal promise on the retained support. -/
theorem project_legal (hd : T.Restricts D) (hi : i ∈ T.I) (hi' : i ∉ D.I) (hu : u ∈ D.supports)
    (hl : T.scheme.Legal (insert i u) f) : D.scheme.Legal u (T.project D f) := by
  intro t ht
  obtain ⟨β, hb, z, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp ht).1
  obtain ⟨r, hr, hrf, rfl⟩ := T.lift_row D ht
  exact hd.rule i hi hi' u hu β hb r hr (hl _ hrf)

/-- Projection preserves cofinality. -/
theorem project_cofinal (hc : T.scheme.Cofinal f) : D.scheme.Cofinal (T.project D f) := by
  intro α ha
  obtain ⟨β, hb, hab, r, hr, hrf⟩ := hc α ha
  have hz : r ∩ D.points ∈ D.scheme.sets := D.scheme.mem_sets.mpr
    ⟨inter_mem (trans T.scheme.sets_mem hr) D.points_mem, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  exact ⟨β, hb, hab, _, hz, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hz⟩,
    β, hb, r, hr, _, hz, rfl, hrf, fun _ h ↦ by rw [ZFSet.mem_inter, and_iff_left h]⟩⟩

/-- A condition has caught the omitted point x when it contains all the retained
coordinates of a banned tuple and none of these belong to the initial anchor. -/
def Caught (i f a x p : ZFSet.{u}) : Prop :=
  ∃ Y ∈ D.scheme.sets, Y ⊆ p ∧ (∀ t ∈ Y, t ∉ a) ∧
    ∃ α ∈ aleph1In V, T.Banned i f Y x α

/-- The witness relation for the omitted points is definable in the ground model. -/
theorem caught_def (hi : i ∈ T.I) (hf : f ∈ T.scheme.lists) (ha : a ∈ V) :
    Definable2 V (T.Caught D i f a) := by
  have hv := trans T.scheme.lists_mem hf
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hs := T.scheme.sets_mem
  have ht := D.scheme.sets_mem
  have hx := trans T.labels hi
  unfold Caught Banned
  zfdef

end SpaceData

end TopologyByExample.Forcing.ENS
