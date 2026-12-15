/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeDihedral.Properties
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# TBE-OP-6246: a compact `T₁` uniquely homogeneous space without a compact-open group

The cone-dihedral space `Pt = ℤ × D∞` (see `TopologyByExample.ConeDihedral`) is a compact `T₁`,
non-Hausdorff, uniquely homogeneous space with countable, nonabelian, non-torsion homeomorphism
group, which is not a topological group in the compact-open topology and is not countable dense
homogeneous. This gives an alternative proof of the profile `00100010011100001011000` of the
homeomorphism-groups study, which was already resolved by a different witness (credited to #659).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.ConeDihedral

/-- TBE-OP-6246: there is a compact `T₁`, non-Hausdorff, uniquely homogeneous space with
countable, nonabelian, non-torsion homeomorphism group which is not a topological group in the
compact-open topology and is not countable dense homogeneous. -/
theorem homeomorphismProfile00100010011100001011000 :
    OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100010011100001011000 :=
  ⟨Pt, inferInstance, inferInstance, inferInstance, not_t2Space, inferInstance, inferInstance,
    not_abelianHomeomorphismGroup, not_torsionHomeomorphismGroup, not_compactOpenHomeoGroup,
    not_countableDenseHomogeneousSpace⟩

end TopologyByExample.ConeDihedral
