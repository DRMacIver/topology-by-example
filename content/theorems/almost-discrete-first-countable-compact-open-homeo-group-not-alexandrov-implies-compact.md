---
name: 'Almost discrete spaces with a compact-open topological homeomorphism group'
kind: implication
hypotheses: [almost-discrete, first-countable, compact-open-homeo-group, ~alexandrov]
conclusion: compact
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.compactSpace_of_compactOpen
---
## Statement

A [first countable](../properties/first-countable.md) [almost discrete](../properties/almost-discrete.md) space with a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md) is [compact](../properties/compact.md) or [Alexandrov](../properties/alexandrov.md).

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. Every set that does not contain $p$ is open, so every neighbourhood of $p$ is open and
closed. Let $M$ be the intersection of all neighbourhoods of $p$. The space $X$ is [Alexandrov if and only if $M$ is a neighbourhood of $p$](almost-discrete-least-neighbourhood.md). So suppose that $M$ is not a neighbourhood of $p$, and that $X$ is not compact.

*A sequence converging to $p$.* The set $X \setminus M$ meets every neighbourhood of $p$, so it contains a sequence that converges to $p$. A point $x \notin M$ has a neighbourhood of
$p$ in its complement, so the sequence takes the value $x$ only finitely often. We may therefore choose a sequence $(y_n)$ of distinct points of $X \setminus M$ that converges to $p$.

*A locally finite sequence.* If every neighbourhood of $p$ had a finite complement, then $X$ would be compact. So some neighbourhood $O$ of $p$ has an infinite complement. Let $(e_n)$ be a
sequence of distinct points of $X \setminus O$. Every point has a neighbourhood that contains $e_n$ for at most one $n$: the set $O$ for $p$, and $\{x\}$ for $x \neq p$.

*The shifts.* The points $y_n$ and $e_n$ are not in $M$, so their singletons are open and closed. The proof of the [theorem on shifting isolated points into a convergent
sequence](isolated-sequences-not-compact-open-homeo-group.md) now applies without the Hausdorff property. That property was used there to show three facts: that finite sets of terms of the two sequences are closed,
that every point $x \neq p$ has a neighbourhood containing only finitely many $y_n$, and that a compact set $K$ with $p \notin K$ contains only finitely many $y_n$. The first holds
by the choice of the sequences, the second because $x$ is isolated, and the third because $K$ is finite. So inversion of homeomorphisms is not continuous in the
compact-open topology, which contradicts the assumption. $\blacksquare$
