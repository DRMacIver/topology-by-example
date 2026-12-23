---
name: '$T_1$ core-compact non-locally-compact space'
aliases: [countably many copies of the Hofmann–Lawson space]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.CopiesCoherence.not_compactSpace)"}
lean:
  type: TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact
  module: TopologyByExample.Spaces.OpenProblemLiteratureSpaces
forms:
  subject: 'the $T_1$ core-compact non-locally-compact space'
---
## Definition

Replace each point of the Hofmann–Lawson core-compact non-locally-compact space $X$ with countably infinitely many copies $X \times \mathbb{N}$, taking as a basis the sets $\pi^{-1}(U) \setminus F$ where $U \subseteq X$ is open, $\pi : X \times \mathbb{N} \to X$ is the projection, and $F \subseteq X \times \mathbb{N}$ is finite.

## Description

Because finite sets are closed, the space is $T_1$ (hence both a $d$-space and $T_D$). Way-below openness lifts from $X$ to $X \times \mathbb{N}$, so the space remains core-compact, while the open quotient projection onto the non-locally-compact space $X$ shows that it is not locally compact.

It is [not a Baire space](baire.md). So it contains [a sequence of pairwise different points that converges to each of its terms](../../theorems/core-compact-not-baire-self-converging-sequence.md).
