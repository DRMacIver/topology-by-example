/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Solutions.CountableSupport.Basic
import TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding

/-!
# TBE-OP-2364: every abelian group is a subgroup of a countably compact group of countable
tightness

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
9.12.14, p. 691, asks whether every abelian group can be represented as a subgroup of a countably
compact topological group of countable tightness. The formalized statement follows the printed
wording, which was checked against the book: an injective homomorphism into a countably compact
Hausdorff topological group of countable tightness (all spaces in the book are `T₁`).

For the question as printed the answer is yes, and it is elementary. Every abelian group `G`
embeds algebraically in a power `G → Circle` of the circle so that each element has finite support
(`TbeOp2810.Embedding.exists_embedding`). The countably supported elements of `G → Circle` form a
Hausdorff topological group which is countably compact and has countable tightness
(`CountableSupport.Basic`), and the embedding takes values in it. The neighbouring Problem 9.12.12
of the book asks instead whether there is in ZFC a countably compact Hausdorff group topology of
countable tightness on the free abelian group of cardinality `𝔠` itself; Problem 9.12.14 as
printed asks only for an algebraic embedding as a subgroup.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. It parallels the σ-product device in M. Tkachenko, Report on solutions to open
problems from the book "Topological Groups and Related Structures", Questions Answers Gen.
Topology 37 (2019), proof of Thm 3.6 (read). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.CountableSupport

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2364

/-- **TBE-OP-2364.** Every abelian group is algebraically a subgroup of a countably compact
Hausdorff topological group of countable tightness: the countably supported elements of a power of
the circle. -/
theorem proved : EveryAbelianGroupSubgroupCountablyCompactCountablyTight := by
  intro G _
  obtain ⟨h, -, -, hinj, hfin, -⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding.exists_embedding G
  refine ⟨sigmaProduct G Circle, inferInstance, inferInstance,
    h.codRestrict _ fun x => (hfin x).countable, fun x y hxy => hinj (congrArg Subtype.val hxy),
    inferInstance, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2364
