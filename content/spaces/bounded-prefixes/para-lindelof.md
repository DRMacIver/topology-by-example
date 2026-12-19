---
value: true
status: lean
lean: TopologyByExample.BoundedPrefixes.paraLindelof
---
Let $\mathcal U$ be an open cover. For each branch $x$ let $n(x)$
be the least length of a [basic neighbourhood](index.md) at $x$
contained in a member of $\mathcal U$. This length is constant
on $D(x,n(x))$ because the same neighbourhood works throughout
the cylinder and any shorter choice there would also work at $x$.

Choose one such neighbourhood for each of these disjoint cylinders
and adjoin the colour $c(x)=n(x)$ to its finite set of colours.
The resulting basic neighbourhoods $W(x)$ are still constant on
the cylinders. Together with all remaining isolated points as
singletons they form an open refinement.

*At an isolated point.* If $(b,t)\in W(y)$, then $n(y)=t(c)$
and $y_i\le b_i$ for $i<t(c)$. There are only countably many such
prefixes, since [each initial segment is countable](../omega-one/results/initial-segments-countable.md)
and the length is finite. Each prefix gives at most one $W(y)$.

*At a branch.* Put $n=n(x)$. The neighbourhood
$W(x)\cap B(x,n+1,\varnothing)$ misses the added singletons.
Any $W(y)$ meeting it at a branch equals $W(x)$. If $W(y)$ meets
it at $(b,t)$, then $n(y)=t(c)=n$ and
$$
y_i\le b_i\le x_{i+1}\qquad(i<n).
$$
Again only countably many prefixes are possible. $\blacksquare$

It follows that the space is [meta-Lindelöf](../../theorems/para-lindelof-implies-meta-lindelof.md).
