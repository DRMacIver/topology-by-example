---
name: "T\u2080, not Has a nontrivial convergent sequence implies $d$-space"
kind: implication
hypotheses: [t0, ~has-nontrivial-convergent-sequence]
conclusion: d-space
status: lean
lean: TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence
---
## Statement

Every [T₀](../properties/t0.md) space with no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is a [$d$-space](../properties/d-space.md).

## Proof

Let $X$ be a T₀ space with no nontrivial convergent sequence. Write $x \le y$ if
$x \in \overline{\{y\}}$, that is, if every open set containing $x$ contains $y$. This is a
partial order because $X$ is T₀. Let $D$ be a nonempty directed subset of $X$. We show that $D$
has a greatest element $g$. Then $g$ is the least upper bound of $D$, and
$g \in D \subseteq \overline{D}$, as the definition of a $d$-space requires.

Suppose that $D$ has no greatest element. Let $x_0 \in D$. Given $x_n \in D$, there is a
$d \in D$ with $d \not\le x_n$. Let $x_{n+1} \in D$ be an upper bound of $x_n$ and $d$. Then
$x_n \le x_{n+1}$, and $x_{n+1} \ne x_n$ because $d \le x_{n+1}$. So
$x_0 < x_1 < x_2 < \cdots$, and the sequence $(x_n)$ is injective. Every open set containing
$x_0$ contains every $x_n$, since $x_0 \le x_n$. So $(x_n)$ converges to $x_0$, a contradiction.
$\blacksquare$
