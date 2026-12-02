---
name: Compact families of infinite supports have bounded enumerations
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_bound_of_compact_disjoint_finiteSupport
references:
- source: tsaban-2017-selection
  locator: Lemma 1.3 and the concentration arguments of §§1–2
---
## Statement

Identify a subset of $\mathbb N$ with its characteristic function in Cantor space $2^{\mathbb N}$.
Let $Q=[\mathbb N]^{<\omega}$ be the family of finite subsets.
If $K\subseteq2^{\mathbb N}$ is compact and $K\cap Q=\varnothing$, there is $g:\mathbb N\to\mathbb N$ such that the increasing enumeration $a$ of every member of $K$ satisfies
$$a(n)\leq g(n)\qquad(n\in\mathbb N).$$

## Proof

For fixed $n$, the increasing $n$th-element function is continuous on the space of infinite subsets of $\mathbb N$.
Its value at $A$ is determined by the characteristic function up to and including that element.
Since every member of $K$ is infinite, its image on $K$ is a compact subset of the discrete space $\mathbb N$, and hence finite.
Choose $g(n)$ bounding this finite image; choose $g(n)=0$ if $K$ is empty.
These bounds work simultaneously for every $n$. $\blacksquare$
