---
name: "Single-point blow-up preserves countable homeomorphism groups"
kind: transfer
operator: single-point-blowup
clauses:
  - [~arg1.countable-homeomorphism-group, result.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.IndiscreteHomeo.one_countable
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.one_countable"
---
## Statement

If $X$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then so does its [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$.

## Proof

If $X$ is empty, so is the blow-up and there is nothing to prove. Otherwise let $x_0$ be the blown-up point and $x_0'$ its duplicate. Suppose the homeomorphism group of $X$ is countable. Then only finitely many points of $X$ have a distinct indistinguishable point, since transposing disjoint such pairs independently would give uncountably many homeomorphisms. A homeomorphism $f$ of the blow-up takes $x_0'$ to a point with a distinct indistinguishable point, so to $x_0'$, to $x_0$ or to one of those finitely many points. For each such value $b$ that occurs, fix a homeomorphism $k_b$ with $k_b(x_0')=b$. Then $k_{f(x_0')}^{-1}f$ fixes $x_0'$, so it restricts to a homeomorphism of $X$. The pair consisting of $f(x_0')$ and this restriction determines $f$. Hence the homeomorphism group of the blow-up is countable. $\blacksquare$
