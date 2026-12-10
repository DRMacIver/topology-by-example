/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Join

/-!
# TBE-OP-1488: the join of two countably tight group topologies

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Open Problem 1.6.1,
asks whether the join of two Hausdorff topological group topologies of countable tightness on a
group has countable tightness. The answer is no.

Take Okunev's groups (O. Okunev, *A remark on the tightness of products*, Comment. Math. Univ.
Carolin. 37 (1996), 397–399, Theorem 1), with the first factor lifted to a group `E` with `G_δ`
points as in `OkunevProduct.Witness`, so that `E × H` is not countably tight while `E` is
countably tight and `H` is countable. Both factors have coarser metrizable group topologies.
On the group `E × H`, the product of the original topology of `E` with the coarser topology of
`H`, and the product of the coarser topology of `E` with the original topology of `H`, are
Hausdorff group topologies of countable tightness whose join is the product topology of
`E × H`. This reduction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.OkunevProduct TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1488

/-- The catalogue statement is false. -/
theorem disproved : ¬ At161JoinCountablyTightGroupTopologiesCountablyTight := by
  intro h
  have hj : @CountablyTightSpace (Ea × Ha) (joinTopology tOne tTwo) :=
    h (Multiplicative (Ea × Ha)) tOne tTwo
      (inferInstanceAs (IsTopologicalGroup (Multiplicative (Ea × Hd))))
      (inferInstanceAs (T2Space (Ea × Hd))) (inferInstanceAs (CountablyTightSpace (Ea × Hd)))
      (inferInstanceAs (IsTopologicalGroup (Multiplicative (Em × Ha))))
      (inferInstanceAs (T2Space (Em × Ha))) (inferInstanceAs (CountablyTightSpace (Em × Ha)))
  have he : joinTopology tOne tTwo = (inferInstance : TopologicalSpace (Ea × Ha)) :=
    (generateFrom_union_isOpen tOne tTwo).trans tOne_inf_tTwo
  rw [he] at hj
  exact not_countablyTightSpace_Ea_prod hj

end TopologyByExample.OpenProblems.Solutions.TbeOp1488
