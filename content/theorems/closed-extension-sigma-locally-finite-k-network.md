---
name: σ-locally finite $k$-networks on closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.ClosedExtension.sigmaLocallyFiniteKNetwork_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+=X\cup\{p\}$
has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
if and only if $X$ does.

## Proof

Let $\mathcal N=\bigcup_n\mathcal N_n$ be a $k$-network on $X$ with
each $\mathcal N_n$ locally finite. Adjoin the singleton $\{p\}$ to
each family. At $p$ the open singleton meets only itself. At $x\in X$,
take a neighbourhood in $X$ meeting only finitely many members of
$\mathcal N_n$ and add $p$ to obtain a neighbourhood in $X^+$.
It meets at most one further member of the enlarged family.

Suppose $K$ is compact in $X^+$ and lies in an open set $U$.
Since [$X$ is closed in $X^+$](closed-extension-closed-subspace.md),
$K\cap X$ is compact. Cover it by finitely many members of
$\mathcal N$ contained in $U\cap X$, and add $\{p\}$ if $p\in K$.
This covers $K$ inside $U$.

Conversely, take the traces on $X$ of the members of each locally
finite family of a $k$-network on $X^+$. The families of traces
remain locally finite. If $K$ is compact in $X$ and lies in an
open set $V$ of $X$, it is also compact in $X^+$ and lies in the
open set $V\cup\{p\}$. A finite cover inside that set by network
members restricts to a finite cover inside $V$. $\blacksquare$
