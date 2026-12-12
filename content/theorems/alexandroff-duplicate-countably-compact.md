---
name: Countable compactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countablyCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[countably compact](../properties/countably-compact.md) if and only if $X$ is
countably compact.

## Proof

Countable compactness passes to the closed inner copy of $X$.

Conversely, suppose $X$ is countably compact and let $(z_n)$ be a sequence in $D(X)$.
Any outer point occurring infinitely often is a cluster point. Otherwise the sequence
eventually avoids every finite set of outer points. Take a cluster point $x$ of
$(p(z_n))$. Each basic neighbourhood $B(U,F)$ of $i(x)$ contains infinitely many
terms, since infinitely many projections lie in $U$ and only finitely many terms lie
in $o[F]$. Thus every sequence has a cluster point. $\blacksquare$
