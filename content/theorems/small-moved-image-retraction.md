---
name: 'A small image of the moved points forces a retraction'
kind: general
concerns:
  properties: [connected, completely-regular, t2, fixed-point-property]
status: lean
lean: TopologyByExample.SequenceApex.Small.idempotent
---
## Statement

Let $X$ be a [connected](../properties/connected.md) Tychonoff space
and $f\colon X\to X$ continuous. Suppose
$$
|f[\{x\in X:f(x)\ne x\}]|<\mathfrak c.
$$
Then $f\circ f=f$, so $f$ is a retraction onto its image.

## Proof

Let $F$ be the closed set of fixed points.
For $x\in X$, the connected image $f[X]$ meets the closed set
$F\cup\{f(f(x))\}$. Every point of the image outside this closed
set is the image of a moved point. If any such point existed the
[relatively open difference](connected-large-difference.md)
would have at least $\mathfrak c$ points.
Thus $f(x)$ is fixed or equals $f(f(x))$. Both give the conclusion. $\blacksquare$
