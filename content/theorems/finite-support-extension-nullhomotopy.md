---
name: Contracting compact images in finite support extensions
kind: general
concerns:
  operators: [finite-support-extension]
  properties: [totally-separated, compact, contractible]
status: lean
lean: TopologyByExample.FiniteSupportExtension.nullhomotopic_iff
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md)
and $K$ compact. A continuous map from $K$ into the
[finite support extension](../operators/finite-support-extension.md)
$F(X)$ is nullhomotopic if and only if its image is finite.

## Proof

If $f(K)$ is finite, let $A$ be the union of the supports of its points.
Every neighbourhood of the vertex $v_A$ contains $f(K)$. A homotopy
can therefore agree with $f$ at all times $t<1$ and be constant
with value $v_A$ at time $1$.

Conversely, the image of a nullhomotopy is compact as the continuous
image of $K\times[0,1]$. It is connected since the paths traced by the
points of $K$ all end at the same point. Hence it is
[finite](finite-support-extension-connected-compacta.md), and it contains
$f(K)$. $\blacksquare$
