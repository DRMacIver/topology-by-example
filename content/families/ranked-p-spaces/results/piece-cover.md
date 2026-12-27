---
name: 'A cover bound via a map of coordinates'
order: 19
status: lean
lean: TopologyByExample.RankedSigma.cover_bound
---
## Statement

Let $\pi$ map $I$ to the set of labels, with
$|\pi^{-1}(M)|\le\mathfrak c$ whenever $|M|\le\mathfrak c$.
Let $\mathcal E$ be a family of subsets of $I$ such that for
each $S\in\mathcal E$
$$
\pi[S]\in X_\sigma,\qquad
S\cap\pi^{-1}(M)\in\mathcal E\quad\text{for every set of labels }M.
$$
With the topology of agreement on countable tests,
$\mathcal E$ has Lindelöf degree at most $\mathfrak c$.

## Proof

Fix an open cover. For countable $P,N\subseteq I$ consider
sequences $t\in I^{\mathbb N}$ with $\pi(t_i)\in\Gamma_\sigma$
for all $i$ for which the test
$$
P\subseteq S,\qquad S\cap(N\cup\{t_i:i\in\mathbb N\})=\varnothing
$$
defines a set contained in one cover member. Let $C(P,N)$ be
the [avoidance set](piece-avoidance.md) for the family of
projected sequences $(\pi(t_i))_i$.

Use the [closure lemma](hull.md) to take $M$ of size at most
$\mathfrak c$ containing $C(P,N)$ whenever
$P,N\subseteq\pi^{-1}(M)$ are countable. Indeed for each
countable $K$ of labels include all $C(P,N)$ for countable
$P,N\subseteq\pi^{-1}(K)$. There are at most $\mathfrak c$
such pairs, and each pair required for $M$ occurs for
$K=\pi[P\cup N]$.

Put $J=\pi^{-1}(M)$. For $S\in\mathcal E$ cover $S\cap J$
by a basic open set inside one member. The positive tests $P$
lie in $J$. Discard negative tests with image outside
$\Gamma_\sigma$, which hold automatically. Keep the remaining
negative tests inside $J$ as $N$.

If no tests remain outside $J$, this test already covers $S$.
Otherwise enumerate the outside negatives as $t$, repeating
entries if necessary. The projected sequence avoids $M$ and
hence $C(P,N)$. Replace it by a projected sequence from the same
family with all entries in $C(P,N)\setminus\pi[S]$.
Any witnessing sequence in $I$ therefore lies in $J$ and avoids
$S$. The resulting test covers $S$ and still refines the cover.

Since $|J|\le\mathfrak c$, there are at most $\mathfrak c$
tests on $J$. Choose one cover member for each test that
refines the cover. $\blacksquare$
