---
name: Testing commutation of loops on a finite connected graph
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group]}
status: lean
lean: TopologyByExample.GraphRecognition.graph_commute
---
## Statement

Let $G$ be a nonempty finite connected graph and $e:G\to X$ a
continuous injection. Suppose either that $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or that it has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Two elements of $\pi_1(G,x)$ commute if and only if their images
under $e_*$ commute in $\pi_1(X,e(x))$.

## Proof

The equality $e_*(ab)=e_*(ba)$ is equivalent to $ab=ba$ by
[injectivity on fundamental groups](finite-graph-fundamental-injection.md).
Since $e_*$ is a homomorphism, this proves the equivalence.
$\blacksquare$
