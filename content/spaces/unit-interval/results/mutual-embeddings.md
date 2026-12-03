---
name: Mutual embeddings without a homeomorphism
status: lean
lean: TopologyByExample.BookIllustrations.mutual_interval_embeddings
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 7, p. 61'}
---
## Statement

The inclusion $(0, 1) \hookrightarrow I = [0, 1]$ and the affine map
$$f : [0, 1] \longrightarrow (0, 1), \qquad f(x) = \frac{x}{2} + \frac{1}{4}$$
are topological embeddings, with $f([0, 1]) = [1/4, 3/4]$. Nevertheless, $(0, 1)$ and $[0, 1]$ are not homeomorphic.

## Proof

The inclusion $(0, 1) \hookrightarrow [0, 1]$ is a subspace inclusion, hence a topological embedding. The map $f(x) = \frac{x}{2} + \frac{1}{4}$ sends $[0, 1]$ into $[1/4, 3/4] \subseteq (0, 1)$, is continuous, and has continuous inverse $y \mapsto 2y - \frac{1}{2}$ from $[1/4, 3/4]$ onto $[0, 1]$, so it is a topological embedding with image $[1/4, 3/4]$.

Finally, $[0, 1]$ is [compact](../compact.md), whereas $(0, 1)$ is not compact: the open intervals $(1/n, 1)$ for $n \ge 2$ cover $(0, 1)$ with no finite subcover. Since compactness is preserved by homeomorphisms, $(0, 1)$ and $[0, 1]$ are not homeomorphic. $\blacksquare$
