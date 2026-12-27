/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Traces
public import Mathlib.Topology.Bases
public import Mathlib.Data.Set.Countable
import Mathlib.Tactic.TypeStar

/-!
# Simultaneous control of countable deletions

Fix a protected set. A pair that can be separated after some
countable deletion avoiding that set has open neighborhoods witnessing
the separation for every surviving pair in their product. Lindelöf
selection on the square makes one countable deletion suffice on every
member of a countable basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

variable {F D E : Set X}

/-- After deleting D, no further countable deletion away from the
protected set F separates a surviving linked pair in U. -/
def Stable (F D U : Set X) : Prop :=
  ∀ E : Set X, E.Countable → Disjoint E F → D ⊆ E →
    ∀ x ∈ U \ E, ∀ y ∈ U \ E, Linked (U \ D) x y → Linked (U \ E) x y

variable [SecondCountableTopology X]

private theorem stable_one (F U : Set X) :
    ∃ D : Set X, D.Countable ∧ Disjoint D F ∧ Stable F D U := by
  let S := {p : Set X × Set X | p.1.Countable ∧ Disjoint p.1 F ∧ Trace (U \ p.1) p.2}
  let R (p : Set X × Set X) := p.2 ×ˢ (closure p.2)ᶜ
  obtain ⟨T, ht, hc, he⟩ := isOpen_biUnion_countable S R fun _ h ↦
    h.2.2.1.prod isClosed_closure.isOpen_compl
  let D := ⋃ p ∈ T, p.1
  refine ⟨D, hc.biUnion fun p hp ↦ (ht hp).1, ?_, ?_⟩
  · refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨p, hp, he'⟩ := mem_iUnion₂.mp hz
    exact disjoint_left.mp (ht hp).2.1 he' hz'
  · intro E hE hd _ x _ y hy hl V hv hxf
    by_contra hn
    have hm : (x, y) ∈ ⋃ p ∈ T, R p := by
      rw [he]
      exact mem_iUnion₂.mpr ⟨(E, V), ⟨hE, hd, hv⟩, hxf, fun h ↦ hn (hv.2 ⟨h, hy⟩)⟩
    obtain ⟨p, hp, hxy⟩ := mem_iUnion₂.mp hm
    have hs : U \ D ⊆ U \ p.1 :=
      fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (mem_iUnion₂.mpr ⟨p, hp, h'⟩)⟩
    exact hxy.2 (subset_closure (hl _ ((ht hp).2.2.mono hs) hxy.1))

omit [SecondCountableTopology X] in
theorem Stable.mono (h : Stable F D U) (hs : D ⊆ E) : Stable F E U := by
  intro K hk hd he x hx y hy hl
  exact h K hk hd (hs.trans he) x hx y hy fun _ hv ↦
    hl _ (hv.mono fun _ e ↦ ⟨e.1, fun h' ↦ e.2 (hs h')⟩)

/-- One deletion suffices simultaneously on the whole space and all
members of a countable basis. -/
theorem stable_basis (F : Set X) :
    ∃ D : Set X, D.Countable ∧ Disjoint D F ∧ Stable F D univ ∧
      ∀ U ∈ countableBasis X, Stable F D U := by
  let S := insert (univ : Set X) (countableBasis X)
  have hs : S.Countable := (countable_countableBasis X).insert _
  choose D hc hd ht using stable_one F
  let E := ⋃ U ∈ S, D U
  have he (U : Set X) (hu : U ∈ S) : Stable F E U :=
    (ht U).mono (subset_iUnion₂_of_subset U hu Subset.rfl)
  refine ⟨E, hs.biUnion (fun U _ ↦ hc U), ?_, he _ (mem_insert _ _),
    fun U hu ↦ he U (mem_insert_of_mem _ hu)⟩
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  obtain ⟨U, _, h⟩ := mem_iUnion₂.mp hz
  exact disjoint_left.mp (hd U) h hz'

end TopologyByExample.HlcDimension
