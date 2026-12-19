---
name: Closed partitions of connected locally connected pseudonormal T₀ spaces with closed compact neighbourhoods
kind: implication
hypotheses: [t0, pseudonormal, locally-relatively-compact, connected, locally-connected]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.ClosedPointRetraction.sigma_of_t0_pseudonormal
---
## Statement

Every [connected](../properties/connected.md)
[locally connected](../properties/locally-connected.md)
[pseudonormal](../properties/pseudonormal.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
[$T_0$](../properties/t0.md) space
is [σ-connected](../properties/sigma-connected.md).

## Proof

Let $Y$ be the subspace of closed points. Every point $x$ specialises to a closed point $r(x)$. The closure of $\{x\}$
is a closed subset of a compact neighbourhood closure, hence compact.
By Zorn's lemma it contains a minimal nonempty closed set, necessarily
a singleton by $T_0$.

Given a closed point $p$ in an open set $U$, pseudonormality
separates $\{p\}$ from $X\setminus U$. Thus some open neighbourhood
$V$ of $p$ has closure inside $U$.
This makes $Y$ Hausdorff and $r:X\to Y$ continuous. Indeed, when
$r(x)=p$ we have $x\in V$, and for every $z\in V$ we have
$r(z)\in\overline V\subseteq U$. The map fixes $Y$, so it is a retraction.

The quotient $Y$ is connected and locally connected. At a closed
point, the image of a compact neighbourhood is a compact neighbourhood
in $Y$, since $r$ fixes $Y$. Hence
[$Y$ is σ-connected](weakly-locally-compact-connected-locally-connected-t2-implies-sigma-connected.md).
In a countable partition of $X$ into closed sets each $x$ belongs to
the same part as $r(x)$. Restricting the partition to $Y$ therefore
shows that only one part can be nonempty. $\blacksquare$
