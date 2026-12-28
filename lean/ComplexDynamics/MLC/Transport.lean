/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Arcs

/-!
# [Jas26b, Sections 12.1-12.2]: following the fundamental arcs (Lemma 12.4)

| paper | here |
|---|---|
| continuous and holomorphic roots of `f_c^n`, uniqueness of lifts ("simple continuation") | `root_cont`, `root_uniq`, `root_hol` |
| Definition 12.3 (capture at turn `j`) | `Captures` |
| "capture at turn `j` gives capture at later turns" (for a smaller domain) | `Captures.shrink` |
| "the ends of the lifts … agree throughout" (the equation for `g` along a step) | `persist` |
| (2.8) on a half disk, with an exponent `E` from Schottky's theorem (the paper: `x' = c₁₀x³`) | `half_disk_small` |
| the branch of `F⁻¹` on the round disk, its contraction by (7.1) and Koebe | `round_branch`, `round_contract` |
| interior step, large `k`; the marks stay outside by the inverse inclusion of (7.4) | `step_large`, `step_marks`, `trans_large` |
| interior step, small `k` | `step_small`, `trans_small` |
| the start at the center, large and small `k` | `center_large`, `center_small` |
| the steps of Section 12.2 along the radius, and their number | `radial_chain` |
| Lemma 12.4, large `k` / small `k` | `capture_large` / `capture_small` |
| the number of turns | `large_bound`, `small_bound` with `MLC.LoopLength.turn_count` |
| **Lemma 12.4** | `lemma_12_4` |

The geometric data at one parameter are fields of structures: `Obj` (the objects) and `Basic` (their dynamics, NEW from
Lemmas 4.1 and 5.3, and the Böttcher rays, ACCEPTED), `DiskAt` (Lemma 7.3(a) at one parameter, NEW), `RoundAt` (built here,
`exists_round`), `Eq74` ((7.4), NEW, the image form of `MLC.Moving.Sat.lemma_7_3` (b)). Holomorphic motions enter through
`Slodkowski` (ACCEPTED) and `Near.Schottky` (ACCEPTED).

Not formalized here: the proof of Lemma 12.2 (it enters `lemma_12_4` as a hypothesis; the final deduction is
`MLC.LoopLength.lemma_12_2`), the bound `s_M ≥ ϵ^{C_m} s_n` for the marks at `μ_*` (a hypothesis of `lemma_12_4`), and
Sections 12.3-12.4 (the marked boundary, the motion `h`, containment, and the length transport).

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
