---
name: Uniqueness of the Stone–Čech compactification
kind: general
status: lean
lean: TopologyByExample.StoneCechConstruction.existsUnique_homeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 110, item 3, pp. 130–131'}
concerns:
  properties: [compact, t2]
---
## Statement

Let $X$ be a topological space and $\eta:X\to\beta X$ its Stone–Čech map.
Suppose $K$ is compact Hausdorff, $i:X\to K$ is continuous with dense image,
and there is a continuous map $r:K\to\beta X$ satisfying $r\circ i=\eta$.
Then there is a unique homeomorphism $h:\beta X\to K$ with $h\circ\eta=i$.

In particular, a compact Hausdorff extension of $X$ with dense image and the
universal extension property is unique up to the homeomorphism preserving
the specified map from $X$.

## Proof

The universal property of $\beta X$ extends $i$ to a continuous map
$h:\beta X\to K$. Both $r\circ h$ and the identity of $\beta X$ agree on
the dense image of $\eta$, so they agree everywhere. Likewise $h\circ r$
agrees with the identity of $K$ on the dense image of $i$, and hence
everywhere. Thus $h$ and $r$ are inverse homeomorphisms.

Any other continuous map from $\beta X$ to $K$ that extends $i$ agrees with
$h$ on the dense image of $\eta$ and therefore equals $h$. Finally, the
universal extension property for $K$ supplies the required map $r$ by
extending $\eta$. $\blacksquare$
