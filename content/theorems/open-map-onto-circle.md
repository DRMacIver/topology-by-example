---
name: 'An open map from a compact space onto a circle is essential'
kind: general
concerns: {properties: [compact, contractible]}
status: lean
lean: TopologyByExample.not_nullhomotopic_of_open_surjective_circle
---
## Statement

Let $X$ be compact. A continuous open surjection $f:X\to S^1$ cannot
be nullhomotopic.

## Proof

A nullhomotopy, run from the constant map to $f$, would lift through
$t\mapsto e^{it}$ starting with a constant lift. This would give a
continuous argument $u:X\to\mathbb R$ of $f$. Each fibre is compact,
so its maximum value of $u$ is attained. The map $f$ is closed, as
a continuous map from a compact space to a Hausdorff space.
The [maximum on each fibre](fibre-maximum.md) therefore gives a continuous
function $v:S^1\to\mathbb R$. But $e^{iv(z)}=z$, contradicting the
nonzero winding number of the identity map. $\blacksquare$
