---
name: Sequentially compact extremally disconnected spaces are locally connected
kind: implication
hypotheses: [extremally-disconnected, sequentially-compact]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md)
[extremally disconnected](../properties/extremally-disconnected.md) space is
[locally connected](../properties/locally-connected.md).

## Proof

We first show that $X$ has no strictly decreasing sequence
$C_0 \supsetneq C_1 \supsetneq \dots$ of clopen sets. Suppose such a sequence
exists, pick $u_n \in D_n = C_n \setminus C_{n+1}$, and use sequential
compactness to find a strictly increasing sequence $\varphi$ with
$u_{\varphi(k)} \to y$. The open sets $E = \bigcup_{k=0}^\infty D_{\varphi(2k)}$
and $O = \bigcup_{k=0}^\infty D_{\varphi(2k+1)}$ are disjoint, yet
$y \in \overline{E} \cap \overline{O}$, contradicting extremal disconnectedness
(under which disjoint open sets have disjoint closures).

Consequently, every point $x \in X$ lies in a smallest clopen set $M$: if no
smallest clopen neighbourhood existed, intersecting with smaller clopen sets
containing $x$ would produce a strictly decreasing sequence of clopen sets. Any
two nonempty open subsets $A, B \subseteq M$ meet, since otherwise
$M \setminus \overline{A}$ and $M \cap \overline{A}$ would split $M$ into two
proper clopen subsets, one of which contains $x$, contradicting minimality of
$M$. Therefore, for any open neighbourhood $U$ of $x$, the open neighbourhood
$U \cap M$ is hyperconnected and hence connected. $\blacksquare$
