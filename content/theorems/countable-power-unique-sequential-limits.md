---
name: A countable power has unique sequential limits iff the space does
kind: transfer
operator: countable-power
rule: iff-all
property: unique-sequential-limits
status: lean
lean: TopologyByExample.uniqueSequentialLimitsSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ has unique sequential limits if and only if $X$ does.

## Proof

Suppose $X$ has unique sequential limits. If a sequence in $X^{\mathbb{N}}$
converges to both $a$ and $b$, its projection onto each coordinate $i$
converges to both $a_i$ and $b_i$. Thus $a_i=b_i$ for every $i$, so $a=b$.

Conversely, suppose $X^{\mathbb{N}}$ has unique sequential limits. If a
sequence in $X$ converges to both $x$ and $y$, its image under the continuous
diagonal map converges to both the constant sequence at $x$ and the constant
sequence at $y$. These are equal, so $x=y$. $\blacksquare$
