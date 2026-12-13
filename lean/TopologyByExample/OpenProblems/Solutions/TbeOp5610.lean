/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5610: the fortissimo space glued to Sierpiński space has finitely many orbits

We prove `FrontierMined.PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits`. Every permutation
of the countable ordinals, acting on the isolated points `pt a` and fixing `p` and `q`, is a
homeomorphism, so all the points `pt a` lie in one orbit of the homeomorphism group. Hence there
are at most three orbits: those of `p`, of `q` and of the points `pt a`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5610

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms
open TopologyByExample.FortissimoSierpinski

/-- TBE-OP-5610 holds: the fortissimo space glued to Sierpiński space has finitely many orbits
under its homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits := by
  classical
  refine ⟨Finite.of_surjective
    (fun i : Fin 3 ↦ Quotient.mk (homeoOrbitSetoid TopologyByExample.FortissimoSierpinski)
      (![p, q, pt ⊥] i)) ?_⟩
  rintro ⟨x⟩
  rcases x with a | _ | _
  · refine ⟨2, Quotient.sound ⟨FortissimoSierpinski.lift (Equiv.swap ⊥ a), ?_⟩⟩
    simp
  · exact ⟨0, rfl⟩
  · exact ⟨1, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5610
