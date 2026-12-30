---
name: 'Contractible open neighbourhoods in the midpoint section'
kind: general
concerns:
  properties: [contractible, locally-contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.local_contractible
---
## Statement

For arbitrary sites the [midpoint section](resolved-prism-midpoint-section.md)
is [locally contractible](../properties/locally-contractible.md).
It has a basis of open sets that contract within themselves.

## Proof

Take traces of the
[neighbourhoods with contractible positive part](resolved-prism-positive-neighbourhoods.md).
Their positive parts are unchanged because the midpoint section
retains every point of positive height. We need only move each
trace into its positive part within the trace.

At an ordinary point take a box of radius $\varepsilon$ in the
three base coordinates. The
[vertical homotopy](resolved-prism-midpoint-motion.md)
preserves it while $s^2<\varepsilon$. Indeed $t,u$ stay fixed,
the new height is at least the old height and both the old height
and $s^2$ are below the upper face of the box.

At the midpoint of $F_x$ take the neighbourhood
$$
|t-x|<b/2,\qquad v<2b,\qquad |z_x|<\varepsilon,
\qquad b=\min\{\varepsilon/2,1\}.
$$
This is the same choice of window with $w=c=0$.
The vertical homotopy preserves it while $s^2<2b$, since
$|z_x|$ can only decrease. In both cases stop at a positive time
within the bound and then contract the positive part.
$\blacksquare$
