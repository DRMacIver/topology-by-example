---
name: The remainder of every Hausdorff compactification
order: 6
status: lean
when: [captures]
lean: TopologyByExample.TwoSidedGap.Data.cardinality_remainder
---
## Statement

If the layers capture every infinite subset of $\mathbb N$, then for every
dense embedding $f:X\to Y$ in a compact Hausdorff space $Y$ the remainder
$Y\setminus f(X)$ consists of one point.

## Proof

Identify $X$ with its image. It is [not Lindelöf](../values/not-lindelof.md),
so the remainder is nonempty.

*Bounded closed sets.* If a closed $F\subseteq X$ has bounded indices on
both sides, remove $K_s(\alpha_s)$ for a bound $\alpha_s$ on each side.
The remaining closed set consists of isolated points, possibly including
the two bottom points. It is finite by
[countable compactness](capture.md). Hence $F$ is a closed subset of the
union of two [compact pieces](patches.md) and a finite set. It is compact.

*Neighbourhoods at infinity.* Take a remainder point $p$ and an open
neighbourhood $U$ of $p$ in $Y$. Choose a closed neighbourhood $W$ of $p$
contained in $U$. Its trace on $X$ cannot be compact, since by density $p$
belongs to the closure of that trace in $Y$. Hence the trace is unbounded
on some side $s$. On this side the indices in $W$ and those outside $U$
form disjoint closed subsets of $\omega_1$. They cannot both be unbounded.
Otherwise [they would interleave below a common limit](../../../spaces/omega-one/results/interleaving-unbounded-sets.md)
belonging to both. Thus $U$ contains a whole tail of side $s$.

Two distinct remainder points would have disjoint open neighbourhoods.
Their tails cannot be on the same side, since they would overlap, or on
opposite sides, by [inseparability of opposite tails](tails.md).
$\blacksquare$
