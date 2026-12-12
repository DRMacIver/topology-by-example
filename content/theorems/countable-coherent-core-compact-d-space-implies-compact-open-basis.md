---
name: Countable coherent core-compact d-spaces have a basis of compact open sets
kind: implication
hypotheses: [countable, coherent, core-compact, d-space]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.CountableCoherentCore.prespectralSpace_of_dSpace
---
## Statement

Every [countable](../properties/countable.md) [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md) [$d$-space](../properties/d-space.md)
has a [basis of compact open sets](../properties/compact-open-basis.md).

## Proof

Take $x$ in an open set $U$ and enumerate the space as $(x_n)_{n\geq 0}$, allowing repetitions. Start with $U_0=U$ and choose an open neighbourhood $V_0$ of $x$ with $V_0\ll U_0$.

We construct open sets $V_n\ll U_n$ with $V_n\subseteq V_{n+1}$ and $U_{n+1}\ll U_n$. At stage $n$, use [interpolation](countable-coherent-core-compact-d-space-implies-locally-compact.md) to choose an open set $B$ with $V_n\ll B\ll U_n$.

* If $x_n\notin B$, take $V_{n+1}=V_n$ and $U_{n+1}=B$.
* If $x_n\in B$, take $V_{n+1}=B$ and interpolate again to choose an open $U_{n+1}$ with $B\ll U_{n+1}\ll U_n$.

The nesting gives $\bigcup_n V_n\subseteq\bigcap_n U_n$. Conversely, each $x_n$ that belongs to $U_{n+1}$ belongs to $V_{n+1}$ by construction. Thus
$$
K=\bigcup_n V_n=\bigcap_n U_n
$$
is an open neighbourhood of $x$ inside $U$.

For every $n$ we have $K\subseteq U_{n+1}\ll U_n$, hence $K\ll U_n$. The [directed cluster argument for local compactness](countable-coherent-core-compact-d-space-implies-locally-compact.md) now applies to the family $\{U_n:n\geq 0\}$. Indeed, if $K$ were noncompact, a sequence in $K$ without a cluster point there could be thinned so that every cluster point was a limit. Its cluster set would meet each $U_n$ since $K\ll U_n$. Coherence would make the cluster set directed, and the $d$-space property would give it a greatest element. That element would lie in every $U_n$, contradicting the absence of cluster points in $K$. $\blacksquare$
