---
name: 'Groupwise density and full transversals under common refinements'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1-5, alpha-1]
status: lean
lean: TopologyByExample.Alpha.JointConvergence.unrestrictedFullAt_of_groupwise
---
## Statement

Let $\tau$ and $\tau_i$ for $i\in I$ be topologies on $X$.
Fix $x\in X$. Suppose a set converges to $x$ in $\tau$ exactly
when it converges to $x$ in every $\tau_i$.

Assume $|I|<\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md), and
that fewer than $\mathfrak g$ indices $i$ have $\tau_i$ failing
[cofinite capture on every row](transversal-all-rows.md) at $x$.
Here $\mathfrak g$ is the
[groupwise density number](transversal-groupwise-ideals.md).

If the [unrestricted full dichotomy](transversal-overlap.md)
holds at $x$ in every $\tau_i$, it holds there in $\tau$.

## Proof

Take countably infinite rows $S_n$ converging to $x$ in $\tau$.
They may overlap or repeat. Suppose that for each thinning there
is a set converging to $x$ in $\tau$ and meeting every thinned row.
The rows and all these witnesses converge in every $\tau_i$.

*Groupwise density in one topology.* Fix $i$. Take pairwise
disjoint nonempty finite sets $F_k$ of row indices. The sets
$$
 U_k=\bigcup_{n\in F_k}S_n
$$
are countably infinite and converge to $x$ in $\tau_i$.
By the [grouping lemma](transversal-full-blocks.md), each thinning
of these new rows still admits a converging set meeting every row.
The unrestricted dichotomy in $\tau_i$ supplies a single converging
set containing almost all of $U_k$ for infinitely many $k$.
For every such $k$ it contains almost all of each $S_n$ with
$n\in F_k$.

Thus the [cofinite row ideal](alpha-triple-tails.md) in $\tau_i$
has a member containing infinitely many whole blocks. The
[finite block criterion](nonmeagre-hereditary-blocks.md) and
[the characterisation by groupwise density](transversal-groupwise-ideals.md)
show that its infinite members are groupwise dense.

*Combining the topologies.* Wherever cofinite capture on every
row holds, the ideal contains $\mathbb N$. Hence fewer than
$\mathfrak g$ of these ideals are proper. The
[common capture theorem](transversal-groupwise-capture.md) gives
one set converging in $\tau$ and containing almost all of
infinitely many rows. $\blacksquare$

## Disjoint rows

Under the same bounds the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
also passes from the $\tau_i$ to $\tau$. Start with disjoint rows.
The unions over the disjoint index blocks are then disjoint, so the
ordinary dichotomy suffices throughout the proof. $\blacksquare$

## Without the thinning hypothesis

Suppose $|I|<\mathfrak b$, every $\tau_i$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) at $x$, and fewer
than $\mathfrak g$ indices $i$ have $\tau_i$ failing [$\alpha_1$](../properties/alpha-1.md)
there. Then $\tau$ has $\alpha_{1.5}$ at $x$.

Indeed, start with any disjoint array in $\tau$. Applying
$\alpha_{1.5}$ to the unions over disjoint blocks gives groupwise
density as above. At each index with $\alpha_1$ the ideal is the
whole power set. Common capture gives a witness in $\tau$.
Intersect it with the union of the rows to obtain a countably
infinite witness in that union. $\blacksquare$
