---
name: Hurewicz finite powers of ω-Lindelöf spaces in the Laver model
kind: implication
hypotheses: [hurewicz, omega-lindelof]
conclusion: omega-hurewicz
axioms: [laver-intersections]
status: lean
lean: TopologyByExample.LaverMasks.Principles.omegaHurewicz
references:
  - source: repovs-zdomskyy-productively-hurewicz
    locator: '§2'
    note: 'Related result on Hurewicz products of subspaces of Cantor space in the Laver model.'
---
## Statement

Assume the
[selection principles for finite intersections and Schreier sets](../axioms/laver-intersections.md).
Every [Hurewicz](../properties/hurewicz.md)
[ω-Lindelöf](../properties/omega-lindelof.md) space is
[Hurewicz in all finite powers](../properties/omega-hurewicz.md).

## Proof

Take a sequence of $\omega$-covers of $X$. Pass to a countable
$\omega$-subcover in each round. Partition $\mathbb N$ into
infinite sets $D_n$ and use the indices in $D_n$ to list the
members of the $n$th subcover, allowing repetitions. This gives
a single sequence $(V_i)_{i\in\mathbb N}$ of open sets.

As in the [proof for groupable subcovers](laver-hurewicz-groupable.md),
the family of sets $a(x)=\{i:x\in V_i\}$ satisfies the bound
hypothesis. Each finite intersection meets every $D_n$ since the
corresponding finite set of points lies in one member of the $n$th
subcover. Choose $d$ by selection for finite intersections and
in round $n$ select the $V_i$ with $i\in D_n$ and $i<d(n)$.

For each finite $F\subseteq X$, almost every round has a selected
member containing $F$. In particular $X$ is
[ω-Menger](../properties/omega-menger.md). Together with
[groupable ω-subcovers](laver-hurewicz-groupable.md), this gives
[the Hurewicz property in all finite powers](groupable-omega-menger-implies-omega-hurewicz.md).
$\blacksquare$
