---
name: A countable power is totally separated iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [totally separated](../properties/totally-separated.md) if and
only if $X$ is totally separated.

## Proof

We use the form of total separatedness by sets that are both open and closed.
Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is totally separated.* Let $a \ne b$ in $X^{\mathbb{N}}$, say
$a_n \ne b_n$. Some set $U$, open and closed in $X$, contains $a_n$ but not $b_n$.
Its preimage $\pi_n^{-1}(U)$ under the continuous map $\pi_n$ is open and closed,
and contains $a$ but not $b$.

*If $X^{\mathbb{N}}$ is totally separated.* Let $\delta : X \to X^{\mathbb{N}}$
send a point to the constant sequence, which is continuous. If $x \ne y$ in $X$,
some set $W$, open and closed in $X^{\mathbb{N}}$, contains $\delta(x)$ but not
$\delta(y)$, and $\delta^{-1}(W)$ is open and closed, and contains $x$ but not $y$.
$\blacksquare$
