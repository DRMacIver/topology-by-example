---
value: false
status: lean
lean: TopologyByExample.CountableSuprema.not_k2
---
The singleton $\{\kappa\}$ is not open. Suppose some continuous
$f:K\to X$ from a compact Hausdorff space has $f(x)=\kappa$ with $x$
outside the interior of the fibre. For each $r<\kappa$ choose a closed
neighbourhood $L_r$ of $x$ mapping into the open ray $(r,\kappa]$.
For each finite $F\subseteq\kappa$ choose
$y_F\in\bigcap_{r\in F}L_r$ with $a_F=f(y_F)<\kappa$.

Take $M\subseteq\kappa$ of size at most $\mathfrak c$ with the
following properties.

* If $F\subseteq M$ is finite, then $a_F\in M$.
* Every countable subset of $M$ has a strict upper bound in $M$.

To construct $M$, start with the empty set. At each successor stage
adjoin the required values and bounds for all finite and countable
subsets of the current set. This adds at most $\mathfrak c$ points
since $\mathfrak c^{\aleph_0}=\mathfrak c$, and bounds exist by
regularity of $\kappa$. Take unions at limit stages and stop at
$\omega_1$. Every countable subset of the union is present by some
countable stage.

The strict upper bounds of $M$ in $X$ form an open set $U$. Indeed
$M$ is bounded strictly below $\kappa$. Each point outside $U$ is
bounded by some member of $M$, so every sequence outside $U$ has an
upper bound in $M$. Its supremum therefore lies outside $U$.

Since $\bigcap_{r\in M}L_r\subseteq f^{-1}(U)$, compactness gives
a finite $F\subseteq M$ with $\bigcap_{r\in F}L_r\subseteq f^{-1}(U)$.
This is impossible since $a_F\in M$. $\blacksquare$
