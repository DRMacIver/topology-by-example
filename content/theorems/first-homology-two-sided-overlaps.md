---
name: First homology from a well-ordered cover with two sides at each step
kind: general
concerns: {properties: [contractible, torsion-free-homology, trivial-first-homology, finitely-generated-homology]}
status: lean
lean: TopologyByExample.ChartLoops.Cover.first
---
## Statement

Suppose $X$ has a [well-ordered open cover with two sides at each step](free-groups-two-sided-overlaps.md).
If $I$ indexes the charts after the initial chart, then
$$
H_1(X;\mathbb Z)\cong\bigoplus_{i\in I}\mathbb Z.
$$

## Proof

Each chart meets the initial chart, so $X$ is path connected. Its
[fundamental group is free on $I$](free-groups-two-sided-overlaps.md).
By the [degree-one Hurewicz theorem](degree-one-hurewicz.md), first
integral homology is the abelianisation of this free group. The
abelianisation has the universal property of the free abelian group
on $I$. $\blacksquare$
