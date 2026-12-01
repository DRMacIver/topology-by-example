---
name: A Hausdorff path contains an arc between its endpoints
kind: general
concerns: {properties: [t2, path-connected, arc-connected]}
status: lean
lean: TopologyByExample.PathLoopErasure.path_contains_injective
---
## Statement

Let $p:[0,1]\to X$ be a continuous path in a
[Hausdorff](../properties/t2.md) space, with $p(0)\ne p(1)$.
There is an injective continuous path with the same endpoints whose image is
contained in $p([0,1])$.

## Proof

Call a closed subset $K\subseteq[0,1]$ *admissible* if it contains $0,1$ and
$p(a)=p(b)$ whenever $a,b\in K$, $a<b$, and $K\cap(a,b)=\varnothing$.
The whole interval is admissible.

*There is a minimal admissible set.* Consider a nonempty descending chain of
admissible sets and its intersection $K$. Suppose $a,b\in K$ bound a gap of $K$.
If $p(a)\ne p(b)$, choose disjoint neighbourhoods of these images. Continuity
provides $a<c<d<b$ such that $p([a,c])$ and $p([d,b])$ lie in the respective
neighbourhoods. Compactness of $[c,d]$ supplies a member of the chain disjoint
from $[c,d]$. Its greatest point in $[a,c]$ and least point in $[d,b]$ bound a
gap, so their images coincide, a contradiction. Thus $K$ is admissible, and
Zorn's lemma supplies a minimal admissible set.

Fix such a set $K$. If $a<b$ are in $K$ and $p(a)=p(b)$, deleting $K\cap(a,b)$
preserves admissibility: each enlarged gap joins gaps whose endpoint images
agree through $p(a)=p(b)$. Minimality therefore gives $K\cap(a,b)=\varnothing$.

*Extend constantly across gaps.* For $a,b\in K$ with no point of $K$ strictly
between them, give every $t\in[a,b]$ the value $p(a)=p(b)$. Use $p(t)$ when
$t\in K$. Compactness of $K$ supplies bracketing endpoints for every $t$,
and overlapping brackets give the same value. This defines a map $q$. It agrees with $p$ on $K$, retains both endpoints,
and has image contained in $p(K)$.

To check continuity, consider the triples $(a,b,t)$ with $a,b\in K$,
$a\le t\le b$, and no point of $K$ strictly between $a,b$. These triples form
a closed subset of $[0,1]^3$: the last condition says, for every $s\in K$,
that $s\le a$ or $b\le s$. Projection to $t$ is a continuous surjection from
a compact space onto $[0,1]$, hence a quotient map. The continuous map
$(a,b,t)\mapsto p(a)$ is constant on its fibres and descends to $q$.

Moreover, $q$ has interval fibres. If $q(s)=q(t)$ and $s\le r\le t$, take
bracketing gaps for $s$ and $t$. Their left endpoints have equal images.
Minimality says that no point of $K$ lies strictly between those endpoints.
The intervening gap, together with the two brackets, therefore has a single
value, giving $q(r)=q(s)$.

*Assign a real parameter.* Put $Y=q([0,1])$. It is compact and metrizable.
Indeed, a continuous surjection from a compact second-countable space to a
Hausdorff space has second-countable image: complements of images of
complements of finite unions of basis elements form a countable basis.
Compact fibres give the required finite subcovers. Compact Hausdorff
second-countable spaces are metrizable.

Choose a countable dense family $(f_n)$ in the space of continuous maps
$Y\to[0,1]$, with its uniform metric, and put
$$
 R_n(t)=\max_{0\le u\le t}f_n(q(u)),\qquad
 h(t)=\sum_{n=0}^{\infty}2^{-n}R_n(t).
$$
Each running maximum is continuous and nondecreasing. Continuity follows by
writing it as the maximum, over a fixed compact interval, of
$f_n(q(\min(u,t)))$. The series converges uniformly, so $h$ is continuous and
nondecreasing. The interval-fibre property shows that every $R_n$, and hence
$h$, is constant on each fibre of $q$.

Conversely, suppose $s<t$ and $q(s)\ne q(t)$. Then $q(t)\notin q([0,s])$,
by the interval-fibre property. A continuous function on $Y$ can be chosen to
vanish on the compact set $q([0,s])$ and equal one at $q(t)$, with values in
$[0,1]$. Approximate it uniformly within $1/4$ by some $f_n$. Then
$R_n(s)<1/4$ and $R_n(t)>3/4$. All the other running maxima are nondecreasing,
so the strictly positive weights give $h(s)<h(t)$. Thus $h$ and $q$ have
exactly the same fibres.

*Reparametrise.* The map $h:[0,1]\to h([0,1])$ is a quotient map, so $q$
factors through a continuous map $k:h([0,1])\to Y$. Equality of fibres makes
$k$ injective. The range of $h$ is $[h(0),h(1)]$, with $h(0)<h(1)$ because
the endpoints of $q$ differ. Composing $k$ with the increasing affine map
from $[0,1]$ onto this interval gives the required injective path.
$\blacksquare$
