---
name: An open extension is $LC^1$ iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: lc-one
status: lean
lean: TopologyByExample.OpenExtension.lcOne_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is
[$LC^1$](../properties/lc-one.md) if and only if $X$ is $LC^1$.

## Proof

*If $X^{\triangledown}$ is $LC^1$.* Since [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md),
any neighbourhood $U$ of $x \in X$ is also a neighbourhood of $x$ in $X^{\triangledown}$.
A path-connected neighbourhood $S \subseteq U$ of $x$ in $X^{\triangledown}$ whose
inclusion into $U$ kills $\pi_1$ lies entirely inside $X$ and witnesses the $LC^1$
condition for $x$ in $X$.

*If $X$ is $LC^1$.* For $x \in X$ and a neighbourhood $U$ of $x$ in $X^{\triangledown}$,
applying $LC^1$ in $X$ to $U \cap X$ gives a path-connected neighbourhood $S \subseteq U \cap X$
of $x$ that is open-subspace-embedded in $X^{\triangledown}$ and whose inclusion into
$U \cap X$ (hence into $U$) is trivial on $\pi_1$. For the adjoined point $p$, its only
neighbourhood is the whole space $X^{\triangledown}$, which is
[contractible](open-extension-contractible.md) and hence path connected and simply
connected. $\blacksquare$
