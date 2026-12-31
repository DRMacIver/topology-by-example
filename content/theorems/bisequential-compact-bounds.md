---
name: Compact bounds in $k$-Menger spaces under PFA
kind: general
concerns:
  properties: [k1-space, pseudoradial, k-menger, sigma-relatively-compact, sigma-compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.compact_bounds
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be [$k$-Menger](../properties/k-menger.md) and suppose $X$ is a
[$k_1$-space](../properties/k1-space.md) or is
[pseudoradial](../properties/pseudoradial.md).
If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then some compact subset of $X$ contains $B$.

## Proof

Suppose no compact set contains $B$. The open sets missing a point of $B$
form a $k$-cover. Indeed, the intersection of the open supersets of a
compact set is compact, since finitely many open sets covering the original
set cover this intersection as well. Take a countable $k$-subcover by
[$k$-Lindelöfness](k-menger-implies-k-lindelof.md), and choose a point of
$B$ missed by each member. No compact set contains all the chosen points.
By the [escape theorem](bisequential-escape.md), there is a sequence of
distinct chosen points $(x_n)$ meeting each compact set only finitely often.

If $X$ is a $k_1$-space, put
$$D_m=\bigcup_{n\ge m}\overline{\{x_n\}}.$$
For each compact $K$, whenever $\overline{\{x_n\}}$ meets $K$, the point
$x_n$ lies in the intersection of the open supersets of $K$. This
intersection is compact, so only finitely many terms of the union meet
$K$. Thus $D_m\cap K$ is closed in $K$, making $D_m$ closed in $X$.
Taking $K$ to be a singleton shows that every point lies outside some
$D_m$. Their complements cover $X$, but no finite subfamily covers $B$.

If $X$ is pseudoradial, the sequence has a cluster point. Otherwise,
each point has an open neighbourhood meeting the sequence only finitely
often, and finitely many such neighbourhoods cover $B$. Now
[pseudoradiality gives a convergent subsequence](pseudoradial-cluster-subsequence.md).
Its terms and limit form a compact set, again a contradiction. $\blacksquare$
