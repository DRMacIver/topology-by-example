---
name: 'A cofinite space with a nonconstant path has pointed contractions'
kind: implication
hypotheses: [has-cofinite-topology, ~totally-path-disconnected]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.HasCofiniteTopology.pointedContraction
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md) that admits a [nonconstant path](../properties/totally-path-disconnected.md)
has [pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Let $X$ be such a space and let $f : [0, 1] \to X$ be a path with $a = f(0) \neq f(1) = b$. The image of $f$ is
connected and has more than one point, and a finite cofinite space is discrete, so $X$ is infinite. Hence there is
an injection $e : X \times X \to X$.

Let $p \in X$. Define $\varphi : X \times X \to X$ by

$$\varphi(x, s) = \begin{cases} x & s = a, \\ p & s \neq a \text{ and } (x = p \text{ or } s = b), \\ e(x, s) & \text{otherwise.} \end{cases}$$

We show that $\varphi$ is continuous. The closed subsets of $X$ are $X$ and the finite sets, so it is enough that
$\varphi^{-1}(y)$ is closed in $X \times X$ for each $y \in X$. This set is the union of the following sets.

* The point $(y, a)$.
* If $y = p$, the closed set $(\{p\} \times X) \cup (X \times \{b\})$. Here $\varphi(p, a) = p$ and $b \neq a$, so
  $\varphi$ takes the value $p$ on this set.
* The set of pairs $(x, s)$ with $s \notin \{a, b\}$, $x \neq p$ and $e(x, s) = y$, which has at most one element.

Points of $X \times X$ are closed, so $\varphi^{-1}(y)$ is closed.

Put $H(t, x) = \varphi(x, f(t))$. This is a continuous map $[0, 1] \times X \to X$ with $H(0, x) = x$, $H(1, x) = p$
and $H(t, p) = p$ for all $x \in X$ and $t \in [0, 1]$. $\blacksquare$
