---
name: First countability of connector extensions
kind: transfer
operator: connector-extension
rule: all-implies
property: first-countable
status: lean
lean: TopologyByExample.ConnectorExtension.firstCountable
---
## Statement

The [connector extension](../operators/connector-extension.md) of a
[first-countable](../properties/first-countable.md) space is first-countable.

## Proof

Let $V_n$ range over a countable open neighbourhood base of $x$ in $X$.
The sets $V_n\cup\{g\}$ form an open neighbourhood base at $x$ in the
extension. Adjoining $c_x,d_x,w$ to each of these sets gives an open
neighbourhood base at $c_x$. Every other point is isolated. $\blacksquare$
