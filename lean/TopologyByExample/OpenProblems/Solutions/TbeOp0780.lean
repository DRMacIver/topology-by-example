/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0080
public import TopologyByExample.OpenProblems.Solutions.TbeOp0780.PSequential

/-!
# Homogeneous compacta of countable tightness are `p`-sequential for some `p ∈ ω*`

Problem TBE-OP-0780 asks Comfort and García-Ferreira's question (Comfort's Question 1A.13(b) in
*Open Problems in Topology*, p. 320; García-Ferreira's Question 3.13) whether every compact
Hausdorff homogeneous space of countable tightness is `p`-sequential for some free ultrafilter `p`
on `ℕ`. The answer is yes. García-Ferreira (Comment. Math. Univ. Carolin. 32 (1991), Theorem 3.12)
showed that a space of countable tightness with at most `𝔠` points is `FU(p)`, hence
`p`-sequential, for some `p ∈ ω*`, using the fact that any `𝔠` ultrafilters on `ℕ` have a common
Rudin–Keisler upper bound (Comfort–Negrepontis); and de la Vega's theorem (TBE-OP-0080) supplies
the cardinality bound. Both sources of the question remark that Arhangel'skiĭ's conjectured
cardinality bound would answer it in this way.

## Main results

* `exists_isPSequential_of_mk_le_continuum` (in `TbeOp0780/PSequential.lean`): a countably tight
  space with at most `𝔠` points is `p`-sequential for some `p ∈ ω*`.
* `proved`: the problem statement.

García-Ferreira's paper and the source question were read directly in writing these files; the
Rudin–Keisler upper bound is proved here with our own finite-pattern argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0780

/-- **TBE-OP-0780** holds: every compact Hausdorff homogeneous space of countable tightness is
`p`-sequential for some free ultrafilter `p` on `ℕ`. -/
theorem proved : Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential :=
  fun X _ _ _ hX _ ↦
    exists_isPSequential_of_mk_le_continuum X (TbeOp0080.mk_le_continuum_of_isHomogeneousSpace hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0780
