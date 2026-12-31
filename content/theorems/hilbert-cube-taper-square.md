---
name: A Hilbert cube square from a collapsing family of cubes
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.ConeSquare.Taper.square
---
## Statement

Let $Q=[0,1]^{\mathbb N}$ be the [Hilbert cube](../spaces/hilbert-cube/index.md).
Suppose $P$ is compact metrizable, $P\times Q\cong Q$, and $(v,v)$ is a
[Z-point](hilbert-cube-z-set-approximation.md) in $P^2$, meaning that
continuous self-maps missing that point approximate the identity uniformly. For a continuous
function $h\colon P\to[0,1]$ vanishing precisely at $v$, set
$$
X=\{(x,q)\in P\times Q:\forall i,\ q_i\le h(x)\}.
$$
Then $X^2\cong Q$.

## Proof

We obtain $X^2$ from $P^2\times Q^2$ by first collapsing the cube over
$(v,v)$ and then shrinking the remaining fibres over the two axes.

*The first collapse.* At a point $(x,y)$ of $P^2$, write $a=h(x)$,
$b=h(y)$, $r=\max(a,b)$. The two maps
$$
\begin{aligned}
m(x,y,q,u)&=(x,y,rq,ru),\\
f(x,y,q,u)&=((x,aq),(y,bu))
\end{aligned}
$$
have compact metrizable images $M$ and $X^2$. Here a scalar multiplies
each coordinate of a sequence. The map $m$ collapses precisely the copy
of $Q^2$ over $(v,v)$. This is a Z-set since arbitrarily small changes
of the identity on $P^2$ can avoid $(v,v)$. Both $Q^2$ and
$P^2\times Q^2$ are homeomorphic to $Q$. Thus
[collapsing a Z-embedded cube](hilbert-cube-z-set-collapse.md) gives
$M\cong Q$. The map $f$ is constant on the fibres of the quotient map
$m$, so $f=p\circ m$ for a continuous surjection $p\colon M\to X^2$.

*The second collapse.* Fix a compatible metric on $P$, use
$d(q,u)=\sum_{i\ge0}2^{-i-1}|q_i-u_i|$ on $Q$, and take maximum
metrics on products. Each summand is nonnegative and symmetric and
satisfies the triangle inequality. The sum is bounded by one and
vanishes precisely when every coordinate agrees. The tail from index
$n$ has sum at most $2^{-n}$, so convergence in this metric is equivalent
to coordinatewise convergence. Given $\varepsilon>0$, choose $n$ with
$2^{-n}<\varepsilon$ and $0<\delta<\varepsilon$. We construct a
homeomorphism of $M$ as in
[Bing's shrinking criterion](shrinking-compact-quotients.md).

Split the coordinates of each unscaled sequence $q,u$ into two infinite
blocks $q_0,q_1$ and $u_0,u_1$, keeping the first $n$ coordinates in
block zero. Pair the entries of $q_0$ with those of $u_1$, and the entries
of $u_0$ with those of $q_1$. On each pair of entries use a continuous
family of homeomorphisms of the square starting at the identity and
ending at the quarter-turn $(s,t)\mapsto(1-t,s)$. Such a family is
obtained by identifying the square radially from its centre with a disc,
rotating the disc, and conjugating back. Use parameter
$\max(0,1-a/\delta)$ for the first collection and
$\max(0,1-b/\delta)$ for the second. These independent rotations give
a homeomorphism fixing $x,y$. It preserves the relation defining $M$
in both directions, so induces a homeomorphism $e$ of $M$.

For the first sequence in $p\circ e$, either $a<\delta$, in which case
all entries have changed by less than $\delta$ after scaling, or
$a\ge\delta$, in which case the first $n$ entries are unchanged.
The corresponding alternative holds for the second sequence. Thus
$p\circ e$ is uniformly within $\varepsilon$ of $p$.

Now take two points of one $p$-fibre. They have the same $x,y$.
If $r<\delta$ their images under $e$ have distance at most
$r<\varepsilon$. If $r\ge\delta$ and $a,b>0$, the points already coincide.
In the remaining case, say $a=0$ and $b\ge\delta$, their unscaled
$u$ sequences agree. The quarter-turn replaces $q_0$ by the reflection
of $u_1$, and $u_0$ stays fixed. The images therefore agree on the first
$n$ entries of both sequences, so their distance is at most $2^{-n}$.
Exchanging the two factors gives the same conclusion when
$b=0$ and $a\ge\delta$.

Bing's criterion gives $X^2\cong M\cong Q$. $\blacksquare$
