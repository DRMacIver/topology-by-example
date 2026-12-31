/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTernary.Ternary

/-!
# Splitting every ternary branch

The minus copy is approached by nearby predecessors and the plus copy by nearby
successors. A neighbourhood of both points over one branch contains the inverse image
of an entire cylinder, giving compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SplitTernary

open TopologicalSpace

/-- Two copies of every branch. -/
structure Point where
  /-- The underlying ternary sequence. -/
  path : Branch
  /-- False denotes the predecessor side and true the successor side. -/
  sign : Bool

/-- One side of the split at a branch. -/
def side (x : Branch) (b : Bool) : Set Point :=
  {p | p = ⟨x, b⟩ ∨ (b = false ∧ Ahead p.path x) ∨ (b = true ∧ Ahead x p.path)}

/-- Use cylinders restricted to the side of the point in question. -/
instance : TopologicalSpace Point where
  IsOpen U := ∀ p ∈ U, ∃ n, ∀ q, Same p.path q.path n → q ∈ side p.path p.sign → q ∈ U
  isOpen_univ := fun _ _ => ⟨0, fun _ _ _ => trivial⟩
  isOpen_inter U V hU hV := by
    intro p hp
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, fun q h hs => ⟨hn _ (h.mono (le_max_left _ _)) hs,
      hm _ (h.mono (le_max_right _ _)) hs⟩⟩
  isOpen_sUnion A hA := by
    rintro p ⟨U, hU, hp⟩
    obtain ⟨n, hn⟩ := hA U hU p hp
    exact ⟨n, fun q h hs => ⟨U, hU, hn q h hs⟩⟩

/-- A point belongs to its own side. -/
theorem own_side (p : Point) : p ∈ side p.path p.sign := Or.inl rfl

/-- The two sides cover the space. -/
theorem side_cover (x : Branch) (p : Point) :
    p ∈ side x false ∨ p ∈ side x true := by
  rcases p with ⟨y, b⟩
  by_cases h : x = y
  · subst y
    cases b
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  exact (ahead_or h).symm.imp (fun h => Or.inr (Or.inl ⟨rfl, h⟩))
    (fun h => Or.inr (Or.inr ⟨rfl, h⟩))

/-- The two sides at a fixed branch are disjoint. -/
theorem side_disjoint (x : Branch) : Disjoint (side x false) (side x true) := by
  refine disjoint_left.mpr ?_
  intro p h₁ h₂
  have hl : p = ⟨x, false⟩ ∨ Ahead p.path x := by simpa [side] using h₁
  have hr : p = ⟨x, true⟩ ∨ Ahead x p.path := by simpa [side] using h₂
  rcases hl with rfl | h <;> rcases hr with e | h'
  · cases e
  · exact h'.ne rfl
  · rw [e] at h
    exact h.ne rfl
  · exact h.asymm h'

/-- Both sides are open, since the direction away from the split branch is locally stable. -/
theorem side_open (x : Branch) (b : Bool) : IsOpen (side x b) := by
  rintro p (rfl | ⟨rfl, h⟩ | ⟨rfl, h⟩)
  · exact ⟨0, fun _ _ hs => hs⟩
  · obtain ⟨n, hn⟩ := h.stable
    exact ⟨n, fun q hq _ => Or.inr (Or.inl ⟨rfl, hn _ _ hq (fun _ _ => rfl)⟩)⟩
  · obtain ⟨n, hn⟩ := h.stable
    exact ⟨n, fun q hq _ => Or.inr (Or.inr ⟨rfl, hn _ _ (fun _ _ => rfl) hq⟩)⟩

/-- Cylinders are open after splitting. -/
theorem path_open (x : Branch) (n : ℕ) : IsOpen {p : Point | Same x p.path n} :=
  fun _ h => ⟨n, fun _ h' _ => Same.trans h h'⟩

/-- The split space is Hausdorff. -/
instance : T2Space Point where
  t2 := by
    rintro ⟨x, b⟩ ⟨y, c⟩ hn
    by_cases h : x = y
    · subst y
      refine ⟨_, _, side_open x b, side_open x c, Or.inl rfl, Or.inl rfl, ?_⟩
      cases b <;> cases c
      · contradiction
      · exact side_disjoint _
      · exact (side_disjoint _).symm
      · contradiction
    obtain ⟨i, hi⟩ := Function.ne_iff.mp h
    refine ⟨_, _, path_open x (i + 1), path_open y (i + 1), fun _ _ => rfl,
      fun _ _ => rfl, disjoint_left.mpr ?_⟩
    intro p hp hq
    exact hi ((hp _ i.lt_succ_self).trans (hq _ i.lt_succ_self).symm)

/-- The two neighbourhoods above a branch contain a whole cylinder between them. -/
theorem cylinder_cover {U V : Set Point} {x : Branch} (hU : IsOpen U) (hV : IsOpen V)
    (hu : ⟨x, false⟩ ∈ U) (hv : ⟨x, true⟩ ∈ V) :
    ∃ n, ∀ p : Point, Same x p.path n → p ∈ U ∪ V := by
  obtain ⟨n, hn⟩ := hU _ hu
  obtain ⟨m, hm⟩ := hV _ hv
  exact ⟨max n m, fun p hp => (side_cover x p).imp
    (hn p (hp.mono (le_max_left _ _))) (hm p (hp.mono (le_max_right _ _)))⟩

/-- The split space is compact. -/
instance : CompactSpace Point := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U ho hu => ?_⟩
  choose i hi using fun p : Point => mem_iUnion.mp (hu (mem_univ p))
  choose n hn using fun x : Branch =>
    cylinder_cover (ho _) (ho _) (hi ⟨x, false⟩) (hi ⟨x, true⟩)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun x => {y | Same x y (n x)}) (fun _ => cylinder_open _ _) fun x _ =>
      mem_iUnion.mpr ⟨x, fun _ _ => rfl⟩
  refine ⟨F.image (fun x => i ⟨x, false⟩) ∪ F.image (fun x => i ⟨x, true⟩), ?_⟩
  intro p _
  obtain ⟨x, hx, hs⟩ := mem_iUnion₂.mp (hF (mem_univ p.path))
  rcases hn x p hs with h | h
  · exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hx), h⟩
  · exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_right _ (Finset.mem_image_of_mem _ hx), h⟩

end TopologyByExample.OpenProblems.Resolved.SplitTernary
