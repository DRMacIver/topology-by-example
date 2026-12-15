---
name: 'Ordinal spaces are cozero complemented'
kind: implication
hypotheses: [ordinal-space]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.OrdinalTopologySpace.cozeroComplemented
---
## Statement

Ordinal spaces are cozero complemented.

## Proof

Fix a cozero set $U$ and write $X\setminus U=\bigcap_n G_n$ with
$G_n$ open. We seek a cozero set $V$ disjoint from $U$ with
$X\subseteq\overline{U\cup V}$. Such witnesses for parts of $X$ can be
combined by countable unions, since a countable union of cozero sets is
cozero. Indeed, take a continuous real function for each cozero set.
The resulting map to the countable product of real lines is continuous.
Distance to the zero vector in a compatible metric on the product is
nonzero precisely on the required union.

*Initial segments.* Find a witness for each $[0,x]$ by induction on $x$. The least
point is isolated, so use its singleton if it lies outside $U$, and
the empty set otherwise. For $x>0$ in $U$ or outside $\overline U$,
choose a clopen interval $(a,x]$ contained in $U$ or disjoint from
$U$, respectively. Take a witness for $[0,a]$, adjoining the interval
in the latter case.

If $x\in\overline U\setminus U$, take $(a_n,x]\subseteq G_n$ with
$a_n<x$. For each $y<x$, some $u\in U$ lies in $(y,x]$. This $u$ is
outside some $G_n$, so $y<u\leq a_n$. Thus witnesses for the countably
many $[0,a_n]$ suffice together, since $x$ itself lies in $\overline U$.

*The whole space.* If $X$ is Lindelöf, take countably many such initial segments covering
$X$. Otherwise every countable subset is bounded and the
[tail lemma](ordinal-space-tail-cover.md)
applies. If $U$ contains a tail, a witness for the remaining initial
segment suffices. If not, apply the argument to the cover $\{U,G_n\}$.
It gives $c_n$ such that each $(c_n,y]$ is contained in $U$ or in
$G_n$. Since arbitrarily large $y$ lie outside $U$, the whole tail
above $c_n$ lies in $G_n$. Take a common upper bound $b$ of the $c_n$.
The clopen tail above $b$ misses $U$, so adjoin it to a witness for
$[0,b]$. $\blacksquare$
