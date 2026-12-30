/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars

/-!
# Interchanging two clopen stars

Changing the initial word of a cone leaves the rest of the
letters untouched. This identifies two stars with the same
allowed set of labels, including when the two roots are
comparable in the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- Read the reversed word as a list. -/
def letters (s : Tree F) : List ι := s

/-- Add a reversed list of new letters to the end of the word. -/
def appendWord (s : Tree F) (w : List ι) : Tree F := w ++ letters s

/-- Replace the starting word of an extension of `s` by `t`. The
stored list runs in reverse, so this changes its suffix. -/
def rebase (s t x : Tree F) : Tree F :=
  List.take ((letters x).length - (letters s).length) (letters x) ++ letters t

/-- A suffix replacement does not affect any later letters. -/
theorem rebase_append (s t : Tree F) (w : List ι) :
    rebase s t (appendWord s w) = appendWord t w := by
  change List.take ((w ++ letters s).length - (letters s).length) (w ++ letters s) ++
    letters t = w ++ letters t
  rw [List.length_append,Nat.add_sub_cancel,List.take_left]

/-- Rebasing the root gives the new root. -/
theorem rebase_self (s t : Tree F) : rebase s t s = t := rebase_append _ _ []

/-- Suffix replacements in opposite directions cancel on a cone. -/
theorem rebase_cancel {s t x : Tree F} (hx : x ∈ cone s) :
    rebase t s (rebase s t x) = x := by
  obtain ⟨w,rfl⟩ := hx
  change rebase t s (rebase s t (appendWord s w)) = appendWord s w
  rw [rebase_append,rebase_append]

/-- If a word is extended through a given letter, its new version is
extended through exactly the same letter. -/
theorem rebase_child {s t x : Tree F} (hx : x ∈ cone s) {a : ι} {y : Tree F}
    (hy : y ∈ cone (ext a x)) : rebase s t y ∈ cone (ext a (rebase s t x)) := by
  obtain ⟨w,rfl⟩ := hx
  obtain ⟨v,rfl⟩ := hy
  have he (z : Tree F) : appendWord (ext a (appendWord z w)) v = appendWord z (v ++ a :: w) := by
    change v ++ (a :: (w ++ letters z)) = (v ++ a :: w) ++ letters z
    rw [List.append_assoc,List.cons_append]
  change rebase s t (appendWord (ext a (appendWord s w)) v) ∈
    cone (ext a (rebase s t (appendWord s w)))
  rw [he,rebase_append,rebase_append]
  exact ⟨v,he t⟩

/-- The same set of allowed letters gives matching stars. -/
theorem rebase_star (s t : Tree F) (A : Set ι) : MapsTo (rebase s t) (star s A) (star t A) := by
  rintro x (rfl | hx)
  · rw [rebase_self]
    exact centre _ _
  obtain ⟨a,ha,hx⟩ := mem_iUnion₂.mp hx
  refine Or.inr (mem_iUnion₂.mpr ⟨a,ha,?_⟩)
  have hc := rebase_child (t := t) (self_mem_cone s) hx
  rwa [rebase_self] at hc

/-- On a star, any map agreeing with a rebase there is continuous
at each of its points. This gives the filter condition on open
preimages directly. -/
theorem rebase_open {s t : Tree F} {A : Set ι} (ha : A ∈ F) {f : Tree F → Tree F}
    (he : EqOn f (rebase s t) (star s A)) {U : Set (Tree F)} (ho : IsOpen U)
    {x : Tree F} (hx : x ∈ star s A) (hu : f x ∈ U) :
    ∀ᶠ a in F, cone (ext a x) ⊆ f ⁻¹' U := by
  filter_upwards [isOpen_iff.mp (isOpen_star s ha) x hx,isOpen_iff.mp ho _ hu] with a ha' hb
  intro y hy
  rw [mem_preimage,he (ha' hy)]
  rw [he hx] at hb
  exact hb (rebase_child (star_subset_cone _ _ hx) hy)

end TopologyByExample.FilterTree
