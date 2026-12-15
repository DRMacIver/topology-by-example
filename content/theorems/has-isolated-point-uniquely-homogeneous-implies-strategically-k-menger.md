---
name: A space that has an isolated point and is uniquely homogeneous is strategically k-Menger
kind: implication
hypotheses:
- has-isolated-point
- uniquely-homogeneous
conclusion: strategically-k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T547
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T547 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has an isolated point](../properties/has-isolated-point.md) and [is uniquely homogeneous](../properties/uniquely-homogeneous.md), then $X$ [is strategically k-Menger](../properties/strategically-k-menger.md).

## Proof

$X$ [is homogeneous](uniquely-homogeneous-implies-homogeneous.md), [is discrete](homogeneous-has-isolated-point-implies-discrete.md), and [is finite](discrete-uniquely-homogeneous-implies-finite.md). It follows that $X$ [is compact](finite-implies-compact.md), [is a $k_{\omega,1}$-space](compact-implies-k-omega-1-space.md), and [has open homeomorphism orbits](homogeneous-implies-open-orbits.md).

It follows that $X$ [has an abelian homeomorphism group](discrete-uniquely-homogeneous-implies-abelian-homeo.md), [has a compact-open topological homeomorphism group](discrete-implies-compact-open-homeo-group.md), and [is R₀](open-orbits-abelian-compact-open-homeo-group-implies-r0.md). It follows that $X$ [is a door space](discrete-implies-door.md), [is T₀](door-implies-t0.md), and [is T₁](r0-t0-implies-t1.md).

It follows that $X$ [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). Thus $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) has an isolated point and is not strategically k-Menger.
* [The one-point space](../spaces/one-point-space/index.md) has an isolated point and is uniquely homogeneous.
* [Van Mill’s Boolean group](../spaces/van-mill-boolean-group/index.md) is not strategically k-Menger and is uniquely homogeneous.
