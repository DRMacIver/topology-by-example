---
name: Alexandrov spaces are locally compact
kind: implication
hypotheses: [alexandrov]
conclusion: locally-compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000284]
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space is
[locally compact](../properties/locally-compact.md): every point has a
neighbourhood base of compact sets.

## Proof

Let $X$ be Alexandrov, $x \in X$, and let $U_x$ be the intersection of all open
sets containing $x$, which is open and lies in every neighbourhood of $x$. The set
$U_x$ is compact: in an open cover of $U_x$, some member contains $x$, so it
contains $U_x$. Hence $U_x$ is a compact neighbourhood of $x$ inside every
neighbourhood of $x$. $\blacksquare$
