---
name: Alexandrov spaces are first countable
kind: implication
hypotheses: [alexandrov]
conclusion: first-countable
status: lean
lean: instance
cross_ids:
  pi-base: [T000285]
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space is
[first countable](../properties/first-countable.md).

## Proof

In an Alexandrov space $X$ the intersection $U_x$ of all open sets containing a
point $x$ is open. It is contained in every neighbourhood of $x$, so the single set
$U_x$ is a base of neighbourhoods at $x$. $\blacksquare$
