/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Spaces.ContactRigid.Groups.ProjectivePairs
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# Projective products with a discrete compact-open homeomorphism group

The individual coordinates can be moved independently. In particular two
points in the projective square may be exchanged, but agreement of their
first coordinates is an invariant of an ordered pair. More generally a
transitive action with a pair that cannot be interchanged gives a product
with the same obstruction.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles
open Set

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveMixed

open TopologyByExample.ProjectiveMixed

open ProjectiveAction
attribute [local instance] coord

variable {G X : Type} [Group G] [Countable G] [Countable X] [MulAction G X] {D : Set X}

private theorem marked {K : Type} [Field K] [Countable K] [IsAlgClosed K] [NeZero (2 : K)]
    (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ (_ : TopologicalSpace (X × Option K)), T2Space (X × Option K) ∧
      PreconnectedSpace (X × Option K) ∧
      (∀ g : G × projective K, Continuous (fun x : X × Option K ↦ g • x)) ∧
      (∀ e : (X × Option K) ≃ₜ (X × Option K), ∃ g : G × projective K, ∀ x, e x = g • x) ∧
      CompactOpenHomeoGroup (X × Option K) := by
  have : Infinite X := hd.to_type
  obtain ⟨E, he, hg⟩ := graph_set (K := K) hd fin
  exact ContactRigid.marked_on he (transitive trans) hg

/-- A first factor with an unswappable pair, using characteristic zero for the second. -/
public theorem mixedQ (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (fix : ∀ g : G, ∃ x : X, g • x = x)
    (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x) :
    HomeomorphismProfile00100110001110001101000 := by
  have : Countable (AlgebraicClosure ℚ) := countable_field
  have : Infinite X := hd.to_type
  obtain ⟨t, ht, hp, hc, he, hco⟩ := marked (K := AlgebraicClosure ℚ) hd trans fin
  obtain ⟨hcnt, hfo, hna, hfpp, hhom⟩ := basic hc he trans fix
  exact ⟨X × Option (AlgebraicClosure ℚ), t, hcnt, hfo, hna, nontorsion hc, hco,
    hfpp, ht, hp, hhom, nonbi he no⟩

/-- A periodic first factor with an unswappable pair, using characteristic three. -/
public theorem mixedF (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (fix : ∀ g : G, ∃ x : X, g • x = x)
    (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x)
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    HomeomorphismProfile00101110001110001101000 := by
  let K := TorsionAction.F
  have : Countable K := TorsionAction.countable_field
  have : NeZero (2 : K) := TorsionAction.two_ne
  have : Infinite X := hd.to_type
  obtain ⟨t, ht, hp, hc, he, hco⟩ := marked (K := K) hd trans fin
  obtain ⟨hcnt, hfo, hna, hfpp, hhom⟩ := basic hc he trans fix
  exact ⟨X × Option K, t, hcnt, hfo, hna, torsion he per TorsionAction.projective_period, hco,
    hfpp, ht, hp, hhom, nonbi he no⟩

/-- Projective permutations can exchange any two points. -/
public theorem swap {K : Type} [Field K] (x y : Option K) :
    ∃ g : projective K, g • x = y ∧ g • y = x := by
  by_cases h : x = y
  · exact ⟨1, (one_smul _ _).trans h, (one_smul _ _).trans h.symm⟩
  · exact two x y y x h (Ne.symm h)

/-- TBE-OP-6400. The projective square in characteristic zero. -/
public theorem op6400 : HomeomorphismProfile00100111001110001101000 := by
  let K := AlgebraicClosure ℚ
  have : Countable K := countable_field
  obtain ⟨t, ht, hp, hc, he, hco⟩ := marked (K := K) (X := Option K) infinite_univ
    line_trans fun g hg ↦ (finite_fixed g hg).subset fun _ hx ↦ hx.2
  obtain ⟨hcnt, hfo, hna, hfpp, _⟩ := basic hc he line_trans fixed
  exact ⟨Option K × Option K, t, hcnt, hfo, hna, nontorsion hc, hco, hfpp, ht, hp, bi hc he swap⟩

/-- TBE-OP-6434. The projective square in characteristic three. -/
public theorem op6434 : HomeomorphismProfile00101111001110001101000 := by
  let K := TorsionAction.F
  have : Countable K := TorsionAction.countable_field
  have : NeZero (2 : K) := TorsionAction.two_ne
  obtain ⟨t, ht, hp, hc, he, hco⟩ := marked (K := K) (X := Option K) infinite_univ
    line_trans fun g hg ↦ (finite_fixed g hg).subset fun _ hx ↦ hx.2
  obtain ⟨hcnt, hfo, hna, hfpp, _⟩ := basic hc he line_trans fixed
  exact ⟨Option K × Option K, t, hcnt, hfo, hna,
    torsion he TorsionAction.projective_period TorsionAction.projective_period, hco,
    hfpp, ht, hp, bi hc he swap⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
