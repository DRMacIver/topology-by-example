---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CodedLimits.not_radial
---
Let $p=(\varnothing,0)$ and let $A$ consist of the points $(\{n^+,j^+\},0)$ with $n\in J$ and
$j\in I\setminus J$.

*The point $p$ is in the closure of $A$.* Let $U$ be an open set containing $p$, and let $N$ be
as in condition 2. Choose $n\in J\setminus N$ and $j\in I\setminus(J\cup N)$. Then
$(\{n^+,j^+\},0)\in U$.

*No well-ordered net in $A$ converges to $p$.* Suppose that $a_\alpha=(\{n_\alpha^+,j_\alpha^+\},0)$
is one, where $\alpha$ ranges over a nonempty well-ordered set. For a countable $N$ with
$N\cap J$ finite, the points $(y,0)$ such that $y$ has no left elements and no elements $m^+$ with $m\in N$,
together with all points of positive level and all points $\hat x$, form a neighbourhood of $p$. Applying
this to $N=\{n\}$ gives, for each $n\in J$, an index $\beta_n$ such that $n_\alpha\ne n$ for all
$\alpha\ge\beta_n$. No index $\alpha$ is at least all the $\beta_n$, since $n_\alpha\in J$. So
the countable set $\{\beta_n:n\in J\}$ is cofinal. Now let
$N=\{j_{\beta_n}:n\in J\}$, a countable set disjoint from $J$. There is an index $\gamma$ such
that $j_\alpha\notin N$ for all $\alpha\ge\gamma$. Choose $n$ with $\beta_n\ge\gamma$. Then
$j_{\beta_n}\notin N$, a contradiction. $\blacksquare$
