---
name: Countable dispersion sets in nowhere locally compact CDH spaces
kind: implication
hypotheses:
- separable
- countable-dense-homogeneous
- has-countable-dispersion-set
- t2
- nowhere-locally-compact
conclusion: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.punctiform_of_cdh_countableDispersionSet
---
## Statement

Every [separable](../properties/separable.md) [Hausdorff](../properties/t2.md)
space that is [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
and [nowhere locally compact](../properties/nowhere-locally-compact.md) and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[punctiform](../properties/punctiform.md).

## Proof

Let $D$ be a countable dispersion set in $X$ and $S$ a countable dense subset.
Any compact connected subset $K$ of $X$ is closed and has empty interior.
Thus $X \setminus K$ is dense and open, so $S \setminus K$ is dense in $X$.

A homeomorphism of $X$ onto itself carries $D \cup S$ onto $S \setminus K$.
The inverse image of $K$ is then a connected subset of the totally disconnected
space $X \setminus D$. It has at most one point, and hence so does $K$.
$\blacksquare$
