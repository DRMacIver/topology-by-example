---
name: 'The translates of one shell ultrafilter give a nodec refinement of every dense subset of Baire space'
kind: general
concerns:
  properties: [nodec, extremally-disconnected, zero-dimensional, countable-pi-weight]
status: lean
lean: TopologyByExample.NodecOrbit.nodec
---
## Statement

Give [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ the group operation $\oplus$ of coordinatewise
bitwise exclusive or. For a free ultrafilter $r$ on $\mathbb N$ fix an
ultrafilter $p$ on $P$ satisfying the three conditions for
[shell ultrafilters](branch-shell-ultrafilters.md) at the zero sequence with
the given $r$. For $x\in P$ let $p_x$ be the translate of $p$ by $x$, so
$U\in p_x$ precisely when $x\oplus U\in p$.

For any $S\subseteq P$ the *translated refinement* $X_r(S)$ is the set $S$
with base
$$
U^*=\{x\in S:U\in p_x\},\qquad U\subseteq P\text{ open}.
$$
If $S$ is dense in $P$, then $X_r(S)$ is [nodec](../properties/nodec.md).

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
