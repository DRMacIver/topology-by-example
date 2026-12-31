---
name: 'A continuous map from an open subspace with fibres bounded below the continuum is the inclusion'
order: 12
status: lean
lean: TopologyByExample.SequenceApex.local_rigidity
---
## Statement

Let $U\subseteq X$ be open and $f\colon U\to X$ continuous.
If there is a cardinal $\kappa<\mathfrak c$ such that all fibres
of $f$ have size at most $\kappa$, then $f$ is the inclusion.

## Proof

Extend $f$ arbitrarily outside $U$. It is continuous at every
point of $U$. If it moves a point there, the moved points form
a nonempty relatively open set since $X$ is Hausdorff.
By [regularity](../completely-regular.md) choose a closed neighbourhood $A$ of a moved point
contained in this open set.

The [local bound](local-bound.md) gives
$|f[\operatorname{int} A]|<\mathfrak c$. The fibre bound implies
$|\operatorname{int} A|\leq |f[\operatorname{int} A]|\kappa<\mathfrak c$.
This contradicts the [size of every nonempty open set](local-discrete.md). $\blacksquare$

In particular every continuous injection of an open subspace into $X$ is the
inclusion.
