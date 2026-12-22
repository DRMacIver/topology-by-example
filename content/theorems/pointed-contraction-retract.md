---
name: A pointed contraction descends to a retract
kind: general
concerns:
  properties: [pointed-contractions]
status: lean
lean: TopologyByExample.PointedContractions.of_retract
---
## Statement

Let $i \colon X \to Y$ and $r \colon Y \to X$ be continuous with
$r \circ i = \mathrm{id}_X$. If $Y$ admits a
[pointed contraction](../properties/pointed-contractions.md) at $i(x)$,
then $X$ admits one at $x$.

## Proof

For a contraction $H$ of $Y$ fixing $i(x)$, the continuous map
$(t,z) \mapsto r(H(t,i(z)))$ starts at the identity on $X$, ends at
the constant map with value $x$, and fixes $x$ throughout.
$\blacksquare$
