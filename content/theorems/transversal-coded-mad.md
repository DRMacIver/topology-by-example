---
name: 'A maximal almost-disjoint family with distinct splitting codes'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
references:
  - source: guzman-2018-mad-families
    locator: '§5.2, pp. 74–76, proof of Theorem 168, especially Claim 169'
    note: 'Uses distinct binary sequences, shorter prefixes and first disagreements in a construction of a +-Ramsey family. These ideas are adapted here to thinning rows.'
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.exists_mad
---
## Statement

Let $(S_\xi)_{\xi<\kappa}$ be a well-ordered family of
[simultaneous splitters](transversal-coded-splitter.md) on
$\mathbb N$. For an infinite set $A$, let $\delta(A)$ be the
first index at which $S_\xi$ splits $A$. Its *code* $\sigma_A$
is the binary sequence of length $\delta(A)$ recording, at each
earlier $\xi$, the side of $S_\xi$ almost containing $A$.
Use $1$ for $S_\xi$ and $0$ for its complement.

There is an infinite [maximal almost-disjoint family](../glossary/almost-disjoint-family-and-tower.md)
whose members have pairwise distinct codes.

## Proof

Every infinite $Y$ has continuum many infinite subsets with
pairwise incompatible codes. Indeed, split $Y$ at $\delta(Y)$
and continue recursively on both infinite children. Along any
branch of this binary tree choose an infinite subset of $Y$
almost contained in each successive piece, by taking a fresh
point at each level. At each split on its branch this set follows
all the earlier decisions of the piece being split and takes the
side indicated by the next edge. Thus its code includes that edge's
decision. Two different branches give almost disjoint sets with
codes disagreeing where they first diverge.

Start with countably infinitely many such sets for $Y=\mathbb N$.
Enumerate all infinite subsets of $\mathbb N$ in order type
$\mathfrak c$, the initial ordinal of the continuum. At the turn
of $Y$ do nothing if it already meets a chosen set infinitely.
Otherwise add an infinite subset of $Y$ with a fresh code. This
is possible because the seed together with all preceding choices
has size less than $\mathfrak c$, even if $\mathfrak c$ is singular.

Every new member meets each earlier member finitely. Every infinite
set eventually meets a member infinitely, proving maximality. $\blacksquare$
