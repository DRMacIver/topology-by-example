---
name: 'Free fundamental groups of $T_{1/2}$ spaces without nontrivial convergent sequences'
kind: general
concerns:
  properties: [t-half, has-nontrivial-convergent-sequence, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.THalfSpace.free_fundamentalGroup_of_no_sequence
---
## Statement

If $X$ is [$T_{1/2}$](../properties/t-half.md) and has no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $\pi_1(X,x)$ is free for every $x\in X$.

## Proof

Order $X$ by [specialisation](../glossary/specialisation-preorder.md),
so $a\leq b$ means $a\in\overline{\{b\}}$. If $\{a\}$ is open, then
$a\leq b$ forces $b=a$. If $\{a\}$ is closed, then $b\leq a$ forces
$b=a$. Thus the order is antisymmetric and every chain has at most two
elements.

Give the same set the topology of all upper sets for this order.
Every original open set is upper, so convergence in the upper set
topology implies convergence to the same point in the original topology.

Conversely, suppose $x_n\to x$ in the original topology. The set
$K=\{x\}\cup\{x_n:n\in\mathbb N\}$ is finite, since otherwise one could
choose a subsequence with pairwise distinct terms. The original topology
on $K$ is [Alexandrov](finite-implies-alexandrov.md), so every point
has a least open neighbourhood. This neighbourhood is its principal
upper set in $K$, since specialisation in a subspace is the restriction
of specialisation in $X$. Thus $x\leq x_n$ for all sufficiently large $n$.
It follows that $x_n\to x$ in the upper set topology as well.

The identity therefore [induces isomorphisms on fundamental groups](sequential-equivalence-homotopy-groups.md).
In the upper set topology these groups are
[free](upper-set-height-one-free-fundamental-groups.md). $\blacksquare$
