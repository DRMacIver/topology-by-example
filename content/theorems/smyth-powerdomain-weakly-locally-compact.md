---
name: Weak local compactness of the Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.SmythPowerdomain.weaklyLocallyCompactSpace_iff
---
## Statement

The [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal P_S(X)$
is [weakly locally compact](../properties/weakly-locally-compact.md)
if and only if $X$ is.

## Proof

Suppose every point of $X$ has a compact neighbourhood. For each
$K\in\mathcal P_S(X)$, finitely many of their interiors cover $K$.
The union $L$ of the corresponding compact neighbourhoods is compact
and contains $K$ in its interior. The box
of the saturation of $L$ is then a compact neighbourhood of $K$, as
in the [local compactness proof](smyth-powerdomain-locally-compact.md).

Conversely, if each point of $\mathcal P_S(X)$ has a compact neighbourhood,
take one at the saturation of $\{x\}$. The same proof shows that the union
of its members is a compact neighbourhood of $x$. $\blacksquare$
