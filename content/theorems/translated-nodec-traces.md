---
name: 'Translating a single ultrafilter to obtain a nodec refinement'
kind: general
concerns:
  properties: [nodec, extremally-disconnected, zero-dimensional, countable-pi-weight]
status: lean
lean: TopologyByExample.NodecOrbit.nodec
---
## Statement

In [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ use coordinatewise bitwise exclusive or
$\oplus$. Fix a free ultrafilter $r$ on $\mathbb N$ and choose
[a shell ultrafilter](branch-shell-ultrafilters.md) $p$ at $0$
with prescription $r$. At $x$ use its translate $p_x=x\oplus p$,
so $U\in p_x$ precisely when $x\oplus U\in p$.

For any dense $S\subseteq P$ let $X_r(S)$ be $S$ with base
$$
U^*=\{x\in S:U\in p_x\},\qquad U\subseteq P\text{ open}.
$$
Then $X_r(S)$ is [nodec](../properties/nodec.md).

## Proof

Translation is an ordinary homeomorphism of $P$. Hence each $p_x$
converges to $x$ and contains every residual set. In particular
$S\cap U\subseteq U^*\subseteq S\cap\overline U$. For every dense
open $D$ there is also an open $V\in p_x$ with
$\overline V\subseteq D\cup\{x\}$, by translating the corresponding
property of $p$.

Let $A$ be nowhere dense in $X_r(S)$. Its ordinary closure has
empty interior. Indeed, if $A$ were ordinarily dense in some
nonempty open $W\subseteq P$, then $S\cap W$ would be a nonempty
open subset of $X_r(S)$ contained in the refined closure of $A$.
Every basic neighbourhood $U^*$ of a point of $S\cap W$ would
meet $A$ since $U\cap W$ is open and nonempty.

Take $D$ to be the complement of the ordinary closure of $A$.
For each $x\notin A$ the corresponding neighbourhood $V^*$
misses $A$. Thus $A$ is closed in the refinement. $\blacksquare$
