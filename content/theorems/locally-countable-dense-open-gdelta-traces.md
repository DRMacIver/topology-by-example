---
name: 'Locally countable $T_1$ spaces have a dense open set with all traces $G_\delta$'
kind: general
concerns:
  properties: [locally-countable, t1, every-subset-gdelta]
status: lean
lean: TopologyByExample.LocallyCountableSpace.exists_dense_open_gdelta_traces
---
## Statement

In every [locally countable](../properties/locally-countable.md)
[$T_1$ space](../properties/t1.md) $X$ there is a dense open set $U$
such that $U\cap A$ is a $G_\delta$ in $X$ for every $A\subseteq X$.

## Proof

Choose by Zorn's lemma a maximal pairwise disjoint family
$\mathcal V$ of countable open sets. Its union $U$ is dense,
since any nonempty open set disjoint from $U$ would contain
a nonempty countable open set that we could add to the family.

Fix $A\subseteq X$. For each $V\in\mathcal V$ write
$A\cap V=\bigcap_n W_{V,n}$ with all $W_{V,n}$ open in $X$
and contained in $V$. Indeed, remove one point of $V\setminus A$
at a time from $V$, using $V$ itself to fill any unused slots.
Then
$$
 U\cap A=\bigcap_n\bigcup_{V\in\mathcal V} W_{V,n}.
$$
The forward inclusion is immediate. In the reverse direction,
disjointness forces a point on the right to use the same $V$
for every $n$. $\blacksquare$
