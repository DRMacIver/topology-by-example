/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoodUltrafilters.ExactMatrix
public import TopologyByExample.Theorems.WeakPPoints.Good
public import TopologyByExample.Theorems.WeakPPoints.HatPoint

/-!
# Regular good ultrafilters above a prescribed projection

Use the identity hat with error bound one. A single pass through the
requirements gives the full Keisler refinement property, with no regularity
assumption on the cardinal of the ground. This is a lifting form of Kunen's
construction of good ultrafilters from independent functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter
open LinkedFilters

variable {X Y : Type}

/-- An almost inclusion with fewer than one exception is exact. -/
theorem subset_of_below_one {S T : Set X} (h : Below 1 (S \ T)) : S ⊆ T := by
  intro x hx
  by_contra hn
  exact (mk_ne_zero_iff.mpr (show Nonempty (↥(S \ T)) from ⟨⟨x, hx, hn⟩⟩))
    (Cardinal.lt_one_iff.mp h)

/-- Given an independent matrix for the identity hat with no exceptions,
extend the initial filter to a good ultrafilter preserving all its members. -/
theorem extend_good [Infinite X] {A : Matrix (Set X) X X X} {F : Filter X}
    (h : A.Active id F univ) (ha : A.Independent 1 id) :
    ∃ p : Ultrafilter X, (p : Filter X) ≤ F ∧ Good p X := by
  have hi : #(Set X) = 2 ^ #X := mk_set
  have hlarge := ((aleph0_le_mk X).trans_lt (cantor #X)).trans_eq hi.symm
  obtain ⟨e⟩ := index_embedding ((mk_requirements (aleph0_le_mk X) rfl
    (le_refl #X)).trans_eq hi.symm)
  obtain ⟨G, hg, hn, ht⟩ := Construction.resolve_all h ha hlarge (invFun e)
  obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr hn
  refine ⟨p, hp.trans hg, fun B hb ↦ ?_⟩
  obtain ⟨a, rfl⟩ := invFun_surjective e.injective B
  obtain ⟨D, hd, he⟩ := ht a p hp p.neBot hb
  exact ⟨D, hd, fun s hs ↦ subset_of_below_one (he s hs)⟩

/-- Every ultrafilter lifts along a projection with full-sized fibers to a
regular good ultrafilter. This holds on every infinite ground. -/
theorem exists_good_lift [Infinite X] (π : X → Y) (hπ : ∀ y, #X ≤ #{x | π x = y})
    (r : Ultrafilter Y) :
    ∃ p : Uniform X #X, p.val.map π = r ∧ Regularizing p.val ∧
      ∀ I : Type, #I ≤ #X → Good p.val I := by
  obtain ⟨m, j, h⟩ := split_fibers π hπ
  obtain ⟨d, hd⟩ := OpenProblems.Solutions.TbeOp0375.exists_funIndependent
    (mk_finset_of_infinite X).le
  have ha := Lifting.active (r := r) h hd
  obtain ⟨p, hp, hg⟩ := extend_good ha (Lifting.independent ha)
  have hr := Lifting.regularizing hp
  exact ⟨⟨p, hr.uniform⟩, Lifting.projects hp, hr,
    fun I hi ↦ hg.of_embedding ((Cardinal.le_def I X).mp hi).some⟩

/-- Every infinite set carries a regular good uniform ultrafilter. -/
theorem exists_regular_good (X : Type) [Infinite X] :
    ∃ p : Uniform X #X, Regularizing p.val ∧ ∀ I : Type, #I ≤ #X → Good p.val I := by
  have h (y : Unit) : #X ≤ #{_x : X | () = y} := by
    cases y
    simp
  obtain ⟨p, _, hp⟩ := exists_good_lift (fun _ : X ↦ ()) h (pure ())
  exact ⟨p, hp⟩

end TopologyByExample.WeakPPoints
