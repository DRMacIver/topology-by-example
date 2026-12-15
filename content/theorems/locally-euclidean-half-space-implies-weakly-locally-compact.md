---
name: A space that is locally a Euclidean half-space is weakly locally compact
kind: implication
hypotheses:
- locally-euclidean-half-space
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.a11_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_2 _ _ h1 hn)
---
## Statement

If a space $X$ [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md), then $X$ [is weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Take a half-space chart at $x$ with $x$ mapping to $p$. In dimension
zero the open singleton $\{x\}$ is compact. In positive dimension
choose $r>0$ so small that $\overline B(p,r)\cap H^n$ lies in the
chart image. This intersection of a closed Euclidean ball with the
closed half-space is compact. Its image under the inverse chart is
compact in $X$ and contains the open neighbourhood of $x$ corresponding
to $B(p,r)\cap H^n$. $\blacksquare$
