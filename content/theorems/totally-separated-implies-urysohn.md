---
name: Totally separated spaces are Urysohn
kind: implication
hypotheses: [totally-separated]
conclusion: urysohn
status: lean
lean: TopologyByExample.t25Space_of_functionallyHausdorffSpace
references:
  - {source: steen-seebach-2e, locator: "p. 32"}
---
## Statement

Every [totally separated](../properties/totally-separated.md) space is
[Urysohn](../properties/urysohn.md).

## Proof

Let $x \ne y$. By total separatedness there are disjoint open sets $U \ni x$ and
$V \ni y$ with $U \cup V = X$. Each is the complement of the other, so both are
closed: $\overline{U} = U$ and $\overline{V} = V$, and the closures are disjoint.
$\blacksquare$
