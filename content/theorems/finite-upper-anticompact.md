---
name: Compact subsets of the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.anticompact, result.anticompact]
status: lean
lean: TopologyByExample.FiniteUpper.anticompactSpace
lean_proof: 'fun h ↦ by let := h; exact inferInstance'
---
## Statement

If all [compact subsets of $X$ are finite](../properties/anticompact.md), then all compact subsets of the [finite upper hyperspace](../operators/finite-upper.md) $H(X)$ are finite.

## Proof

Let $\mathcal K\subseteq H(X)$ be compact, and let $K\subseteq X$ be the union of its members. We show that $K$ is compact. Let $\mathcal U$ be a family of open subsets of $X$ that covers $K$. Each $A\in\mathcal K$ is a finite subset of $K$, so it is contained in the union of a finite subfamily of $\mathcal U$. Hence the sets $\Box\bigl(\bigcup\mathcal F\bigr)$ with $\mathcal F\subseteq\mathcal U$ finite cover $\mathcal K$. Finitely many of them cover $\mathcal K$. The union of the corresponding finite families $\mathcal F$ is a finite subfamily of $\mathcal U$ that covers $K$.

So $K$ is finite. As the members of $\mathcal K$ are subsets of $K$, the set $\mathcal K$ is finite. $\blacksquare$
