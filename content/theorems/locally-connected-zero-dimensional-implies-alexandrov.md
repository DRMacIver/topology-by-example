---
name: Locally connected, zero-dimensional spaces are Alexandrov
kind: implication
hypotheses: [locally-connected, zero-dimensional]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[zero-dimensional](../properties/zero-dimensional.md) space is
[Alexandrov](../properties/alexandrov.md).

## Proof

Let $X$ be locally connected and zero-dimensional, and let $\mathcal{S}$ be a
family of open subsets of $X$. We show that $\bigcap \mathcal{S}$ is open by
showing that for every $x \in \bigcap \mathcal{S}$, the connected component $C$
of $x$ in $X$ is an open neighbourhood of $x$ contained in
$\bigcap \mathcal{S}$.

Because $X$ is [locally connected](../properties/locally-connected.md), the
component $C$ is open in $X$. Let $U \in \mathcal{S}$. Since $X$ is
zero-dimensional and $x \in U$, there is a clopen set $V$ with
$x \in V \subseteq U$. The connected set $C$ meets $V$ at $x$, so
$C \subseteq V \subseteq U$ by the theorem that
[a preconnected set meeting a clopen set lies in it](preconnected-subset-clopen.md).
As $U \in \mathcal{S}$ was arbitrary, $C \subseteq \bigcap \mathcal{S}$, and
hence $\bigcap \mathcal{S}$ is open. $\blacksquare$
