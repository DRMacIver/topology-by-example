---
name: Strong connectedness of Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: strongly-connected
status: lean
lean: TopologyByExample.KatetovExtension.stronglyConnected_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ is
[strongly connected](../properties/strongly-connected.md) if and
only if $X$ is.

## Proof

If $X$ is strongly connected, every continuous real-valued function
on the extension is constant on $X$, hence constant everywhere by
[density](katetov-extension-dense.md).

Conversely, suppose a continuous $f\colon X\to\mathbb R$ has
$f(x)\ne f(y)$. Then $z\mapsto\min(1,|f(z)-f(x)|)$ is a continuous
map to the compact unit interval distinguishing $x$ and $y$.
Its [continuous extension](katetov-extension-compact-target.md)
witnesses the failure of strong connectedness. $\blacksquare$
