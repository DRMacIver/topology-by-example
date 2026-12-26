/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.UniversalMetric
public import TopologyByExample.OpenProblems.Resolved.UltrametricNodes

/-!
# Universal ultrametric spaces of least weight

Vaughan asked whether for every cardinal `κ` above the continuum there is an ultrametric space of
weight `κ` into which all ultrametric spaces with `κ` points embed isometrically. Under GCH the
answer is positive: the pseudo-ultrametrics on the bounded initial segments of `κ` form such a
space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalUltrametric

open RecentProgress2

open Classical in
/-- The metric space with all nonzero distances equal to 1. -/
@[instance_reducible] private noncomputable def unit (I : Type) : MetricSpace I where
  dist a b := if a = b then 0 else 1
  dist_self a := ite_eq_left rfl
  dist_comm a b := by simp only [eq_comm (a := a)]
  dist_triangle a b c := by
    by_cases h : a = b
    · rw [h, ite_eq_left rfl, zero_add]
    · rw [ite_eq_right h]
      split_ifs <;> norm_num
  eq_of_dist_eq_zero {a b} hab := by
    by_contra hne
    rw [ite_eq_right hne] at hab
    exact one_ne_zero hab

private theorem unit_dist {I : Type} {a b : I} (h : a ≠ b) : (unit I).dist a b = 1 :=
  ite_eq_right h

private theorem unit_ultra {I : Type} : IsUltrametric (unit I) := by
  intro a b c
  by_cases h : a = b
  · subst h
    exact le_max_right _ _
  · rw [unit_dist h]
    refine le_max_of_le_left ?_
    by_cases h' : a = c
    · exact (ite_eq_left h').trans_le zero_le_one
    · exact (ite_eq_right h').le

/-- If `2 ^ c ≤ τ` for all `c < τ`, there is an ultrametric space of weight `τ` which contains
isometric copies of all ultrametric spaces with `τ` points. -/
theorem exists_universal {τ : Cardinal.{0}} (hτ : ℵ₀ < τ) (h2 : ∀ c < τ, 2 ^ c ≤ τ) :
    ∃ (U : Type) (mU : MetricSpace U), IsUltrametric mU ∧ topWeight U = τ ∧
      ∀ (X : Type) (mX : MetricSpace X), IsUltrametric mX → #X = τ →
        ∃ e : X → U, ∀ x y : X, dist (e x) (e y) = dist x y := by
  classical
  obtain ⟨I, T, _, hI, hT, hu, h⟩ := UltrametricNodes.exists_universal hτ h2
  have huniv : ∀ (X : Type) (mX : MetricSpace X), IsUltrametric mX → #X = τ →
      ∃ e : X → SeparationQuotient T, ∀ x y : X, dist (e x) (e y) = dist x y := by
    intro X mX hX hc
    obtain ⟨s⟩ := Cardinal.eq.mp (hc.trans hI.symm)
    obtain ⟨e, he⟩ := h X hX s.symm
    refine ⟨fun x ↦ SeparationQuotient.mk (e (s x)), fun x y ↦ ?_⟩
    rw [SeparationQuotient.dist_mk, he, s.symm_apply_apply, s.symm_apply_apply]
  refine ⟨SeparationQuotient T, inferInstance, ?_, le_antisymm ?_ ?_, huniv⟩
  · intro x y z
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk x
    obtain ⟨y, rfl⟩ := SeparationQuotient.surjective_mk y
    obtain ⟨z, rfl⟩ := SeparationQuotient.surjective_mk z
    exact hu x y z
  · exact UniversalMetric.topWeight_le hτ.le (d := id) (Function.surjective_id.denseRange)
      ((mk_le_of_surjective SeparationQuotient.surjective_mk).trans hT)
  · -- the discrete space with all distances 1
    obtain ⟨e, he⟩ := huniv I (unit I) unit_ultra hI
    obtain ⟨D, hD, hc⟩ := UniversalMetric.exists_dense (SeparationQuotient T)
    refine le_trans ?_ hc
    choose p hpD hp using fun a ↦ hD.exists_dist_lt (e a) (half_pos one_pos)
    rw [← hI]
    refine mk_le_of_injective (f := fun a ↦ (⟨p a, hpD a⟩ : D)) fun a b hab ↦ ?_
    by_contra hne
    have h1 := dist_triangle_right (e a) (e b) (p a)
    have h2 : p a = p b := congrArg Subtype.val hab
    have h3 := hp b
    rw [he, unit_dist hne] at h1
    rw [← h2] at h3
    linarith [hp a]

/-- Under GCH there are universal ultrametric spaces of least weight for all cardinals above the
continuum. -/
theorem op2587_of_gch (h : Cardinals.GCH.{0}) :
    VaughanZfcUniversalUltrametricSpaceMinimalWeight := by
  intro κ hκ
  have hω := aleph0_lt_continuum.trans hκ
  refine exists_universal hω fun c hc ↦ ?_
  rcases lt_or_ge c ℵ₀ with h1 | h1
  · exact (power_lt_aleph0 (natCast_lt_aleph0 (n := 2)) h1).le.trans hω.le
  · rw [h c h1]
    exact Order.succ_le_of_lt hc

end TopologyByExample.OpenProblems.Resolved.UniversalUltrametric
