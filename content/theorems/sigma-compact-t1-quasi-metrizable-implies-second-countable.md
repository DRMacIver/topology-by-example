---
name: 'σ-compact T₁ quasi-metrizable spaces are second countable'
kind: implication
hypotheses: [sigma-compact, t1, quasi-metrizable]
conclusion: second-countable
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.secondCountable
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[$T_1$](../properties/t1.md)
[quasi-metrizable](../properties/quasi-metrizable.md) space is
[second countable](../properties/second-countable.md).

## Proof

Fix a compatible quasi-metric $d$ and write the space as a countable
union of compact sets. For each such set $K$ and each $n\in\mathbb N$,
cover $K$ by finitely many forward balls of radius $r_n=1/(n+1)$
centred in $K$.

Fix $x\in K$. At each level $n$ choose a ball $B_d(y_n,r_n)$
in the cover containing $x$. By compactness the sequence $(y_n)$ has
a cluster point $z\in K$. Since
$$d(z,x)\le d(z,y_n)+d(y_n,x)<d(z,y_n)+r_n,$$
taking arbitrarily large $n$ with $d(z,y_n)$ arbitrarily small gives
$d(z,x)=0$. Every neighbourhood of $z$ contains $x$, so $z=x$
by the $T_1$ condition.

Given $\varepsilon>0$, choose $n$ with $d(x,y_n)+r_n<\varepsilon$.
Then $x\in B_d(y_n,r_n)\subseteq B_d(x,\varepsilon)$, again by the
triangle inequality. The chosen finite covers for all $K$ and $n$
therefore give a countable base. $\blacksquare$
