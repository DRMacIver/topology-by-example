---
name: Relative perfectness of the surface kernel
order: 3
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.relative
---
## Statement

For $K=\ker\mu$ we have $[D',K]=K$.

## Proof

The group $D'$ is perfect. In its abelianisation the three
rotation generators have sum zero and orders dividing the
pairwise coprime integers $3,7,13$, so all three vanish.

Thus $D'/[D',K]$ is perfect too. Its map onto $A_{17}$
induced by $\mu$ has central kernel $K/[D',K]$, and the quotient
map from $D'$ lifts $\mu$. By the
[central extension calculation](central-extension.md) the
kernel is trivial. $\blacksquare$
