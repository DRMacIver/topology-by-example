---
name: Radiality in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: radial
status: lean
lean: TopologyByExample.PrivateExtension.radial_iff
---
## Statement

The [private extension](../operators/private-extension.md) is radial
if and only if $X$ is radial.

## Proof

Suppose $X$ is radial and $x$ lies in the closure of $A$ in the extension.
If $x$ is a leaf, then $x\in A$ and a constant sequence suffices.
Otherwise $x$ is in the closure of $\pi[A]$ in $X$. Take a transfinite
sequence in $\pi[A]$ converging to $x$. Lift each term to a
preimage in $A$. The lifted sequence converges to $x$, since each
neighbourhood of $x$ contains the inverse image of a neighbourhood in
$X$. Conversely, apply radiality in the extension to a subset of the
original copy and project the resulting sequence to $X$. $\blacksquare$
