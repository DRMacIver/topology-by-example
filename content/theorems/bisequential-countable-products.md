---
name: 'Countable products of bisequential spaces are bisequential'
kind: general
concerns:
  properties: [strongly-frechet-urysohn, alpha-3]
status: lean
lean: TopologyByExample.BranchHedgehog.Bisequential.product
references:
  - {source: gruenhage-products-frechet, locator: "Theorem 2.10(a)", note: "states the result, citing Michael"}
---
## Statement

The product of countably many
[bisequential spaces](bisequential-strong-frechet.md) is bisequential.

## Proof

Let $\mathcal U$ be an ultrafilter converging to $x$ in the
product. Its image under each projection $\pi_i$ is an ultrafilter
converging to $x_i$. By bisequentiality it contains a countably
generated filter $\mathcal F_i$ converging to $x_i$.

Use the product filter of the $\mathcal F_i$. It converges to
$x$ and is contained in $\mathcal U$, since the inverse image
of each member of $\mathcal F_i$ belongs to $\mathcal U$.
Finite intersections of inverse images of the countably many
basis sets in each of the countably many coordinates give a
countable base. $\blacksquare$

In particular the product is
[strongly Fréchet–Urysohn](bisequential-strong-frechet.md) and has
[property $\alpha_3$](bisequential-alpha-3.md).
