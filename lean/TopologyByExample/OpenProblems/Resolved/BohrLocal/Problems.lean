/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Algebraic
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Groups
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Pullback
public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Cyclic

/-!
# Mutual Bohr embeddings need not give a homeomorphism

The countable order-four sum and its product with a countable Boolean
sum admit algebraic embeddings both ways. A Bohr homeomorphism would
supply a forbidden continuous section of a Boolean factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

open BohrRetract (bohr)
open BohrEmbedding Opit2Ch38To55 Multiplicative

theorem no_homeomorphism :
    ¬ Nonempty (@Homeomorph G₄ (G₂ × G₄) (bohr _) (bohr _)) := by
  rintro ⟨e⟩
  let : TopologicalSpace G₄ := bohr _
  let : TopologicalSpace G₂ := bohr _
  let : TopologicalSpace (G₂ × G₄) := bohr _
  let i : G₂ →* G₂ × G₄ := MonoidHom.inl _ _
  have hr := matches_of_projection two_killed e.continuous (MonoidHom.fst _ _)
  have hs := matches_of_projection four_killed
    (e.symm.continuous.comp (bohr_hom i)) (MonoidHom.id G₄)
  refine no_section four_killed two_killed 2 twice is_double hr hs (fun x ↦ ?_)
  change (e (e.symm (i (ofAdd x)))).1.toAdd = x
  rw [e.apply_symm_apply]
  rfl

/-- TBE-OP-1540. Adjoining a countable Boolean summand changes the Bohr space. -/
theorem op1540 : ¬ DikranjanShakhmatovBohrHomeoVOmegaFour := by
  intro h
  exact no_homeomorphism (h G₄ G₂ G₄ (cyclic ℕ 4) (cyclic ℕ 2) (cyclic ℕ 4))

/-- TBE-OP-2402. Two bounded abelian groups may embed in one another's
Bohr topologies without being Bohr-homeomorphic. -/
theorem op2402 : ¬ DikranjanShakhmatovWeaklyBohrHomeoBoundedImpliesBohrHomeo := by
  intro h
  have h₄ (x : G₄) : x ^ 4 = 1 := congrArg ofAdd (four_killed x.toAdd)
  have h₂ (x : G₂) : x ^ 4 = 1 := congrArg ofAdd (two_killed x.toAdd)
  exact no_homeomorphism (h G₄ (G₂ × G₄) ⟨4, by decide, h₄⟩
    ⟨4, by decide, fun x ↦ Prod.ext (h₂ x.1) (h₄ x.2)⟩
    ⟨includeFour, bohr_embedding includeFour includeFour_injective⟩
    ⟨weave, bohr_embedding weave weave_injective⟩)

end TopologyByExample.OpenProblems.Resolved.BohrLocal
