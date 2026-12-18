---
name: A two-pole extension is Alexandrov iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.TwoPoleExtension.alexandrovDiscrete_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[Alexandrov](../properties/alexandrov.md) if and only if $X$ is Alexandrov.

## Proof

*If $X$ is Alexandrov.* Let $\mathcal{U}$ be a family of open sets of $S(X)$. Its
intersection meets $X$ in $\bigcap_{U \in \mathcal{U}} (U \cap X)$, which is open in $X$.
If a pole belongs to $\bigcap \mathcal{U}$, it belongs to every $U \in \mathcal{U}$, so
every $U$ contains $X$ and hence so does $\bigcap \mathcal{U}$. Thus $\bigcap \mathcal{U}$
is open in $S(X)$.

*If $S(X)$ is Alexandrov.* Because [$X$ is an open subspace of $S(X)$](two-pole-extension-open-embedding.md),
any intersection of open sets of $X$ is also an intersection of open sets of $S(X)$, hence
open in $S(X)$ and in $X$. $\blacksquare$
