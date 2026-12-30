---
value: true
status: lean
lean: TopologyByExample.ChartShrinking.manifold_extent
lean_proof: by exact TopologyByExample.ChartShrinking.manifold_extent required_pos_club_2d_guessing_2d_star
references:
- {source: good-1996-dowker-manifolds, locator: "Claim 3.4, pp. 10–11", note: "the limit argument for origins"}
---
## Proof

Let $D$ be a closed discrete subset of the [manifold](index.md).
Its intersection with the strip $L\times(0,1)$ is closed and discrete
in the strip. This part is countable by the
[product theorem for the open long ray](../../theorems/open-long-ray-sigma-compact-countable-extent.md),
since $(0,1)$ is σ-compact.

Consider the set of origins $o_\alpha$ belonging to $D$. Its intersection
with any single level $S_n$ is a subset of $D$ and so is closed in the
manifold. If this intersection were uncountable, club guessing would
put an origin of level $n+1$ in its closure. Indeed, take $\beta\in S_{n+1}$
whose ladder meets the indices of the intersection cofinally. Every
neighbourhood of $o_\beta$ contains all sufficiently late active ladder
origins, by the attachment condition with $K=\{0\}$. This contradiction
leaves only countably many origins of $D$ in total.

As in the [proof of normality](normal.md), any closed set meeting
uncountably many attached intervals contains uncountably many origins.
Hence the intervals met by $D$ have indices bounded by some
$\gamma<\omega_1$. All points of $D$ outside the strip therefore belong
to the plane stage $X_\gamma$. Its second countability makes the discrete
subset $D\cap X_\gamma$ countable. Combining the two parts proves the
claim. $\blacksquare$
