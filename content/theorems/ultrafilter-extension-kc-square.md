---
name: 'A free ultrafilter closed extension has a KC square iff the original space does'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [kc-square, kc-space]
status: lean
lean: TopologyByExample.CantorUltrafilter.kc_square_iff
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all of $R$ marked and with a free ultrafilter on $\mathbb N$.
Then $E$ has a [KC square](../properties/kc-square.md) exactly when
$R$ does.

## Proof

*If $E^2$ is KC.* Each compact subset of $R^2$ is compact in $E^2$,
hence closed there and in $R^2$.

*If $R^2$ is KC.*
Then $R$ is [KC](kc-square-implies-kc.md), in particular T₁.
The space $E$ is T₁ too, since deleting one natural number leaves
a large set.

For any [compact subset](ultrafilter-extension-compacta.md) $K$ of
$E$, its trace on $R$ is compact and its trace on $\mathbb N$ finite.
The diagonal image of $K\cap R$ is compact in $R^2$, so closed there
and hence in $E^2$. Adding finitely many closed points gives the
closed diagonal image of $K$. Pulling this back along the diagonal map
shows that $K$ is closed, and restricting it to $K^2$ shows that $K$
is Hausdorff. Thus $E$ has a [KC square](../properties/kc-square.md). $\blacksquare$
