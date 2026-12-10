/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SorgenfreySubgroup.Extension
public import TopologyByExample.OpenProblems.Solutions.SorgenfreySubgroup.DiscreteCyclic

/-!
# A normal Hausdorff paratopological group containing a nonclosed Sorgenfrey line

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Problem 3.6.5,
p. 193, ask about Hausdorff and regular ambient groups. Lin and Liu, *On paratopological
groups*, Theorem 6.2, give the Hausdorff case. Tkachenko's 2019 report, item 22,
explicitly distinguishes that case. Here the ambient group is abelian, normal and Hausdorff.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2338

/-- The Sorgenfrey line embeds as a nonclosed subgroup of a normal Hausdorff abelian
paratopological group. -/
theorem exists_normal_extension :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G) (_ : ContinuousAdd G)
      (_ : T4Space G) (e : ℝₗ →+ G), IsEmbedding e ∧ ¬ IsClosed (range e) := by
  obtain ⟨H, _, _, _, _, _, ι, hi, hn⟩ := SorgenfreyExtension.exists_discrete_nonclosed_cyclic
  exact SorgenfreySubgroup.of_cyclic ι hi hn

/-- The regular case of Arhangel'skii–Tkachenko Problem 3.6.5 has a negative answer. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At365SorgenfreyLineClosedInRegularParaGroup := by
  obtain ⟨G, _, _, _, _, e, he, hn⟩ := exists_normal_extension
  intro h
  exact hn (h (Multiplicative G) (fun t ↦ Multiplicative.ofAdd (e t)) (continuous_add (M := G))
    (inferInstanceAs (RegularSpace G)) (inferInstanceAs (T1Space G)) he e.map_add)

end TopologyByExample.OpenProblems.Solutions.TbeOp2338
