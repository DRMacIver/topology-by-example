---
name: Compact closures of images of compact sequential spaces
kind: general
concerns:
  properties: [compact, sequential, collectionwise-hausdorff, pseudonormal]
status: lean
lean: TopologyByExample.OrbitIntervals.compact_closure_of_sequential
---
## Statement

Suppose $X$ admits disjoint open neighbourhoods of any closed point
and any closed discrete set missing it. Let $f:T\to X$ be continuous
with $T$ [compact](../properties/compact.md) and
[sequential](../properties/sequential.md). If every point of
$\overline{f(T)}$ specialises to a closed point of $X$, then
$\overline{f(T)}$ is compact.

## Proof

Distinct closed points have disjoint neighbourhoods. Hence a point
can specialise to at most one closed point. Write $r(t)$ for the closed
specialisation of $f(t)$.

We show $r$ is continuous by testing sequences. Otherwise, after
passing to a subsequence, we have $t_n\to t$ with all $r(t_n)$ outside
a neighbourhood of $r(t)$. The set $D=\{r(t_n):n\in\mathbb N\}$ is
closed discrete. Indeed, $r(t)$ has a neighbourhood missing $D$.
For every other closed point $q$, separate $q$ from $r(t)$ by disjoint
open neighbourhoods. Eventually $f(t_n)$ is in the neighbourhood of
$r(t)$, so $r(t_n)$ is outside the neighbourhood of $q$. Each point of
$\overline{f(T)}$ inherits such a neighbourhood meeting $D$ only
finitely often from its closed specialisation. Outside $\overline{f(T)}$
the set $D$ is absent. Removing finitely many closed singletons now
isolates each member of $D$ and excludes $D$ at every other point.

Separate $r(t)$ and $D$ by disjoint open sets. Eventually $f(t_n)$
belongs to the first, yet it always belongs to the second. This proves
continuity, so $r(T)$ is compact.

If $x\in\overline{f(T)}$ has closed specialisation $y$ outside $r(T)$,
separate $y$ from each point of $r(T)$ and use a finite subcover to
separate it from $r(T)$. The neighbourhood of $y$ contains $x$ and
the one of $r(T)$ contains $f(T)$, a contradiction. Thus
$\overline{f(T)}$ lies in the saturation of $r(T)$. This saturation is
compact since every open cover of it has a finite subfamily covering
$r(T)$, whose open union therefore covers the saturation. Its closed
subset $\overline{f(T)}$ is compact. $\blacksquare$
