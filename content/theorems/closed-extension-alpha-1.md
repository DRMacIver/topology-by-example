---
name: 'Property $\alpha_1$ in a closed extension'
kind: transfer
operator: closed-extension
rule: iff-all
property: alpha-1
status: lean
lean: TopologyByExample.Alpha.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$
has [property $\alpha_1$](../properties/alpha-1.md) if and only if $X$ does.

## Proof

*From $X$ to $X^+$.* No infinite set converges to the new point $p$
since $\{p\}$ is open. Suppose the countably infinite sets $S_n$
converge to $x\in X$. For each open neighbourhood $U$ of $x$ in $X$,
the set $U\cup\{p\}$ is open in $X^+$. Thus $S_n\cap X$ converges to
$x$ in $X$ and is countably infinite.

Apply $\alpha_1$ in $X$ to the traces. The resulting set still
converges to $x$ in $X^+$ and contains all but finitely many points
of each $S_n$, since each trace loses at most $p$.

*From $X^+$ to $X$.* Property $\alpha_1$
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
