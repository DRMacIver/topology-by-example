---
name: Hausdorff sequential spaces of weight at most continuum have cardinality at most continuum
kind: implication
hypotheses: [t2, sequential, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum
---
## Statement

Every [Hausdorff](../properties/t2.md) [sequential](../properties/sequential.md) space of [weight at most continuum](../properties/weight-at-most-c.md) has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Pick one point from each nonempty member of a topological basis of size at most $\mathfrak{c}$ to obtain a dense subset $D_0 \subseteq X$ with $|D_0| \le \mathfrak{c}$. Define an increasing chain $(D_\alpha)_{\alpha < \omega_1}$ by letting $D_{\alpha+1}$ consist of $D_\alpha$ together with all limits of convergent sequences in $D_\alpha$, and taking unions at limit ordinals. Because $X$ is Hausdorff, sequential limits are unique, so $|D_{\alpha+1}| \le |D_\alpha|^{\aleph_0} \le \mathfrak{c}^{\aleph_0} = \mathfrak{c}$ by induction. Since $\omega_1$ has uncountable cofinality, $S = \bigcup_{\alpha < \omega_1} D_\alpha$ is sequentially closed, hence closed because $X$ is sequential. As $D_0 \subseteq S$ is dense, $S = X$, giving $|X| \le \aleph_1 \cdot \mathfrak{c} = \mathfrak{c}$. $\blacksquare$
