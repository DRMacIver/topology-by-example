---
name: 'Compact sets covering an image of a strategically Menger space'
kind: general
concerns: {properties: [strategically-menger, regular, countable-network, t2]}
status: lean
lean: TopologyByExample.MengerStability.image_cover
---
## Statement

Let $X$ be [regular](../properties/regular.md) and
[strategically Menger](../properties/strategically-menger.md).
Let $f:X\to Z$ be continuous, where $Z$ is Hausdorff and has a
network of size at most an infinite cardinal $\kappa$.
There are at most $\kappa$ compact subsets of $X$ whose images
cover $f[X]$.

## Proof

Fix a winning strategy for the second player. Repeating any one
cover shows that $X$ is Lindelöf. For a finite history $p$ of
covers, let $R(p,\mathcal U)$ be the union of the finitely many
sets chosen in response to the next cover $\mathcal U$. Put
$$
K(p)=\bigcap_{\mathcal U}\overline{R(p,\mathcal U)}.
$$
Each $K(p)$ is compact. Given an open cover of $K(p)$ by ambient
open sets, use regularity to cover $X$ by open sets whose closures
either miss $K(p)$ or lie in a member of the cover. Present this
cover at $p$. The closures of the finitely many sets selected
cover $K(p)$, giving a finite subcover of the original cover.

At each $p$ choose at most $\kappa$ next covers as follows.
For each member $N$ of a fixed network in $Z$ of size at most
$\kappa$ with $\overline N\cap f[K(p)]=\varnothing$, the closed
set $f^{-1}(\overline N)$ is Lindelöf and misses $K(p)$. Take
countably many next covers for which the complements of the
response closures cover this closed set. Every $x$ with
$f(x)\notin f[K(p)]$ belongs to one of these closed sets. Indeed,
separate $f(x)$ from the compact $f[K(p)]$ by disjoint opens
and refine the first open at $f(x)$ by a network member.

Starting with the empty history, keep all histories reached
by these choices. There are at most $\kappa$ at each finite
level and thus altogether. If $f(x)$ were missed by the images
of all their compact sets, at each stage some retained cover
would give a response missing $x$. This produces a play losing
for the strategy. $\blacksquare$
