---
name: A local test for nullhomotopy in a finite support extension
kind: general
concerns:
  properties: [totally-separated, contractible]
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.nullhomotopic_iff_finite_near
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md).
A continuous map $f:Y\to F(X)$ to the
[finite support extension](../operators/finite-support-extension.md)
is nullhomotopic if and only if each point of $Y$ has a neighbourhood
on which $f$ has finite image.

## Proof

Compare $f$ with a constant map using the
[criterion for homotopy](finite-support-extension-homotopy.md).
If $f$ is nullhomotopic, near each point its values other than the
constant are supported by a fixed finite set $A$. These are among
the points of $A$ and the vertices indexed by its subsets.

Conversely, where $f$ has finite image, its values together use
only finitely many labels. The criterion applies with constant
value $v_\varnothing$. $\blacksquare$
