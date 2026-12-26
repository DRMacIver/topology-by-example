---
name: 'Countable character of compact sets in locally developable spaces'
kind: general
concerns:
  properties: [developable, countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.countable_character_of_locallyDevelopable
---
## Statement

Suppose that every point of $X$ has a
[developable](../properties/developable.md) neighbourhood. Then every
compact subset of $X$ has [countable character](../properties/countable-type.md).

## Proof

Let $K$ be compact. Choose finitely many developable open sets
$U_1,\ldots,U_r$ covering $K$. Indeed a development on a neighbourhood
restricts to one on its interior, by taking traces of the covers.
For each $i$ fix a development $(\mathcal V_{i,n})_n$ of $U_i$.

For each vector $(n_1,\ldots,n_r)$ of natural numbers choose a finite
subcover of $K$ from $\bigcup_i\mathcal V_{i,n_i}$. The union $\mathcal B$
of these finite families is countable. Every member is open in $X$.

For $x\in K$ and an open neighbourhood $W$ of $x$, choose $n_i$
in each $U_i$ containing $x$ so that all members of $\mathcal V_{i,n_i}$
containing $x$ lie in $W$. For the other $U_i$ take any level.
The finite cover at this vector includes a member containing $x$,
which must then lie in $W$. Thus $\mathcal B$ gives local bases at all
points of $K$. Its finite unions containing $K$ form a countable
outer base by compactness. $\blacksquare$
