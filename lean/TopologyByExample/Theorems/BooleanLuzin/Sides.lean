/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanLuzin.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Opposite choices of direction on the real line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

variable {A : Type*} [TopologicalSpace A]

/-- At each point one may prescribe an open set accumulating there
as an additional member of the ultrafilter. -/
theorem exists_direction [BaireSpace A] (U : A → Set A) (ho : ∀ x, IsOpen (U x))
    (hc : ∀ x, x ∈ closure (U x)) :
    ∃ q : Direction A, ∀ x, U x ∈ q.point x := by
  have hn (x) : NeBot ((𝓝 x ⊓ residual A) ⊓ 𝓟 (U x)) := by
    refine inf_principal_neBot_iff.mpr fun V hv ↦ ?_
    obtain ⟨B, hb, D, hd, rfl⟩ := mem_inf_iff.mp hv
    obtain ⟨W, hw, hi, hx⟩ := mem_nhds_iff.mp hb
    have hm := _root_.mem_closure_iff.mp (hc x) W hi hx
    obtain ⟨a, ⟨ha, hu⟩, hD⟩ :=
      (dense_of_mem_residual hd).inter_open_nonempty _ (hi.inter (ho x)) hm
    exact ⟨a, ⟨hw ha, hD⟩, hu⟩
  let p (x) := Ultrafilter.of ((𝓝 x ⊓ residual A) ⊓ 𝓟 (U x))
  have h (x) : ((p x : Filter A) ≤ 𝓝 x ∧ (p x : Filter A) ≤ residual A) ∧ U x ∈ p x := by
    have hp := Ultrafilter.of_le ((𝓝 x ⊓ residual A) ⊓ 𝓟 (U x))
    rw [le_inf_iff, le_inf_iff, le_principal_iff] at hp
    exact hp
  exact ⟨⟨p, fun x ↦ (h x).1.1, fun x ↦ (h x).1.2⟩, fun x ↦ (h x).2⟩

/-- Approaching every real from the right is possible. -/
theorem right_exists : ∃ q : Direction ℝ, ∀ x, Ioi x ∈ q.point x :=
  exists_direction Ioi (fun _ ↦ isOpen_Ioi) fun _ ↦ by simp

/-- Approaching every real from the left is possible. -/
theorem left_exists : ∃ q : Direction ℝ, ∀ x, Iio x ∈ q.point x :=
  exists_direction Iio (fun _ ↦ isOpen_Iio) fun _ ↦ by simp

/-- Choose ultrafilters converging from the right. -/
def right := right_exists.choose

/-- Choose ultrafilters converging from the left. -/
def left := left_exists.choose

/-- Each point passes the test given by the open ray to its right. -/
theorem right_mem (x : ℝ) : Ioi x ∈ right.point x := right_exists.choose_spec x

/-- Each point passes the test given by the open ray to its left. -/
theorem left_mem (x : ℝ) : Iio x ∈ left.point x := left_exists.choose_spec x

variable (S : Set ℝ)

/-- Pairs with matching real coordinates. -/
def matching : Set (Space right S × Space left S) :=
  {t | project t.1 = project t.2}

/-- Matching is a closed condition in the product of the two refinements. -/
theorem matching_closed : IsClosed (matching S) :=
  isClosed_eq (continuous_project.comp continuous_fst) (continuous_project.comp continuous_snd)

/-- The opposite rays isolate a matching pair from all other matching pairs. -/
theorem matching_discrete : IsDiscrete (matching S) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  change project x.1 = project x.2 at hx
  let V := (model right S).trace (Ioi (project x.1))
  let W := (model left S).trace (Iio (project x.2))
  refine ⟨V ×ˢ W, ((model right S).isOpen_trace isOpen_Ioi).prod
    ((model left S).isOpen_trace isOpen_Iio), Subset.antisymm ?_ ?_⟩
  · rintro y ⟨⟨hy, hy'⟩, he⟩
    change project y.1 = project y.2 at he
    have h₁ : project x.1 ≤ project y.1 := by simpa using mem_closure hy
    have h₂ : project y.2 ≤ project x.2 := by simpa using mem_closure hy'
    have h := h₁.antisymm (by rwa [he, hx])
    exact Prod.ext (project_injective h.symm) (project_injective (he.symm.trans (h.symm.trans hx)))
  exact singleton_subset_iff.mpr ⟨⟨right_mem _, left_mem _⟩, hx⟩

/-- The product of the two refinements fails to be Lindelöf as soon
as their common underlying set is uncountable. -/
theorem product_not_lindelof (hu : ¬ S.Countable) :
    ¬ LindelofSpace (Space right S × Space left S) :=
  fun h ↦ by
    have hc := (matching_closed S).isLindelof.countable_of_isDiscrete (matching_discrete S)
    apply hu
    apply (hc.image fun t ↦ project t.1).mono
    intro a ha
    exact ⟨(⟨⟨a, ha⟩⟩, ⟨⟨a, ha⟩⟩), rfl, rfl⟩

/-- For any directions from the right and from the left over an uncountable set, the
matching pairs form an uncountable closed discrete set in the product. -/
theorem opposite_refinements {q r : Direction ℝ} (hq : ∀ x, Ioi x ∈ q.point x)
    (hr : ∀ x, Iio x ∈ r.point x) {S : Set ℝ} (hu : ¬ S.Countable) :
    (∃ D : Set (Space q S × Space r S), IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable) ∧
      ¬ LindelofSpace (Space q S × Space r S) := by
  let D : Set (Space q S × Space r S) := {t | project t.1 = project t.2}
  have hc : IsClosed D := isClosed_eq (continuous_project.comp continuous_fst)
    (continuous_project.comp continuous_snd)
  have hd : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    change project x.1 = project x.2 at hx
    refine ⟨(model q S).trace (Ioi (project x.1)) ×ˢ (model r S).trace (Iio (project x.2)),
      ((model q S).isOpen_trace isOpen_Ioi).prod ((model r S).isOpen_trace isOpen_Iio),
      Subset.antisymm ?_ ?_⟩
    · rintro y ⟨⟨hy, hy'⟩, he⟩
      change project y.1 = project y.2 at he
      have h₁ : project x.1 ≤ project y.1 := by simpa using mem_closure hy
      have h₂ : project y.2 ≤ project x.2 := by simpa using mem_closure hy'
      have h := h₁.antisymm (by rwa [he, hx])
      exact Prod.ext (project_injective h.symm)
        (project_injective (he.symm.trans (h.symm.trans hx)))
    exact singleton_subset_iff.mpr ⟨⟨hq _, hr _⟩, hx⟩
  have hn : ¬ D.Countable := by
    intro h
    apply hu
    apply (h.image fun t ↦ project t.1).mono
    intro a ha
    exact ⟨(⟨⟨a, ha⟩⟩, ⟨⟨a, ha⟩⟩), rfl, rfl⟩
  exact ⟨⟨D, hc, hd, hn⟩, fun h ↦ hn (hc.isLindelof.countable_of_isDiscrete hd)⟩

end TopologyByExample.BooleanLuzin
