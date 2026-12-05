---
name: Locally connected zero-dimensional spaces are paracompact
kind: implication
hypotheses: [locally-connected, zero-dimensional]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
---
## Statement

Every [locally connected](../properties/locally-connected.md) [zero-dimensional](../properties/zero-dimensional.md) space is [paracompact](../properties/paracompact.md).

## Proof

Let $X$ be locally connected and zero-dimensional, and let $\mathcal{U}$ be an open cover of $X$. Let $\mathcal{V} = \{C(x) : x \in X\}$ be the family of connected components of $X$.

Because $X$ is locally connected, every connected component $C(x)$ is open in $X$. The family $\mathcal{V}$ covers $X$ because $x \in C(x)$ for each $x \in X$. It is locally finite: for any $x \in X$, the open neighbourhood $C(x)$ meets only the member $C(x)$ of $\mathcal{V}$, as distinct connected components are disjoint.

Finally, $\mathcal{V}$ refines $\mathcal{U}$. Given $x \in X$, choose $U \in \mathcal{U}$ with $x \in U$. Since $X$ is zero-dimensional, there is a clopen set $W \subseteq X$ with $x \in W \subseteq U$. The connected set $C(x)$ meets $W$ at $x$ and is covered by the disjoint open sets $W$ and $X \setminus W$, so $C(x) \subseteq W \subseteq U$. Thus $\mathcal{V}$ is a locally finite open refinement of $\mathcal{U}$, and $X$ is paracompact. $\blacksquare$
