---
name: 'Countable $R_0$ spaces are subparacompact'
kind: implication
hypotheses: [countable, r0]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Refinements.subpara_of_countable_r0
cross_ids:
  pi-base: [T000731]
---
## Statement

Every countable $R_0$ space is subparacompact.

## Proof

For each point $x$ select a cover member containing $x$.
In an $R_0$ space this member contains the closure of $\{x\}$.
Keep the selected member and remove this closed set from every
other member. This gives an open refinement covering $x$ exactly
once. Enumerating the points gives the desired sequence of
refinements. For the empty space repeat the original cover. $\blacksquare$
