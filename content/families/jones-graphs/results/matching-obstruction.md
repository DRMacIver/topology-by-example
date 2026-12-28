---
name: 'A closed relation forced by a match'
order: 25
status: lean
lean: TopologyByExample.JonesGraph.Example.eligible_of_match
---
## Statement

Suppose $D$ is dense in $X$ and $D,E$ have
[separated differences](differences.md). If a self-homeomorphism $e$
takes $D$ onto $E$, then the closure $R$ of its graph in the square
of the plane is [eligible for the linear construction](../index.md).

## Proof

On $R$ consider the continuous functions
\[
(p,q)\longmapsto\pi(p),\qquad
(p,q)\longmapsto\pi(q)-r\pi(p)\quad(r\in\mathbb Q).
\]
Each is injective on the dense set of pairs $(p,e(p))$ with $p\in D$.
Indeed equality of two values of the second function would equate a
difference from $E$ to a rational multiple of a difference from $D$.
The difference from $E$ would have to vanish, forcing equality of the
inputs by injectivity.

Each nonempty relatively open part of $R$ meets this dense set in at
least two points. Its preimage under $p\mapsto(p,e(p))$ is nonempty
and open in $X$, where there are [no isolated points](../values/has-isolated-point.md).
Hence none of these functions is constant on a nonempty open set of
$R$. The space $R$ is nonempty and completely metrizable. Apply
[simultaneous avoidance](../../bernstein-colors/results/avoid-tests.md)
to avoid any given set of size less than $\mathfrak c$ with all
the functions at once. $\blacksquare$
