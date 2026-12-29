---
name: Open components from closed cozero sets and countable tightness
kind: general
concerns:
  properties: [countable-tightness, open-components, f-space]
status: lean
lean: TopologyByExample.FSpace.openComponents_of_countablyTight_closed_cozero
---
## Statement

If a space of [countable tightness](../properties/countable-tightness.md)
has all [cozero sets](../properties/f-space.md) closed, then its
[components are open](../properties/open-components.md).

## Proof

Every countable union of clopens is a cozero set. For a nonempty
family list its members as $H_n$, repeating them if necessary, and use
the uniformly convergent series $\sum_{n=0}^\infty 2^{-n}\mathbf 1_{H_n}$.
The empty union is the cozero set of the zero function.

In fact every union of clopens is closed. For a point in the closure
of such a union choose a countable subset witnessing this. Choose one
of the clopens containing each point of the subset. Their union is
closed by hypothesis, so it contains the original closure point.

For $x\in X$ the intersection $Q$ of all clopen neighbourhoods of $x$
is therefore clopen. It
[contains the component of $x$](preconnected-subset-clopen.md).
If $Q$ were disconnected, the part containing $x$ in a separation
would itself be clopen in $X$, contradicting the definition of $Q$.
Thus $Q$ is the component of $x$. $\blacksquare$
