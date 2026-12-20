---
name: Totally separated spaces are functionally Hausdorff
kind: implication
hypotheses: [totally-separated]
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.functionallyHausdorffSpace_of_totallySeparatedSpace
cross_ids:
  pi-base: [T000048]
---
## Statement

Every [totally separated](../properties/totally-separated.md) space is
[functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

Let $X$ be totally separated and $x \ne y$. By the
[equivalent form of total separatedness](../properties/totally-separated.md) by open
and closed sets, there is an open and closed set $U$ containing $x$ but not $y$. Let
$f : X \to [0, 1]$ be $0$ on $U$ and $1$ on $X \setminus U$. The preimage under $f$
of any set is one of $\emptyset$, $U$, $X \setminus U$ and $X$, all of which are
open, so $f$ is continuous, and $f(x) = 0$, $f(y) = 1$. $\blacksquare$
