---
name: Maximal weight and local $\pi$-character
status: lean
lean: TopologyByExample.ColourGraph.maximal_bases
order: 110
---
## Statement

At every point $x$ both the character and the $\pi$-character
are $2^{\mathfrak c}$. The weight, the $\pi$-weight and the
cardinality of the clopen algebra also equal $2^{\mathfrak c}$.
Here the character and $\pi$-character at $x$ are the least sizes of a
[local base and a local $\pi$-base](../../../glossary/network-and-pi-base.md)
at $x$, and the weight and $\pi$-weight those of a base and a $\pi$-base.

## Proof

Suppose a family $\mathcal B$ of nonempty open sets refines
every clopen neighbourhood of $x$. Each $B\in\mathcal B$ has a
countable exceptional set of [tests](free-tests.md) outside which
both answers to every test occur in $B$. For each test, the clopen
side containing $x$ contains some $B$, so this test lies in the
exceptional set for $B$. The exceptional sets therefore cover all
$2^{\mathfrak c}$ tests, forcing $|\mathcal B|\ge 2^{\mathfrak c}$.

The argument applies to local bases, local $\pi$-bases, global
bases, $\pi$-bases and all nonempty clopen sets. The [cardinality
of the graph](../cardinality-c.md) gives the matching upper bound. $\blacksquare$
