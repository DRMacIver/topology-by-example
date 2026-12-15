---
name: A space that is totally disconnected and uniquely homogeneous is strategically k-Menger
kind: implication
hypotheses:
- totally-disconnected
- uniquely-homogeneous
conclusion: strategically-k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T858
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T858 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is uniquely homogeneous](../properties/uniquely-homogeneous.md), then $X$ [is strategically k-Menger](../properties/strategically-k-menger.md).

## Proof

Suppose instead that $X$ is not strategically k-Menger. It follows that $X$ [is not Markov k-Menger](markov-k-menger-implies-strategically-k-menger.md), [is not Markov k-Rothberger](markov-k-rothberger-implies-markov-k-menger.md), and [is not hemicompact](hemicompact-implies-markov-k-rothberger.md).

Every [space with at most one point](subsingleton-characterisation.md) is hemicompact. Since $X$ is not hemicompact, it has at least two points. It follows that $X$ [is not connected](connected-totally-disconnected-implies-subsingleton.md), [is discrete](uniquely-homogeneous-not-connected-implies-discrete.md), and [is T₁](totally-disconnected-implies-t1.md).

It follows that $X$ [is not a $k_{\omega,1}$-space](k-omega-1-space-t1-implies-hemicompact.md), [is not compact](compact-implies-k-omega-1-space.md), and [is not finite](finite-implies-compact.md). But $X$ [is finite](discrete-uniquely-homogeneous-implies-finite.md), a contradiction. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not strategically k-Menger and is totally disconnected.
* [Van Mill’s Boolean group](../spaces/van-mill-boolean-group/index.md) is not strategically k-Menger and is uniquely homogeneous.
* [The empty space](../spaces/empty-space/index.md) is totally disconnected and is uniquely homogeneous.
