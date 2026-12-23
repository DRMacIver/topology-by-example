---
name: 'Selectivity characterised by a category test on Borel families'
kind: general
concerns:
  spaces: [cantor-set, stone-cech-remainder]
status: lean
lean: TopologyByExample.IdealForcing.categoryTest_iff_selective
---
## Statement

Let $U$ be a free [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ and identify $2^{\mathbb N}$ with the power set of
$\mathbb N$. Then $U$ is [selective](selective-ultrafilter-finite-partitions.md)
if and only if the following holds.

For each [nonmeagre](../glossary/meagre-and-nowhere-dense.md) Borel
$B\subseteq 2^{\mathbb N}$ and Borel map $f\colon 2^{\mathbb N}\to 2^{\mathbb N}$
such that $f(x)\in U$ throughout $B$, there is an $A\in U$ for which
$$
\{x\in B:A\setminus f(x)\text{ is finite}\}
$$
is nonmeagre.

## Proof

*From selectivity.* If $U$ is selective, a [common pseudointersection](selective-borel-families.md)
works throughout $B$.

*To selectivity.* If $U$ is nonselective, choose $b\colon\mathbb N\to\mathbb N$
which is neither constant nor injective on any member of $U$. For
$x\in 2^{\mathbb N}$ delete from each fibre of $b$ the first $n$ in
that fibre with $x(n)=1$, if one exists. Let $f(x)$ be the set of
remaining integers. Membership of $n$ depends only on the bits through
$n$, so $f$ is continuous. The deleted set is a set of injectivity
for $b$ and cannot be in $U$, whence $f(x)\in U$.

Fix $A\in U$. It meets infinitely many fibres, since otherwise one
fibre would belong to $U$. For each $k$ the set of $x$ deleting some
$n\in A$ above $k$ is open and dense. Indeed, given a basic cylinder,
choose such an $n$ in a fibre missing all its prescribed coordinates.
Prescribe zeros at the earlier positions of this fibre and a one at $n$.
Thus $A\setminus f(x)$ is infinite on a comeagre set. Taking
$B=2^{\mathbb N}$, which is nonmeagre by the
[Baire category theorem](completely-metrizable-implies-baire.md),
disproves the test. $\blacksquare$
