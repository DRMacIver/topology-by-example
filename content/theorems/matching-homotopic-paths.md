---
name: Matching homotopic paths by a loop of homeomorphisms
kind: general
concerns: {properties: [locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.Tracks.match_homotopy
---
## Statement

Let $X$ be a [locally $n$-Euclidean](../properties/locally-n-euclidean.md)
metric space. Let $p$ and $q$ be paths in $X$ homotopic relative
to their endpoints. There is an
[isotopy](path-as-point-track.md) $L_t$ of $X$ with
$L_0=L_1=\operatorname{id}$ and $L_t(p(t))=q(t)$ for every $t$.

## Proof

Write $\beta_a(t)$ for the homotopy, where $\beta_0=p$ and
$\beta_1=q$. Fix $a$. Each point of $X$ has an open chart with
domain $\mathbb R^n$ by restriction to an open coordinate ball.
Use the [path lifting construction](path-as-point-track.md) to
choose an isotopy $G_t$ starting at the identity and sending
$x=p(0)$ to $\beta_a(t)$.

The path $G_t^{-1}(\beta_b(t))$ is constant at $x$ for $b=a$.
Thus for $b$ sufficiently close to $a$ it lies in a single chart
at $x$, by compactness of the time interval. It has both endpoints
at $x$ since the homotopy fixes the endpoints. The chart
translations in the same construction give an isotopy $A_t$
from and to the identity taking $x$ to $G_t^{-1}(\beta_b(t))$.
Then $G_t A_t G_t^{-1}$ matches $\beta_a$ to $\beta_b$.

Such matchings can be composed and inverted. The parameters
$a$ for which $\beta_a$ can be matched to $\beta_0$ therefore
form a nonempty open and closed subset of $[0,1]$.
$\blacksquare$
