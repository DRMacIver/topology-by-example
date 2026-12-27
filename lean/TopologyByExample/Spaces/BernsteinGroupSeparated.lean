/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupAvoid
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Two countable dense sets with incompatible rational differences

Each nonempty relatively open set in a Bernstein set has size
continuum. Choose a point in every basic open set, avoiding the
countably many rational translates forbidden by earlier choices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open Cardinal CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [Module ℚ V]

/-- No nonzero difference in the second set is a rational multiple
of a difference in the first set. -/
def Separated (D E : Set V) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, ∀ u ∈ E, ∀ v ∈ E, ∀ q : ℚ, u - v = q • (x - y) → u = v

variable [PolishSpace V] [PerfectSpace V] {X D : Set V}

/-- A dense subset of a Bernstein colour with prescribed countably
many differences excluded. -/
theorem separated_dense (h : Bernstein X) (hc : D.Countable) :
    ∃ E ⊆ X, E.Countable ∧ Dense E ∧ Separated D E := by
  have : Countable D := hc.to_subtype
  have : Nonempty X := h.dense.nonempty.to_subtype
  obtain ⟨B, hb, ho, ht⟩ := exists_countable_basis X
  obtain ⟨U, hu, -⟩ := ht.exists_nonempty_subset univ_nonempty isOpen_univ
  obtain ⟨b, rfl⟩ := hb.exists_eq_range ⟨U, hu⟩
  have hm (n : ℕ) : #(b n) = 𝔠 :=
    h.open_card (ht.isOpen (mem_range_self n))
      (ne_empty_iff_nonempty.mp fun he ↦ ho ⟨n, he⟩)
  have step (n : ℕ) (f : ∀ j, j < n → X) :
      ∃ u ∈ b n, ∀ j hj (q : ℚ) (x y : D),
        u.val - (f j hj).val ≠ q • (x.val - y.val) := by
    let bad := range fun p : Iio n × ℚ × D × D ↦
      p.2.1 • (p.2.2.1.val - p.2.2.2.val) + (f p.1.val p.1.property).val
    have ht : (Subtype.val ⁻¹' bad : Set X).Countable :=
      (countable_range _).preimage Subtype.val_injective
    obtain ⟨u, hu, hn⟩ := BernsteinRecursion.exists_outside (hm n)
      ((le_aleph0_iff_set_countable.mpr ht).trans_lt aleph0_lt_continuum)
    exact ⟨u, hu, fun j hj q x y he ↦ hn
      ⟨(⟨j, hj⟩, q, x, y), (sub_eq_iff_eq_add.mp he).symm⟩⟩
  choose nextPoint spec using step
  let e := wellFounded_lt.fix (C := fun _ : ℕ ↦ X) nextPoint
  have he (n : ℕ) : e n ∈ b n ∧ ∀ j < n, ∀ (q : ℚ) (x y : D),
      (e n).val - (e j).val ≠ q • (x.val - y.val) := by
    have hn : e n = nextPoint n (fun j _ ↦ e j) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ X) nextPoint n
    rw [hn]
    exact spec _ _
  have hd : Dense (range e) := by
    refine ht.dense_iff.mpr ?_
    rintro _ ⟨n, rfl⟩ _
    exact ⟨e n, (he n).1, mem_range_self n⟩
  refine ⟨Subtype.val '' range e, Subtype.coe_image_subset _ _, (countable_range _).image _,
    h.dense.denseRange_subtypeVal.dense_image continuous_subtypeVal hd, ?_⟩
  rintro x hx y hy _ ⟨_, ⟨i, rfl⟩, rfl⟩ _ ⟨_, ⟨j, rfl⟩, rfl⟩ q heq
  rcases lt_trichotomy i j with hij | rfl | hji
  · apply ((he j).2 i hij q ⟨y, hy⟩ ⟨x, hx⟩ _).elim
    change (e j).val - (e i).val = q • (y - x)
    rw [← neg_sub, heq, ← smul_neg, neg_sub]
  · rfl
  · exact ((he i).2 j hji q ⟨x, hx⟩ ⟨y, hy⟩ heq).elim

end TopologyByExample.BernsteinGroup
