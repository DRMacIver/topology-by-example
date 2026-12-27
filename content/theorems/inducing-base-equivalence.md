---
name: 'Surjective inducing maps and bases of bounded multiplicity'
kind: general
concerns:
  properties: [point-countable-base, point-finite-base, locally-countable-base, locally-finite-base, sigma-discrete-base, sigma-disjoint-base, sigma-point-finite-base, sigma-locally-countable-base]
status: lean
lean: TopologyByExample.BasisMultiplicity.agree
---
## Statement

Suppose $f:X\to Y$ is surjective and induces the topology of $X$.
Then $X$ and $Y$ agree on the existence of each of the following
kinds of base.

* Point-countable, point-finite, locally countable and locally finite.
* σ-discrete, σ-disjoint, σ-point-finite and σ-locally countable.

## Proof

Each condition [pulls back](subspace-basis-multiplicity.md)
along $f$. Choose a section $s:Y\to X$. For any open set of
$X$ write it as $f^{-1}(U)$ with $U$ open in $Y$. Its inverse
image under $s$ is exactly $U$. Thus $s$ also induces the
topology on its source, giving the reverse implication. $\blacksquare$
