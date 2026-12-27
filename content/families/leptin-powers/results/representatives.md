---
name: 'Choosing representatives through countable stages'
order: 16
status: lean
lean: TopologyByExample.Leptin.representatives
---
## Statement

Suppose that for each $d\in D$ we have an array $x^d\in Y$ and
a countable set of columns $L_d$. There are a set $M$ of columns
and $E\subseteq D$ with $|E|\le\aleph_1$ and $L_e\subseteq M$
for $e\in E$ such that for any finite $R\subseteq J$, countable
$A\subseteq M$ and $d\in D$, some $e\in E$ satisfies
$x^e\in W(x^d,R,A)$.

## Proof

Start with no columns. At each countable ordinal the columns gathered
at earlier stages form a countable set $B$. For each finite set of
rows and each pattern on those rows over $B$ realised by some $x^d$,
choose an index $e$ realising that pattern. There are only countably
many choices, since on finitely many rows the occupied cells form a
finite set. Adjoin the corresponding sets $L_e$.

Let $M$ be the union of the gathered columns and $E$ the union of the
chosen index sets. Any countable $A\subseteq M$ lies in the columns
available at some countable stage. The choices at that stage give
the desired agreement. $\blacksquare$
