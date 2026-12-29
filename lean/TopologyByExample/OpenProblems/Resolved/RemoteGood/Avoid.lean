/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemoteGood.Fit
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic

/-!
# Avoidance on a discrete sum

A forbidden set has dense open complement of its closure on all but
finitely many summands. Refine the given open sets in these summands and
use complete regularity there. The separating functions fit together
because the summands are open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemoteGood

open Cardinal hiding univ
open scoped unitInterval

variable {J X : Type} [TopologicalSpace J] [DiscreteTopology J]
  [TopologicalSpace X]

/-- The closed set to avoid in the jth copy. -/
def sectionAt (D : Set (J × X)) (j : J) := Prod.mk j ⁻¹' closure D

/-- A set whose closure has empty interior on almost all summands. -/
def Forbidden (D : Set (J × X)) : Prop :=
  ∀ᶠ j in (cofinite : Filter J), Dense (sectionAt D j)ᶜ

theorem forbidden_of_nowhere {D : Set (J × X)} (h : IsNowhereDense D) :
    Forbidden D := by
  have hd := interior_eq_empty_iff_dense_compl.mp h
  apply Eventually.of_forall
  intro j
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨⟨k, x⟩, ⟨hk, hx⟩, hd'⟩ := hd.inter_open_nonempty _
    ((isOpen_discrete {j}).prod hu) ((singleton_nonempty _).prod hn)
  obtain rfl : k = j := hk
  exact ⟨x, hx, hd'⟩

theorem forbidden_singleton [T1Space X] (t : J × X) : Forbidden {t} := by
  have h : ∀ᶠ j in (cofinite : Filter J), j ≠ t.1 := eventually_cofinite_ne t.1
  filter_upwards [h] with j hj
  have he : (sectionAt {t} j)ᶜ = univ := by
    ext x
    simp [sectionAt, Prod.ext_iff, hj]
  exact he ▸ dense_univ

variable [T35Space X]

/-- A function witnessing that the refined regions miss the forbidden set. -/
def Separated (D : Set (J × X)) (U : J → Zone X) : Prop :=
  ∃ f : C(J × X, I), (∀ x ∈ D, f x = 1) ∧
    ∀ᶠ j in (cofinite : Filter J), ∀ x ∈ (U j).val, (f (j, x) : ℝ) < 1 / 2

theorem shrink {D : Set (J × X)} (hd : Forbidden D) (U : J → Zone X) :
    ∃ V : J → Zone X, Separated D V ∧ ∀ j, (V j).val ⊆ (U j).val := by
  have pick (j : J) : ∃ (W : Zone X) (f : C(X, I)), W.val ⊆ (U j).val ∧
      (∀ x ∈ sectionAt D j, f x = 1) ∧
      (Dense (sectionAt D j)ᶜ → ∀ x ∈ W.val, (f x : ℝ) < 1 / 2) := by
    by_cases h : Dense (sectionAt D j)ᶜ
    · obtain ⟨x, hx, hn⟩ := h.inter_open_nonempty _ (U j).property.1 (U j).property.2
      have hc : IsClosed (sectionAt D j) :=
        isClosed_closure.preimage (continuous_const.prodMk continuous_id)
      obtain ⟨f, hf, hz, hone⟩ := CompletelyRegularSpace.completely_regular x _ hc hn
      let W := (U j).val ∩ {y | (f y : ℝ) < 1 / 2}
      have hw : IsOpen W := (U j).property.1.inter (isOpen_lt hf.subtypeVal continuous_const)
      have hm : x ∈ W := ⟨hx, by simp [hz]⟩
      exact ⟨⟨W, hw, x, hm⟩, ⟨f, hf⟩, inter_subset_left, hone, fun _ _ hy ↦ hy.2⟩
    exact ⟨U j, 1, subset_rfl, fun _ _ ↦ rfl, fun h' ↦ (h h').elim⟩
  choose V f hs he hb using pick
  let g : C(J × X, I) :=
    ⟨fun z ↦ f z.1 z.2, continuous_prod_of_discrete_left.mpr fun j ↦ (f j).continuous⟩
  refine ⟨V, ⟨g, ?_, ?_⟩, hs⟩
  · rintro ⟨j, x⟩ hx
    exact he j x (subset_closure hx)
  exact hd.mono fun j hj ↦ hb j hj

end TopologyByExample.OpenProblems.Resolved.RemoteGood
