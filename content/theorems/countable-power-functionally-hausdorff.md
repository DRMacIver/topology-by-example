---
name: A countable power is functionally Hausdorff iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: functionally-hausdorff
status: lean
lean: TopologyByExample.functionallyHausdorffSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is functionally Hausdorff.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is functionally Hausdorff.* Let $x \ne y$ in $X^{\mathbb{N}}$. Then $x_n \ne y_n$ for some $n$. Choose a continuous $f : X \to [0, 1]$ with $f(x_n) = 0$ and $f(y_n) = 1$. Then $f \circ \pi_n$ is continuous on $X^{\mathbb{N}}$ and takes the value $0$ at $x$ and $1$ at $y$.

*If $X^{\mathbb{N}}$ is functionally Hausdorff.* Let $\delta : X \to X^{\mathbb{N}}$ send a point to the constant sequence; it is continuous and injective. Let $a \ne b$ in $X$. Then $\delta(a) \ne \delta(b)$, so there is a continuous $g : X^{\mathbb{N}} \to [0, 1]$ with $g(\delta(a)) = 0$ and $g(\delta(b)) = 1$. The function $g \circ \delta$ is continuous on $X$ and takes the value $0$ at $a$ and $1$ at $b$. $\blacksquare$
