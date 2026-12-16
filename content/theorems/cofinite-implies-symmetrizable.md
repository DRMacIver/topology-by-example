---
name: Every cofinite space is symmetrizable
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: symmetrizable
status: lean
lean: TopologyByExample.HasCofiniteTopology.symmetrizable
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [symmetrizable](../properties/symmetrizable.md).

## Proof

For a finite set take singleton balls. Otherwise write the set as
$\mathbb N\times I$, where $I$ is a well-order of the same cardinality
with a greatest element. Appending a greatest element and taking
countably many copies preserve the infinite cardinality.

At each $a\in I$ that is the supremum of a strictly increasing sequence
below it, fix one such sequence $g_a$. Put $R_n(a)=(g_a(n),a)$ there,
and $R_n(a)=\varnothing$ elsewhere. These sets decrease to the empty set.
For every infinite $S\subseteq I$, some $a$ has $S\cap R_n(a)\ne\varnothing$
for all $n$. Indeed, take the supremum of the first $\omega$ elements of $S$.

The $n$th ball about $(i,a)$ contains the centre and every $(j,b)$ satisfying
at least one of
$$
i\ge n,\qquad j\ge n,\qquad b\in R_n(a),\qquad a\in R_n(b).
$$
Membership is symmetric, and the balls decrease to the singleton centre.
Thus a cofinite set contains a ball about each of its points.

Conversely let $U$ be a nonempty set containing a ball about each of its
points. Any one of these balls ensures that $U$ contains all levels
$j\ge n$ for some $n$. If the complement were infinite, its projection
$S$ to $I$ would be infinite, since it occupies only finitely many levels.
Take $a$ as above. Then $(n,a)\in U$, but each of its balls meets the
complement, a contradiction. $\blacksquare$
