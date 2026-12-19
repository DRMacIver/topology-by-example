---
name: Controlled Z-set unknotting in the Hilbert cube
kind: general
concerns:
  properties: [compact, metrizable, completely-metrizable]
status: lean
lean: TopologyByExample.Unknot.controlled_unknotting
---
## Statement

Let $Q$ be the [Hilbert cube](../spaces/hilbert-cube/index.md) and $K$
a compact space. A **Z-embedding** is an embedding with
[Z-set](hilbert-cube-z-set-approximation.md) image. For every neighbourhood
$U$ of the identity in the group of homeomorphisms of $Q$, there is
a finite set $D$ of coordinates and a number $\delta>0$ such that if
$f,g\colon K\to Q$ are Z-embeddings and
$$
  |g(x)_i-f(x)_i|<\delta\qquad(x\in K,\ i\in D),
$$
then some $h\in U$ satisfies $h\circ f=g$. The group topology is that
of uniform convergence of both maps and inverses.

## Proof

Give the homeomorphism group $G$ a compatible complete metric. Such a
metric exists because $h\mapsto(h,h^{-1})$ identifies $G$ with a closed
subspace of $C(Q,Q)^2$ in the topology of uniform convergence. The two
equations saying that the maps are inverses are preserved by limits.

For $a,b\in G$ put $p(a)=a\circ f$ and $q(b)=b\circ g$. For every $a$
and every $s>0$, the closure of $p(B(a,s))$ contains a neighbourhood of
$p(a)$ in $C(K,Q)$. Indeed $a\circ f$ is a Z-embedding, since conjugation
preserves the approximation defining a Z-set. For $t$ sufficiently near
the identity, $t\circ a\in B(a,s)$. By
[approximation on Z-sets](hilbert-cube-z-set-approximation.md), maps
$t\circ a\circ f$ for such $t$ approximate every map sufficiently near
$a\circ f$. The same holds for $q$.

Choose $r>0$ so that $b^{-1}a\in U$ whenever $a,b$ are at distance at most $2r$
of the identity. At $a=1$ the approximation theorem for $B(1,r)$ gives
a closeness condition independent of the embedding $f$. Indeed, it
suffices to bound the movement on finitely many coordinates to put $t$
in the ball, since $t^{-1}$ has the same displacement bounds. Choose
$D,\delta$ accordingly. Then $q(1)$ belongs to
$\overline{p(B(1,r))}$.

Starting at $a=b=1$ with $s=r$, suppose $q(b)\in\overline{p(B(a,s))}$.
Choose $a'\in B(a,s)$ with $p(a')$ close enough to $q(b)$ that
$p(a')\in\overline{q(B(b,s))}$. Next choose $b'\in B(b,s)$ so that
$q(b')\in\overline{p(B(a',s/2))}$ and $q(b')$ is within $s$ of
$p(a')$ in the uniform metric. Repeat with $s$ halved. The two
sequences converge to $a_*,b_*$ at distance at most $2r$ from the
identity, with $p(a_*)=q(b_*)$. Thus $h=b_*^{-1}a_*$ works.
$\blacksquare$
