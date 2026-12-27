/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSections
public import TopologyByExample.Spaces.BernsteinGroupSeparated

/-!
# Dense sets with incompatible first-coordinate differences

Fix a countable set in the graph. Choose a countable dense set
with no nonzero first-coordinate difference a rational multiple
of one from the fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

namespace Example

variable (A : Example)

instance : Uncountable A.graph :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq A.card.symm)

instance : PerfectSpace A.graph := by
  refine perfectSpace_iff_forall_not_isolated.mpr fun x ↦ ?_
  by_contra hn
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at hn
  exact aleph0_lt_continuum.not_ge
    ((A.open_card hn (singleton_nonempty _)).symm.trans_le
      (le_aleph0_iff_set_countable.mpr (countable_singleton x)))

theorem separated {D : Set A.graph} (hc : D.Countable) :
    ∃ E : Set A.graph, E.Countable ∧ Dense E ∧
      BernsteinGroup.Separated (A.axis '' D) (A.axis '' E) := by
  have : Countable D := hc.to_subtype
  obtain ⟨B, hb, ho, ht⟩ := exists_countable_basis A.graph
  obtain ⟨U, hu, -⟩ := ht.exists_nonempty_subset univ_nonempty isOpen_univ
  obtain ⟨b, rfl⟩ := hb.exists_eq_range ⟨U, hu⟩
  have hm (n : ℕ) : #(b n) = 𝔠 :=
    A.open_card (ht.isOpen (mem_range_self n))
      (ne_empty_iff_nonempty.mp fun he ↦ ho ⟨n, he⟩)
  have step (n : ℕ) (f : ∀ j, j < n → A.graph) :
      ∃ u ∈ b n, ∀ j hj (r : ℚ) (x y : D),
        A.axis u - A.axis (f j hj) ≠ r • (A.axis x.val - A.axis y.val) := by
    let bad := range fun p : Iio n × ℚ × D × D ↦
      p.2.1 • (A.axis p.2.2.1.val - A.axis p.2.2.2.val) + A.axis (f p.1.val p.1.property)
    have hbad : (A.axis ⁻¹' bad).Countable := (countable_range _).preimage A.axis.injective
    obtain ⟨u, hu, hn⟩ := BernsteinRecursion.exists_outside (hm n)
      ((le_aleph0_iff_set_countable.mpr hbad).trans_lt aleph0_lt_continuum)
    exact ⟨u, hu, fun j hj q x y he ↦ hn
      ⟨(⟨j, hj⟩, q, x, y), (sub_eq_iff_eq_add.mp he).symm⟩⟩
  choose nextPoint spec using step
  let e := wellFounded_lt.fix (C := fun _ : ℕ ↦ A.graph) nextPoint
  have he (n : ℕ) : e n ∈ b n ∧ ∀ j < n, ∀ (q : ℚ) (x y : D),
      A.axis (e n) - A.axis (e j) ≠ q • (A.axis x.val - A.axis y.val) := by
    have hn : e n = nextPoint n (fun j _ ↦ e j) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ A.graph) nextPoint n
    rw [hn]
    exact spec _ _
  have hd : Dense (range e) := by
    refine ht.dense_iff.mpr ?_
    rintro _ ⟨n, rfl⟩ _
    exact ⟨e n, (he n).1, mem_range_self n⟩
  refine ⟨range e, countable_range _, hd, ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ _ ⟨_, ⟨i, rfl⟩, rfl⟩ _ ⟨_, ⟨j, rfl⟩, rfl⟩ q heq
  rcases lt_trichotomy i j with hij | rfl | hji
  · apply ((he j).2 i hij q ⟨y, hy⟩ ⟨x, hx⟩ _).elim
    change A.axis (e j) - A.axis (e i) = q • (A.axis y - A.axis x)
    rw [← neg_sub, heq, ← smul_neg, neg_sub]
  · rfl
  · exact ((he i).2 j hji q ⟨x, hx⟩ ⟨y, hy⟩ heq).elim

end Example

end TopologyByExample.JonesGraph
