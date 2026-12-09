---
name: Day–Kelly exponentiability theorem
kind: general
status: lean
lean: TopologyByExample.coreCompactSpace_iff_exponentiable_sierpinski
concerns:
  properties: [core-compact, locally-compact]
---
## Statement

A topological space $X$ is [core-compact](../properties/core-compact.md) if and only if the set $\mathcal{O}(X)$ of open subsets of $X$ admits a topology making the evaluation map $(U, x) \mapsto (x \in U)$ from $\mathcal{O}(X) \times X$ to the [Sierpiński space](../spaces/sierpinski-space/index.md) continuous and such that currying gives a bijection between continuous maps $Y \times X \to \mathbb{S}$ and continuous maps $Y \to \mathcal{O}(X)$ for every space $Y$.

## Proof

*If $X$ is core-compact.* Endow $\mathcal{O}(X)$ with the Scott topology of the inclusion order. For any space $Y$ and open $W \subseteq Y \times X$, the curried map $y \mapsto \{x \in X : (y, x) \in W\}$ is continuous into $\mathcal{O}(X)$: if the fibre at $y$ belongs to a Scott-open family $\mathcal{H} \subseteq \mathcal{O}(X)$, writing the fibre as a directed union of opens from $W$ yields an open rectangle $A \times B \subseteq W$ around $y$ whose fibres stay in $\mathcal{H}$. Evaluation is continuous because whenever $x \in U$, core-compactness gives an open set $V \ni x$ with $V \ll U$, so $\{W \in \mathcal{O}(X) : V \ll W\} \times V$ is a Scott-open rectangle around $(U, x)$ contained in the preimage of $\{1\}$.

*If $\mathcal{O}(X)$ carries such a topology.* Because currying is a bijection for every space $Y$, testing against directed families equipped with their Scott topology forces every open set of $\mathcal{O}(X)$ to be Scott-open in $(\mathcal{O}(X), \subseteq)$. Continuity of evaluation at $(U, x)$ with $x \in U$ yields an open neighbourhood $\mathcal{H}$ of $U$ in $\mathcal{O}(X)$ and an open neighbourhood $V$ of $x$ in $X$ such that every $W \in \mathcal{H}$ contains $V$. Because $\mathcal{H}$ is Scott-open, any open cover of $U$ (closed under finite unions) has a finite subcover belonging to $\mathcal{H}$ and hence containing $V$, giving $V \ll U$. $\blacksquare$
