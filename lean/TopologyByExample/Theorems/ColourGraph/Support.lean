/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Plan

/-!
# Prescriptions supported on earlier coordinates

A positive requirement must come with enough earlier requirements
to put all realizations of that earlier part inside the region
where the bit may be positive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

namespace Plan

variable (D : Plan I J X)

/-- Points satisfying a prescription in the modified coordinates. -/
abbrev realize (P : Pattern I J) : Set X := box D.initial D.bit P

/-- Earlier requirements witness that each positive bit may be used. -/
def Supported (P : Pattern I J) : Prop :=
  ∀ j, (.inr j, true) ∈ P → D.realize (restrictTo P (Iio j)) ⊆ D.region j

/-- A countable consistent prescription on available coordinates with
all necessary support. -/
structure Good (L : Set J) (P : Pattern I J) : Prop where
  /-- The whole prescription is countable. -/
  countable : P.Countable
  /-- All coordinates are active. -/
  uses : Uses P L
  /-- No coordinate has two answers. -/
  consistent : Consistent P
  /-- Positive entries have support in earlier requirements. -/
  supported : D.Supported P

variable {D} {L M : Set J} {P Q : Pattern I J}

/-- Enlarging a prescription preserves the witnesses for its positive entries. -/
theorem Supported.retain (h : D.Supported P) (hs : P ⊆ Q) {j : J} (hj : (.inr j, true) ∈ P) :
    D.realize (restrictTo Q (Iio j)) ⊆ D.region j :=
  (box_anti (show restrictTo P (Iio j) ⊆ restrictTo Q (Iio j) from
    fun _ ht ↦ ⟨hs ht.1,ht.2⟩)).trans (h j hj)

/-- Restricting to a proper initial segment preserves all the prerequisites
of every surviving positive entry. -/
theorem Good.prefix (h : D.Good L P) (j : J) : D.Good (Iio j) (restrictTo P (Iio j)) := by
  refine ⟨h.countable.mono (fun _ hx ↦ hx.1),restrict_uses P _,
    fun k b c hb hc ↦ h.consistent k b c hb.1 hc.1,?_⟩
  intro k hk
  refine (box_anti ?_).trans (h.supported k hk.1)
  exact fun _ ht ↦ ⟨⟨ht.1,active_mono (Iio_subset_Iio (show k < j from hk.2).le) ht.2⟩,ht.2⟩

/-- A good extension of an initial part can be joined back to the
untouched remainder. -/
theorem Good.combine (h : D.Good L P) (hq : D.Good M Q) (hm : M ⊆ L)
    (hs : restrictTo P M ⊆ Q) : D.Good L (P ∪ Q) := by
  refine ⟨h.countable.union hq.countable,
    fun q ht ↦ ht.elim (h.uses q) (hq.uses.mono hm q),
    consistent_union h.consistent hq.consistent hq.uses hs,?_⟩
  intro j hj
  rcases hj with hp | hq'
  · exact h.supported.retain subset_union_left hp
  exact hq.supported.retain subset_union_right hq'

/-- The union of an increasing sequence of good prescriptions is good. -/
theorem good_union {F : ℕ → Pattern I J} (hg : ∀ n, D.Good L (F n)) (hm : Monotone F) :
    D.Good L (⋃ n, F n) := by
  refine ⟨countable_iUnion (fun n ↦ (hg n).countable),?_,?_,?_⟩
  · intro q hq
    obtain ⟨n,hn⟩ := mem_iUnion.mp hq
    exact (hg n).uses q hn
  · intro k b c hb hc
    obtain ⟨n,hn⟩ := mem_iUnion.mp hb
    obtain ⟨m,hm'⟩ := mem_iUnion.mp hc
    exact (hg (max n m)).consistent k b c (hm (le_max_left _ _) hn)
      (hm (le_max_right _ _) hm')
  intro j hj
  obtain ⟨n,hn⟩ := mem_iUnion.mp hj
  exact (hg n).supported.retain (subset_iUnion F n) hn

end Plan

end TopologyByExample.ColourGraph
