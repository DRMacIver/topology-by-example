---
name: Biconnected spaces that are not T₀ are finite
kind: implication
hypotheses: [biconnected, ~t0]
conclusion: finite
status: lean
lean: TopologyByExample.BiconnectedSpace.finite_of_not_t0
references:
  - {source: clontz-biconnected-t0, locator: "answer of 25 November 2023"}
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is not
[T₀](../properties/t0.md) is [finite](../properties/finite.md).

## Proof

Suppose that $X$ is infinite and distinct $a,b$ have the same neighbourhoods.
Their pair is connected, so [biconnectedness](disjoint-connected-subsets-of-biconnected.md)
makes its complement totally disconnected. For $c$ outside the pair, its component
in $X\setminus\{a,b\}$ is a singleton. The complement of that component in $X$
is connected. Continuously replacing $a$ by $b$ shows that
$X\setminus\{a,c\}$ is connected too.

The pair is closed: inseparability gives
$\overline{\{a,b\}}=\overline{\{a\}}$. A point $c$ in this closure outside
the pair would make $\{a,c\}$ [connected](preconnected-between-closure.md).
Its connected complement contains at least two points, contradicting biconnectedness.

Separate the complement of the pair into nonempty disjoint open sets $U,V$.
Collapse $V\cup\{b\}$ to $a$, fixing $U$. For an open set $O$, its preimage
is $O\cup V$ if $a\in O$ (then $b\in O$), and $O\cap U$ otherwise.
The collapse is therefore continuous, and its image $U\cup\{a\}$ is connected.
Interchanging $(U,a)$ and $(V,b)$ proves the same for $V\cup\{b\}$.
These are disjoint nondegenerate connected sets, a contradiction. $\blacksquare$
