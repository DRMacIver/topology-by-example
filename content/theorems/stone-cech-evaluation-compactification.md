---
name: The evaluation construction of the Stone–Čech compactification
kind: general
status: lean
lean: TopologyByExample.StoneCechConstruction.evaluation_compactification
references:
  - {source: steen-seebach-2e, locator: 'Example 110, definition and item 1, pp. 129–130'}
concerns:
  properties: [compact, t2, completely-regular]
---
## Statement

Let $X$ be a [completely regular](../properties/completely-regular.md) Hausdorff space, and let $C(X, I)$ be the set of continuous maps from $X$ to $I = [0, 1]$. Define the evaluation map
$$e_X : X \longrightarrow I^{C(X, I)}, \qquad e_X(x)(f) = f(x),$$
and let $K_X = \overline{e_X(X)}$ be the closure of its image in the product cube $I^{C(X, I)}$.
Then $K_X$ is compact and Hausdorff, and $e_X : X \to K_X$ is a dense topological embedding.

## Proof

By Tychonoff's theorem, the cube $I^{C(X, I)}$ is compact; as a product of Hausdorff spaces it is also Hausdorff. Its closed subspace $K_X$ is therefore compact and Hausdorff, and $e_X(X)$ is dense in $K_X$ by definition.

Each coordinate $x \mapsto f(x)$ of $e_X$ is continuous, so $e_X : X \to K_X$ is continuous. If $x, y \in X$ are distinct, then $\{y\}$ is closed because $X$ is Hausdorff, so complete regularity yields $f \in C(X, I)$ with $f(x) = 0$ and $f(y) = 1$; thus $e_X(x) \ne e_X(y)$, proving that $e_X$ is injective.

To show that $e_X$ is an embedding, let $U \subseteq X$ be open and let $x \in U$. Since $X \setminus U$ is closed and omits $x$, complete regularity supplies $f \in C(X, I)$ with $f(x) = 0$ and $f = 1$ on $X \setminus U$. The set $W = \{z \in K_X : z(f) < 1\}$ is open in $K_X$, and its preimage $e_X^{-1}(W) = \{y \in X : f(y) < 1\}$ satisfies $x \in e_X^{-1}(W) \subseteq U$. Thus every open subset of $X$ is the preimage under $e_X$ of an open subset of $K_X$, so $e_X$ induces the topology of $X$. $\blacksquare$
