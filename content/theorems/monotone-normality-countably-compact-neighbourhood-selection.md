---
name: 'Selection from countably compact neighbourhoods in strongly KC monotonically normal spaces'
kind: general
concerns:
  properties: [monotonically-normal, strongly-kc, countably-compact, strictly-frechet-urysohn, alpha-1]
status: lean
lean: TopologyByExample.MonotoneContraction.selection
---
## Statement

Suppose there is a continuous injection $e:Y\to X$ into a
[monotonically normal](../properties/monotonically-normal.md)
[strongly KC](../properties/strongly-kc.md) space. If each point of
$Y$ has a [countably compact](../properties/countably-compact.md)
neighbourhood, then $Y$ is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
and has [property $\alpha_1$](../properties/alpha-1.md).

## Proof

The space $Y$ is strongly KC. Indeed, a countably compact subset is the
preimage of its image, which is closed in $X$. The restriction of $e$
to any countably compact subspace is a closed embedding by the same
argument applied to relatively closed subsets.

Fix $p\in Y$ and a countably compact neighbourhood $K$ of $p$. The
subspace $K$ is itself strongly KC, so it has
[countable tightness](countably-compact-strongly-kc-implies-countable-tightness.md).
Since $K$ is a neighbourhood of $p$, whenever $p\in\overline A$ we
have $p$ in the closure in $K$ of $A\cap K$. Hence $Y$ has countable
tightness at $p$.

For each countable $S\subseteq Y$, put
$$
C=\overline{\{p\}\cup(S\cap K)}.
$$
This is a closed subset of $K$ and hence is countably compact. It is
separable and is homeomorphic to a subspace of $X$, so it is
monotonically normal and satisfies the countable chain condition.
Consequently $C$ has
[$G_\delta$ points](monotonically-normal-locally-ccc-imply-gdelta-points.md)
and is [first countable](countably-compact-regular-gdelta-points-implies-first-countable.md).
Since $C$ contains $S\cap K$, there are decreasing neighbourhoods
$U_n$ of $p$ in $Y$ whose traces on $S$ form a base for the traces of
all neighbourhoods of $p$. Take a decreasing local base in $C$, lift
its members to neighbourhoods in $Y$, then take successive finite
intersections with $K$.

Given sets $A_n$ with $p\in\overline{A_n}$ for each $n$, take countable
$B_n\subseteq A_n$ with $p\in\overline{B_n}$. Use the trace base for
$S=\bigcup_n B_n$ and pick $b_n\in B_n\cap U_n$. Then $b_n\to p$.

Finally, given countably infinite sets $S_n$ converging to $p$, use
the trace base for $S=\bigcup_n S_n$ and set
$$
A=\bigcup_n(S_n\cap U_n).
$$
This omits only finitely many points of each $S_n$, so it is countably
infinite. Every neighbourhood of $p$ contains $U_k\cap S$ for some
$k$. Only the finitely many sets $S_n$ with $n<k$ can contribute points
outside it, and each contributes just finitely many. Thus $A$ converges
to $p$. $\blacksquare$
