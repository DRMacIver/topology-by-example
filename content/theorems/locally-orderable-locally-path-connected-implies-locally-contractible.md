---
name: A space that is locally orderable and locally path connected is locally contractible
kind: implication
hypotheses:
- locally-orderable
- locally-path-connected
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.a5_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is locally orderable](../properties/locally-orderable.md) and [is locally path connected](../properties/locally-path-connected.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

Let $x\in U$ with $U$ open in $X$. Choose a neighbourhood $L$ of
$x$ whose subspace topology is the order topology of a linear order.
By [local path connectedness](../properties/locally-path-connected.md)
there is an open path connected neighbourhood $V$ of $x$ inside $U\cap L$.

*An order interval around $x$.* Choose $a\in V$ with $a<x$ if possible,
and otherwise put $a=x$. Choose $b\in V$ with $b>x$ if possible, and
otherwise put $b=x$. Then $[a,b]$ in $L$ is a neighbourhood of $x$ in
$X$. Indeed, in $V$ impose the open condition $z>a$ if $a<x$ and the
open condition $z<b$ if $x<b$. The resulting set is open in $X$ since
$V$ is open in $X$, and lies in $[a,b]$ by the choice of the endpoints.

*An open contractible neighbourhood.* If $a=b$, then $\{x\}$ is open
and suffices. Otherwise join $a$ to $b$ by a path in $V$. The ordered
space $L$ is [Hausdorff](linearly-orderable-implies-t2.md), so the
[path contains an arc](hausdorff-path-contains-arc.md)
from $a$ to $b$. Its parametrisation is a homeomorphism onto its image
by compactness. This image contains $[a,b]$, since missing any point
strictly between $a$ and $b$ would separate the image by the two open
rays at that point. Choose an open path connected neighbourhood of $x$
inside $V\cap[a,b]$. Under the inverse parametrisation it becomes a
connected subset of $[0,1]$, hence an interval, possibly a singleton.
It contracts to the image of $x$ by straight lines, giving the required
open contractible neighbourhood in $U$. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not locally contractible and is locally orderable.
* [The Hawaiian earring](../spaces/hawaiian-earring/index.md) is not locally contractible and is locally path connected.
* [The real line](../spaces/real-line/index.md) is locally orderable and is locally path connected.
