---
name: Diagonal selection for open finite-subset covers
status: lean
lean: TopologyByExample.GenericLuzinSpace.selection
---
## Statement

Let $(U_{n,k})_{n,k\in\mathbb N}$ be open subsets of $\mathbb R$ such that,
for every $n$, every finite subset of $H$ lies in some $U_{n,k}$.
There is a function $k:\mathbb N\to\mathbb N$ such that every finite
subset of $H$ lies in some $U_{n,k(n)}$.

## Proof

The input sequence occurs at a stage $\alpha$ of the enumeration. Since
it covers every finite subset of $H$, it does so for $H_\alpha$. The
selection made at that stage is therefore a genuine selection from the
input families. The [construction](construction.md) preserves its
finite-subset covering property through every subsequent stage.
Every finite subset of $H$ lies in some stage, so the selected family
has the required property on $H$. $\blacksquare$
