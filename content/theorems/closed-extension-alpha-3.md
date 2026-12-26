---
name: 'Property $\alpha_3$ in a closed extension'
kind: transfer
operator: closed-extension
rule: iff-all
property: alpha-3
status: lean
lean: TopologyByExample.Alpha.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$
has [property $\alpha_3$](../properties/alpha-3.md) if and only if $X$ does.

## Proof

*From $X$ to $X^+$.* Let $S_n$ be countably infinite sets converging
to $x$ in $X^+$. Since the added point $p$ is isolated, $x\in X$.
The sets $T_n=S_n\cap X$ remain countably infinite. Each converges
to $x$ in $X$, because $U\cup\{p\}$ is open in $X^+$ for each open
neighbourhood $U$ of $x$ in $X$.

Apply $\alpha_3$ in $X$ to the sets $T_n$. The resulting countably
infinite set still converges to $x$ in $X^+$. It lies in $\bigcup_n S_n$
and has infinite intersection with $S_n$ for infinitely many indices $n$.

*From $X^+$ to $X$.* Property $\alpha_3$
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
