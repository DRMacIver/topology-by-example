---
name: Joining injective paths in P-spaces
kind: general
concerns: {properties: [injectively-path-connected, p-space]}
status: lean
lean: TopologyByExample.ArcJoined.trans_of_pSpace
---
## Statement

In a [P-space](../properties/p-space.md) $X$, write $x\sim y$ if $x=y$ or there
is an [injective path](../properties/injectively-path-connected.md) from $x$ to
$y$. Then $x\sim y$ and $y\sim z$ imply $x\sim z$.

## Proof

It suffices to consider three distinct points. Take injective paths
$p,q\colon [0,1]\to X$ from $x$ to $y$ and from $y$ to $z$, respectively.
Write $C=\overline{p([0,1])}$. We first show that $x$ can be joined to each
$w\in C\setminus\{x\}$ by an injective path in $C$.

Choose a countable dense subset $D$ of $[0,1]$ omitting $0$. Then
$$
C=\bigcup_{t\in D}\overline{\{p(t)\}}.
$$
Indeed, the union is a closed subset of $C$ by the P-space property, and its
inverse image under $p$ is closed and contains $D$, so it contains all of $[0,1]$.

If $w$ lies on $p$, stop the path at $w$. Otherwise choose $t\in D$ with
$w\in\overline{\{p(t)\}}$. Follow $p$ on $[0,t)$ and assign the value $w$ at
$t$. The resulting map on $[0,t]$ is injective, since $w$ lies outside the range
of $p$. It is continuous because each open set containing $w$ also contains
$p(t)$. The inverse image of such a set is unchanged, and that of any other
open set loses at most the closed singleton $\{t\}$. In either case a linear
change of parameter gives the desired path on $[0,1]$.

Now $q^{-1}(C)$ is closed and contains $0$, so it has a greatest element $a$.
If $a=1$, we have already joined $x$ to $z\in C$. If $q(a)=x$, the restriction
of $q$ to $[a,1]$ suffices. Otherwise join $x$ to $q(a)$ inside $C$ as above,
then follow $q$ from $a$ to $1$. Only the initial point of this last segment
belongs to $C$, so the concatenation is injective. $\blacksquare$
