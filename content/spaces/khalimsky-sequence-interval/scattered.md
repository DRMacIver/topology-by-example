---
value: true
status: lean
lean: TopologyByExample.KhalimskySequenceInterval.scatteredSpace
---
Let $S \subseteq X$ be nonempty. We find a point of $S$ isolated in $S$ by checking the layers of
$X$ in order.

- *Case 1: $S$ contains $\mathrm{line}(m, 2k)$ for some $m \in M$ and $k \in \mathbb{Z}$.* The
  singleton $\{\mathrm{line}(m, 2k)\}$ is open in $X$ (it contains no odd line point, no
  $\mathrm{seq}$ point and no $\mathrm{top}$ point), so $\mathrm{line}(m, 2k)$ is isolated in $S$.
- *Case 2: $S$ contains no even line point, but contains $\mathrm{line}(m, 2k + 1)$ for some
  $m \in M$ and $k \in \mathbb{Z}$.* The set
  $U = \{\mathrm{line}(m, 2k), \mathrm{line}(m, 2k + 1), \mathrm{line}(m, 2k + 2)\}$ is open in
  $X$, and $U \cap S = \{\mathrm{line}(m, 2k + 1)\}$ since neither even endpoint lies in $S$.
- *Case 3: $S$ contains no line point, but contains $\mathrm{seq}(\sigma, n)$ for some
  $\sigma \in \Sigma$ and $n \in \mathbb{N}$.* The union $U$ of $\{\mathrm{seq}(\sigma, n)\}$ with
  all line points of $X$ is open in $X$ and satisfies $U \cap S = \{\mathrm{seq}(\sigma, n)\}$.
- *Case 4: $S$ contains no line point and no $\mathrm{seq}(\sigma, n)$, but contains
  $\mathrm{seq}(\sigma, \infty)$ for some $\sigma \in \Sigma$.* The union $U$ of
  $\{\mathrm{seq}(\sigma, \infty)\}$, all $\mathrm{seq}(\sigma, n)$ ($n \in \mathbb{N}$) and all
  line points of $X$ is open in $X$ and satisfies $U \cap S = \{\mathrm{seq}(\sigma, \infty)\}$.
- *Case 5: $S$ consists solely of points $\mathrm{top}(t)$.* Choose $\mathrm{top}(t) \in S$. The
  union $U$ of $\{\mathrm{top}(t)\}$ with all line points of $X$ is open in $X$ and satisfies
  $U \cap S = \{\mathrm{top}(t)\}$.

In every case $S$ has an isolated point, so $X$ is scattered. $\blacksquare$
