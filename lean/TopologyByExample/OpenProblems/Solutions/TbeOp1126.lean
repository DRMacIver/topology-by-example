/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp1126.Obstruction
public import TopologyByExample.OpenProblems.Solutions.TbeOp1126.Compactification

/-!
# TBE-OP-1126: a non-metrizable group with a compactification not mapping onto `[0, 1]^{ω₁}`

We disprove
`ArhangelskiiTkachenkoGroups1.At478GroupCompactificationCountableDyadicityIndexMetrizable`, Open
Problem 4.7.8 of Arhangel'skii and Tkachenko: if a Hausdorff topological group `G` has a
Hausdorff compactification `bG` admitting no continuous surjection onto `[0, 1]^{ω₁}`, must `G` be
metrizable?

The answer is no. M. Tkachenko's report on solutions to the open problems of the book (Questions
and Answers in General Topology 37 (2019), pp. 47–64, item 29; read directly) records this answer:
M. M. Choban (*Some properties of topological groups related to compactness*, Topology Appl. 221
(2017), Theorem 2.5) gives a non-metrizable linearly ordered topological group with a linearly
ordered compactification, and the report concludes that this compactification has countable
dyadicity index. Choban's paper was not read. The specific group below, and the argument that a
compact linearly ordered space does not map onto `[0, 1]^{ω₁}` (which the report states without
proof), are the agents' own reconstruction and may differ from Choban's.

* The group is `LexGroup`, the finitely supported functions `ω₁ → ℤ` ordered lexicographically,
  with the order topology: a Hausdorff topological group that is not metrizable, because its
  neighbourhood filter at `0` is not countably generated (`LexGroup.not_metrizableSpace`).
* The compactification is its Dedekind completion `LexCut` with the order topology, a compact
  linearly ordered space in which `LexGroup` is densely embedded
  (`LexCut.isEmbedding_principal`, `LexCut.dense_range_principal`).
* A compact linearly ordered space is completely normal, and a compact completely normal space
  maps onto no cube `[0, 1]^I` with `#I = ℵ₁`, because such a cube contains the deleted Tychonoff
  plank (`not_exists_continuous_surjective_cube_of_completelyNormalSpace`).

The group is written multiplicatively, as `Multiplicative LexGroup`, to match the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- `Multiplicative LexGroup` is Hausdorff. -/
instance : T2Space (Multiplicative LexGroup) := inferInstanceAs (T2Space LexGroup)

/-- **Open Problem 4.7.8 of Arhangel'skii and Tkachenko has a negative answer.** The group
`Multiplicative LexGroup` is a non-metrizable Hausdorff topological group whose compactification
`LexCut` admits no continuous surjection onto `[0, 1]^{ω₁}`. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups1.At478GroupCompactificationCountableDyadicityIndexMetrizable := by
  intro h
  have hd : Dense (range fun x : Multiplicative LexGroup ↦ DedekindCut.principal x.toAdd) := by
    rw [show (fun x : Multiplicative LexGroup ↦ DedekindCut.principal x.toAdd) =
        DedekindCut.principal ∘ Multiplicative.toAdd from rfl,
      Multiplicative.toAdd.surjective.range_comp]
    exact LexCut.dense_range_principal
  exact LexGroup.not_metrizableSpace
    (h (Multiplicative LexGroup) LexCut (fun x ↦ DedekindCut.principal x.toAdd) inferInstance
      inferInstance inferInstance inferInstance LexCut.isEmbedding_principal hd
      fun I hI ↦ not_exists_continuous_surjective_cube_of_completelyNormalSpace LexCut I hI)

end TopologyByExample.OpenProblems.Solutions.TbeOp1126
