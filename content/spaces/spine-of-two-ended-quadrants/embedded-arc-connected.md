---
value: true
status: lean
lean: TopologyByExample.SpineOfQuadrants.embeddedArcConnected
---
We show that any two distinct points $x, y \in Z$ are joined by an embedded arc.

First, if $\gamma_1 : I \to Z$ and $\gamma_2 : I \to Z$ are closed embeddings with
$\gamma_1(1) = \gamma_2(0)$ whose ranges meet only at $\gamma_1(1)$, then their concatenation
$\gamma_1 \cdot \gamma_2$ is continuous, injective, and maps every closed subset $F \subseteq I$ to
the union of the images of $F \cap [0, 1/2]$ and $F \cap [1/2, 1]$ under $\gamma_1$ and $\gamma_2$,
hence is a closed embedding.

Second, every non-origin point $q \in Q_k \setminus \{o_k\}$ is joined to $o_k$ by a closed
embedding in $Q_k$: a straight-line segment if $q \in [0, \infty)^2$, the closed horizontal axis
ray if $q = c_k$, or the closed vertical axis ray if $q = r_k$. Since $Q_k \hookrightarrow Z$ is a
closed embedding, this gives a closed-embedded arc in $Z$ from $q$ to $a_k \in I$ meeting $I$ only
at $a_k$. Likewise, any two distinct points of $I$ are joined by a closed-embedded segment in $I$.

Now consider distinct $x, y \in Z$:

- If $x, y \in I$, join them by the closed-embedded segment in $I$.
- If $x, y \in Q_k$ for the same $k$, map an embedded arc in $Q_k$ via the embedding
  $Q_k \hookrightarrow Z$.
- If $x \in I$ and $y \in Q_k \setminus \{o_k\}$ (or vice versa), concatenate the segment in $I$
  from $x$ to $a_k$ (if $x \ne a_k$) with the closed-embedded arc from $a_k$ to $y$ in $Q_k$.
- If $x \in Q_k \setminus \{o_k\}$ and $y \in Q_j \setminus \{o_j\}$ with $k \ne j$, concatenate
  the closed-embedded arc in $Q_k$ from $x$ to $a_k$, the segment in $I$ from $a_k$ to $a_j$, and
  the closed-embedded arc in $Q_j$ from $a_j$ to $y$.

In every case the result is an embedded arc, so $Z$ is
[embedded-arc connected](../../properties/embedded-arc-connected.md). $\blacksquare$
