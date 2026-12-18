---
name: "Every dendrite has the fixed-point property"
kind: general
concerns: {properties: [compact, metrizable, connected, locally-connected, fixed-point-property], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.fixedPointProperty
---
## Statement

Every nonempty compact connected locally connected metrizable space
containing no simple closed curve has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

The space $X$ is locally path connected. Fix a root and take larger
and larger [finite arc hulls](finite-arc-hull-approximation.md) $T$,
with retractions $r_T$ moving each point by less than $\varepsilon$.

Each $T$ is built from a point by attaching finitely many arcs, each
at just one end. Suppose $A$ has the fixed-point property and attach
an interval at $p$. For a self-map of the resulting space, project the
image of $A$ back to $A$ by collapsing the new arm. A fixed point of
this composite is a fixed point of the original map unless it is $p$
and maps into the arm away from $p$. In that case project onto the arm
by collapsing $A$ to $p$. The resulting self-map of the arm has a fixed
point distinct from $p$, which is fixed by the original map.

For any continuous $f:X\to X$, a fixed point $x$ of $r_T f|_T$ satisfies
$d(x,f(x))<\varepsilon$. Compactness makes the minimum displacement zero. $\blacksquare$
