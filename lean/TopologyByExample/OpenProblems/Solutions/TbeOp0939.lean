/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.WeaklyChainable

/-!
# TBE-OP-0939: path connected homogeneous continua are weakly chainable

Problem TBE-OP-0939 (J. R. Prajs, in *Open Problems in Topology II*, Ch. 37, Question 5) asks
whether every path connected homogeneous metric continuum is weakly chainable, that is, a
continuous image of a chainable continuum. The answer is yes:

* J. R. Prajs, *Pseudo-path connected homogeneous continua*, Adv. Math. 273 (2015) 271–286 (not
  read); the result is attributed to this paper in J. R. Prajs, *Uniformly path connected
  homogeneous continua*, Topology Proc. 48 (2016) 299–308 (read in full).

The chapter notes that uniformly path connected continua are weakly chainable, so that a positive
answer to its Question 4 (Prajs 2016, Theorem 2.7, formalized as
`UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`) gives one to Question 5. The proof
here does not follow the 2015 paper. It takes the compact family of pairs of paths built in the
proof of the 2016 theorem and maps the bucket handle (a chainable continuum) onto the space
(`UniformlyPathConnected.exists_surjective_of_homogeneous`); that step is the agents' own argument.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0939

open UniformlyPathConnected

/-- Every path connected homogeneous metric continuum is weakly chainable. -/
theorem proved : Opit2Ch18To37.PrajsPathConnectedHomogeneousWeaklyChainable := by
  intro X _ hX hhom _
  obtain ⟨⟨hnt, hcpt, -, -⟩, hmet⟩ := id hX
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  obtain ⟨f, hf, hfs⟩ := exists_surjective_of_homogeneous hhom
  exact ⟨hX, BucketHandle.Space, bucketHandleMetric, f, bucketHandle_chainable, hf, hfs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0939
