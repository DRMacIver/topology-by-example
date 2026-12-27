/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSchema
public import Mathlib.Tactic.Choose

/-!
# Extracting a finite schema from a linear obstruction

List the distinct coordinates of a finite obstruction. Arbitrary
heights on this list extend to functions on the line, so the same
linear combination is one on the entire finite height space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

namespace Row

variable {A : Set Law} {m : Law} {k : ℕ}

private theorem labels (t : Row (insert m A)) :
    ∃ a : Option A, a.elim m Subtype.val = t.l := by
  rcases t.mem with (h | h)
  · exact ⟨none, h.symm⟩
  exact ⟨some ⟨t.l, h⟩, rfl⟩

private theorem encode (t : Fin k → Row (insert m A)) :
    ∃ (n : ℕ) (p : Schema A n k) (z : Vec n), Injective z ∧
      ∀ r, p.law m r = (t r).l ∧ z (p.i r) = (t r).x ∧
        z (p.j r) = (t r).y ∧ z (p.l r) = (t r).z := by
  classical
  let S := (range fun r ↦ (t r).x) ∪ (range fun r ↦ (t r).y) ∪ (range fun r ↦ (t r).z)
  have hs : S.Finite := ((finite_range _).union (finite_range _)).union (finite_range _)
  let := hs.fintype
  let e := Fintype.equivFin S
  let z := fun i ↦ (e.symm i).val
  choose a ha using fun r ↦ labels (t r)
  let i := fun r ↦ e ⟨(t r).x, Or.inl (Or.inl (mem_range_self r))⟩
  let j := fun r ↦ e ⟨(t r).y, Or.inl (Or.inr (mem_range_self r))⟩
  let l := fun r ↦ e ⟨(t r).z, Or.inr (mem_range_self r)⟩
  refine ⟨_, ⟨a, i, j, l⟩, z, Subtype.val_injective.comp e.symm.injective, fun r ↦ ?_⟩
  exact ⟨ha r, by simp [z, i], by simp [z, j], by simp [z, l]⟩

/-- A failed extension is witnessed by a finite schema on distinct inputs. -/
theorem failed (hn : ¬Solvable (insert m A)) :
    ∃ (n k : ℕ) (p : Schema A n k) (z : Vec n) (a : Vec k),
      Injective z ∧ p.obstruction m z a := by
  obtain ⟨k, t, a, ht⟩ := finite_obstruction hn
  obtain ⟨n, p, z, hi, he⟩ := encode t
  refine ⟨n, k, p, z, a, hi, ?_, ?_⟩
  · intro r
    obtain ⟨h₁, h₂, h₃, h₄⟩ := he r
    rw [h₁, h₂, h₃, h₄]
    exact (t r).test
  intro v
  let f := Function.extend z v (fun _ ↦ 0)
  have hf (i) : f (z i) = v i := hi.extend_apply _ _ _
  rw [← ht f]
  apply Finset.sum_congr rfl
  intro r _
  obtain ⟨h₁, h₂, h₃, h₄⟩ := he r
  rw [Schema.residual, h₁, ← h₂, ← h₃, ← h₄, hf, hf, hf]

end Row

end TopologyByExample.JonesAdditive
