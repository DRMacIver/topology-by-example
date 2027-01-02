---
name: "CW-complex, Fr\u00e9chet\u2013Urysohn implies Baire"
kind: implication
hypotheses: [cw-complex, frechet-urysohn]
conclusion: baire
status: lean
lean: TopologyByExample.FrechetCWBaire.baireSpace
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) [CW-complex](../properties/cw-complex.md) is [Baire](../properties/baire.md).

## Proof

Let $X$ be a Fréchet–Urysohn CW-complex with a fixed cell structure, and for
$n \in \mathbb{N}$ let $H_n$ be the union of the open cells of dimension greater than $n$.

*(a) A compact set $K \subseteq X$ meets only finitely many open cells; in particular it
misses some $H_n$.* Choose one point of $K$ in each open cell that meets $K$, and let $S$ be
the set of these points. By closure-finiteness every closed cell meets only finitely many
open cells, so every subset of $S$ meets every closed cell in a finite, hence closed, set.
By the weak topology every subset of $S$ is closed in $X$. So $S$ is a closed discrete
subset of the compact set $K$, and it is finite.

*(b) There is no nonempty open set $V$ such that $V \cap H_n$ is dense in $V$ for every $n$.*
Suppose that $V$ is such a set. Let $K$ be compact and $n \in \mathbb{N}$. By (a) there is
an $m \ge n$ such that $K$ misses $H_m$, and $V \cap H_m$ is a dense subset of $V$
contained in $(V \cap H_n) \setminus K$. So
$$V \subseteq \overline{(V \cap H_n) \setminus K}. \tag{1}$$
Fix $x \in V$. By (1) with $K = \{x\}$ and the Fréchet–Urysohn property there is a sequence
$(b_n)_{n \in \mathbb{N}}$ in $V \setminus \{x\}$ converging to $x$. By (1) with
$K = \{x, b_n\}$ there is for each $n$ a sequence $(a_{n,m})_{m \in \mathbb{N}}$ in
$(V \cap H_n) \setminus \{x, b_n\}$ converging to $b_n$. Then $x$ lies in the closure of the
set of all points $a_{n,m}$, so some sequence of these points converges to $x$. Its terms
together with $x$ form a compact set, which misses some $H_D$ by (a). Since
$a_{n,m} \in H_n \subseteq H_D$ for $n \ge D$, every term of the sequence is a point
$a_{n,m}$ with $n < D$. So $x$ lies in the closure of
$$R = \{a_{n,m} : n < D,\ m \in \mathbb{N}\}.$$
But $R \cup \{b_n : n < D\}$ is a union of finitely many convergent sequences with their
limits, so it is compact and hence closed in the Hausdorff space $X$, and it does not
contain $x$. This is a contradiction.

*(c) Every nonempty open set $U_0$ contains a nonempty set that is open in $X$ and is
homeomorphic to an open subset of a Euclidean space.* By (b) there is an $n$ such that
$U_0 \cap H_n$ is not dense in $U_0$, so $U_0$ contains a nonempty open set $U$ that
misses $H_n$. Every open cell that meets $U$ has dimension at most $n$. Let $e$ be one of
greatest dimension, with characteristic map $\Phi : D^k \to X$. The set $U \cap e$ is
nonempty and homeomorphic to an open subset of $\mathbb{R}^k$. To see that it is open in $X$,
we check that its complement meets every closed cell in a closed set.

- An open cell of dimension greater than $k$ misses $U$. It is dense in its closed cell, so
  the closed cell misses $U$ too.
- Let $e'$ be another open cell, of dimension at most $k$. Its closed cell consists of $e'$
  and points of open cells of dimension less than $k$, so it misses $e$.
- For $e$ itself, $\Phi(\partial D^k)$ is disjoint from $e$, so
  $$\Phi(D^k) \setminus (U \cap e) = (\Phi(D^k) \setminus U) \cup \Phi(\partial D^k),$$
  which is closed, since $\Phi(D^k)$ and $\Phi(\partial D^k)$ are compact.

*Conclusion.* The intersection of the empty family is $X$, which is dense. So let
$G_0, G_1, \dots$ be dense open subsets of $X$, with repetitions if there are only finitely many,
and let $U_0$ be a nonempty open set. Let $O \subseteq U_0$ be as in (c). The sets $G_i \cap O$ are open and dense in $O$.
By the Baire category theorem, which holds for open subsets of Euclidean spaces,
$\bigcap_i G_i$ meets $O$ and hence $U_0$. So $\bigcap_i G_i$ is dense. $\blacksquare$
