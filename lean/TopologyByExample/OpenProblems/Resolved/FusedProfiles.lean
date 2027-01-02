/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.Groups.FusedWords
import TopologyByExample.Spaces.ContactRigid.Fused

/-!
# Homogeneity without interchange on non-Hausdorff T₁ spaces

As in the Hausdorff examples, use the independent actions on words and the
projective line. This time, keep points sharing their projective coordinate
and their word with two letters identified from having disjoint neighbourhoods.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

open TopologyByExample.FinitaryWords

open ProjectiveAction ProjectiveMixed
attribute [local instance] coord

private theorem realise (K : Type) [Field K] [IsAlgClosed K] [NeZero (2 : K)] [Countable K] :
    ∃ (_ : TopologicalSpace (Word × Option K)), T1Space (Word × Option K) ∧
      ¬ T2Space (Word × Option K) ∧ ¬ CompactSpace (Word × Option K) ∧
      ¬ StronglyLocallyHomogeneousSpace (Word × Option K) ∧
      PreconnectedSpace (Word × Option K) ∧
      (∀ g : G × projective K, Continuous (fun x : Word × Option K ↦ g • x)) ∧
      (∀ e : (Word × Option K) ≃ₜ (Word × Option K), ∃ g : G × projective K,
        ∀ x, e x = g • x) ∧ ¬ CompactOpenHomeoGroup (Word × Option K) := by
  obtain ⟨D, hd, hs, hf⟩ := linked_graph (K := K)
  have : Infinite (Word × Option K) := hd.to_type
  obtain ⟨w, _, _, _⟩ := paired_ne
  exact ContactRigid.fused_on hd (transitive trans) link_equivalence invariant linked hs hf
    (linked_escape w)

/-- TBE-OP-6377. The group contains a translation of infinite order. -/
public theorem op6377 : HomeomorphismProfile00100010001110001001000 := by
  let K := AlgebraicClosure ℚ
  have : Countable K := countable_field
  have : Nonempty Word := ⟨paired_ne.choose⟩
  obtain ⟨t, h1, h2, hn, hs, hp, hc, he, ho⟩ := realise K
  obtain ⟨hcnt, hfo, hna, hfpp, hh⟩ := basic hc he trans fixed
  exact ⟨Word × Option K, t, hcnt, hfo, hna, nontorsion hc, ho, hfpp, h2,
    hp, h1, hn, hh, nonbi he unswappable, hs⟩

/-- TBE-OP-6413. All homeomorphisms have finite order. -/
public theorem op6413 : HomeomorphismProfile00101010001110001001000 := by
  let K := TorsionAction.F
  have : Countable K := TorsionAction.countable_field
  have : NeZero (2 : K) := TorsionAction.two_ne
  have : Nonempty Word := ⟨paired_ne.choose⟩
  obtain ⟨t, h1, h2, hn, hs, hp, hc, he, ho⟩ := realise K
  obtain ⟨hcnt, hfo, hna, hfpp, hh⟩ := basic hc he trans fixed
  exact ⟨Word × Option K, t, hcnt, hfo, hna, torsion he periodic TorsionAction.projective_period,
    ho, hfpp, h2, hp, h1, hn, hh, nonbi he unswappable, hs⟩

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
