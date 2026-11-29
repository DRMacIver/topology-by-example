---
name: A countable power is compact iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.compactSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is compact if and only if $X$ is compact.

## Proof

*If $X$ is compact.* Then $X^{\mathbb{N}} = \prod_n X$ is compact by
[Tychonoff's theorem](tychonoff.md).

*If $X^{\mathbb{N}}$ is compact.* If $X$ is empty, it is compact. Otherwise the
projection $\pi_0$ is a continuous surjection (every $x \in X$ is the image of
the constant sequence $x$), so $X$ is compact by the theorem that
[continuous images of compact spaces are compact](continuous-image-compact.md).
$\blacksquare$
