---
value: true
status: lean
lean: TopologyByExample.TaggedTightSigma.baire
---
## Proof

Since $K$ is open and dense, every dense open subset of $X$
restricts to a dense open subset of $K$. It suffices to meet a
sequence $(G_n)$ of dense open sets of $K$ inside an arbitrary
nonempty open subset $V$ of $K$.

Enumerate $D$. At step $n\ge 1$ choose a cylinder in $K$ given
by finitely many nondegenerate compact intervals. Require the
cylinder to lie in $V\cap G_n$ and in the preceding cylinder with
each interval replaced by its interior. Retain every previously
restricted coordinate and make every interval at step $n$,
including each shrinking of a previous interval, disjoint from the
first $n$ terms of the enumeration. For the first step omit the
condition on the preceding cylinder.

To make the choice, density gives a nonempty basic open set inside
the required intersection. Include all its restricted coordinates
and shrink the finitely many open intervals to compact subintervals
avoiding the prescribed finite set. The corresponding open cylinder
remains nonempty, since each interval admits values outside $D$ and
all other coordinates can be zero.

On each coordinate ever restricted, choose a value in the nested
compact intervals. It avoids every member of $D$. Use zero elsewhere.
Only countably many coordinates have been restricted, so the resulting
point belongs to $K$ and lies in $V\cap\bigcap_n G_n$. $\blacksquare$
