---
name: The Smyth powerdomain of a Hausdorff space is coherent
kind: transfer
operator: smyth-powerdomain
clauses:
  - ['~arg1.t2', result.coherent]
status: lean
lean: TopologyByExample.SmythPowerdomain.coherentSpace_of_t2
---
## Statement

If $X$ is Hausdorff, then its [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal{Q}(X)$ is coherent.

## Proof

Let $A, B \subseteq \mathcal{Q}(X)$ be compact saturated sets and let $\mathcal{U}$ be an ultrafilter on $\mathcal{Q}(X)$ containing $A \cap B$. The union $\bigcup_{M \in A} M$ is compact in $X$. Define $K \subseteq X$ to be the set of points $x$ every open neighbourhood of which meets $M$ for $\mathcal{U}$-almost all $M$. Hausdorff separation shows $K$ is closed in $\bigcup_{M \in A} M$, hence compact, and ultrafilter convergence on $\bigcup_{M \in A} M$ shows that every open set $U \supseteq K$ satisfies $\Box U \in \mathcal{U}$; in particular $K$ is nonempty. Since $A$ and $B$ are compact, $\mathcal{U}$ converges to some $L_A \in A$ and $L_B \in B$; Hausdorff separation yields $K \subseteq L_A$ and $K \subseteq L_B$, so saturation gives $K \in A \cap B$ with $\mathcal{U} \to K$.
