---
name: A disjoint sum is developable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: developable
status: lean
lean: TopologyByExample.SatX2.developable_sum_iff
---
## Statement

$X \sqcup Y$ is [developable](../properties/developable.md) if and only if $X$ and $Y$ are both developable.

## Proof

*If $X$ and $Y$ are developable.* Take a development $(\mathcal{G}_n)$ of $X$ and a development $(\mathcal{H}_n)$ of $Y$. Then the covers $\mathcal{G}_n \cup \mathcal{H}_n$ of $X \sqcup Y$ by open sets form a development: the star of a point of $X$ in $\mathcal{G}_n \cup \mathcal{H}_n$ is its star in $\mathcal{G}_n$, since members of $\mathcal{H}_n$ lie in $Y$, and similarly for points of $Y$. Neighbourhoods of a point of a summand in the sum are those of the summand, so the stars shrink into every neighbourhood.

*If $X \sqcup Y$ is developable.* Developability passes to subspaces, and $X$ and $Y$ are subspaces of $X \sqcup Y$. $\blacksquare$
