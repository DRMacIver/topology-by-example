---
name: Local contractibility of the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [result.locally-contractible]
status: lean
lean: TopologyByExample.FiniteUpper.localContractible
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) $H(X)$ is [locally contractible](../properties/locally-contractible.md).

## Proof

We show that the nonempty basic open sets $\Box U$ are contractible. Fix a point $e\in U$. The map $r:\Box U\to\Box U$, $r(A)=A\cup\{e\}$, is continuous, since for each open set $V\subseteq X$ the preimage of $\Box V$ is $\Box U\cap\Box V$ if $e\in V$, and empty otherwise.

Define $h:\Box U\times[0,1]\to\Box U$ by
$$
h(A,t)=\begin{cases}A&t<1/2,\\ r(A)&t=1/2,\\ \{e\}&t>1/2.\end{cases}
$$
This map is continuous at all points $(A,t)$ with $t\ne1/2$. Let $W\subseteq\Box U$ be an open neighbourhood of $h(A,1/2)=r(A)$. The set $r^{-1}(W)$ is an open neighbourhood of $A$. For $A'\in r^{-1}(W)$ the set $W$ contains $r(A')$, and with it all nonempty subsets of $r(A')$, in particular $A'$ and $\{e\}$. So $h$ maps $r^{-1}(W)\times[0,1]$ into $W$. Hence $h$ is continuous. So the identity of $\Box U$ is homotopic to a constant map. $\blacksquare$
