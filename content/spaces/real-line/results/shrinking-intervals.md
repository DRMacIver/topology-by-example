---
name: Interior and a countable intersection of intervals
status: lean
lean: TopologyByExample.BookIllustrations.shrinking_intervals
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 4, p. 60'}
---
## Statement

For $n \in \mathbb{N}$ put $U_n = (1 - 1/(n + 1), 1 + 1/(n + 1))$. Each $U_n$ is
homeomorphic to $\mathbb{R}$, and
$$\bigcap_{n \in \mathbb{N}} U_n = \{1\}, \qquad
\operatorname{int}\!\left(\bigcap_{n \in \mathbb{N}} U_n\right) = \emptyset, \qquad
\bigcap_{n \in \mathbb{N}} \operatorname{int}(U_n) = \{1\}.$$

## Proof

Each $U_n$ is a nonempty bounded open interval in $\mathbb{R}$, so it is
homeomorphic to $(-1, 1)$ by an affine map and hence to $\mathbb{R}$ via
$t \mapsto t / (1 - |t|)$. The point $1$ belongs to every $U_n$. If $x \ne 1$,
choose $n \in \mathbb{N}$ with $1/(n + 1) < |x - 1|$; then $x \notin U_n$. The
intersection $\bigcap_{n \in \mathbb{N}} U_n$ is therefore the singleton
$\{1\}$, whose interior in $\mathbb{R}$ is empty. Because each $U_n$ is open,
$\operatorname{int}(U_n) = U_n$, so taking interiors before intersecting leaves
the intersection equal to $\{1\}$. $\blacksquare$
