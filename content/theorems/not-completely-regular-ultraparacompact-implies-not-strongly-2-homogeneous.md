---
name: A space that is not completely regular and is ultraparacompact is not strongly 2-homogeneous
kind: implication
hypotheses:
- ~completely-regular
- ultraparacompact
conclusion: ~strongly-2-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T483
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T483 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is not completely regular](../properties/completely-regular.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is not strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is not R₀](normal-r0-implies-completely-regular.md). It follows that $X$ [is not T₁](t1-implies-r0.md).

Since $X$ is not completely regular, it is nonempty. It follows that $X$ [does not admit a topological group structure](admits-group-implies-completely-regular.md) and [is not indiscrete](indiscrete-nonempty-implies-admits-topological-group-structure.md).

Thus $X$ [is not strongly 2-homogeneous](strongly-2-homogeneous-not-t1-implies-indiscrete.md). $\blacksquare$

## Examples

* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is not completely regular and is strongly 2-homogeneous.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not completely regular and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is strongly 2-homogeneous and is ultraparacompact.
