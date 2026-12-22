---
name: Connector extensions of equinumerous spaces are homotopy equivalent
kind: general
concerns:
  operators: [connector-extension]
status: lean
lean: TopologyByExample.ConnectorExtension.equivOfBijection
---
## Statement

A bijection of the underlying sets of $X$ and $Y$ gives a homotopy
equivalence between their
[connector extensions](../operators/connector-extension.md).
The bijection need not be continuous.

## Proof

The [deformation retraction](connector-extension-core.md) of $J(X)$
sends all original points to $g$ and all tips to $w$, keeping the
connectors and $g,w$ fixed. After this retraction, any function
$f:X\to Y$ gives a continuous map to $J(Y)$ by taking the connector
$c_x$ to $c_{f(x)}$ and keeping $g,w$ fixed. Indeed, a neighbourhood
of any connector contains both common points.

These maps compose according to composition of functions. The identity
function gives the retraction followed by inclusion, which is homotopic
to the identity map. Hence a bijection and its inverse yield inverse
homotopy equivalences. $\blacksquare$
