---
name: A σ-locally countable base on a σ-discrete space gives a σ-disjoint base
kind: implication
hypotheses: [sigma-discrete, sigma-locally-countable-base]
conclusion: sigma-disjoint-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.sigmaDisjoint
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md) has a
[σ-disjoint base](../properties/sigma-disjoint-base.md).

## Proof

Let $(D_i)$ be a countable cover by discrete subspaces. Write
the given base as a countable union of locally countable
families $\mathcal B_j$. It is point-countable, so each point
$x$ has a countable local base $(U_k(x))$. Assign to $x$ an
index $i$ with $x\in D_i$.

For each $x$ and $k$, choose a basic neighbourhood
$V_k(x)\subseteq U_k(x)$ meeting $D_i$ only at $x$. Choose
$j$ with $V_k(x)\in\mathcal B_j$, then shrink $V_k(x)$ to an
open neighbourhood $W_k(x)$ meeting only countably many members
of $\mathcal B_j$. The sets $W_k(x)$ still form a base.

Group them by the triple $(i,j,k)$. Within a group the sets
$V_k(x)$ for different centres are distinct, since each
isolates its centre in $D_i$. Thus each $W_k(x)$ meets only
countably many members of the group.

Each component of the intersection graph of a group is now
countable. Starting at one vertex, only countably many vertices
can be reached in any given finite number of steps. Number the
vertices of each component injectively with natural numbers.
Within each group, sets with the same number are pairwise
disjoint. $\blacksquare$
