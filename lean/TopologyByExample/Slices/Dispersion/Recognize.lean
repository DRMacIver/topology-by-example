/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Coverage
public import TopologyByExample.Slices.Dispersion.Slice

/-!
# Which assignments do the verified constructions cover?

The predicate on a given row can be evaluated directly. It also provides a
sufficient condition for existence with all sixteen coordinates specified.
Failure of this test makes no assertion about realizability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- Exact membership test for the checked families, independent of their indices. -/
abbrev accepts (r : Signs) : Prop :=
  (r.l = false ∧ r.A = false ∧ (r.c → r.s) ∧
    ((r.t ∧ r.g ∧ r.h ∧ (r.F → r.C)) ∨
     (r.t ∧ r.F = false ∧ r.C = false) ∨
     (r.t = false ∧ r.h = false ∧ r.D = false ∧
       ((r.C ∧ r.g) ∨ (r.C = false ∧ r.F = false))))) ∨
  (r.a ∧ r.z ∧ r.p ∧ r.g ∧ r.D = false ∧ r.s ∧ r.t ∧ r.h ∧ r.w ∧ r.F ∧
    supported r.b r.l r.m r.c r.A r.C ∧ (r.l ∨ ¬r.C))

/-- Decode each index into an accepted row. -/
theorem accepts_fullSigns (i : FullIndex) : accepts (fullSigns i) := by
  rcases i with (i | i) | i | i
  · obtain ⟨a, b, z, p, w, D, m, k, f⟩ := i
    exact .inl ⟨rfl, rfl, k.property, .inl ⟨rfl, rfl, rfl, f.property⟩⟩
  · obtain ⟨⟨b, l, m, c, A, C⟩, hj⟩ := i
    exact .inr ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hj⟩
  · obtain ⟨a, b, z, p, w, D, m, k, f⟩ := i
    exact .inl ⟨rfl, rfl, k.property, .inr (.inl ⟨rfl, rfl, rfl⟩)⟩
  · obtain ⟨cut, a, b, z, p, w, m, v, k⟩ := i
    refine .inl ⟨rfl, rfl, k.property, .inr (.inr ⟨rfl, rfl, rfl, ?_⟩)⟩
    cases cut
    · exact .inr ⟨rfl, rfl⟩
    · exact .inl ⟨rfl, rfl⟩

/-- Recover construction parameters from a successful test. -/
theorem accepts_iff (r : Signs) : accepts r ↔ ∃ i, fullSigns i = r := by
  refine ⟨?_, by rintro ⟨i, rfl⟩; exact accepts_fullSigns i⟩
  obtain ⟨a, b, z, p, g, D, l, m, s, c, t, h, w, A, F, C⟩ := r
  simp only [accepts]
  rintro (⟨rfl, rfl, hc, cases⟩ | ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hq⟩)
  · let k : OrderedBits := ⟨(c, s), hc⟩
    rcases cases with ⟨rfl, rfl, rfl, hf⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, ht⟩
    · exact ⟨.inl (.inl (a, b, z, p, w, D, m, k, ⟨(F, C), hf⟩)), rfl⟩
    · by_cases hg : g ∧ h
      · obtain ⟨rfl, rfl⟩ := hg
        exact ⟨.inl (.inl (a, b, z, p, w, D, m, k, ⟨(false, false), id⟩)), rfl⟩
      have hn : g → (!h) = true := fun he ↦ by
        have : h ≠ true := fun hh ↦ hg ⟨he, hh⟩
        simp [this]
      refine ⟨.inr (.inl (a, b, z, p, w, D, m, k, ⟨(g, !h), hn⟩)), ?_⟩
      cases h <;> rfl
    · rcases ht with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact ⟨.inr (.inr (true, a, b, z, p, w, m, F, k)), rfl⟩
      · exact ⟨.inr (.inr (false, a, b, z, p, w, m, g, k)), rfl⟩
  · exact ⟨.inl (.inr ⟨(b, l, m, c, A, C), hq⟩), rfl⟩

/-- Realize the specified signs whenever the test succeeds. -/
theorem realize_of_accepts {r : Signs} (h : accepts r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨i, rfl⟩ := (accepts_iff r).mp h
  exact fullWitness i

/-- An accepted row in the repository's slice notation has a witness. -/
theorem realize_row {r : Slices.Row 16} (h : accepts (fromRow r)) :
    ∃ X : TopCat.{0}, Slices.Realises prop X r := by
  obtain ⟨X, t, hx⟩ := realize_of_accepts h
  have he : (fromRow r).toRow = r := rowEquiv.apply_symm_apply r
  refine ⟨TopCat.of X, ?_⟩
  rw [← he]
  exact matches_iff.mp hx

/-- Lower bound on the set of all realizable rows, in the standard slice framework. -/
theorem slice_card :
    3093 ≤ {r : Slices.Row 16 | ∃ X : TopCat.{0}, Slices.Realises prop X r}.ncard :=
  le_slice_card coverage

end TopologyByExample.Pilot
