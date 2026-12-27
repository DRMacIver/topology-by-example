---
name: 'Two alternatives for a nonmetrizable normal Moore space'
kind: general
concerns:
  properties: [normal, moore-space, collectionwise-hausdorff, collectionwise-normal, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.normal_moore_alternative
---
## Statement

Let $X$ be a nonmetrizable normal Moore space. At least one
of the following holds.

* Some [graph](../families/moore-graphs/index.md) gives a
  nonmetrizable perfectly normal metacompact Moore space.
* $X$ is perfectly normal and collectionwise Hausdorff but
  is not collectionwise normal.

## Proof

If $X$ fails to be collectionwise Hausdorff, apply
[the recording construction](moore-graph-normal-reduction.md).
A Moore space is first countable, since a development supplies
a countable local basis at each point.

Otherwise $X$ is collectionwise Hausdorff. Developability
makes [every closed set a $G_\delta$](developable-implies-gdelta-space.md),
so $X$ is [perfectly normal](normal-gdelta-space-implies-perfectly-normal.md).
If $X$ were collectionwise normal, the
[metrization theorem for developable spaces](collectionwise-normal-t1-developable-implies-metrizable.md)
would apply. $\blacksquare$
