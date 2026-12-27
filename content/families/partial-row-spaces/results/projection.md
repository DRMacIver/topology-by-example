---
name: 'The number of rows needed for core-compactness'
order: 8
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.size_of_core
---
## Statement

Suppose $D$ is dense in $2^L$ and $X(L,D)$ is
[core-compact](../../../properties/core-compact.md).
Then $2^{|L_{<a}|}\le |D|$ whenever $L_{<a}$ is infinite.

## Proof

Let $U$ be the [nonempty window](windows.md) requiring $0$ at $a$.
By core-compactness choose a nonempty open set $V$ [way below](../../../glossary/way-below-relation.md)
$U$. Thus every open cover of $U$ has a finite subfamily covering $V$.
Take a window $W(F,u)$ inside $V$ and put $B=L_{<a}\setminus F$.

Suppose some assignment $z\in 2^B$ is missed by the restrictions of
the full rows. For each $i\in B$ take the window prescribing the bit
opposite to $z(i)$ at $i$. These windows cover $U$, since each point
of $U$ reaches every position of $B$ and extends to a full row.
No finite subfamily covers $V$. Indeed, agreement with $z$ at the
finitely many positions can be combined with the tests on $F$ and
[realised](windows.md) inside $V$.

This contradiction proves that $D$ maps onto $2^B$. Since $L_{<a}$
is infinite, removing finitely many positions preserves its cardinality. $\blacksquare$
