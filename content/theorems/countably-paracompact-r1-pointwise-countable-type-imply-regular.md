---
name: 'Countably paracompact R₁ spaces of pointwise countable type are regular'
kind: implication
hypotheses: [countably-paracompact, r1, pointwise-countable-type]
conclusion: regular
status: lean
lean: TopologyByExample.CountablyParacompactSpace.regular_of_type
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md) is
[regular](../properties/regular.md).

## Proof

In an $R_1$ space a point outside the closure of a compact set $K$
can be separated from $K$ by disjoint open neighbourhoods. Separate
it from each point of $K$ and use compactness. The same argument
shows that each point of $\overline K$ is indistinguishable from
some point of $K$, so $\overline K$ is compact.

Let $x$ be outside a closed set $F$ and take a compact set $K$ of
countable character containing $x$. Separate $x$ from the closed
compact set $F\cap\overline K$ and obtain an open neighbourhood $U$
of $x$ with $\overline U\cap F\cap\overline K=\varnothing$.

Now every point of $\overline U\cap F$ can be separated from $K$.
By [separation at the compact set](countably-paracompact-compact-outer-separation.md),
there is an open neighbourhood $V$ of $K$ with
$\overline V\cap\overline U\cap F=\varnothing$. The closure of
$U\cap V$ therefore misses $F$. $\blacksquare$
