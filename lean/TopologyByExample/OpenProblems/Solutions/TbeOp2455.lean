/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.PermTopology.Symmetric

/-!
# The Zariski and Markov topologies of the symmetric group on `ℵ₁` points coincide

Problem TBE-OP-2455 (Dikranjan and Shakhmatov, Question 38) asks whether, for a set `X` of
cardinality `ℵ₁`, every unconditionally closed subset of the symmetric group `Equiv.Perm X` (one
closed in every Hausdorff group topology) is closed in the Zariski topology, that is, is an
intersection of finite unions of solution sets of one-variable equations with constants.

The answer is yes, by a theorem of Banakh, Guran and Protasov (2012, Theorem 2.1 and
Corollary 3.1): for every infinite `X`, the Zariski topology of `Equiv.Perm X` equals the
topology of pointwise convergence, which is a Hausdorff group topology; hence the Zariski,
Markov and pointwise topologies all coincide. The general results are in
`TopologyByExample.OpenProblems.Solutions.PermTopology`; here they are specialised to the problem.

Sections 1–4 of the arXiv version of the paper of Banakh, Guran and Protasov were read directly
in writing these files; Dikranjan and Shakhmatov's question was checked only through its citation
in that paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.GroupTopologies

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2455

/-- **TBE-OP-2455** holds: for `#X = ℵ₁` (indeed for every infinite `X`), every
unconditionally closed subset of `Equiv.Perm X` is Zariski-closed. -/
theorem proved :
    TopologicalGroups.DikranjanShakhmatovSymmetricGroupUncountableZariskiEqMarkov := by
  intro X hX F hF
  have hinf : ℵ₀ ≤ #X := by
    rw [hX]
    exact aleph0_le_aleph 1
  have : Infinite X := Cardinal.infinite_iff.2 hinf
  obtain ⟨ℱ, hℱ⟩ := isClosed_zariskiTopology_iff.1
    (isClosed_zariskiTopology_perm_of_isUnconditionallyClosed hF)
  refine ⟨ℱ, hℱ.trans ?_⟩
  refine Set.iInter₂_congr fun S _ => Set.iUnion₂_congr fun w _ => Set.ext fun x => ?_
  refine Iff.of_eq (congrArg (· = 1) (List.foldl_ext _ _ _ fun acc t _ => ?_))
  rcases t with c | _ | _ <;> rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2455

