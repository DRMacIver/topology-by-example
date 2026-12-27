---
name: 'Homeomorphisms of the splitting rational subspaces'
order: 28
when: [higher, additive, rational, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.classification
---
## Statement

Suppose $\dim_{\mathbb R}V>1$ and $X$ is a rational vector subspace
of $V$ splitting every eligible closed relation.
A map $X\to V$ defines a self-homeomorphism of $X$ if and only if
it is given by $x\mapsto qx+b$ with $q\in\mathbb Q\setminus\{0\}$
and $b\in X$.

## Proof

*Each formula gives a homeomorphism.* Both the displayed map and its
inverse $y\mapsto q^{-1}(y-b)$ preserve $X$ by the rational vector
space operations and are continuous in the subspace topology.

*Every homeomorphism has this form.* The [single slope theorem](affine.md)
gives the formula with $b\in V$. Evaluating at zero gives $b\in X$. $\blacksquare$
