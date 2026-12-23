---
name: 'A common pseudointersection for a Borel family in a selective ultrafilter'
kind: general
concerns:
  spaces: [cantor-set, stone-cech-remainder]
status: lean
lean: TopologyByExample.IdealForcing.uniform_pseudointersection
---
## Statement

Let $U$ be a free [selective ultrafilter](selective-ultrafilter-finite-partitions.md)
on $\mathbb N$. Identify subsets of $\mathbb N$ with their characteristic
functions in $C=2^{\mathbb N}$. Let $B\subseteq C$ be Borel and
$f\colon C\to C$ Borel with $f(x)\in U$ for every $x\in B$.
There exists $A\in U$ such that $A\setminus f(x)$ is finite for
every $x\in B$.

## Proof

Consider the family of infinite sets
$$
\mathcal D=\{Y\in[\mathbb N]^\omega:
             \exists x\in B,\ Y\cap f(x)=\varnothing\}.
$$
The space of infinite subsets is a $G_\delta$ subspace of $C$, hence
[completely metrizable](g-delta-completely-metrizable.md) and second
countable, so Polish. The disjointness condition is a countable intersection
of Borel conditions, one per coordinate. Thus $\mathcal D$ is
[analytic](../glossary/analytic-and-projective-sets.md) by projection.
By [Mathias's analytic partition theorem](mathias-analytic-partition.md)
there is an $A\in U$ with every infinite subset in $\mathcal D$ or
none. The first alternative would give $A\in\mathcal D$, impossible
since two members of $U$ intersect. In the second, any infinite
$A\setminus f(x)$ for $x\in B$ would itself be in $\mathcal D$.
Hence all these differences are finite. $\blacksquare$
