---
name: "A closed binary tree obstruction for $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space, countably-compact]}
status: lean
lean: TopologyByExample.DeltaSetSpace.no_binary_tree
---
## Statement

Let $X$ be a [countably compact](../properties/countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md). Suppose each finite binary sequence $s$ indexes a
nonempty closed set $F_s\subseteq X$ and
$F_t\subseteq F_s$ whenever $t$ extends $s$. Then two distinct
infinite binary sequences $u,v$ have intersecting branch sets
$$
B_u=\bigcap_n F_{u\upharpoonright n},\qquad B_v=\bigcap_n F_{v\upharpoonright n}.
$$

## Proof

Suppose the branch sets are pairwise disjoint. Let $H_n$ be the
union of those $B_u$ for which $u$ has a last occurrence of $1$
and that occurrence is at an index at least $n$. The $H_n$
decrease to the empty set because no point belongs to two
branch sets. Choose open $V_n\supseteq H_n$ with empty intersection.

Given $n$ and a finite string $s$, extend $s$ to an infinite
sequence $u$ by appending enough zeros, one final $1$ at an index
at least $n$, and then zeros forever. Thus $B_u\subseteq V_n$.
By countable compactness some $F_{u\upharpoonright m}$ is contained
in $V_n$, since otherwise the decreasing closed sets
$F_{u\upharpoonright m}\setminus V_n$ would have a common point.
We may take $m$ at least the length of $s$.

Starting at the empty string, choose successive extensions this
way, at step $n$ obtaining a closed set inside $V_n$. The nested
nonempty closed sets have a common point by countable compactness.
This point lies in every $V_n$, a contradiction. $\blacksquare$
