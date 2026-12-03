---
name: Brown's monotone union theorem
kind: general
status: lean
lean: TopologyByExample.BrownMonotone.nonempty_homeomorph_of_open_exhaustion
references:
- source: daverman-venema-embeddings
  locator: Lemma 6.2.3 and Theorem 6.2.4, pp. 285–286; historical notes, p. 292
  note: Radial engulfing method and the relative closed-cell version
---
## Statement

Let $E$ be a real normed vector space whose closed balls are compact. If a
topological space $X$ has an increasing sequence $(U_n)_{n\in\mathbb N}$ of
open subsets covering $X$, each homeomorphic to $E$, then $X$ is homeomorphic
to $E$.

## Proof

Any two points belong to one Hausdorff open subspace $U_n$, so $X$ is
Hausdorff. The images of closed coordinate balls in all the $U_n$ give a
countable compact cover $(K_n)$ of $X$.

Start with an open embedding $f_0:E\to X$ whose image is $U_0$. Inductively
keep the image of $f_n$ inside a single $U_j$. Choose a later open cell
containing both this image and $K_n$. Apply
[compact engulfing](open-cell-compact-engulfing.md) to the inner cell
$f_n(B(0,n+1))$, fixing $f_n(\overline B(0,n))$, and engulfing $K_n$.
Composing $f_n$ with the resulting ambient homeomorphism gives $f_{n+1}$.
Its whole image stays in the chosen later cell, and
$$
f_{n+1}=f_n\quad\text{on }\overline B(0,n),
\qquad K_n\subseteq f_{n+1}(B(0,n+1)).
$$

The maps stabilize on every ball, defining a continuous map $f:E\to X$.
Any two source points lie in a common stabilized ball, so $f$ is injective.
The displayed containment makes it surjective. Locally it agrees with an
open embedding, so it is open and hence a homeomorphism. $\blacksquare$
