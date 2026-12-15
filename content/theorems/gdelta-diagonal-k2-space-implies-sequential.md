---
name: 'Compactly generated spaces with a $G_\delta$-diagonal are sequential'
kind: implication
hypotheses: [gdelta-diagonal, k2-space]
conclusion: sequential
status: lean
lean: TopologyByExample.SatG.sequentialSpace_of_compactlyGenerated_gdelta_diagonal
---
## Statement

Every compactly generated space with a $G_\delta$-diagonal is sequential. No separation axiom is assumed.

## Proof

Let $A \subseteq X$ be sequentially closed. Since $X$ is compactly generated, it suffices to show that
$f^{-1}(A)$ is closed in $K$ for every continuous map $f : K \to X$ from a compact Hausdorff space $K$.

Write the diagonal of $X$ as $\bigcap_n O_n$ with each $O_n$ open in $X \times X$. The set
$E_n = (f \times f)^{-1}(O_n)$ is open in $K \times K$ and contains the diagonal of $K$. The space
$K \times K$ is compact Hausdorff, hence normal, and the diagonal and $(K \times K) \setminus E_n$ are
disjoint closed sets. By Urysohn's lemma there is a continuous $e_n : K \times K \to [0,1]$ vanishing on the
diagonal and equal to $1$ off $E_n$. Thus $e_n(a,b) = 0$ implies $(f(a), f(b)) \in O_n$, and if
$e_n(a,b) = 0$ for every $n$ then $f(a) = f(b)$.

Let $t$ lie in the closure of $f^{-1}(A)$. For each $k$ the set
$\{x : e_n(x,t) < 1/(k+1) \text{ for all } n \le k\}$ is open and contains $t$, so it contains a point $b_k$
with $f(b_k) \in A$. We claim $f(b_k) \to f(t)$. If not, there is an open $U \ni f(t)$ with
$b_k \in K \setminus f^{-1}(U)$ for infinitely many $k$. This closed set is compact, so the sequence has a
cluster point $c \notin f^{-1}(U)$ along those indices. For each $n$ we have $e_n(c,t) = 0$: otherwise
$e_n(x,t) > e_n(c,t)/2$ on a neighbourhood of $c$, which would contain $b_k$ for infinitely many $k$, while
$e_n(b_k,t) < 1/(k+1) \to 0$. Hence $f(c) = f(t) \in U$, contradicting $c \notin f^{-1}(U)$. Since $A$
is sequentially closed, $f(t) \in A$, so $t \in f^{-1}(A)$. Thus $f^{-1}(A)$ is closed, and $A$ is closed.
$\blacksquare$
