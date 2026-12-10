/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HereditarilyMonotone.Obstruction

/-!
# Hereditarily monotonically Sokolov spaces have a countable network

We prove `QagtPartQ2.TkachukHereditarilyMonotonicallySokolovCosmic`, a positive answer to
Tkachuk's question whether a Tychonoff space all of whose subspaces are monotonically Sokolov has
a countable network.

No subspace carries an `ω₁`-obstruction, since a space with one is not monotonically Sokolov, so
the space is separable. Take a countable dense set `D` and the family `ℱ` of the singletons of
points of `D`. The retraction `r ℱ` fixes every point of `D`, so it is the identity, and the
countable external network `N ℱ` of its range is a countable network of the whole space.

## References and sources

* V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions and Answers in General Topology 35
  (2017), 1–48: Problems 49 and 50, p. 28, and Definitions 4.3, 4.4, 4.19, 5.18 and 5.22 (read).

Positive answers are reported to appear in F. Casarrubias-Segura and R. Rojas-Hernández,
*Hereditarily monotonically Sokolov spaces have countable network weight*, Topology Appl. 260
(2019), 178–188. That paper was not obtained and was not read; the proof here is self-contained
and may differ from the published one.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.HereditarilyMonotone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3884

/-- A Tychonoff space all of whose subspaces are monotonically Sokolov has a countable network
(Tkachuk's Problem 50). -/
theorem proved : TkachukHereditarilyMonotonicallySokolovCosmic := by
  intro X _ _ hY
  have : SeparableSpace X := separableSpace_of_forall_not_obstruction fun Y h =>
    not_isMonotonicallySokolovSpace h (hY Y)
  have : SeparableSpace (univ : Set X) :=
    (Homeomorph.Set.univ X).symm.surjective.denseRange.separableSpace
      (Homeomorph.Set.univ X).symm.continuous
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense (univ : Set X)
  obtain ⟨-, r, N, h1, -, -⟩ := hY univ
  obtain ⟨hrc, -, hrF, hNc, hnet⟩ := h1 ((fun d => {d}) '' D) (hDc.image _)
    (by rintro _ ⟨d, -, rfl⟩; exact isClosed_singleton)
  have hr : r ((fun d => {d}) '' D) = id :=
    hrc.ext_on hD continuous_id fun d hd => hrF {d} ⟨d, hd, rfl⟩ ⟨d, rfl, rfl⟩
  refine hasCountableNetwork_of_univ ⟨_, hNc, fun U hU x hx => hnet x ⟨x, ?_⟩ U hU hx⟩
  rw [hr]; rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3884
