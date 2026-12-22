---
name: Compact coherence of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: k1-space
status: lean
lean: TopologyByExample.PrivateExtension.compactlyCoherentSpace_iff
---
## Statement

The topology of the [private extension](../operators/private-extension.md) $P(X)$ is [determined by its compact subsets](../properties/k1-space.md) if and only if the topology of $X$
is.

## Proof

Let $\pi:P(X)\to X$ be the projection.

Suppose $P(X)$ has the property and $A\subseteq X$ meets every compact set in a relatively open set. If
$K\subseteq P(X)$ is compact, then $A\cap\pi(K)$ is open in $\pi(K)$, so $\pi^{-1}(A)\cap K$ is open in $K$. Hence
$\pi^{-1}(A)$ is open, and so is its trace $A$ on $X$.

Conversely, suppose $X$ has the property and $A\subseteq P(X)$ meets every compact set in a relatively open set. If
$K\subseteq X$ is compact, so is $\pi^{-1}(K)$, since an open set containing a point of $X$ contains its leaves. So
$A\cap K$ is open in $K$ for every such $K$, and $A\cap X$ is open in $X$. Let $x\in A\cap X$. The set
$A\cap\pi^{-1}(x)$ is the trace on $\pi^{-1}(x)$ of an open set containing $x$, which contains both leaves of $x$. So
$\pi^{-1}(A\cap X)\subseteq A$, and $A$ is open. $\blacksquare$
