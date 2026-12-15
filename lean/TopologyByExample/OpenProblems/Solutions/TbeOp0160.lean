/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.TailTopologyGroup

/-!
# Raĭkov completeness is not a topological invariant of Hausdorff groups

This file answers Open Problem 3.6.3 of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008), in the negative, in the form recorded in the catalogue as TBE-OP-0160
(the printed text of the problem was not consulted): there are homeomorphic Hausdorff topological
groups `G` and `K` with `G` Raĭkov-complete and `K` not.

The groups are constructed in `TopologyByExample.Spaces.TailTopologyGroup`. `G` is the group of
finitely supported functions from the positive hyperreals `Pos` to `ℝ*` with the tail topology,
which is closed in every Hausdorff group containing it because countable subsets of `Pos` are
bounded. `K` is the subgroup of finitely supported `Pos → ZMod 2` with an even number of nonzero
values, which is not closed in the Hausdorff group of all such functions. The two are
homeomorphic.

The problem is Open Problem 3.6.3 of A. V. Arhangel'skii and M. G. Tkachenko (2008, Section 3.6,
p. 193). The completeness argument is the usual description of the completion of a group whose
topology is given by a long chain of subgroups. We did not locate a published resolution of the
problem and make no claim of novelty for the example.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0160

open Topology
open TopologyByExample.OpenProblems
open TopologyByExample.TailTopologyGroup
open scoped Hyperreal

/-- The even subgroup is not closed in the Hausdorff group of all finitely supported functions, so
it is not Raĭkov-complete. -/
theorem evenSubgroup_not_raikov {ι : Type} [LinearOrder ι] [Nonempty ι] [NoMaxOrder ι] :
    ¬ IsRaikovCompleteGroup (evenSubgroup ι) := by
  rintro ⟨-, -, h⟩
  have hT2 : T2Space (ι →₀ ZMod 2) := inferInstance
  have hcl := h (Multiplicative (ι →₀ ZMod 2)) (evenSubgroup ι).subtype inferInstance hT2
    IsEmbedding.subtypeVal
  rw [Subgroup.coe_subtype, Subtype.range_coe] at hcl
  exact not_isClosed_evenSubgroup hcl

/-- **TBE-OP-0160.** Raĭkov completeness is not preserved by homeomorphisms between Hausdorff
topological groups: the catalogue statement of Open Problem 3.6.3 of Arhangel'skii and Tkachenko
is false. -/
theorem not_at363RaikovCompletePreservedByHomeoGroups :
    ¬ ArhangelskiiTkachenkoGroups1.At363RaikovCompletePreservedByHomeoGroups := by
  intro h
  obtain ⟨e, hinj, he0, hsurj⟩ := exists_label
  have hT2 : T2Space (Pos →₀ ℝ*) := inferInstance
  have hT2' : T2Space (Pos →₀ ZMod 2) := inferInstance
  have : T2Space (Multiplicative (Pos →₀ ZMod 2)) := hT2'
  have hG : IsRaikovCompleteGroup (Multiplicative (Pos →₀ ℝ*)) :=
    ⟨inferInstance, hT2, fun H _ _ φ _ _ hφ => tail_isClosed_range pos_exists_gt φ hφ⟩
  exact evenSubgroup_not_raikov (h (Multiplicative (Pos →₀ ℝ*)) (evenSubgroup Pos) hG
    inferInstance inferInstance ⟨homeo e hinj he0 hsurj⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0160
