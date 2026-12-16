---
value: true
status: lean
lean: instance
---
Let $D = \{x \in \Delta^\infty : x(i) \in \mathbb{Q} \text{ for all } i \in \mathbb{N}\}$. Since $D$ injects into the countable set of finitely supported functions $\mathbb{N} \to \mathbb{Q}$, $D$ is countable.

Let $U$ be a nonempty open set and pick $x \in U$. Then $x \in \Delta^n$ for some $n \in \mathbb{N}$, and $U \cap \Delta^n$ is a nonempty open subset of the Euclidean $n$-simplex $\Delta^n$. Shrinking $x$ slightly toward the barycentre $\bigl(\frac{1}{n+1}, \dots, \frac{1}{n+1}\bigr)$ produces a point in $U \cap \Delta^n$ with strictly positive coordinates; approximating its first $n$ coordinates by rationals and taking the last coordinate to be $1$ minus their sum yields a point of $D \cap U$. Thus $D$ is dense. $\blacksquare$
