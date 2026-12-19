---
name: Small closed subgroups detected by powers in compact groups
kind: general
status: lean
lean: TopologyByExample.LocalGroup.exists_isolatesPowers
concerns:
  properties: [compact, t2, admits-topological-group-structure]
---
## Statement

Let $G$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) topological group. Every neighbourhood
of $1$ contains a closed subgroup $N$ with an open neighbourhood $W$
of $N$ such that
$$
N=\{x\in G:x^j\in W\text{ for every }j\ge 0\}.
$$

## Proof

For a continuous finite-dimensional unitary representation $\rho$,
take $N=\ker\rho$ and
$$
W=\{x:\|\rho(x)-I\|<1/2\}
$$
in the operator norm. Indeed, writing $A=I+D$ with $\|D\|<1/2$ gives
$$
\|A^2-I\|=\|2D+D^2\|\ge 2\|D\|-\|D\|^2\ge \tfrac32\|D\|.
$$
If all powers of $x$ lie in $W$, repeated squaring of $\rho(x)$
therefore forces $\rho(x)=I$.

The same property holds for any finite intersection of these kernels
by intersecting the corresponding open sets. For the empty intersection
take $N=W=G$. By
[separation by unitary representations](compact-group-unitary-representations-separate.md),
the complements of the kernels cover $G\setminus\{1\}$. Finitely many
cover the compact complement of the interior of the given neighbourhood,
so the intersection of their kernels lies in the neighbourhood.
$\blacksquare$
