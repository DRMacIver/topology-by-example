/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.GalwayLower
import TopologyByExample.OpenProblems.Resolved.GalwayPowers
import TopologyByExample.OpenProblems.Resolved.UniversalCoding

/-!
# A universal can lower the hereditary Lindelöf degree in ZFC

This is Question 1.10 from Chapter 63 of *Open Problems in Topology II*.
The starting point is Example 10 of G. Fairey, P. Gartside and A. Marsh,
[Cardinal invariants of universals](https://dml.cz/handle/10338.dmlcz/119559),
Comment. Math. Univ. Carolin. 46 (2005), 685–703. They use opposite cone
topologies and assume that the bounding number is the first uncountable
cardinal.

Instead, use a singular cardinal μ and a dominating scale of length μ⁺
in a product of increasing cofinalities. The proofs for finite tuples
and for open sets both use an envelope of representatives of finite
prefixes. This gives an open universal with parameter space of
hereditary Lindelöf degree at most μ, even after taking its countable
power. The parametrized space has an open cover with no subcover of
size μ or less. Coding the inverse images of a countable base of the
real line yields the zero-set assertion.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Opit2Ch57To70 DominatingScale ScaleData

/-- TBE-OP-4065. Unions of μ cylinders and cones give the open universal. -/
public theorem op4065 : GalwayOpenUniversalExceedsHereditaryLindelofZfc := by
  obtain ⟨s⟩ := exists_scale
  obtain ⟨S⟩ := scaleData s
  exact ⟨Point S false, limitCardinal.out → Tile S, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, S.open_universal,
    (topHereditaryLindelof_le (S.good_power (Cardinal.mk_out _).le)).trans_lt S.lower_large⟩

/-- TBE-OP-4066. Take a subspace of the countable power of the open
parameter space, selecting codes for real-valued functions. -/
public theorem op4066 : GalwayZeroSetUniversalExceedsHereditaryLindelofZfc := by
  obtain ⟨s⟩ := exists_scale
  obtain ⟨S⟩ := scaleData s
  obtain ⟨A, ha⟩ := lift_zero S.open_universal
  exact ⟨Point S false, A, inferInstance, inferInstance, inferInstance, inferInstance, ha,
    (topHereditaryLindelof_le (good_subtype S.good_sequences A)).trans_lt S.lower_large⟩

end TopologyByExample.OpenProblems.Resolved.Galway
