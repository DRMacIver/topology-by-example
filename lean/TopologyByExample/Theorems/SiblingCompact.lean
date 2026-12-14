/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.TreeIncidence
import TopologyByExample.Theorems.AxisRestriction

/-!
# Compact sets from pairs of siblings

Choose one nonidentity element at each vertex. The inverse products attached
to pairs of siblings meet any proper closed set in finitely many points,
since both coordinates have to be among its supporting branches. Thus these
products form a compact set missing the identity.

Each block varies on just one coordinate, so the rigidity criterion for
restricted products applies to this topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model)

/-- The inverse products supported by sibling pairs. -/
def bad (a : ∀ i, (M i).G) : Set (GroupOf M) :=
  (fun ij : ℕ × ℕ ↦ (put (M := M) ij.1 (a ij.1))⁻¹ * (put ij.2 (a ij.2))⁻¹) '' Tree.Bad

private theorem both_coords (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) {i j : ℕ}
    (h : (i, j) ∈ Tree.Bad) :
    let x : GroupOf M := (put i (a i))⁻¹ * (put j (a j))⁻¹
    x.val i ≠ 1 ∧ x.val j ≠ 1 := by
  have hij := Tree.distinct h
  constructor
  · change ((put (M := M) i (a i)).val i)⁻¹ * ((put (M := M) j (a j)).val i)⁻¹ ≠ 1
    simp [put_other hij, ha i]
  · change ((put (M := M) i (a i)).val j)⁻¹ * ((put (M := M) j (a j)).val j)⁻¹ ≠ 1
    simp [put_other hij.symm, ha j]

/-- Each proper closed set meets the inverse products in a finite set. -/
theorem bad_compact (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) :
    IsCompact (bad M a) := by
  apply compact_of_inter M
  intro B hb hn
  obtain ⟨S, hS, hs⟩ := (proper_closed M hb hn).1
  let f := fun ij : ℕ × ℕ ↦ (put (M := M) ij.1 (a ij.1))⁻¹ * (put ij.2 (a ij.2))⁻¹
  apply Set.Finite.isCompact
  apply (hS.pairs.image f).subset
  rintro x ⟨⟨⟨i, j⟩, h, rfl⟩, hx⟩
  obtain ⟨hi, hj⟩ := both_coords M a ha h
  refine ⟨(i, j), ⟨h, ?_, ?_⟩, rfl⟩
  · exact by_contra fun hi' ↦ hi (hs _ hx i hi')
  · exact by_contra fun hj' ↦ hj (hs _ hx j hj')

/-- The two coordinates are distinct, so cancellation is impossible. -/
theorem one_not_bad (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) :
    1 ∉ bad M a := by
  rintro ⟨⟨i, j⟩, h, he⟩
  exact (both_coords M a ha h).1 (congrArg (fun x : GroupOf M ↦ x.val i) he)

/-- Each incidence block is supported on finitely many coordinates. -/
theorem closed_block (B : Set (GroupOf M)) (hb : B ∈ blocks M) : IsClosed B := by
  refine closed_of_limited M ?_ (closed_block_image M B hb)
  obtain ⟨x, i, a, rfl⟩ := hb
  refine ⟨_, Tree.small_finite (x.property.insert i), ?_⟩
  rintro y ⟨u, _, rfl⟩ j hj
  rw [line_coord (mem_range_self u) (fun he ↦ hj (.inl he))]
  exact by_contra fun he ↦ hj (.inr he)

/-- Distinct axis types force every homeomorphism to be a left translation. -/
theorem shift (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (e : GroupOf M ≃ₜ GroupOf M) : ∃ g, ∀ x, e x = g * x :=
  translations M distinct (fun _ hc hn ↦ (proper_closed M hc hn).2)
    (fun _ hc hn _ hs ↦ closed_of_limited M ((proper_closed M hc hn).1.mono hs))
    (closed_block M) e

end TopologyByExample.Spaces.Incidence.BoundedAxes
