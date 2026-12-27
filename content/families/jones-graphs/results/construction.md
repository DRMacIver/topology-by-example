---
name: 'Prescribing values and excluding closed relations'
order: 21
status: lean
lean: TopologyByExample.JonesGraph.PartialGraph.construct
---
## Statement

There are Jones graphs $X$ of the following two kinds.

* In the first construction $X$ excludes every closed relation $R$
  such that for each $B\subseteq\mathbb R$ of size less than $\mathfrak c$
  there is some $(p,q)\in R$ with $\pi(p),\pi(q)$ distinct and both
  outside $B$.
* In the second construction $X$ is a rational vector subspace
  excluding every closed relation
  [eligible for the linear construction](../index.md).

## Proof

*Extending a partial graph.* Start with the origin and keep a partial
graph $S$. In the second construction also require $S$ to be a rational
vector subspace. A point $p$ with $\pi(p)\notin\pi[S]$ may be adjoined
freely in the first construction. In the second enlarge $S$ to
$S+\mathbb Qp$. If $u+rp$ and $v+sp$ with $u,v\in S$ have equal
first coordinates and $r\ne s$, then
$\pi(p)=\pi((v-u)/(r-s))\in\pi[S]$, a contradiction. Equal
coefficients give $u=v$ by the partial graph property.

*Requests.* Index the reals, the closed plane sets and the closed
relations by ordinals less than the initial ordinal of $\mathfrak c$,
with repetitions as necessary. A countable base determines each open
set by a subset of $\mathbb N$, so these lists suffice.
At stage $\alpha$ maintain the size bound $\max(\aleph_0,|\alpha|)$.
Both extensions preserve that bound. At limit stages take unions,
preserving the bound even if $\mathfrak c$ is singular.

First supply a point over the listed real if it is missing.
For the listed closed set with uncountable first projection, the
[compact witness lemma](compact-witness.md) gives $\mathfrak c$ first
coordinates. Adjoin a point over a fresh one.

*Relations.* For the listed closed relation satisfying the relevant
condition, apply that condition to the current $B=\pi[S]$.
Adjoin $p$. The first coordinate of $q$ remains fresh, since the new
projection is contained in $B\cup\{\pi(p)\}$ in the first construction
and in $B+\mathbb Q\pi(p)$ in the second.
Adjoin the point one unit above $q$ to exclude $q$ permanently.
The final union meets all three kinds of requests. $\blacksquare$
