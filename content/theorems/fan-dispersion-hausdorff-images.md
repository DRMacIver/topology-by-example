---
name: Hausdorff images from coherence, fan tightness and countable dispersion
kind: general
concerns:
  properties: [t1, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, k2-space, t2]
status: lean
lean: TopologyByExample.DispersionFan.hausdorff_image
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$T_1$](../properties/t1.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose $X$ is [pseudoradial](../properties/pseudoradial.md)
or [compactly generated](../properties/k2-space.md).

The image of any continuous map to $X$ from a
[first countable](../properties/first-countable.md)
[locally path connected](../properties/locally-path-connected.md)
compact Hausdorff space is [Hausdorff](../properties/t2.md).

## Proof

We first show that a countable compact
subset $C$ is closed if $C\setminus\{y\}$ is totally disconnected for
some $y\in C$. Let $g:K\to X$ be continuous with $K$ compact Hausdorff.
If $g(t)\notin C$, take a closed neighbourhood $N$ of $t$ with
$y\notin g[N]$. The intersection $C\cap g[N]$ is compact by coherence
and totally disconnected. Its inverse image under $g$ is closed. For a compact totally
disconnected set $A$ in a coherent $T_1$ space, this is shown in the proof that
[$A\cup L$ is closed in the compactly generated case](coherent-disconnected-compact-traces.md),
with $Y=A$ and $L=\varnothing$, before compact generation is used.
Thus $t$ misses the closure of $g^{-1}[C]$. In the compactly generated
case this proves the claim. In the pseudoradial case, testing on a
convergent sequence together with its limit shows that $C$ is
sequentially closed. A transfinite sequence in $C$ converging outside
$C$ cannot have uncountable cofinality, since then one value occurs
cofinally often. A countable cofinal subsequence is also impossible.

Let $D$ be a countable dispersion set and $f:M\to X$ a continuous map
from a first countable locally path connected compact Hausdorff space.
Fix $a\in M$ and $z\ne f(a)$. Take a decreasing open path connected
neighbourhood base $(V_n)$ at $a$ missing
$f^{-1}[\{z\}]$. We claim $z\notin\overline{f[V_n]}$ for some $n$.

Otherwise each $f[V_n]$ has more than one point and
$z\in\overline{f[V_n]\setminus D}$. Indeed, if an open neighbourhood $U$
of $z$ met $f[V_n]$ only in $D$, each point of $V_n\cap f^{-1}[U]$
would have a path connected open neighbourhood there on which $f$ is
[constant](countable-t1-paths-constant.md). A nonempty fibre there
would be both open and closed in $V_n$, contradicting connectedness.

Choose finite $F_n\subseteq f[V_n]\setminus D$ with
$z\in\overline{\bigcup_n F_n}$ by fan tightness. Each neighbourhood
of $f(a)$ contains every sufficiently late $F_n$. Hence
$\{f(a)\}\cup\bigcup_nF_n$ is countable and compact. Removing $f(a)$
leaves a totally disconnected set, so this compact set is closed.
It misses $z$, a contradiction.

Thus $f$ is closed. Indeed, for closed $A\subseteq M$ and
$z\notin f[A]$, finitely many of the neighbourhoods just found
cover $A$, and the closures of their images miss $z$. The image
$f[M]$ is Hausdorff. Separate two distinct fibres by disjoint open
sets in $M$, then take the complements in $f[M]$ of the images of
their complements. $\blacksquare$
