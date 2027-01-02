/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveProductEscape
import TopologyByExample.Spaces.ContactRigid.EscapeRigid

/-!
# Projective products with discontinuous inversion

Escape in the projective coordinate lets us prescribe how translates of
finitely many points behave while keeping a given inverse image outside
an open neighbourhood. This gives discontinuity of inversion.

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

private theorem escaped {K : Type} [Field K] [Countable K] [IsAlgClosed K] [NeZero (2 : K)]
    (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ (_ : TopologicalSpace (X × Option K)), T2Space (X × Option K) ∧
      PreconnectedSpace (X × Option K) ∧
      (∀ g : G × projective K, Continuous (fun x : X × Option K ↦ g • x)) ∧
      (∀ e : (X × Option K) ≃ₜ (X × Option K), ∃ g : G × projective K, ∀ x, e x = g • x) ∧
      ¬ CompactOpenHomeoGroup (X × Option K) := by
  have : Infinite X := hd.to_type
  obtain ⟨E, he, hg⟩ := graph_set (K := K) hd fin
  obtain ⟨x, _⟩ := hd.nonempty
  exact ContactRigid.escape_on he (transitive trans) hg (escape x)

/-- A first factor with an unswappable pair, using characteristic zero for the second. -/
public theorem mixedQneg (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (fix : ∀ g : G, ∃ x : X, g • x = x)
    (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x) :
    HomeomorphismProfile00100010001110001101000 := by
  have : Countable (AlgebraicClosure ℚ) := countable_field
  have : Infinite X := hd.to_type
  obtain ⟨t, ht, hp, hc, he, hco⟩ := escaped (K := AlgebraicClosure ℚ) hd trans fin
  obtain ⟨hcnt, hfo, hna, hfpp, hhom⟩ := basic hc he trans fix
  exact ⟨X × Option (AlgebraicClosure ℚ), t, hcnt, hfo, hna, nontorsion hc, hco,
    hfpp, ht, hp, hhom, nonbi he no⟩

/-- A periodic first factor with an unswappable pair, using characteristic three. -/
public theorem mixedFneg (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (fix : ∀ g : G, ∃ x : X, g • x = x)
    (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x)
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    HomeomorphismProfile00101010001110001101000 := by
  let K := TorsionAction.F
  have : Countable K := TorsionAction.countable_field
  have : NeZero (2 : K) := TorsionAction.two_ne
  have : Infinite X := hd.to_type
  obtain ⟨t, ht, hp, hc, he, hco⟩ := escaped (K := K) hd trans fin
  obtain ⟨hcnt, hfo, hna, hfpp, hhom⟩ := basic hc he trans fix
  exact ⟨X × Option K, t, hcnt, hfo, hna, torsion he per TorsionAction.projective_period, hco,
    hfpp, ht, hp, hhom, nonbi he no⟩

/-- TBE-OP-6382. The projective square in characteristic zero. -/
public theorem op6382 : HomeomorphismProfile00100011001110001101000 := by
  let K := AlgebraicClosure ℚ
  have : Countable K := countable_field
  obtain ⟨t, ht, hp, hc, he, hco⟩ := escaped (K := K) (X := Option K) infinite_univ
    line_trans fun g hg ↦ (finite_fixed g hg).subset fun _ hx ↦ hx.2
  obtain ⟨hcnt, hfo, hna, hfpp, _⟩ := basic hc he line_trans fixed
  exact ⟨Option K × Option K, t, hcnt, hfo, hna, nontorsion hc, hco, hfpp, ht, hp, bi hc he swap⟩

/-- TBE-OP-6418. The projective square in characteristic three. -/
public theorem op6418 : HomeomorphismProfile00101011001110001101000 := by
  let K := TorsionAction.F
  have : Countable K := TorsionAction.countable_field
  have : NeZero (2 : K) := TorsionAction.two_ne
  obtain ⟨t, ht, hp, hc, he, hco⟩ := escaped (K := K) (X := Option K) infinite_univ
    line_trans fun g hg ↦ (finite_fixed g hg).subset fun _ hx ↦ hx.2
  obtain ⟨hcnt, hfo, hna, hfpp, _⟩ := basic hc he line_trans fixed
  exact ⟨Option K × Option K, t, hcnt, hfo, hna,
    torsion he TorsionAction.projective_period TorsionAction.projective_period, hco,
    hfpp, ht, hp, bi hc he swap⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
