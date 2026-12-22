---
name: Homeomorphisms are translations
status: lean
lean: TopologyByExample.ReciprocalLine.exists_shift
order: 2
---
## Statement

Every homeomorphism of the reciprocal line is a translation.

## Proof

Translation by $a$ takes $H_x$ onto $H_{x+a}$ and preserves the radii
of basic neighbourhoods, so it is a homeomorphism. Let $h$ be any
homeomorphism. We show that it preserves differences.

*Images of reciprocal steps.* Since the topology refines the Euclidean
topology, $h$ is continuous into the Euclidean line. Hence it is
[Euclidean continuous](regular-targets.md) on the Euclidean line
and, being injective, strictly monotone. The set $h(H_x)$ is closed
in the reciprocal line and misses $h(x)$. A basic neighbourhood of
$h(x)$ therefore misses it. But $h(x+1/(n+1))$ tends to $h(x)$ in
the Euclidean topology. Thus for all sufficiently large $n$,
$$
 h(x+1/(n+1))\in H_{h(x)}.
$$
In particular $h$ is increasing. Choose $N$ so that the inclusion holds
for $n=N+j$ with $j\ge 0$. Write
$$
 h\left(x+\frac1{N+j+1}\right)=h(x)+\frac1{m_j+1}.
$$
The nonnegative integers $m_j$ increase strictly, so $m_j\ge j$.

*Bounding the slopes.* Suppose $a<b$ and $h(b)-h(a)>b-a$. Choose
$1<s<(h(b)-h(a))/(b-a)$. The Euclidean continuous function
$z\mapsto h(z)-sz$ has a minimum on $[a,b]$ at some $x<b$, since its
value at $b$ exceeds its value at $a$. For this $x$ and all sufficiently
large $j$, the point $x+1/(N+j+1)$ still lies in $[a,b]$. Minimality gives
$$
 \frac{s}{N+j+1}\le h\left(x+\frac1{N+j+1}\right)-h(x)
 \le\frac1{j+1}.
$$
This implies $(s-1)(j+1)\le N$ for arbitrarily large $j$, a contradiction.

Thus $h(b)-h(a)\le b-a$ for all $a<b$. Applying the same bound to
$h^{-1}$ on $[h(a),h(b)]$ gives equality. Consequently
$h(x)=x+h(0)$ for every $x$. $\blacksquare$
