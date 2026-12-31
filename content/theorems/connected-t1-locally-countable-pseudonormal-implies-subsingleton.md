---
name: Connected T₁ locally countable pseudonormal spaces are subsingletons
kind: implication
hypotheses:
  - connected
  - t1
  - locally-countable
  - pseudonormal
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_preconnected_t1_locallyCountable_pseudonormal
---
## Statement

Every [connected](../properties/connected.md), [T₁](../properties/t1.md), [locally countable](../properties/locally-countable.md), [pseudonormal](../properties/pseudonormal.md) space is a [subsingleton](../properties/subsingleton.md).

## Proof

Suppose for a contradiction that $X$ contains two distinct points $x \ne y$. Because $X$ is locally countable, $x$ has a countable neighbourhood $s$. Set $U = \operatorname{int}(s) \setminus \{y\}$; since $X$ is T₁, $U$ is a countable open neighbourhood of $x$ not containing $y$.

By pseudonormality applied to the countable singleton $\{x\}$, closed because $X$ is $T_1$, and the disjoint closed set $X\setminus U$, there exist disjoint open sets $V$ and $W$ with $x \in V$ and $X \setminus U \subseteq W$. Then $K = \overline{V} \subseteq X \setminus W \subseteq U$, so $K$ is a closed countable subset of $X$. Being a closed subspace of a pseudonormal space, $K$ is pseudonormal; being countable, $K$ is [normal](pseudonormal-countable-implies-normal.md).

By Urysohn's lemma on $K$, there is a continuous function $g : K \to \mathbb{R}$ vanishing on $K \setminus V$ and equal to $1$ at $x$. Extending $g$ by $0$ on $X \setminus V$ yields a well-defined continuous function $f : X \to \mathbb{R}$ (by the pasting lemma on the two closed sets $K$ and $X \setminus V$ whose union is $X$). Then $f(x) = 1$, $f(y) = 0$ (since $y \notin U \supseteq K$), and the range of $f$ is contained in $g(K) \cup \{0\}$, which is countable. Since $X$ is connected, $f(X)$ is a connected countable subset of $\mathbb{R}$ (which cannot contain two distinct points, since the interval between them is uncountable) and hence a subsingleton, contradicting $f(x) = 1 \ne 0 = f(y)$. $\blacksquare$
