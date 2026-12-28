/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTests

/-!
# Protected points in signed words

Choose every new edge off a countable invariant forbidden set. Old edges already avoid it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- An invariant set under the given motions. -/
def Stable (G : Subgroup Motion) (S : Set V) : Prop := ∀ g ∈ G, MapsTo g S S

/-- Neither endpoint belongs to the forbidden set. -/
def Clear (T : Table) (Q : Set V) : Prop := ∀ p ∈ T, p.1 ∉ Q ∧ p.2 ∉ Q

variable {G : Subgroup Motion} {Q : Set V} {T : Table} {x y : V} {b : Bool}

theorem Stable.outside (hs : Stable G Q) {g : Motion} (hg : g ∈ G) (hx : x ∉ Q) :
    g x ∉ Q :=
  fun he ↦ hx (by simpa using hs _ (G.inv_mem hg) he)

theorem Clear.fresh (h : Clear T Q) {f : Motion} (hf : Fits f T) (hx : x ∈ used T b) :
    act b f x ∉ Q := by
  obtain ⟨p, hp, rfl⟩ := used_iff.mp hx
  rw [hf.eval hp b]
  cases b
  · exact (h p hp).1
  · exact (h p hp).2

open Classical in
theorem Clear.add (h : Clear T Q) (hx : x ∉ Q) (hy : y ∉ Q) (b : Bool) :
    Clear (insert (edge b x y) T) Q := by
  intro p hp
  rcases Finset.mem_insert.mp hp with rfl | h'
  · cases b <;> exact ⟨by assumption, by assumption⟩
  · exact h _ h'

theorem protect_run {m : Mode} {U : Set Motion} {f : Motion}
    (hs : Stable G Q) (hc : Q.Countable) (hr : Room m T U f) (ht : Clear T Q)
    (hx : x ∉ Q) (w : Steps G) :
    Freeze m T U (fun g ↦ run g w x) (fun z ↦ z ∉ Q) := by
  classical
  induction w generalizing T x f with
  | nil => exact hr.freeze hx
  | cons l w ih =>
    obtain ⟨b, a⟩ := l
    by_cases he : x ∈ used T b
    · obtain ⟨p, hp, rfl⟩ := used_iff.mp he
      have hi := ih hr ht (hs.outside a.property
        (ht.fresh hr.fits (used_iff.mpr ⟨p, hp, rfl⟩ : endpoint b p ∈ used T b)))
      apply hi.relax (Finset.Subset.refl _)
      intro g hg
      simp only [run, Motion.mul_apply, hr.fits.eval hp b, hg.eval hp b]
    · obtain ⟨y, g, hy, hg⟩ := hr.place he (Region.fresh _ hc)
      have hi := ih hg (ht.add hx hy b) (hs.outside a.property hy)
      apply hi.relax (Finset.subset_insert _ _)
      intro u hu
      simp only [run, Motion.mul_apply, (fits_insert.mp hu).1]

end TopologyByExample.VerticalBernstein
