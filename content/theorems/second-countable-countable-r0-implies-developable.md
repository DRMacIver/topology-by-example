---
name: 'A development from a countable list of basic neighbourhoods'
kind: implication
hypotheses: [second-countable, countable, r0]
conclusion: developable
status: lean
lean: TopologyByExample.developable_of_countable
cross_ids:
  pi-base: [T000801]
---
## Statement

Every countable second countable $R_0$ space is developable.

## Proof

For a nonempty space, enumerate all pairs $(x,U)$ with $U$ a member
of a fixed countable base containing $x$, repeating pairs if necessary.
At this stage use the two open sets $U$ and the complement of
$\overline{\{x\}}$. They cover the space since $R_0$ gives
$\overline{\{x\}}\subseteq U$. The star of $x$ at this stage is $U$,
so these covers form a development. For the empty space use the empty
cover at each stage.
$\blacksquare$
