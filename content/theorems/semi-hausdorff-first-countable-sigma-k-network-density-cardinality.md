---
name: A cardinality bound for semi-Hausdorff first countable spaces with a σ-locally finite $k$-network
kind: implication
hypotheses: [semi-hausdorff, first-countable, sigma-locally-finite-k-network, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.cardinality_of_semiHausdorff
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md)
[first countable](../properties/first-countable.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
and [density at most $\mathfrak c$](../properties/density-at-most-c.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Take the interiors of the closures of finite unions of somewhere
dense network members. As in the [weight bound](semiregular-first-countable-sigma-k-network-density-weight.md),
there are at most $\mathfrak c$ such sets. For every point $x$ and
every open neighbourhood $U$ of $x$, one of these sets contains $x$
and lies in $\operatorname{int}\overline U$. This part of the argument
uses no semiregularity.

For each $x$ choose a countable open neighbourhood base $(U_n(x))$
and corresponding sets $R_n(x)$ with
$$
x\in R_n(x)\subseteq\operatorname{int}\overline{U_n(x)}.
$$
If $y\ne x$, take a regular open set $V$ containing $x$ and missing
$y$. Some $U_n(x)$ lies in $V$, so $R_n(x)$ lies in
$\operatorname{int}\overline V=V$ and misses $y$. Hence the sequence
$(R_n(x))$ determines $x$. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ such sequences. $\blacksquare$
