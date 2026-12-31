---
name: 'Completely normal $\sigma$-discrete $T_1$ $k_1$-spaces of countable tightness are sequential'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, countable-tightness, k1-space]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_compactlyCoherent_discrete
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md) that is
[compactly coherent](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed and $K$ compact. For
$x\in\overline{A\cap K}$ take a countable $C\subseteq A\cap K$
with $x\in\overline C$. Every open cover of $X$ has a finite
subfamily covering $K$, hence covering $C$. Thus
[a sequence from $C$](sigma-discrete-relative-closure.md) converges
to $x$. Sequential closedness gives $x\in A$ and the Hausdorff
property makes $K$ closed, so $x\in A\cap K$. In particular $A\cap K$
is closed in $K$. Compact coherence gives that $A$ is closed.
$\blacksquare$

The countable tightness assumption is automatic. A Hausdorff space
is [KC](t2-implies-kc.md), and a $\sigma$-discrete KC space is
[strongly KC](sigma-discrete-kc-space-imply-strongly-kc.md).
Compact coherence then gives
[countable tightness](k1-space-strongly-kc-implies-countable-tightness.md).
