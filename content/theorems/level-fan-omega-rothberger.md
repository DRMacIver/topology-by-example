---
name: Fans over ω-Rothberger spaces
kind: general
concerns:
  properties: [omega-rothberger]
status: lean
lean: TopologyByExample.LevelFan.omegaRothberger
---
## Statement

If $X$ is nonempty and [ω-Rothberger](../properties/omega-rothberger.md),
then the [fan](level-fan-weight.md) $F(X,D)$ is ω-Rothberger for every
subset $D$ of $X$.

## Proof

Give $\mathbb N$ the discrete topology. The second player wins the
[Rothberger game](../properties/strategically-rothberger.md) on $\mathbb N$
by choosing a set containing $n$ on turn $n$. Thus
[$\mathbb N\times X$ is ω-Rothberger](product-strategic-omega-selection.md).
Define a map from this product onto the fan by sending $(0,x)$ to $p$
and $(n+1,x)$ to $(n,x)$. It is onto since $X$ is nonempty, and
continuous since its restriction to each set $\{n\}\times X$ is continuous.

Pull back each of a sequence of ω-covers of the fan. The inverse images
are proper open sets by surjectivity, and every finite subset of the
product maps to a finite set, so each pullback is an ω-cover. Make a
single selection from each so that the chosen sets form an ω-cover of
the product. The corresponding sets in the fan form an ω-cover, since
each finite subset lifts to a finite subset of the product.
$\blacksquare$
