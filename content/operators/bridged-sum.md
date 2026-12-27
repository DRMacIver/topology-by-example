---
name: Bridged sum
arity: 2
lean: TopologyByExample.BridgedSum {arg1} {arg2}
exchange: TopologyByExample.BridgedSum.nonempty_homeomorph_exchange
notation: '\operatorname{Br}({arg1},{arg2})'
phrase: "the bridged sum of {arg1} and {arg2}"
---
## Definition

The **bridged sum** $\operatorname{Br}(X,Y)$ joins two spaces by an
interval. Take the disjoint sum $X\sqcup[0,1]\sqcup Y$. If $X$ is
nonempty, choose $x_0\in X$ and identify it with $0$. If $Y$ is
nonempty, choose $y_0\in Y$ and identify it with $1$. Leave an endpoint
free when the corresponding space is empty. Give the resulting set the
quotient topology. Thus a set is open precisely when its inverse image
in each of the three summands is open.

Fix the choice of attachment point once for each nonempty space. The
points need not be closed. Reversing the interval gives a homeomorphism
$\operatorname{Br}(X,Y)\cong\operatorname{Br}(Y,X)$.

## Notes

### Retractions

The interval is a retract. Collapse $X$ to $0$ and $Y$ to $1$. A nonempty
summand $X$ is also a retract, by collapsing the interval and $Y$ to
$x_0$, and similarly for $Y$. Each map is continuous because its
restrictions to the original summands are continuous. In particular the
three inclusions are embeddings.

These maps distinguish points. The retraction onto the interval
distinguishes all pairs except those in the same endpoint fibre, and
the corresponding retraction onto a nonempty summand distinguishes
distinct points within that fibre.

### Properties

The sum is [connected](../theorems/bridged-sum-connected.md) or
[path connected](../theorems/bridged-sum-path-connected.md) exactly when
both summands have the corresponding property. The same holds for
[local connectedness](../theorems/bridged-sum-locally-connected.md),
[local path connectedness](../theorems/bridged-sum-locally-path-connected.md),
[T₀](../theorems/bridged-sum-t0.md), [T₁](../theorems/bridged-sum-t1.md)
and the [Hausdorff property](../theorems/bridged-sum-t2.md).

The joining interval rules out
[total disconnectedness](../theorems/bridged-sum-not-totally-disconnected.md),
[total separation](../theorems/bridged-sum-not-totally-separated.md) and
[zero-dimensionality](../theorems/bridged-sum-not-zero-dimensional.md).
