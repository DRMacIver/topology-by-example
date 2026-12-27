/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchBranch

/-!
# Well-founded patches with labels

At each nonterminal point use the previously constructed child
patches to choose the final clopen restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set TopologicalSpace

variable {Y : Type}

/-- The immediate child relation before the clopen restrictions. -/
def Child (L : Point Y → Option (Branch Y)) (y x : Point Y) : Prop :=
  ∃ q : Branch Y, L x = some q ∧ ∃ n, y = q.child n

/-- Well-founded assignment of branches to a subset of the product. -/
structure Forest (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] where
  /-- Unassigned points are isolated. -/
  branch : Point Y → Option (Branch Y)
  valid : ∀ {x q}, branch x = some q → q.At x
  wf : WellFounded (Child branch)

namespace Forest

variable [TopologicalSpace Y] [FirstCountableTopology Y] (T : Forest Y)

/-- Assemble the centre and one restricted patch for each child. -/
def patch : Point Y → Set (Point Y) := by
  classical
  refine T.wf.fix (C := fun _ ↦ Set (Point Y)) fun x rec ↦ ?_
  exact if h : ∃ q, T.branch x = some q then
    insert x (⋃ n, let P := rec (h.choose.child n) ⟨_, h.choose_spec, n, rfl⟩
                   P ∩ Prod.fst ⁻¹' h.choose.block x n P)
  else {x}

theorem singleton {x : Point Y} (h : T.branch x = none) : T.patch x = {x} := by
  have hn : ¬∃ q, T.branch x = some q := by simp [h]
  rw [patch, WellFounded.fix_eq, dite_eq_right hn]

theorem decompose {x : Point Y} {q : Branch Y} (h : T.branch x = some q) :
    T.patch x = insert x (⋃ n, T.patch (q.child n) ∩
      Prod.fst ⁻¹' q.block x n (T.patch (q.child n))) := by
  have he : ∃ q, T.branch x = some q := ⟨_, h⟩
  obtain rfl := Option.some.inj (he.choose_spec.symm.trans h)
  rw [patch, WellFounded.fix_eq, dite_eq_left he]

theorem mem (x : Point Y) : x ∈ T.patch x := by
  cases h : T.branch x with
  | none => rw [T.singleton h]; exact rfl
  | some q => rw [T.decompose h]; exact Or.inl rfl

theorem restriction {x y : Point Y} {q : Branch Y} (h : T.branch x = some q)
    {n : ℕ} (hy : y.1 ∈ q.block x n (T.patch (q.child n))) :
    y ∈ T.patch x ↔ y ∈ T.patch (q.child n) := by
  rw [T.decompose h]
  constructor
  · rintro (rfl | hm)
    · exact False.elim ((T.valid h).avoid _ hy.1)
    obtain ⟨m, hp, he⟩ := mem_iUnion.mp hm
    obtain rfl : m = n := by
      by_contra hh
      exact disjoint_left.mp (q.disjoint hh) he.1 hy.1
    exact hp
  exact fun hp ↦ Or.inr (mem_iUnion.mpr ⟨n, hp, hy⟩)

theorem child_mem {x : Point Y} {q : Branch Y} (h : T.branch x = some q)
    (n : ℕ) : q.child n ∈ T.patch x :=
  (T.restriction h (q.inside_block x n _)).mpr (T.mem _)

end Forest

end TopologyByExample.FibrePatches
