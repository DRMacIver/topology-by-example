---
name: 'Almost disjoint unbounded sets at the successor of the continuum'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Matrix.template_exists
---
## Statement

Let $\mu=\mathfrak c$, $\kappa=\mu^+$ and $\lambda=\kappa^+$.
There are unbounded sets $S_d\subseteq\kappa$ for $d<\lambda$
with pairwise bounded intersections.

## Proof

Construct functions $f_d:\kappa\to\kappa$ recursively. At
stage $d$, assign distinct indices below $\kappa$ to the
earlier functions. For $i<\kappa$ choose $f_d(i)$ different
from the values at $i$ of all earlier functions assigned an
index below $i$. This excludes fewer than $\kappa$ values.
Two different functions thus disagree on a final segment.

Fix an injection $\kappa\times\kappa\to\kappa$ and let
$S_d$ be the image of the graph of $f_d$. It has size
$\kappa$, so is unbounded. Two graphs meet in fewer than
$\kappa$ points, whose codes are bounded by regularity. $\blacksquare$
