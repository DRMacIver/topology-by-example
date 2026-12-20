---
name: Pulling back the compact coincidence test by an injection
kind: general
concerns:
  properties: [k2-hausdorff, countably-compact, compact, sequential]
status: lean
lean: TopologyByExample.kTwoHausdorff_of_countable_closed_preimages
---
## Statement

Suppose $X$ is [sequential](../properties/sequential.md) and
[$k_2$-Hausdorff](../properties/k2-hausdorff.md), and each closed
countably compact subset of $X$ is compact. If $f\colon Y\to X$
is injective and has closed inverse images of every countable
closed set, then $Y$ is $k_2$-Hausdorff.

## Proof

Let $g,h\colon K\to Y$ be continuous with $K$ compact Hausdorff.
Their composites with $f$ have closed inverse images of countable
closed sets. Since $X$ has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md),
the [compact domain test](countable-closed-test-compactly-generated.md)
makes both composites continuous. The coincidence set of the
composites is closed and equals that of $g,h$ by injectivity. $\blacksquare$
