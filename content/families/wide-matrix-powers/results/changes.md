---
name: All changes on finitely many columns
order: 7
when: [variations]
status: lean
lean: TopologyByExample.WideLindelof.Test.variations
---
## Statement

Suppose $M$ admits [finite variations](../index.md). Let $D$ be a set
of columns distinguished by their initial segments of height $a$, and
let $p$ be a realizable condition whose cones have height at most $a$
and meet $D$. Let $B\subseteq D$ be finite and disjoint from these
cones. There are a row $y$ realizing $p$ and a finite set of rows
of $X_M$ which on $D$ realize all changes to $y$ on $B$, with the
bits on $D\setminus B$ unchanged.

## Proof

For each $x\in B$ split its height-$a$ cone into the two successor
cones, according to whether a column contains $a$. Extend $p$ by
requiring zero on the first part, where $a$ is absent, and one on the
second. These disjoint cones avoid the requirements of $p$, so the
extension is realizable.

Choose a realizing row together with its variations interchanging
these successor cones independently. Each interchange changes the bit
on exactly the designated column of $D$, since the initial segments
of height $a$ distinguish the members of $D$. $\blacksquare$
