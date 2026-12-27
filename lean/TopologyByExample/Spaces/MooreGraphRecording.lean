/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphLocalBases
public import Mathlib.Basic.Finite.Prod

/-!
# Encoding neighbourhood intersections

Record all intersections of distinct local bases. The trimmed bases
give finite matrices without changing which subfamilies have disjoint
open expansions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.LocalBases

open Set

variable {X : Type} [TopologicalSpace X] {D : Set X} (B : LocalBases D)

/-- The graph recording all intersections of the given neighbourhoods. -/
def record : Data D where
  pairs x y := {p | x ≠ y ∧ (B.U x p.1 ∩ B.U y p.2).Nonempty}
  no_loops x := by simp
  finite x y := by
    by_cases h : x = y
    · subst y
      simp
    obtain ⟨m, hm⟩ := B.apart x y h
    obtain ⟨n, hn⟩ := B.apart y x (Ne.symm h)
    refine ((finite_lt_nat n).prod (finite_lt_nat m)).subset ?_
    rintro ⟨a, b⟩ ⟨_, p, hx, hy⟩
    constructor
    · exact lt_of_not_ge fun ha ↦ disjoint_left.mp hn (B.anti y (Nat.zero_le b) hy)
        (B.anti x ha hx)
    exact lt_of_not_ge fun hb ↦ disjoint_left.mp hm (B.anti x (Nat.zero_le a) hx)
      (B.anti y hb hy)

theorem cuts_iff (S : Set D) (f : D → ℕ) :
    B.record.Cuts S f ↔ ∀ x ∈ S, ∀ y ∈ S, x ≠ y → Disjoint (B.U x (f x)) (B.U y (f y)) := by
  constructor
  · intro h x hx y hy hn
    refine disjoint_left.mpr fun p hp hq ↦ ?_
    let e : B.record.Edge := ⟨x, y, f x, f y, hn, p, hp, hq⟩
    exact (h e hx hy).elim (lt_irrefl _) (lt_irrefl _)
  intro h e hx hy
  obtain ⟨hn, p, hp, hq⟩ := e.ok
  by_contra! he
  exact disjoint_left.mp (h _ hx _ hy hn) (B.anti _ he.1 hp) (B.anti _ he.2 hq)

/-- The recorded graph preserves the separation behaviour of every vertex subfamily. -/
theorem separated_iff (S : Set D) :
    B.record.Separated S ↔ Expands (Subtype.val '' S) := by
  constructor
  · rintro ⟨f, hf⟩
    have repr (p : Subtype.val '' S) : ∃ x ∈ S, x.val = p.val := p.property
    choose x hx he using repr
    refine ⟨fun p ↦ B.U (x p) (f (x p)), fun p ↦ ⟨B.isOpen _ _, ?_⟩, ?_⟩
    · rw [← he p]
      exact B.mem _ _
    intro p q hn
    apply (B.cuts_iff S f).mp hf _ (hx p) _ (hx q)
    intro h
    apply hn
    apply Subtype.ext
    rw [← he p, ← he q, h]
  rintro ⟨W, hw, hd⟩
  let i (x : D) (hx : x ∈ S) : Subtype.val '' S := ⟨x.val, x, hx, rfl⟩
  have choice (x : D) : ∃ k, ∀ hx : x ∈ S, B.U x k ⊆ W (i x hx) := by
    by_cases hx : x ∈ S
    · obtain ⟨k, hk⟩ := B.basis x _ (hw (i x hx)).1 (hw (i x hx)).2
      exact ⟨k, fun _ ↦ hk⟩
    exact ⟨0, fun h ↦ (hx h).elim⟩
  choose f hf using choice
  refine ⟨f, (B.cuts_iff S f).mpr fun x hx y hy hn ↦ ?_⟩
  have hne : i x hx ≠ i y hy := fun h ↦ hn
    (Subtype.ext (congrArg (fun p : Subtype.val '' S ↦ p.val) h))
  exact (hd hne).mono (hf _ hx) (hf _ hy)

end TopologyByExample.MooreGraphs.LocalBases
