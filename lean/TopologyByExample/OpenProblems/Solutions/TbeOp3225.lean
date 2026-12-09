/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OpenHomomorphisms.SorgenfreySumHom

/-!
# TBE-OP-3225: an open homomorphism with discrete kernel that is not locally perfect

We disprove `ArhangelskiiTkachenkoGroups1.At326OpenHomParaLocallyCompactKernelLocallyPerfect`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 3.2.6): an open
continuous homomorphism of Hausdorff paratopological groups with locally compact kernel need not
be locally perfect.

The witness is the sum map `(x, y) ↦ x + y` of the Sorgenfrey plane onto the Sorgenfrey line
(`SorgenfreySumHom.sum`). It is open and continuous, and its kernel, the antidiagonal through the
origin, is discrete. If `U` is an open neighbourhood of the identity, then `closure U` contains a
square `[0, δ) × [0, δ)`, so for `0 < c < δ` the fibre of `sum` restricted to `closure U` over `c`
contains the infinite segment `{(t, c - t) : 0 ≤ t ≤ c}` of a closed discrete set and is not
compact.

M. Tkachenko, *Report on solutions to open problems from the book "Topological groups and related
structures"*, Questions Answers Gen. Topology 37 (2019) 47–64, item 11, records that the answer is
negative by Example 3.3 of P. Y. Li, L. Mou and S. Wang, *Notes on questions about spaces with
algebraic structures*, Topology Appl. 159 (2012) 3619–3623. Tkachenko's report was read; the
paper of Li, Mou and Wang was not obtained or read, so the witness and the argument here are the
agents' own and may differ from theirs. The result is not claimed as new, and this proof has not
been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3225

open ArhangelskiiTkachenkoGroups1 SorgenfreySumHom

/-- Open Problem 3.2.6 of Arhangel'skii–Tkachenko has a negative answer: the sum map of the
Sorgenfrey plane onto the Sorgenfrey line is open, continuous and has discrete kernel, but it is
not locally perfect. -/
theorem disproved : ¬At326OpenHomParaLocallyCompactKernelLocallyPerfect := by
  intro H
  obtain ⟨U, hU, h1, -, hperf⟩ := H Plane Line sum isParatopologicalGroup_plane inferInstance
    isParatopologicalGroup_line inferInstance continuous_sum isOpenMap_sum surjective_sum
    (locallyCompactSpace_fibre 1)
  obtain ⟨c, hcU, hc⟩ := not_isCompact_fibre_closure hU h1
  have hy : sum (Multiplicative.ofAdd (c, 0)) ∈ (sum : Plane → Line) '' closure U :=
    ⟨_, subset_closure hcU, rfl⟩
  apply hc
  have hK := (hperf.2.2.2 ⟨_, hy⟩).image continuous_subtypeVal
  have e : Subtype.val '' ((fun x : closure U =>
      (⟨sum x.val, ⟨x.val, x.property, rfl⟩⟩ : ↥((sum : Plane → Line) '' closure U))) ⁻¹'
        {⟨_, hy⟩}) = {p : Plane | p ∈ closure U ∧
          (Multiplicative.toAdd p).1 + (Multiplicative.toAdd p).2 = c} := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, sum_apply] at hq
      exact ⟨q.property, by simpa using congrArg Multiplicative.toAdd hq⟩
    · rintro ⟨hp, hpc⟩
      refine ⟨⟨p, hp⟩, ?_, rfl⟩
      simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, sum_apply]
      simp [hpc]
  rw [e] at hK
  exact hK

end TopologyByExample.OpenProblems.Solutions.TbeOp3225
