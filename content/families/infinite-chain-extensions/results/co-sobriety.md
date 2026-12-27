---
name: A criterion for co-sobriety
order: 22
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.coSober_iff
references:
  - source: xu-xu-ji-qiu-2026-kernel-retracts
    locator: '§2 and §§6–7, especially Theorem 7.1'
    note: 'The definitions and the proof for van Douwen’s space. The criterion uses only irreducibles avoiding the marked point.'
---
## Statement

A nonempty compact saturated set is *$k$-irreducible* if it cannot
be written as the union of two proper compact saturated subsets.
A $T_0$ space is *co-sober* if each such set is the saturation
$\mathord{\uparrow}y=\{x:y\leq x\}$ of a unique point.

Suppose compact residuals are closed. Then $E$ is co-sober if and
only if every $k$-irreducible subset of $Z$ missing $o$ is a singleton.

## Proof

*The singleton condition gives co-sobriety.* Let $S$ be $k$-irreducible in $E$.
If $S$ misses the fibre over $o$, every subset of $S$ is saturated
by the [order](order.md). As $Z$ is $T_1$ and
[embedded](kernel.md), $S$ is $k$-irreducible in $Z$. Thus it is a
singleton, which is the saturation of its member.

Otherwise let $y$ be the least point of $S$ above or equal to $o$.
Write $p_n$ for its immediate successor, taking $p_0$ when $y=o$.
With $P_n=(Z\setminus\{o\})\cup T_n$ we have
$$
S=\mathord{\uparrow}y\ \cup\ (S\cap P_n).
$$
Both pieces are saturated. The first is compact because any open
neighbourhood of $y$ contains it. The second still projects onto
$\pi[S]$, since it contains $p_n$ and loses no point outside the
marked fibre. Hence [it is compact](compact-subsets.md). It misses
$y$, so $k$-irreducibility forces $S=\mathord{\uparrow}y$.
The generator is unique by [antisymmetry](order.md).

*Co-sobriety gives the singleton condition.* Any $k$-irreducible subset of $Z$ missing $o$ remains
$k$-irreducible in $E$ by the same subspace argument. If $E$ is
co-sober, its generator is an old point other than $o$, whose
saturation is a singleton. $\blacksquare$
