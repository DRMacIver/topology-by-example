---
name: A continuous coordinate for short translations
kind: general
concerns: {properties: [real-tvs-topology]}
status: lean
lean: TopologyByExample.RealVectorTopologySpace.local_coordinate
---
## Statement

Let $E$ be a [real topological vector space](../properties/real-tvs-topology.md)
and let $v$ be a vector omitted by some open neighbourhood $W$ of zero.
There is a continuous $F:E\to\mathbb R$ with $F(0)=1/2$ such that,
for every $x$ in some neighbourhood of zero and all $|s|\le 1$,
$$
F(x+sv)=F(x)+s.
$$

## Proof

Take an open zero neighbourhood $D$ such that $[-1,1]D\subseteq W$,
using compactness of $[-1,1]$ and continuity of scalar multiplication.
For $2\le |t|\le 4$ we have $-tv\notin D$, as otherwise multiplication
by $-1/t$ would put $v$ in $W$. As a
[topological group](real-tvs-topology-implies-admits-topological-group-structure.md),
$E$ is [completely regular](admits-group-implies-completely-regular.md).
Choose a continuous $g:E\to[0,1]$ vanishing at zero and equal to
one outside $D$. For all $x$ sufficiently close to zero,
$$
g(x)<1/4,\qquad g(x-tv)>3/4\quad(2\le |t|\le 4),
$$
where the second bound is uniform by compactness of the parameter set.

Put $f(x)=\max_{|t|\le 3}(t-8g(x-tv))$. The maximum over a fixed
compact interval of this jointly continuous function varies
continuously with $x$. For $x$ as above and $|s|\le 1$, the term at
$t=s$ in $f(x+sv)$ exceeds $-3$, whereas all terms with
$|t-s|\ge 2$ are less than $-3$. Thus
$$
f(x+sv)=s+\max_{|r|<2}(r-8g(x-rv))
$$
by putting $r=t-s$, since every $r$ with $|r|<2$ gives an admissible
$t$. Taking $s=0$ identifies the last maximum as $f(x)$.
Now put $F(x)=f(x)-f(0)+1/2$. $\blacksquare$
