---
name: 'The meagre ideal fails the unrestricted ultrafilter test'
kind: general
concerns:
  spaces: [cantor-set, stone-cech-remainder]
status: lean
lean: TopologyByExample.IdealForcing.category_not_preserves
---
## Statement

Let $U$ be any free [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. There are a nonmeagre Borel subset $B$ of
$C=2^{\mathbb N}$ and a Borel map $f\colon C\to 2^{\mathbb N}$ for
which no $A\in U$ and nonmeagre Borel $K\subseteq B$ satisfy
$$
(\forall x\in K,\ A\subseteq f(x))\quad\text{or}\quad
(\forall x\in K,\ A\cap f(x)=\varnothing).
$$
Here we allow arbitrary subsets of $\mathbb N$ as values of $f$.
In the [category test for selectivity](category-test-selectivity.md)
each $f(x)$ for $x\in B$ must itself belong to $U$.

## Proof

Take $B=C$, nonmeagre by the
[Baire category theorem](completely-metrizable-implies-baire.md),
and $f(x)=\{n:x(n)=1\}$. For any $A\in U$ and either bit $e$, the
set of $x$ with $x(n)=e$ for all $n\in A$ is closed. It has empty
interior because $A$ is infinite, so any cylinder leaves some bit
from $A$ free. Both alternatives put $K$ inside a
[nowhere dense set](../glossary/meagre-and-nowhere-dense.md), which
is impossible. $\blacksquare$
