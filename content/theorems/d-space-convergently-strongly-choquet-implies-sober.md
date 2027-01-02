---
name: Convergently strongly Choquet $d$-spaces are sober
kind: implication
hypotheses: [d-space, convergently-strongly-choquet]
conclusion: sober
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.sober
---
## Statement

Every [convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
[$d$-space](../properties/d-space.md) is [sober](../properties/sober.md).

## Proof

Let $F$ be an irreducible closed set. The points of $F$ of countable
character in the ambient space form a
[dense directed subset](convergent-choquet-directed-dense-set.md) $D$.
By the [$d$-space property](../properties/d-space.md), $D$ has a
supremum $z$ in $\overline D=F$. As $z$ is an upper bound,
$D\subseteq\overline{\{z\}}$, so $F=\overline{\{z\}}$. The
$T_0$ axiom gives uniqueness. $\blacksquare$
