---
name: Maximal codense ideals exist and contain the nowhere dense sets
kind: general
status: lean
lean: TopologyByExample.maximalCodenseIdeals
---
## Statement

Let $X$ be a space. Every codense ideal on $X$ is contained in a [maximal codense ideal](../glossary/maximal-codense-ideal.md). If $\mathcal M$ is a maximal codense ideal on $X$, then every nowhere dense subset of $X$ is a member of $\mathcal M$.

## Proof

The union of a nonempty chain of codense ideals is a codense ideal. So the first statement follows from Zorn's lemma.

Let $\mathcal M$ be a maximal codense ideal and let $N$ be nowhere dense. If $N\notin\mathcal M$, then there are $E\in\mathcal M$ and a nonempty open set $U$ with $U\subseteq E\cup N$. The set $U\setminus\overline N$ is open, and it is not empty since $\overline N$ has empty interior. But it is contained in $E$, which contradicts the codensity of $\mathcal M$. $\blacksquare$
